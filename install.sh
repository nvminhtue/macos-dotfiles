#!/usr/bin/env bash
# install.sh — Run on your NEW Mac. Idempotent; safe to re-run.

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${REPO_DIR}"

# ---- 1. Apple Silicon guard --------------------------------------------------
ARCH="$(uname -m)"
if [[ "${ARCH}" != "arm64" ]]; then
  echo "ERROR: This dotfile is Apple Silicon-only (got ${ARCH})." >&2
  echo "       Refusing to run on Intel hardware." >&2
  exit 1
fi
echo "==> Apple Silicon detected (${ARCH})"

# ---- 2. Bootstrap (Xcode CLI + Homebrew) ------------------------------------
bash "${REPO_DIR}/scripts/bootstrap.sh"

# Ensure brew is on PATH for the rest of this script
eval "$(/opt/homebrew/bin/brew shellenv)"

# ---- 3. brew bundle ---------------------------------------------------------
if [[ -f "${REPO_DIR}/Brewfile" ]]; then
  echo "==> Installing from Brewfile (Apple Silicon ARM64 builds)"
  arch -arm64 brew bundle --file="${REPO_DIR}/Brewfile"
else
  echo "WARNING: No Brewfile found — skipping brew bundle." >&2
fi

# ---- 4. Symlink dotfiles ----------------------------------------------------
bash "${REPO_DIR}/scripts/link.sh"

# ---- 5. Dev languages (Node + Python) ---------------------------------------
bash "${REPO_DIR}/scripts/dev-langs.sh"

# ---- 6. macOS defaults ------------------------------------------------------
# if [[ -f "${REPO_DIR}/macos/defaults.sh" ]]; then
#   read -r -p "Apply macOS system defaults (Dock, Finder, keyboard)? [y/N] " yn
#   if [[ "${yn}" =~ ^[Yy]$ ]]; then
#     bash "${REPO_DIR}/macos/defaults.sh"
#   fi
# fi

echo
echo "==> Done. Open a new terminal so the zsh config loads."
echo "    If a shell-restart-required tool was installed, run: exec zsh"
