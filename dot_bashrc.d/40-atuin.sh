if [[ -z ${TERMUX_VERSION-} && ${PREFIX-} != */com.termux/* ]]; then return 0; fi
case $- in *i*) ;; *) return 0 ;; esac
# Skip conflicting owner globals rather than loading an unreviewed configuration.
if [[ -n ${XDG_CONFIG_HOME-} && $XDG_CONFIG_HOME != "$HOME/.config" ]] ||
   [[ -n ${ATUIN_CONFIG_DIR-} && $ATUIN_CONFIG_DIR != "$HOME/.config/atuin" ]]; then
    printf '%s\n' 'Atuin skipped: configuration location differs from the managed offline profile.' >&2
    return 0
fi
if [[ ${_TERMUX_ATUIN_INITIALIZED-} != 1 ]] && command -v atuin >/dev/null 2>&1 &&
   [[ -f $HOME/.local/state/dotfiles-managed/tool-init/receipt.json &&
      -f $HOME/.local/state/dotfiles-managed/tool-init/atuin.bash &&
      ! -L $HOME/.local/state/dotfiles-managed/tool-init/atuin.bash ]]; then
    # shellcheck source=/dev/null
    if . "$HOME/.local/state/dotfiles-managed/tool-init/atuin.bash"; then
        _TERMUX_ATUIN_INITIALIZED=1
    fi
fi
