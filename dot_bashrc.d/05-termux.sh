# Android preferences only. Preserve the inherited executable search path.
if [ -z "${TERMUX_VERSION-}" ]; then
    case ${PREFIX-} in */com.termux/*) ;; *) return 0 ;; esac
fi
CDPATH=${CDPATH-.:$HOME/projects}
export CDPATH
case $- in *i*) ;; *) return 0 ;; esac
if command -v termux-clipboard-set >/dev/null 2>&1; then
    alias pbcopy='termux-clipboard-set'
fi
if command -v termux-clipboard-get >/dev/null 2>&1; then
    alias pbpaste='termux-clipboard-get'
fi
