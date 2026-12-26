#!/usr/bin/env bash
# macOS settings as on the owner's Mac, and the Terminal profile.
# Run once on a new Mac: ./macos.sh   (log out and in for every change to show)
set -euo pipefail

DOT="$(cd "$(dirname "$0")" && pwd)"
PROFILE="Homebrew (dotfiles)"

echo "Finder: every filename extension shown, list view"
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv

echo "Scrolling: natural scrolling off"
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool false

echo "Dock: on the left, small icons, no recent apps"
defaults write com.apple.dock orientation -string left
defaults write com.apple.dock tilesize -float 39
defaults write com.apple.dock show-recents -bool false

echo "Terminal: import the \"$PROFILE\" profile and make it the default"
open "$DOT/macos/$PROFILE.terminal"
defaults write com.apple.Terminal "Default Window Settings" -string "$PROFILE"
defaults write com.apple.Terminal "Startup Window Settings" -string "$PROFILE"

killall Finder Dock 2>/dev/null || true
echo "Done."
