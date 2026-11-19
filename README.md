# dotfiles

My macOS coding setup.

```bash
git clone https://github.com/neilthomass/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh
```

Installs the [Brewfile](Brewfile), links configs, sets Zed as the default editor,
and restores saved macOS preferences. Restart your shell and log out/in afterward.

- macOS settings: `macos/preferences.json`
- Vorssaint settings: `config/vorssaint/settings.plist` (loaded on each app launch)
- Backups: `~/.dotfiles-backup/`

To preview or reapply macOS settings:

```bash
bash macos/apply.sh --dry-run
bash macos/apply.sh
```

Rex is installed separately. Quit it before setup; appearance can also be restored
with `python3 scripts/setup-rex.py`. Berkeley Mono requires your licensed font copy.
