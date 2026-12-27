# Keybindings

Every custom keybinding in these dotfiles, by tool. Back to the [README](../README.md).

## Tmux

| Action | Keys |
| --- | --- |
| Prefix | `Ctrl-b` |
| Secondary prefix | `Ctrl-s` |
| Split vertical | `|` |
| Split horizontal | `-` |
| Pane navigation | `h`, `j`, `k`, `l` |
| Window navigation | `Ctrl-h`, `Ctrl-l` |
| Resize pane | `H`, `J`, `K`, `L` |
| Sync panes | `a` |
| Enter copy mode | `/` |
| Break pane into new window | `b` |
| Reload config | `R` |

## Zsh

| Action | Keys |
| --- | --- |
| Complete in a fuzzy list (fzf-tab) | `Tab` |
| Switch completion group | `<`, `>` |
| Accept the grey history suggestion | `→` |
| Find a file and insert its path (fzf) | `Ctrl-T` |
| Search history (fzf) | `Ctrl-R` |
| Find a folder and cd into it (fzf) | `Alt-C` |

### Commands

| Command | Does |
| --- | --- |
| `z name` | Jump to the most used folder matching `name` (zoxide) |
| `ls`, `ll`, `la`, `lt` | List; long with git status; with hidden files; tree two levels deep (eza) |
| `bat file` | Read a file with syntax colour and line numbers |
| `t [name]` | Open or return to a tmux session for this folder (or `name`); inside tmux, switch to it |
| `r [query]` | Jump to a repository in `~/Repos`, picked with fzf; a single match jumps at once |
| `repos` | One line per repository: branch, `↑` commits to push, `↓` to pull, `●` changed files |
| `repos fetch` | Fetch every repository at once, then show the table |
| `repos clone` | Clone the projects tracked in the hub's `projects.json` that are missing |
| `g` | `git` |
| `reload` | Restart the shell after changing `.zshrc` |
| A folder name | `cd` into it |

### Prompt

```
~/Repos/ghadj/motley-chess  land ● +  3.1s
›
```

Folder, git branch, `●` unstaged and `+` staged changes, and how long the last command took when it took 2 s or more. The `›` turns red when the last command failed.

## Git

| Alias | Does |
| --- | --- |
| `git st` | Short status with branch |
| `git lg` | Last 20 commits as a graph |
| `git last` | Last commit with changed files |

Diffs open in delta, with line numbers; press `n` and `N` to move between files.

## Vim / Neovim

Leader key: `,`

### File, search, and buffer navigation

| Action | Keys |
| --- | --- |
| Save file | `,w` |
| Save as sudo | `w!!` |
| Open fuzzy file finder | `,f` (`:Files`) |
| Search with ripgrep | `,g` (`:Rg`) |
| List buffers | `,bb` (`:Buffers`) |
| History | `,h` (`:History`) |
| Close buffer | `,bc` |
| Close all buffers | `,ba` |
| Next buffer | `,bn` |
| Previous buffer | `,bp` |

### Search and editing

| Action | Keys |
| --- | --- |
| Start search | `space` |
| Reverse search | `Ctrl-space` |
| Clear search highlighting | `, <CR>` |
| Search selected text literally | `*` (visual mode) |
| Toggle fold | `+` |
| Create fold | `zf` (visual mode) |

### Tabs and window commands

| Action | Keys |
| --- | --- |
| New tab | `,tn` |
| Keep only current tab | `,to` |
| Close tab | `,tc` |
| Move tab | `,tm` |
| Toggle last tab | `,tl` |
| Open tab edit in current directory | `,te` |
| Change current file directory | `,cd` |
| Jump to first non-blank char | `0` |

### Insert-mode helpers

| Action | Keys |
| --- | --- |
| Parentheses pair | `(` → `()` |
| Brackets pair | `[` → `[]` |
| Braces pair | `{` → `{}` |
| Open block with newline | `{<CR>` |
| Create brace block with semicolon | `{;<CR>` |
| Move cursor in insert mode | `Ctrl-h`, `Ctrl-j`, `Ctrl-k`, `Ctrl-l` |
| Scroll the window one line down, up | `Ctrl-e`, `Ctrl-y` |

### EasyMotion mappings

| Action | Keys |
| --- | --- |
| Jump to any character globally | `,es` |
| Jump to any word globally | `,ew` |
| Jump to a line | `,ej` |
| Advanced 2-character search | `,e/` |

### Spell and editing helpers

| Action | Keys |
| --- | --- |
| Toggle spell checking | `,ss` |
| Next spelling error | `,sn` |
| Previous spelling error | `,sp` |
| Add word to spell file | `,sa` |
| Suggest correction | `,sr` |

### Miscellaneous

| Action | Keys |
| --- | --- |
| Run make and refresh quickfix | `,m` |
| Open `~/buffer` | `,q` |
| Open `~/buffer.md` | `,x` |
| Toggle paste mode | `,pp` |
