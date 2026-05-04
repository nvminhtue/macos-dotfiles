# tyson-dotfile

Apple Silicon-only macOS migration dotfile for Tyson.

Workflow: run `discover.sh` on your **old** Mac to capture your apps and CLI tools into a `Brewfile`, then run `install.sh` on your **new** Mac to set everything up.

## Quick start

### On your OLD Mac
```bash
cd ~/Project/Personal/dotfile/tyson-dotfile
./discover.sh
```
This generates `Brewfile.discovered` with everything currently installed. Open it, comment out anything you don't want to migrate, then commit/push the repo.

### On your NEW Mac
```bash
# Clone the repo (after installing git via Xcode CLI tools)
git clone <your-repo-url> ~/dotfile
cd ~/dotfile
./install.sh
```

The installer will:
1. Verify the machine is Apple Silicon (refuses to run on Intel).
2. Install Xcode Command Line Tools.
3. Install Homebrew at `/opt/homebrew` (the ARM64 location).
4. Run `brew bundle` against your `Brewfile` to install all apps and CLI tools.
5. Symlink dotfiles (`.zshrc`, `.gitconfig`, etc.) into `$HOME`.
6. Apply macOS system defaults from `macos/defaults.sh`.

## Layout

```
tyson-dotfile/
├── README.md
├── discover.sh           # Run on OLD Mac — generates Brewfile.discovered
├── install.sh            # Run on NEW Mac — full setup
├── Brewfile              # Curated formulas/casks (edit this)
├── zsh/
│   ├── zshrc             # Main shell config
│   ├── aliases.zsh
│   └── exports.zsh
├── git/
│   └── gitconfig
├── macos/
│   └── defaults.sh       # Dock/Finder/keyboard tweaks
└── scripts/
    ├── bootstrap.sh      # Xcode CLI + Homebrew
    ├── link.sh           # Symlink dotfiles into $HOME
    └── dev-langs.sh      # Node (via nvm) + Python (via pyenv/uv)
```

## Apple Silicon enforcement

- `install.sh` exits early if `uname -m` isn't `arm64`.
- Homebrew is installed at `/opt/homebrew` (Apple Silicon path). The `/usr/local` Intel prefix is never used.
- The shell config prepends `/opt/homebrew/bin` to `PATH`.
- All casks in the `Brewfile` resolve to ARM64 builds — Homebrew picks the native artifact automatically when one exists.

## What gets installed

Edit `Brewfile` to control this. The committed default is a small sensible base; `discover.sh` produces `Brewfile.discovered` for you to merge in.
