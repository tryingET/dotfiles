if [[ -z ${TERMUX_VERSION-} && ${PREFIX-} != */com.termux/* ]]; then return 0; fi
case $- in *i*) ;; *) return 0 ;; esac
# Load only an explicitly generated installed-tool artifact; never generate at startup.
if [[ ${_TERMUX_ZOXIDE_INITIALIZED-} != 1 ]] && command -v zoxide >/dev/null 2>&1 &&
   [[ -f $HOME/.local/state/dotfiles-managed/tool-init/receipt.json &&
      -f $HOME/.local/state/dotfiles-managed/tool-init/zoxide.bash &&
      ! -L $HOME/.local/state/dotfiles-managed/tool-init/zoxide.bash ]]; then
    # shellcheck source=/dev/null
    if . "$HOME/.local/state/dotfiles-managed/tool-init/zoxide.bash"; then
        _TERMUX_ZOXIDE_INITIALIZED=1
    fi
fi
