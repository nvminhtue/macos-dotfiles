#!/usr/bin/env bash
# bootstrap.sh — Install Xcode Command Line Tools + Homebrew (Apple Silicon prefix).
set -euo pipefail

# Xcode Command Line Tools
if ! xcode-select -p >/dev/null 2>&1; then
  echo "==> Installing Xcode Command Line Tools (a GUI prompt will appear)"
  xcode-select --install || true
  echo "    Press Enter once the Command Line Tools installer has finished."
  read -r _
fi

# Homebrew at /opt/homebrew (Apple Silicon)
if [[ ! -x /opt/homebrew/bin/brew ]]; then
  echo "==> Installing Homebrew at /opt/homebrew"
  NONINTERACTIVE=1 /bin/bash -c \
    "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
else
  echo "==> Homebrew already installed at /opt/homebrew"
fi

# Make brew available in the current shell
eval "$(/opt/homebrew/bin/brew shellenv)"

# Sanity check: must be the ARM64 prefix
if [[ "$(brew --prefix)" != "/opt/homebrew" ]]; then
  echo "ERROR: brew prefix is $(brew --prefix), expected /opt/homebrew." >&2
  echo "       This dotfile only supports Apple Silicon Homebrew." >&2
  exit 1
fi

echo "==> brew --version: $(brew --version | head -n1)"
