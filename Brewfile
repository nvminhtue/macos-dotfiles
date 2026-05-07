# Brewfile — curated for Tyson, Apple Silicon (arm64) only.
# Source: Brewfile.discovered (2026-05-01) + user selections.
#
# What was DROPPED from your discovered list and why:
#   docker, docker-desktop          — replaced by OrbStack (your choice)
#   python@3.9, python@3.10         — managed by pyenv now
#   virtualenv                      — replaced by uv / python -m venv
#   fish                            — you use zsh
#   spaceship                       — replaced by starship
#   erlang@24, guile, fop, docutils, openldap — old / rarely-needed deps
#   skitch, codexbar                — Skitch (creative — no pref); CodexBar (you dropped Codex)
#   Cursor, Codex, Kiro, Warp, Dia  — AI tools you didn't keep
#   Notion, Google Chrome           — you chose Arc + Obsidian
#   Proxyman, TablePlus             — you chose DBeaver + Postman
#   Keybase                         — you chose 1Password + Bitwarden + GPG
#   OpenKey, Cap                    — not selected
#   Adobe stack, WPS, CCleaner, Foxit, Garmin Express, Cloudflare WARP — no preference -> dropped
#   Karabiner-EventViewer           — bundled inside Karabiner-Elements
#   1Password for Safari, Grammarly for Safari — installed via the desktop apps automatically

# ---------- Taps ----------
tap "homebrew/bundle"
tap "atlassian/acli"
tap "heroku/brew"
tap "phrase/brewed"
tap "qmk/qmk"
tap "safedep/tap"
tap "universal-ctags/universal-ctags"

# ---------- CLI: shell + core ----------
brew "git"
brew "gh"
brew "git-lfs"
brew "mas"
brew "coreutils"
brew "curl"
brew "wget"
brew "unzip"
brew "telnet"
brew "tree"
brew "htop"
brew "jq"
brew "ripgrep"
brew "fd"
brew "fzf"
brew "groff"
brew "libxslt"
brew "zlib"
brew "zsh"

# ---------- CLI: prompt + zsh plugins (sourced from zsh/zshrc) ----------
# brew "starship"
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"

# ---------- CLI: dev language managers ----------
brew "nvm"          # Node
brew "pyenv"        # Python
brew "uv"           # Fast Python pkg/venv tool
brew "pipx"         # isolated Python CLI installs
brew "asdf"         # multi-runtime version manager (you had it)
brew "go"

# ---------- CLI: web/JS package managers ----------
brew "yarn"
brew "pnpm"

# ---------- CLI: dev / DevOps ----------
brew "act"                          # run GitHub Actions locally
brew "pre-commit"
brew "mkcert"                       # local HTTPS certs
brew "gnupg"
brew "awscli"
brew "heroku/brew/heroku"
brew "atlassian/acli/acli"          # Atlassian CLI
brew "phrase-cli"                   # i18n / Phrase
brew "universal-ctags"

# ---------- CLI: security / scanning (kept; remove if unused) ----------
brew "checkov"
brew "tfsec"
brew "trivy"
brew "safedep/tap/pmg"

# ---------- CLI: load / perf testing (kept; remove if unused) ----------
# brew "jmeter"
brew "k6"

# ---------- CLI: networking / tunnels ----------
brew "bore-cli"

# ---------- CLI: database ----------
brew "postgresql@14"

# ---------- CLI: other ----------
brew "imagemagick"
brew "qmk/qmk/qmk"                  # QMK keyboard firmware
brew "rtk"
brew "gsl"

# ============================================================================
# GUI apps — all resolve to Apple Silicon ARM64 builds via brew bundle
# ============================================================================

# ---------- Browsers / notes ----------
cask "arc"
cask "obsidian"

# ---------- Editors / IDEs / terminals ----------
# cask "visual-studio-code"
cask "iterm2"
cask "sublime-text"
# cask "jetbrains-toolbox"

# ---------- AI tools ----------
cask "claude"
cask "ollama"
# Antigravity — Google's AI IDE has no Homebrew cask yet.
# Install manually: https://antigravity.google

# ---------- Communication ----------
cask "slack"
cask "telegram"
cask "spark"
# cask "zalo"
# If `cask "zalo"` errors out (cask was renamed/removed), install from https://zalo.me

# ---------- Password managers / security ----------
cask "1password"
cask "1password-cli"
cask "bitwarden"
cask "gpg-suite"            # provides GPG Keychain.app

# ---------- Dev: DB / API / containers ----------
cask "dbeaver-community"
cask "postman"
cask "github"               # GitHub Desktop
cask "orbstack"             # replaces Docker Desktop on Apple Silicon
cask "ngrok"
cask "localxpose"
cask "chromedriver"

# ---------- System utilities ----------
cask "raycast"
cask "karabiner-elements"
cask "stats"
# cask "stretchly"
cask "hidden-bar"
cask "shottr"

# ---------- Input / peripherals ----------
cask "via"                  # custom keyboard firmware GUI
cask "mos"                  # smooth scrolling for non-Apple mice
cask "logi-options-plus"
cask "logitech-g-hub"       # was "lghub" in /Applications

# ---------- Productivity ----------
cask "grammarly-desktop"

# ---------- Mac App Store ----------
# `mas list` returned no results on the source machine; add anything you want here, e.g.:
# mas "Xcode", id: 497799835
