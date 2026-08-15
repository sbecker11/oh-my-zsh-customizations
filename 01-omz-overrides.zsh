_zsh_startup_debug_interactive "running ~/zshrc/custom/01-omz-overrides.zsh"

# Migrated from a patched ~/.oh-my-zsh/lib/theme-and-appearance.zsh:
# OMZ wraps `diff` with color (now a function; older OMZ used an alias).
# That breaks diff autocomplete — remove the wrapper after OMZ libs load.
unalias diff 2>/dev/null
unfunction diff 2>/dev/null
