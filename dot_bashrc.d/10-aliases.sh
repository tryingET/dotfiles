if [[ -z ${TERMUX_VERSION-} && ${PREFIX-} != */com.termux/* ]]; then return 0; fi
# Availability checks are shell builtins, including during noninteractive load.
if [[ -z ${EDITOR-} ]]; then
    if command -v micro >/dev/null 2>&1; then
        EDITOR=micro
    elif command -v nano >/dev/null 2>&1; then
        EDITOR=nano
    else
        EDITOR='vi'
    fi
fi
VISUAL=${VISUAL:-$EDITOR}
export EDITOR VISUAL
case $- in *i*) ;; *) return 0 ;; esac
alias ..='builtin cd ..'
alias ...='builtin cd ../..'
if command -v eza >/dev/null 2>&1; then
    alias ls='eza --group-directories-first'
    alias ll='eza --long --all --group-directories-first'
    alias la='eza --all --group-directories-first'
else
    if command -v ls >/dev/null 2>&1; then
        alias ll='ls -al'
        alias la='ls -A'
    fi
fi
if command -v rg >/dev/null 2>&1; then alias rg='rg --smart-case'; fi
if command -v fd >/dev/null 2>&1; then alias fd='fd --hidden --exclude .git'; fi
if command -v bat >/dev/null 2>&1; then alias cat='bat --paging=never'; fi
