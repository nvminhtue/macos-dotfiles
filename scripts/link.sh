#!/usr/bin/env bash
# link.sh — symlink dotfiles into $HOME, backing up any existing files first.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP_DIR="$HOME/.dotfile-backup-$(date +%Y%m%d-%H%M%S)"

# Map of: source-relative-to-REPO  ->  target-in-HOME
declare -a LINKS=(
  "zsh/zshrc:.zshrc"
  "git/gitconfig:.gitconfig"
  "git/gitignore_global:.gitignore_global"
)

backup_if_exists() {
  local target="$1"
  if [[ -e "$target" && ! -L "$target" ]]; then
    mkdir -p "$BACKUP_DIR"
    echo "    backing up $target -> $BACKUP_DIR/"
    mv "$target" "$BACKUP_DIR/"
  elif [[ -L "$target" ]]; then
    rm "$target"
  fi
}

echo "==> Linking dotfiles into \$HOME"
for entry in "${LINKS[@]}"; do
  src="${REPO_DIR}/${entry%%:*}"
  dst="$HOME/${entry##*:}"
  if [[ ! -e "$src" ]]; then
    echo "    SKIP $dst (source missing: $src)"
    continue
  fi
  backup_if_exists "$dst"
  ln -s "$src" "$dst"
  echo "    $dst -> $src"
done

if [[ -d "$BACKUP_DIR" ]]; then
  echo "==> Backed up pre-existing files to: $BACKUP_DIR"
fi
