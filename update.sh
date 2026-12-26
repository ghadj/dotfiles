#!/usr/bin/env bash
# Update plugins (Git submodules) to their latest version and tools in the
# Brewfile. Nothing is committed: review, try it, then commit.
#   ./update.sh
set -euo pipefail

DOT="$(cd "$(dirname "$0")" && pwd)"

echo "Plugins"
git -C "$DOT" submodule update --init --remote --recursive
git -C "$DOT" submodule summary

echo "Tools"
brew update
brew bundle --file "$DOT/Brewfile"

echo "Done. Review with: git -C \"$DOT\" diff --submodule, then commit."
