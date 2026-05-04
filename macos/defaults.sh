#!/usr/bin/env bash
# defaults.sh — opinionated macOS system tweaks. Re-runnable.
# Only run after you've signed into iCloud / completed first-boot setup.
set -euo pipefail

echo "==> Applying macOS defaults (some settings need a logout to fully apply)"

# ---- Finder ---------------------------------------------------------------
defaults write com.apple.finder AppleShowAllFiles -bool true            # show hidden files
defaults write NSGlobalDomain AppleShowAllExtensions -bool true         # show all file extensions
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder FXPreferredViewStyle -string "clmv"     # column view
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true
defaults write com.apple.finder FXDefaultSearchScope -string "SCcf"     # search current folder by default
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# ---- Dock -----------------------------------------------------------------
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.2
defaults write com.apple.dock tilesize -int 48
defaults write com.apple.dock minimize-to-application -bool true
defaults write com.apple.dock show-recents -bool false
defaults write com.apple.dock mru-spaces -bool false                    # don't auto-rearrange spaces

# ---- Keyboard -------------------------------------------------------------
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false      # enable key repeat
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15

# ---- Trackpad -------------------------------------------------------------
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true
defaults write -g com.apple.mouse.tapBehavior -int 1
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true

# ---- Screenshots ----------------------------------------------------------
mkdir -p "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture location -string "$HOME/Pictures/Screenshots"
defaults write com.apple.screencapture type -string "png"
defaults write com.apple.screencapture disable-shadow -bool true

# ---- Misc -----------------------------------------------------------------
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled -bool false

# Restart affected apps
for app in Finder Dock SystemUIServer; do
  killall "$app" >/dev/null 2>&1 || true
done

echo "==> macOS defaults applied. Some changes require a logout/restart."
