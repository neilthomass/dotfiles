#!/usr/bin/env python3
"""Restore saved macOS preferences with backups and an optional dry run."""

import argparse
import datetime
import json
import os
from pathlib import Path
import plistlib
import subprocess
import sys
import tempfile
from urllib.parse import quote


def defaults(domain, host=False):
    return ["/usr/bin/defaults"] + (["-currentHost"] if host else []) + [os.path.expanduser(domain)]


def read_domain(domain, host=False):
    cmd = defaults(domain, host)
    result = subprocess.run(cmd[:-1] + ["export", cmd[-1], "-"], capture_output=True)
    if result.returncode:
        # A new Mac may not have used a domain yet. Other errors must not become resets.
        error = result.stderr.decode(errors="replace")
        if "does not exist" in error or "not found" in error:
            return {}
        raise RuntimeError(f"Cannot read {domain}: {error.strip()}")
    return plistlib.loads(result.stdout)


def portable(value, restore=False):
    """Keep user paths portable without interpreting arbitrary shell syntax."""
    if isinstance(value, str):
        pairs = [(str(Path.home()), "${HOME}"), (quote(str(Path.home())), "${HOME_URL}")]
        # URL form first so spaces are escaped correctly on the destination Mac.
        pairs = [pairs[1], pairs[0]] if value.startswith("file:") else pairs
        for actual, token in pairs:
            source, target = (token, actual) if restore else (actual, token)
            if value == source or value.startswith(source + "/"):
                return target + value[len(source):]
            if value.startswith("file://" + source + "/"):
                return "file://" + target + value[len("file://" + source):]
        return value
    if isinstance(value, list):
        return [portable(v, restore) for v in value]
    if isinstance(value, dict):
        return {k: portable(v, restore) for k, v in value.items()}
    if value is None or isinstance(value, (bool, int, float)):
        return value
    raise ValueError(f"Unsupported preference data: {type(value).__name__}")


def clean_dock(items):
    """Keep tile order and presentation; discard bookmarks, GUIDs and timestamps."""
    allowed = {"file-data", "file-label", "bundle-identifier", "file-type", "arrangement",
               "displayas", "showas", "preferreditemsize", "url", "label"}
    return [{"tile-type": item["tile-type"],
             "tile-data": {k: v for k, v in item.get("tile-data", {}).items() if k in allowed}}
            for item in items]


def normalize(domain, key, value):
    if domain == "com.apple.dock" and key in ("persistent-apps", "persistent-others"):
        value = clean_dock(value)
    return portable(value)


def write_json(path, data, private=False):
    path.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.NamedTemporaryFile(mode="w", dir=path.parent, delete=False) as f:
        try:
            json.dump(data, f, indent=2, sort_keys=True, allow_nan=False)
            f.write("\n")
            f.close()
            os.chmod(f.name, 0o600 if private else 0o644)
            os.replace(f.name, path)
        finally:
            if os.path.exists(f.name):
                os.unlink(f.name)


def apply(source, dry_run=False):
    snapshot = json.loads(source.read_text())
    if snapshot.get("format") != 1:
        raise ValueError("Unsupported snapshot format")
    current_version = subprocess.check_output(["sw_vers", "-productVersion"], text=True).strip()
    if current_version.split(".")[0] != snapshot["macos_version"].split(".")[0]:
        print(f"Note: captured on macOS {snapshot['macos_version']}; this Mac runs {current_version}. Some defaults may differ.")
    changes, backup_entries = [], []
    for entry in snapshot["preferences"]:
        domain, host = entry["domain"], entry["current_host"]
        current = read_domain(domain, host)
        previous = {}
        for key, saved in entry["values"].items():
            value = portable(saved, restore=True)
            # Compare normalized Dock tiles; live tiles contain regenerated bookmarks.
            actual = normalize(domain, key, current[key]) if key in current else None
            if actual == saved and (saved is None or type(actual) is type(saved)):
                continue
            if value is not None:
                plistlib.dumps(value)  # Validate all values before any writes.
            previous[key] = portable(current.get(key)) if key not in ("persistent-apps", "persistent-others") else actual
            changes.append((domain, host, key, value))
        if previous:
            backup_entries.append({"domain": domain, "current_host": host, "values": previous})
    for domain, host, key, value in changes:
        print(f"{'RESET' if value is None else 'SET'} {domain}{' [current host]' if host else ''}: {key}")
    if dry_run:
        print(f"Dry run: {len(changes)} changes; no preferences written.")
        return
    if not changes:
        print("All saved preferences already match. No changes needed.")
        return
    stamp = datetime.datetime.now().strftime("%Y%m%d-%H%M%S-%f")
    backup = Path.home() / ".dotfiles-backup" / ("macos-" + stamp) / "preferences.json"
    write_json(backup, {"format": 1, "macos_version": current_version, "preferences": backup_entries}, private=True)
    print(f"Backup: {backup}", flush=True)
    for domain, host, key, value in changes:
        cmd = defaults(domain, host)
        if value is None:
            args = cmd[:-1] + ["delete", cmd[-1], key]
        else:
            # XML preserves nested dicts, arrays, booleans and numbers; no shell evaluation.
            args = cmd[:-1] + ["write", cmd[-1], key, plistlib.dumps(value).decode()]
        subprocess.run(args, check=True, capture_output=True)
    failures = []
    for entry in backup_entries:
        data = read_domain(entry["domain"], entry["current_host"])
        for domain, host, key, value in changes:
            if domain == entry["domain"] and host == entry["current_host"]:
                if (value is None and key in data) or (value is not None and data.get(key) != value):
                    failures.append(f"{domain}: {key}")
    if failures:
        raise RuntimeError("Preferences did not persist: " + ", ".join(failures))
    print(f"Applied and verified {len(changes)} preferences. Log out and back in to refresh all apps and system UI.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--file", type=Path, default=Path(__file__).with_name("preferences.json"))
    parser.add_argument("--dry-run", action="store_true", help="Preview without writing preferences")
    args = parser.parse_args()
    if sys.platform != "darwin":
        parser.error("macOS is required")
    try:
        apply(args.file, args.dry_run)
    except (OSError, ValueError, RuntimeError, subprocess.CalledProcessError) as error:
        print(f"Error: {error}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
