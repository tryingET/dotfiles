# Definitions only: no work until explicitly invoked.
cproj() {
    if (( $# > 1 )); then printf '%s\n' 'usage: cproj [relative-directory]' >&2; return 2; fi
    builtin cd -- "$HOME/projects${1:+/$1}" || return
}

gcom() {
    if (( $# < 2 )) || [[ -z $1 ]]; then
        printf '%s\n' 'usage: gcom MESSAGE PATH... (explicit paths only)' >&2
        return 2
    fi
    local message=$1 path
    shift
    for path in "$@"; do
        case $path in ''|.|./|/)
            printf '%s\n' 'gcom: name specific paths, not the whole tree' >&2
            return 2 ;;
        esac
    done
    if ! command -v git >/dev/null 2>&1; then
        printf '%s\n' 'gcom: git unavailable' >&2
        return 127
    fi
    # Literal pathspecs and scoped commit leave unrelated staged work alone.
    command git --literal-pathspecs add -- "$@" &&
        command git --literal-pathspecs commit -m "$message" -- "$@"
}

fcd() {
    if (( $# > 1 )); then printf '%s\n' 'usage: fcd [directory]' >&2; return 2; fi
    local root=${1:-$HOME/projects} selected
    [[ $root == /* ]] || root=$PWD/$root
    [[ -d $root ]] || { printf '%s\n' 'fcd: directory unavailable' >&2; return 1; }
    if ! command -v fzf >/dev/null 2>&1; then builtin cd -- "$root" || return; return 0; fi
    # NUL delimiters preserve spaces, quotes and newlines. Never eval a selection.
    if command -v fd >/dev/null 2>&1; then
        IFS= read -r -d '' selected < <(
            command fd --type d --hidden --exclude .git --print0 . "$root" |
                command fzf --read0 --print0 --no-multi
        ) || return 1
    elif command -v find >/dev/null 2>&1; then
        IFS= read -r -d '' selected < <(
            command find "$root" -mindepth 1 -type d -print0 |
                command fzf --read0 --print0 --no-multi
        ) || return 1
    else
        builtin cd -- "$root" || return
        return 0
    fi
    [[ -n $selected ]] || return 1
    builtin cd -- "$selected" || return
}
