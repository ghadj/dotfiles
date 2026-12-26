# Dotfiles

Personal configuration files for macOS development with Zsh, tmux and Vim/Neovim.

**Tool** · 2019–2026 · Shell · Vim script · MIT

## Overview

Shell, terminal multiplexer and editor configuration, kept in one place so a new machine can be set up in a few commands. Plugins are pinned as Git submodules, and every custom keybinding is listed in [docs/keybindings.md](docs/keybindings.md).

## Getting started

1. Clone this repository:

```bash
git clone https://github.com/ghadj/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

2. Initialize submodules:

```bash
git submodule update --init --recursive
```

3. Create symlinks for your home directory:

```bash
ln -sf ~/dotfiles/.zshrc ~/.zshrc
ln -sf ~/dotfiles/.tmux.conf ~/.tmux.conf
ln -sf ~/dotfiles/.vimrc ~/.vimrc
```

4. Install required tools if needed:

- `zsh`
- `fzf`
- `neovim` or `vim`
- `zoxide` (optional)
- `chruby` / Ruby (optional if you use Ruby switching)

5. Reload Zsh:

```bash
source ~/.zshrc
```

6. Open Neovim/Vim and make sure plugins are available. The plugin directories are managed as git submodules.

### Notes

- The Zsh config uses `~/.zsh` for plugin directories.
- The Vim config relies on runtime path packages under `.vim/pack/3rd-party/start`.
- `fzf` must be installed for shell and Vim fuzzy search integration.

## Git Submodule Plugins

### Zsh plugins

- `.zsh/zsh-autosuggestions` — https://github.com/zsh-users/zsh-autosuggestions
- `.zsh/zsh-syntax-highlighting` — https://github.com/zsh-users/zsh-syntax-highlighting
- `.zsh/zsh-autocomplete` — https://github.com/marlonrichert/zsh-autocomplete
- `.zsh/fast-syntax-highlighting` — https://github.com/zdharma-continuum/fast-syntax-highlighting
- `.zsh/zsh-completions` — https://github.com/zsh-users/zsh-completions
- `.zsh/fzf-tab` — https://github.com/Aloxaf/fzf-tab

### Vim/Neovim plugins

- `.vim/pack/3rd-party/start/vim-gitgutter` — https://github.com/airblade/vim-gitgutter
- `.vim/pack/3rd-party/start/vim-easymotion` — https://github.com/easymotion/vim-easymotion
- `.vim/pack/3rd-party/start/vim-fugitive` — https://github.com/tpope/vim-fugitive
- `.vim/pack/3rd-party/start/vim-surround` — https://github.com/tpope/vim-surround
- `.vim/pack/3rd-party/start/fzf.vim` — https://github.com/junegunn/fzf.vim
- `.vim/pack/3rd-party/start/copilot.vim` — https://github.com/github/copilot.vim

## Keybindings

All custom keybindings for tmux, Zsh and Vim/Neovim are listed in **[docs/keybindings.md](docs/keybindings.md)**.

## Repository structure

```
.zshrc        shell configuration and plugin loading
.tmux.conf    tmux navigation and pane management
.vimrc        Vim/Neovim keybindings, UI settings and plugin mappings
.config/nvim  link to .vim, so Neovim shares the Vim setup
.vim/         colour scheme, init.vim (link to .vimrc) and plugins (submodules)
.zsh/         Zsh plugins (submodules)
docs/keybindings.md   all custom keybindings
```

The `termux` branch keeps an older variant, set up with `setup.sh`, for Termux.

## Context

Developed in 2019 as a personal project and maintained since.

## License

[MIT](LICENSE) © 2019 Georgios Hadjiantonis
