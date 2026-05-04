#!/usr/bin/env bash
# discover.sh — Run on your OLD Mac to capture currently installed apps + CLI tools.
# Output: Brewfile.discovered (review this, comment out anything you don't want, then commit).

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUT="${REPO_DIR}/Brewfile.discovered"
ARCH="$(uname -m)"

echo "==> Scanning current Mac"
echo "    Architecture: ${ARCH}"
echo "    Output: ${OUT}"
echo

if ! command -v brew >/dev/null 2>&1; then
  echo "ERROR: Homebrew is not installed on this machine." >&2
  echo "       Install it first (https://brew.sh) so we can list your formulas/casks." >&2
  exit 1
fi

BREW_PREFIX="$(brew --prefix)"
echo "==> Homebrew prefix: ${BREW_PREFIX}"
if [[ "${ARCH}" == "arm64" && "${BREW_PREFIX}" != "/opt/homebrew" ]]; then
  echo "WARNING: You're on Apple Silicon but Homebrew isn't at /opt/homebrew." >&2
  echo "         The Brewfile will still work, but consider migrating to native ARM brew." >&2
fi

# Header
{
  echo "# Brewfile.discovered — auto-generated $(date '+%Y-%m-%d %H:%M:%S')"
  echo "# Source machine: $(scutil --get ComputerName 2>/dev/null || hostname) (${ARCH})"
  echo "# Review this file, comment out (#) anything you don't want migrated,"
  echo "# then move the kept entries into Brewfile."
  echo
  echo "# ---------- Taps ----------"
} > "${OUT}"

brew tap | sed 's/^/tap "/' | sed 's/$/"/' >> "${OUT}"

{
  echo
  echo "# ---------- CLI formulas ----------"
} >> "${OUT}"
brew leaves --installed-on-request | sed 's/^/brew "/' | sed 's/$/"/' >> "${OUT}"

{
  echo
  echo "# ---------- GUI apps (casks) ----------"
} >> "${OUT}"
brew list --cask 2>/dev/null | sed 's/^/cask "/' | sed 's/$/"/' >> "${OUT}"

{
  echo
  echo "# ---------- Mac App Store apps (mas) ----------"
} >> "${OUT}"
if command -v mas >/dev/null 2>&1; then
  mas list | awk '{
    id=$1
    $1=""
    sub(/  *\([0-9.]+\) *$/, "")
    sub(/^ +/, "")
    printf "mas \"%s\", id: %s\n", $0, id
  }' >> "${OUT}"
else
  echo "# mas not installed — skipping Mac App Store apps. Install with: brew install mas" >> "${OUT}"
fi

# Detect /Applications entries that aren't covered by brew/mas — useful as a hint list
{
  echo
  echo "# ---------- /Applications entries NOT installed via brew (manual installs) ----------"
  echo "# These are listed for your reference. Find the equivalent cask name at"
  echo "# https://formulae.brew.sh/cask/ and add it as: cask \"name\""
} >> "${OUT}"

BREW_CASKS_TMP="$(mktemp)"
brew list --cask 2>/dev/null > "${BREW_CASKS_TMP}" || true

ls /Applications 2>/dev/null | while read -r app; do
  [[ "${app}" == ".DS_Store" ]] && continue
  base="${app%.app}"
  # Try a loose match against installed casks
  slug="$(echo "${base}" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')"
  if ! grep -Fxq "${slug}" "${BREW_CASKS_TMP}"; then
    echo "# - ${base}" >> "${OUT}"
  fi
done
rm -f "${BREW_CASKS_TMP}"

echo
echo "==> Wrote ${OUT}"
echo "    Review it, then copy the entries you want to keep into ./Brewfile"
echo "    (Anything left only in Brewfile.discovered will NOT be installed on the new Mac.)"
