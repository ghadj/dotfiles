#!/usr/bin/env bash
# Update plugins (Git submodules) to their latest version, away from the live
# checkout. ~/.zsh and ~/.vim link into this repository, so new plugin code
# checked out here would run in the next shell before anyone read it.
# Instead the update goes to a separate worktree on its own branch; nothing
# changes here until that branch is reviewed, merged and pulled.
#   ./update.sh          update plugins in a new worktree
#   ./update.sh --brew   also upgrade the tools in the Brewfile (live at once)
set -euo pipefail

DOT="$(cd "$(dirname "$0")" && pwd)"
STAMP="$(date +%Y-%m-%d-%H%M)"
BRANCH="build/update-plugins-$STAMP"
WT="${TMPDIR:-/tmp}/dotfiles-update-$STAMP"
BASE="$(git -C "$DOT" symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null || echo origin/master)"

echo "Plugins, in $WT"
git -C "$DOT" fetch -q origin
git -C "$DOT" worktree add -q -b "$BRANCH" "$WT" "$BASE"
git -C "$WT" submodule update -q --init --remote --recursive

if git -C "$WT" diff --quiet; then
    echo "  every plugin is already up to date"
    git -C "$DOT" worktree remove --force "$WT"
    git -C "$DOT" branch -q -D "$BRANCH"
else
    git -C "$WT" submodule summary
    cat <<EOF

Nothing has changed in $DOT. Next:
  1. Read the new plugin code:  git -C "$WT" diff --submodule=diff
  2. Commit, push and open a pull request from $WT
  3. After merging:  git -C "$DOT" pull && git -C "$DOT" submodule update --init --recursive
  4. Clean up:  git -C "$DOT" worktree remove --force "$WT"
EOF
fi

if [[ "${1:-}" == "--brew" ]]; then
    echo "Tools (upgraded in place)"
    brew update
    brew bundle --file "$DOT/Brewfile"
fi
