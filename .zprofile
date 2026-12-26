# Login shell: PATH only. Interactive settings live in .zshrc.

# Homebrew first, so its tools win over the system ones
eval "$(/opt/homebrew/bin/brew shellenv)"

# Docker Desktop and pipx
[[ -d ~/.docker/bin ]] && export PATH="$PATH:$HOME/.docker/bin"
export PATH="$PATH:$HOME/.local/bin"
