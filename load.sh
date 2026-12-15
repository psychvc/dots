# init.bash
#
# Setup initial globals and load function used to source other modules. This
# file must be sourced before any others.

# Utility to load other modules. Uses a tiny bit of black magic to ensure each
# module is only loaded once.

PLUG_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"


plugin() {
    # Use indirect expansion to reference dynamic variable which flags this
    # module as loaded.
    local name="$1"
    local name="${name[@]%%/*}"
    local name="${name[@]%.plug.bash}"

    # Only source modules once
    if [[ -z "${!plug}" ]]; then
        # Mark this module as loaded, prevent infinite recursion, ya know...
        eval "${plug[@]}=1"

        # Load extension specific sources if possible
        if [ -n "$DOTFILES_DIR" -a -f "$DOTFILES_DIR/plugin/*/*.plug.bash" ]; then
            source $DOTFILES_DIR/plugin/*/*.plug.bash
        else
            source $HOME/.plugin/*/*.plug.bash 
        fi
    fi
}

# Load version info.
