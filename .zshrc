# Environment {{{
export EDITOR=nvim
export VISUAL=nvim
export SSL_CERT_FILE="/opt/homebrew/etc/ca-certificates/cert.pem"

# fzf: plain colours; fd lists files so .gitignore is respected (also used by :Files in Vim)
export FZF_DEFAULT_OPTS='--no-color'
if command -v fd &>/dev/null; then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
fi

# bat and delta use the terminal's own 16 colours
export BAT_THEME=ansi
# }}}

# History and options {{{
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt extended_history       # save time and duration of each command
setopt share_history          # every open shell sees the same history
setopt hist_ignore_all_dups   # keep only the latest copy of a command
setopt hist_ignore_space      # a command starting with a space is not saved
setopt hist_reduce_blanks

setopt auto_cd                # type a folder name to cd into it
setopt interactive_comments   # allow # comments at the prompt
setopt no_beep
# }}}

# Completion {{{
# Extra definitions must be on fpath before compinit
[[ -d ~/.zsh/zsh-completions/src ]] && fpath=(~/.zsh/zsh-completions/src $fpath)
[[ -d ~/.docker/completions ]] && fpath=(~/.docker/completions $fpath)

autoload -Uz compinit
compinit

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'   # case-insensitive
zstyle ':completion:*:descriptions' format '[%d]'            # group names in fzf-tab
zstyle ':completion:*:git-checkout:*' sort false
zstyle ':completion:*' menu no                               # fzf-tab draws the menu
zstyle ':fzf-tab:*' switch-group '<' '>'                     # instead of F1/F2
# Same plain look as Ctrl-R, Ctrl-T and :Files: use FZF_DEFAULT_OPTS (--no-color)
# instead of fzf's own colours, and no colour per completion group
zstyle ':fzf-tab:*' use-fzf-default-opts yes
zstyle ':fzf-tab:*' group-colors $'\e[0m'
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza -1 --group-directories-first $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'eza -1 --group-directories-first $realpath'
# }}}

# Prompt {{{
# Folder, git branch (● unstaged, + staged), time of slow commands;
# then › on its own line, red when the last command failed.
# A blank line separates each command from the one before.
autoload -Uz vcs_info add-zsh-hook
zmodload zsh/datetime
setopt prompt_subst

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' unstagedstr ' %F{yellow}●%f'
zstyle ':vcs_info:git:*' stagedstr ' %F{green}+%f'
zstyle ':vcs_info:git:*' formats '  %F{8}%b%f%u%c'
zstyle ':vcs_info:git:*' actionformats '  %F{8}%b · %a%f%u%c'

_prompt_preexec() { _prompt_start=$EPOCHREALTIME }
_prompt_precmd() {
    vcs_info
    _prompt_took=''
    if [[ -n $_prompt_start ]]; then
        local secs=$(( EPOCHREALTIME - _prompt_start ))
        (( secs >= 2 )) && _prompt_took="  %F{8}$(printf '%.1fs' $secs)%f"
        unset _prompt_start
    fi
    [[ -n $_prompt_ready ]] && print   # no blank line above the first prompt
    _prompt_ready=1
}
add-zsh-hook preexec _prompt_preexec
add-zsh-hook precmd _prompt_precmd

PROMPT='%B%~%b${vcs_info_msg_0_}${_prompt_took}
%(?..%F{red})›%f '
# }}}

# Aliases {{{
if command -v eza &>/dev/null; then
    alias ls='eza --group-directories-first'
    alias ll='eza -l --git --group-directories-first'
    alias la='eza -la --git --group-directories-first'
    alias lt='eza --tree --level=2 --git-ignore'
fi

alias g='git'
alias reload='exec zsh'

# t [name]: open or return to a tmux session for this project, named after
# the folder (. and : become -, as tmux reads them as window and pane)
t() {
    local name=${1:-${PWD:t}}
    name=${name//[.:]/-}
    if [[ -n $TMUX ]]; then
        tmux has-session -t "=$name" 2>/dev/null || tmux new-session -d -s "$name" -c "$PWD"
        tmux switch-client -t "=$name"
    else
        tmux new-session -A -s "$name" -c "$PWD"
    fi
}
# }}}

# Repositories {{{
# Every checkout is ~/Repos/<owner>/<repo>, named as on GitHub; never in
# Desktop or Documents, which sync to iCloud (the hub's docs/machine.md)
REPOS=~/Repos

# r [query]: jump to a repository, picked with fzf (a single match jumps at once)
r() {
    local d
    d=$(cd $REPOS && print -l */*(/N) | fzf --query="$*" --select-1 --exit-0) && cd "$REPOS/$d"
}

# repos        one line per checkout: branch, ↑ ahead, ↓ behind, ● changed files
# repos fetch  fetch every checkout at once, then show the table
# repos clone  clone the hub's tracked projects that are missing (blobless)
repos() {
    local d line n repo dir hub=$REPOS/ghadj/github-private
    local -a ab
    case ${1:-status} in
    status)
        local -a names branches marks
        local i w1=0 w2=0
        for d in $REPOS/*/*(/N); do
            [[ -e $d/.git ]] || continue
            names+=(${d#$REPOS/})
            branches+=(${$(git -C $d branch --show-current):-(detached)})
            ab=($(git -C $d rev-list --left-right --count HEAD...@{u} 2>/dev/null))
            line=
            if (( $#ab )); then
                (( ab[1] )) && line+=" ↑$ab[1]"
                (( ab[2] )) && line+=" ↓$ab[2]"
            else
                line+=" %F{8}no upstream%f"
            fi
            n=$(git -C $d status --porcelain | wc -l)
            (( n )) && line+=" %F{yellow}●${n// /}%f"
            marks+=("$line")
            (( $#names[-1] > w1 )) && w1=$#names[-1]
            (( $#branches[-1] > w2 )) && w2=$#branches[-1]
        done
        for (( i = 1; i <= $#names; i++ )); do
            print -P -- "${(r:w1+2:)names[i]}%F{8}${(r:w2:)branches[i]}%f$marks[i]"
        done ;;
    fetch)
        ( for d in $REPOS/*/*(/N); do
            [[ -e $d/.git ]] || continue
            { git -C $d fetch --quiet --prune 2>/dev/null || print -u2 "repos: could not fetch ${d#$REPOS/}" } &
          done; wait )
        repos status ;;
    clone)
        [[ -f $hub/projects.json ]] || {
            print -u2 "repos: clone the hub first: git clone git@github.com:ghadj/.github-private.git $hub"
            return 1
        }
        jq -r '.projects[] | select(.checkout) | "\(.repo) \(.checkout)"' $hub/projects.json |
        while read -r repo dir; do
            dir=${dir/#\~/$HOME}
            [[ -e $dir ]] || git clone --filter=blob:none git@github.com:ghadj/$repo.git $dir </dev/null
        done ;;
    *)
        print -u2 "usage: repos [status|fetch|clone]"
        return 2 ;;
    esac
}
compdef "_arguments '1:command:(status fetch clone)'" repos
# }}}

# Ruby {{{
if [[ -f /opt/homebrew/opt/chruby/share/chruby/chruby.sh ]]; then
    source /opt/homebrew/opt/chruby/share/chruby/chruby.sh
    source /opt/homebrew/opt/chruby/share/chruby/auto.sh
    # Use the newest Ruby in ~/.rubies; a project's .ruby-version still wins (auto.sh)
    (( ${#RUBIES} )) && chruby "${RUBIES[-1]:t}"
fi
# }}}

# Plugins (order matters) {{{
# 1. fzf key bindings: Ctrl-T files, Ctrl-R history, Alt-C folders
command -v fzf &>/dev/null && source <(fzf --zsh)

# 2. fzf-tab: after compinit and fzf, so it is the last to bind Tab
[[ -f ~/.zsh/fzf-tab/fzf-tab.plugin.zsh ]] && source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh

# 3. History suggestions while typing (→ accepts)
[[ -f ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# zsh-autocomplete is kept as a submodule but not loaded: it takes over Tab
# and needs compinit removed, which clashes with fzf-tab.

# Syntax highlighting is kept as submodules but not loaded, so typed
# commands stay in the terminal's plain text colour. To turn it back on,
# source ~/.zsh/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh
# here, after the plugins above and before zoxide.

# 4. zoxide last, as it asks: `z name` jumps to a folder you use often
command -v zoxide &>/dev/null && eval "$(zoxide init zsh)"
# }}}

# Machine-only settings, not in the repo
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# vim:foldmethod=marker:foldlevel=0
