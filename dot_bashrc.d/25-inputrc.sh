if [[ -z ${TERMUX_VERSION-} && ${PREFIX-} != */com.termux/* ]]; then return 0; fi
case $- in *i*) ;; *) return 0 ;; esac
if [[ -f $HOME/.inputrc && -r $HOME/.inputrc ]]; then bind -f "$HOME/.inputrc"; fi
