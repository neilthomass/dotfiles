"""Run with python3 -m unittest discover -s macos -v.

Integration tests write only temporary preference files, never real app domains.
"""
import contextlib
import io
from pathlib import Path
import plistlib
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch

import apply as preferences


class TransformTests(unittest.TestCase):
    def test_portable_paths_with_spaces_and_literal_shell_characters(self):
        with patch.object(Path, "home", return_value=Path('/Users/Example Person')):
            original = {'path': '/Users/Example Person/Pictures',
                        'url': 'file:///Users/Example%20Person/Downloads/',
                        'literal': '$(touch /tmp/nope) `whoami` $HOME'}
            saved = preferences.portable(original)
            self.assertEqual(saved['path'], '${HOME}/Pictures')
            self.assertEqual(saved['url'], 'file://${HOME_URL}/Downloads/')
            self.assertEqual(saved['literal'], original['literal'])
        with patch.object(Path, "home", return_value=Path('/Users/New Person')):
            restored = preferences.portable(saved, restore=True)
            self.assertEqual(restored['path'], '/Users/New Person/Pictures')
            self.assertEqual(restored['url'], 'file:///Users/New%20Person/Downloads/')

    def test_dock_discards_machine_bookmarks_but_keeps_order(self):
        tiles = [{'GUID': 1, 'tile-type': 'file-tile', 'tile-data': {
            'book': b'private hardware metadata', 'file-mod-date': 123,
            'file-label': 'App', 'file-data': {'_CFURLString': 'file:///Applications/App.app/'}}},
            {'GUID': 2, 'tile-type': 'spacer-tile'}]
        cleaned = preferences.clean_dock(tiles)
        self.assertEqual([t['tile-type'] for t in cleaned], ['file-tile', 'spacer-tile'])
        self.assertNotIn('book', cleaned[0]['tile-data'])
        self.assertNotIn('GUID', cleaned[0])
        self.assertEqual(cleaned[0]['tile-data']['file-label'], 'App')



@unittest.skipUnless(sys.platform == 'darwin', 'defaults integration requires macOS')
class DefaultsIntegrationTests(unittest.TestCase):
    def test_types_dry_run_merge_backup_undo_and_idempotence(self):
        with tempfile.TemporaryDirectory(prefix='dotconfig-test-') as td:
            root = Path(td)
            domain = str(root / 'test-preferences')
            initial = {'KeepUnrelated': 'untouched', 'ResetMe': 7, 'Color': 'old'}
            subprocess.run(['/usr/bin/defaults', 'write', domain,
                            plistlib.dumps(initial).decode()], check=True, capture_output=True)
            snapshot = {'format': 1, 'macos_version': '26.6.1', 'preferences': [{
                'domain': domain, 'current_host': False, 'values': {
                    'ResetMe': None, 'Color': 'red', 'Bool': True, 'Integer': 0,
                    'Float': 1.25, 'Array': [1, False, 'value'],
                    'Nested': {'shortcuts': {'Test': '@$k'}, 'enabled': False},
                    'Literal': '-n $HOME `whoami` $(touch /tmp/nope) "quotes"',
                    'Path': '${HOME}/Pictures'}}]}
            source = root / 'snapshot.json'
            preferences.write_json(source, snapshot)
            with patch.object(Path, 'home', return_value=root), contextlib.redirect_stdout(io.StringIO()) as out:
                preferences.apply(source, dry_run=True)
                self.assertEqual(preferences.read_domain(domain), initial)
                self.assertFalse((root / '.dotfiles-backup').exists())
                preferences.apply(source)
                applied = preferences.read_domain(domain)
                self.assertEqual(applied['KeepUnrelated'], 'untouched')
                self.assertNotIn('ResetMe', applied)
                for key, value in snapshot['preferences'][0]['values'].items():
                    if value is not None:
                        self.assertEqual(applied[key], preferences.portable(value, restore=True))
                        self.assertIs(type(applied[key]), type(value))
                backups = list((root / '.dotfiles-backup').glob('*/preferences.json'))
                self.assertEqual(len(backups), 1)
                self.assertEqual(backups[0].stat().st_mode & 0o777, 0o600)
                preferences.apply(source)
                self.assertIn('already match', out.getvalue())
                self.assertEqual(len(list((root / '.dotfiles-backup').glob('*/preferences.json'))), 1)
                preferences.apply(backups[0])
                self.assertEqual(preferences.read_domain(domain), initial)


if __name__ == '__main__':
    unittest.main()
