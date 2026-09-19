# Generic source-tree view, without project-specific package guessing.
ezal() {
    local level=${1:-1} directory=${2:-./src}
    if (( $# > 2 )) || [[ ! $level =~ ^[1-9][0-9]*$ ]]; then
        printf '%s\n' 'usage: ezal [positive-depth] [directory]' >&2
        return 2
    fi
    [[ $directory == /* ]] || directory=$PWD/$directory
    [[ -d $directory ]] || { printf '%s\n' 'ezal: directory unavailable' >&2; return 1; }
    if command -v eza >/dev/null 2>&1; then
        command eza --tree --level "$level" --git --git-ignore -- "$directory"
    elif command -v find >/dev/null 2>&1; then
        command find "$directory" -maxdepth "$level" -print
    else
        printf '%s\n' 'ezal: install eza or find to view a tree' >&2
        return 127
    fi
}
