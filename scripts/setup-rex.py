#!/usr/bin/env python3
"""Restore Rex's macOS appearance preferences; run with Rex closed."""

import argparse
from datetime import datetime
import json
import os
from pathlib import Path
import plistlib
import shutil
import subprocess
import sys

DOMAIN = "com.superlogical.rex"
CONFIG = Path(__file__).resolve().parents[1] / "config" / "rex"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="preview without changes")
    args = parser.parse_args()
    if sys.platform != "darwin":
        parser.error("Rex preferences can only be restored on macOS")

    preferences = json.loads((CONFIG / "preferences.json").read_text())
    theme = json.loads((CONFIG / "theme.json").read_text())
    # Check the GUI executable, not the independent Rex server or CLI.
    running = subprocess.run(
        ["pgrep", "-f", r"/Rex( Beta)?\.app/Contents/MacOS/"],
        capture_output=True, check=False,
    )
    if running.returncode not in (0, 1):
        raise RuntimeError("Could not check whether Rex is running")
    if running.returncode == 0 and not args.dry_run:
        print("Rex appearance deferred: quit Rex, then run python3 scripts/setup-rex.py.")
        return 2

    exported = subprocess.run(
        ["defaults", "export", DOMAIN, "-"], capture_output=True, check=False,
    )
    if exported.returncode == 0:
        current = plistlib.loads(exported.stdout)
    elif (Path.home() / "Library/Preferences" / (DOMAIN + ".plist")).exists():
        raise RuntimeError("Could not read existing Rex preferences; nothing changed")
    else:
        current = {}
    # Replace this theme by its stable ID, preserving every other custom theme.
    old_themes = json.loads(current.get("Workspace.customThemes", b"[]"))
    themes = [item for item in old_themes if item["id"] != theme["id"]] + [theme]
    preferences["Workspace.customThemes"] = (
        current["Workspace.customThemes"] if themes == old_themes
        else json.dumps(themes).encode()
    )
    preferences["Workspace.darkThemeID"] = theme["id"]

    font = Path.home() / "Library/Fonts/BerkeleyMono-Regular.otf"
    source = Path(os.environ.get(
        "BERKELEY_MONO_FONT",
        str(Path.home() / "berkeley-mono/fonts/BerkeleyMono-Regular.otf"),
    )).expanduser()
    if "BERKELEY_MONO_FONT" in os.environ and not source.is_file():
        raise FileNotFoundError(f"BERKELEY_MONO_FONT does not exist: {source}")
    if not font.exists():
        if source.is_file():
            if not args.dry_run:
                font.parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(source, font)
            print(f"{'Would install' if args.dry_run else 'Installed'} Berkeley Mono: {source}")
        else:
            print("Berkeley Mono missing: supply your licensed Regular OTF with BERKELEY_MONO_FONT.")
    else:
        print("Berkeley Mono already installed.")

    changes = {key: value for key, value in preferences.items() if current.get(key) != value}
    if args.dry_run:
        print(f"Would update {len(changes)} Rex preference(s): Gruvbox Dark (#282828), Berkeley Mono.")
        if running.returncode == 0:
            print("Quit Rex before applying these preferences.")
        return 0
    if changes:
        backup = Path.home() / ".dotfiles-backup" / datetime.now().strftime("%Y%m%d-%H%M%S-%f")
        backup.mkdir(parents=True)
        backup_file = backup / (DOMAIN + ".plist")
        backup_file.write_bytes(plistlib.dumps(current))
        backup_file.chmod(0o600)
        print(f"Saved previous Rex preferences: {backup_file}")
        for key, value in changes.items():
            if isinstance(value, bytes):
                kind, text = "-data", value.hex()
            elif isinstance(value, bool):
                kind, text = "-bool", str(value).lower()
            elif isinstance(value, int):
                kind, text = "-int", str(value)
            else:
                kind, text = "-string", value
            subprocess.run(["defaults", "write", DOMAIN, key, kind, text], check=True)
    print("Rex appearance ready: Gruvbox Dark (#282828), Berkeley Mono.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
