if [[ -z ${TERMUX_VERSION-} && ${PREFIX-} != */com.termux/* ]]; then return 0; fi
case $- in *i*) ;; *) return 0 ;; esac
# Load an explicitly generated, syntax-checked installed-tool artifact.
# Generation/version/hash receipt belongs to local runtime state, not preferences.
if [[ ${_TERMUX_STARSHIP_INITIALIZED-} != 1 ]] && command -v starship >/dev/null 2>&1 &&
   [[ -f $HOME/.local/state/dotfiles-managed/tool-init/receipt.json &&
      -f $HOME/.local/state/dotfiles-managed/tool-init/starship.bash &&
      ! -L $HOME/.local/state/dotfiles-managed/tool-init/starship.bash ]]; then
    # shellcheck source=/dev/null
    if . "$HOME/.local/state/dotfiles-managed/tool-init/starship.bash"; then
        _TERMUX_STARSHIP_INITIALIZED=1
    fi
fi
