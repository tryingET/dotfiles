# Freeze each known tool name into its alias at definition time.
# shellcheck disable=SC2139
if [[ -z ${TERMUX_VERSION-} && ${PREFIX-} != */com.termux/* ]]; then return 0; fi
case $- in *i*) ;; *) return 0 ;; esac
_termux_safety_aliases() {
    local tool
    for tool in rm cp mv; do
        if command -v "$tool" >/dev/null 2>&1; then alias "$tool=$tool -i"; fi
    done
    for tool in df du free; do
        if command -v "$tool" >/dev/null 2>&1; then alias "$tool=$tool -h"; fi
    done
}
_termux_safety_aliases
unset -f _termux_safety_aliases
