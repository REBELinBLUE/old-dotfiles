#!/usr/bin/env bash

set -euo pipefail

source "${HOME}/.dotfiles/scripts/utils/utils.sh" || exit 1

if ! is_os "darwin"; then
    e_error "The update script is only for OS X"
    exit 1
fi

# Remove stuff
packages_to_remove=(

)

if [ -e $HOME/.ssh/config.d ]; then
    rm $HOME/.ssh/config.d
fi

for package in "${packages_to_remove[@]}"; do
    if brew list "$package" &>/dev/null; then
        e_arrow "Removing $package..."
        brew uninstall --zap "$package"
    fi
done

paths_to_remove=(
    "$HOME/.finicky.js",
    "$XDG_CONFIG_HOME/grip"
    "$XDG_CONFIG_HOME/hg"
    "$XDG_RUNTIME_DIR/terminfo"
    "$HOME/.editorconfig"
    "$HOME/.sleep"
    "$HOME/.wakeup"
    "$HOME/.nanorc"
    "$HOME/.config/topgrade.toml"
    "$HOME/.config/starship.toml"
)

for path in "${paths_to_remove[@]}"; do
    if [ -e $path ]; then
        e_arrow "Removing $path..."
        rm -ri $path
    fi
done

e_success "Cleanup complete"

#source $HOME/.dotfiles/scripts/dotfiles.sh
