# Dotfiles

Personal configuration files for macOS development with Zsh, tmux and Vim/Neovim.

**Tool** · 2019–2026 · Shell · Vim script · MIT

## Overview

Shell, terminal multiplexer and editor configuration, kept in one place so a new machine can be set up in a few commands. Plugins are pinned as Git submodules, and every custom keybinding is listed in [docs/keybindings.md](docs/keybindings.md).

## Getting started

```bash
git clone https://github.com/ghadj/dotfiles.git ~/Repos/ghadj/dotfiles
cd ~/Repos/ghadj/dotfiles
./install.sh --brew
```

`install.sh` fetches the plugins (Git submodules) and links each file into your home folder. A real file already in the way is moved to `<name>.backup`, never deleted, and the script is safe to run again. `--brew` also installs the tools in the [Brewfile](Brewfile); leave it out to link files only.

Open a new terminal tab to start using the setup. On a new Mac, `./macos.sh` also applies the system settings (Finder, scrolling, Dock) and imports the Terminal profile "Homebrew (dotfiles)" as the default. Add your GitHub SSH key to the agent once, with its passphrase saved in the keychain: `ssh-add --apple-use-keychain ~/.ssh/id_rsa_github`. Repositories live in `~/Repos/<owner>/<repo>`, outside the iCloud-synced Desktop and Documents; `repos` and `r` work across them. Settings for one machine only go in `~/.zshrc.local` and `~/.gitconfig.local`, which are read if present and never committed.

### Keeping up to date

`./update.sh` moves every plugin to its latest version in a separate worktree, on a new `build/update-plugins-…` branch. Plugins run straight from this folder (`~/.zsh` and `~/.vim` link here), so the live checkout only changes once that branch is reviewed with `git diff --submodule=diff`, merged and pulled; the script prints each step. `./update.sh --brew` also upgrades the tools in the Brewfile, which take effect at once. Every push and pull request is checked on GitHub: the Zsh files must parse, the shell scripts must pass [ShellCheck](https://www.shellcheck.net), and [Betterleaks](https://github.com/betterleaks/betterleaks) must find no secret anywhere in the history.

### Tools

| Tool | Used for |
| --- | --- |
| [tmux](https://github.com/tmux/tmux), [Neovim](https://neovim.io) | Terminal panes and windows; editor |
| [fzf](https://github.com/junegunn/fzf) | Fuzzy finding in the shell (`Ctrl-T`, `Ctrl-R`, `Alt-C`, `Tab`) and in Vim |
| [fd](https://github.com/sharkdp/fd), [ripgrep](https://github.com/BurntSushi/ripgrep) | File and text search for fzf and Vim, respecting `.gitignore` |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | `z name` jumps to folders you use often |
| [eza](https://github.com/eza-community/eza), [bat](https://github.com/sharkdp/bat) | `ls` with git status; `bat file` to read a file with syntax colour |
| [delta](https://github.com/dandavison/delta) | Git diffs with line numbers |
| [Betterleaks](https://github.com/betterleaks/betterleaks) | Stops a commit whose staged changes hold a secret (a shared pre-commit hook) |
| [chruby](https://github.com/postmodern/chruby) | Ruby versions; the newest in `~/.rubies` unless a project sets `.ruby-version` |

Everything uses the terminal's own 16 colours, so the terminal profile alone sets the look.

## Git Submodule Plugins

### Zsh plugins

- `.zsh/zsh-autosuggestions` — https://github.com/zsh-users/zsh-autosuggestions
- `.zsh/zsh-syntax-highlighting` — https://github.com/zsh-users/zsh-syntax-highlighting (kept, not loaded: typed commands stay plain)
- `.zsh/zsh-autocomplete` — https://github.com/marlonrichert/zsh-autocomplete (kept, not loaded: it clashes with `fzf-tab` over `Tab`)
- `.zsh/fast-syntax-highlighting` — https://github.com/zdharma-continuum/fast-syntax-highlighting (kept, not loaded: typed commands stay plain)
- `.zsh/zsh-completions` — https://github.com/zsh-users/zsh-completions
- `.zsh/fzf-tab` — https://github.com/Aloxaf/fzf-tab

### Vim/Neovim plugins

- `.vim/pack/3rd-party/start/vim-gitgutter` — https://github.com/airblade/vim-gitgutter
- `.vim/pack/3rd-party/start/vim-easymotion` — https://github.com/easymotion/vim-easymotion
- `.vim/pack/3rd-party/start/vim-fugitive` — https://github.com/tpope/vim-fugitive
- `.vim/pack/3rd-party/start/vim-surround` — https://github.com/tpope/vim-surround
- `.vim/pack/3rd-party/start/fzf.vim` — https://github.com/junegunn/fzf.vim

## Keybindings

All custom keybindings, shell commands and Git aliases are listed in **[docs/keybindings.md](docs/keybindings.md)**.

## Repository structure

```
install.sh          links everything into ~ and fetches plugins
update.sh           updates plugins in a separate worktree for review
macos.sh            macOS settings and the Terminal profile, for a new Mac
macos/              the Terminal profile, exported as it is on this Mac
.github/workflows   checks on every push and pull request
Brewfile            tools the setup uses
.zprofile           PATH for login shells (Homebrew, Docker, pipx)
.zshrc              history, completion, prompt, aliases and plugin loading
.tmux.conf          tmux navigation and pane management
.vimrc              Vim/Neovim keybindings, UI settings and plugin mappings
.gitconfig          identity, delta, aliases and defaults
.config/git/ignore  files Git ignores in every repository
.config/gh          GitHub CLI settings (SSH, aliases); never the login token
.ssh/config         SSH client settings: keychain, GitHub key; never the keys
.config/nvim        link to .vim, so Neovim shares the Vim setup
.vim/               colour scheme, init.vim (link to .vimrc) and plugins (submodules)
.zsh/               Zsh plugins (submodules)
docs/keybindings.md all custom keybindings and commands
```

The `termux` branch keeps an older variant, set up with `setup.sh`, for Termux.

## Context

Developed in 2019 as a personal project and maintained since.

## License

[MIT](LICENSE) © 2019 Georgios Hadjiantonis
