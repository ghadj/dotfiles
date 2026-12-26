#!/usr/bin/env bash
# Link these dotfiles into $HOME. Safe to run again.
# A real file already in the way is moved aside to <name>.backup, never deleted.
#   ./install.sh          link files and fetch plugins
#   ./install.sh --brew   also install the tools in Brewfile
set -euo pipefail

DOT="$(cd "$(dirname "$0")" && pwd)"

LINKS=(
    .zshrc
    .zprofile
    .tmux.conf
    .vimrc
    .vim
    .zsh
    .gitconfig
    .config/nvim
    .config/git/ignore
    .config/gh/config.yml
    .ssh/config
)

link() {
    local src="$DOT/$1" dst="$HOME/$1"
    mkdir -p "$(dirname "$dst")"
    if [[ -L "$dst" ]]; then
        if [[ "$(readlink "$dst")" == "$src" ]]; then
            echo "  ok      ~/$1"
            return
        fi
        rm "$dst"
    elif [[ -e "$dst" ]]; then
        mv "$dst" "$dst.backup"
        echo "  backup  ~/$1 → ~/$1.backup"
    fi
    ln -s "$src" "$dst"
    echo "  linked  ~/$1"
}

echo "Plugins"
git -C "$DOT" submodule update --init --recursive

echo "Links"
for f in "${LINKS[@]}"; do link "$f"; done

if [[ "${1:-}" == "--brew" ]]; then
    echo "Tools"
    brew bundle --file "$DOT/Brewfile"
fi

echo "Done. Open a new terminal tab, or run: exec zsh"
