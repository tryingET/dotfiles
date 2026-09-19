# Fzf itself parses quoting in its string-valued options environment.
# shellcheck disable=SC2089,SC2090
if [[ -z ${TERMUX_VERSION-} && ${PREFIX-} != */com.termux/* ]]; then return 0; fi
case $- in *i*) ;; *) return 0 ;; esac
if [[ ${_TERMUX_FZF_INITIALIZED-} == 1 ]] || ! command -v fzf >/dev/null 2>&1; then return 0; fi
if [[ ! -v FZF_DEFAULT_COMMAND ]]; then
    if command -v fd >/dev/null 2>&1; then
        export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
    elif command -v rg >/dev/null 2>&1; then
        export FZF_DEFAULT_COMMAND='rg --files --hidden --glob "!.git/*"'
    fi
fi
if [[ ! -v FZF_DEFAULT_OPTS ]]; then
    FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border --bind ctrl-a:select-all'
    if command -v bat >/dev/null 2>&1; then
        FZF_DEFAULT_OPTS+=' --preview "bat --style=numbers --color=always --line-range :500 -- {}" --bind "ctrl-/:toggle-preview"'
    fi
    export FZF_DEFAULT_OPTS
fi
_TERMUX_FZF_INITIALIZED=1
