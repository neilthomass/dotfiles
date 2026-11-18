# dotfiles

My macOS coding setup.

```bash
git clone https://github.com/neilthomass/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh
```

## Rex

Install [Rex](https://www.superlogical.com/rex) separately. Setup links the current
tmux-style bindings in `config/rex/init.lua` and restores the saved appearance:
Gruvbox Dark (`#282828`), Berkeley Mono, compact panes, and a themed interface.
The preference snapshot was captured from Rex Beta 0.1.0 (1996).

Quit Rex before running setup so it can restore preferences. If Rex is open,
the installer defers this step. Apply it later from this repo with:

```bash
python3 scripts/setup-rex.py --dry-run
python3 scripts/setup-rex.py
```

The script backs up preferences under `~/.dotfiles-backup`, preserves other
custom themes and unrelated preferences, and does not enable Remote Control.
Rerunning it does not duplicate the saved theme. Session state and device IDs
are not included in the repo.

Berkeley Mono font binaries stay in the private licensed backup. Setup uses an
existing installation or installs `~/berkeley-mono/fonts/BerkeleyMono-Regular.otf`.
To supply a different local copy:

```bash
BERKELEY_MONO_FONT="/path/to/BerkeleyMono-Regular.otf" python3 scripts/setup-rex.py
```

If the font is unavailable, setup reports it; install your licensed copy and
rerun the command. Rex uses a fallback until the font is installed.

## Tools

- [Starship](https://starship.rs) — prompt
- [zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions) — history suggestions
- [zsh-syntax-highlighting](https://github.com/zsh-users/zsh-syntax-highlighting) — command coloring
- [thefuck](https://github.com/nvbn/thefuck) — command correction
- [Ghostty](https://ghostty.org) — terminal
- [Rex](https://www.superlogical.com/rex) — terminal multiplexer
- [tmux](https://github.com/tmux/tmux) — multiplexer
- [Zed](https://zed.dev) — primary editor
- [VS Code](https://code.visualstudio.com) — secondary editor
- [Neovim](https://neovim.io) — in-terminal editing
- [git](https://git-scm.com) — version control
- [gh](https://cli.github.com) — GitHub CLI
- [lazygit](https://github.com/jesseduffield/lazygit) — git TUI
- [git-lfs](https://git-lfs.com/) — large file storage
- [gitleaks](https://github.com/gitleaks/gitleaks) — secret scanning
- [mise](https://mise.jdx.dev) — version manager
- [node](https://nodejs.org) + [pnpm](https://pnpm.io) — JS runtime
- [go](https://go.dev) — Go toolchain
- [rustup](https://rustup.rs) — Rust toolchain
- [python@3.11](https://www.python.org) — Python runtime
- [cmake](https://cmake.org) — C/C++ build system
- [ccache](https://ccache.dev) — compile cache
- [protobuf](https://protobuf.dev) — protoc
- [AeroSpace](https://github.com/nikitabobko/AeroSpace) — tiling WM
- [Karabiner-Elements](https://karabiner-elements.pqrs.org) — key remapping
- [Stats](https://github.com/exelban/stats) — menu-bar monitor
