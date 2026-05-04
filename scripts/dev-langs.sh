#!/usr/bin/env bash
# dev-langs.sh — install Node (via nvm) and Python (via pyenv) toolchains.
# Assumes brew has already installed nvm, pyenv, uv, pipx (see Brewfile).
set -euo pipefail

eval "$(/opt/homebrew/bin/brew shellenv)"

# ---- Node via nvm ---------------------------------------------------------
export NVM_DIR="$HOME/.nvm"
mkdir -p "$NVM_DIR"

if [[ -s /opt/homebrew/opt/nvm/nvm.sh ]]; then
  # shellcheck disable=SC1091
  source /opt/homebrew/opt/nvm/nvm.sh

  if ! nvm ls --no-colors 2>/dev/null | grep -q 'lts/'; then
    echo "==> Installing latest Node LTS via nvm"
    nvm install --lts
    nvm alias default 'lts/*'
  else
    echo "==> Node LTS already installed via nvm"
  fi

  if command -v npm >/dev/null 2>&1; then
    echo "==> Setting npm global prefix to ~/.npm-global"
    mkdir -p "$HOME/.npm-global"
    npm config set prefix "$HOME/.npm-global"
  fi
else
  echo "WARNING: nvm not found — skipping Node install. Add 'brew \"nvm\"' to Brewfile." >&2
fi

# ---- Python via pyenv -----------------------------------------------------
if command -v pyenv >/dev/null 2>&1; then
  export PYENV_ROOT="$HOME/.pyenv"
  eval "$(pyenv init -)"

  LATEST_PY="$(pyenv install --list | awk '{$1=$1};1' | grep -E '^3\.[0-9]+\.[0-9]+$' | tail -1)"
  if [[ -n "$LATEST_PY" ]] && ! pyenv versions --bare | grep -q "^${LATEST_PY}$"; then
    echo "==> Installing Python ${LATEST_PY} via pyenv"
    pyenv install "$LATEST_PY"
    pyenv global "$LATEST_PY"
  else
    echo "==> Python already managed by pyenv ($(pyenv version-name))"
  fi
else
  echo "WARNING: pyenv not found — skipping Python install. Add 'brew \"pyenv\"' to Brewfile." >&2
fi

# ---- pipx --------------------------------------------------------------
if command -v pipx >/dev/null 2>&1; then
  pipx ensurepath >/dev/null 2>&1 || true
fi

echo "==> dev-langs.sh complete"
