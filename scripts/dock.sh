#!/usr/bin/env bash

source $HOME/.dotfiles/scripts/utils/utils.sh

if ! is_os "darwin"; then
    e_error "The setup script is only for OS X"
    exit 1
fi

if ! is_work_machine; then
    e_error "The dock script is only for the work machine"
    exit 1
fi

brew install dockutil

dockutil --remove all --no-restart
dockutil --add /Applications/Google\ Chrome.app --no-restart
dockutil --add /Applications/Mimestream.app --no-restart
dockutil --add /Applications/Things3.app --no-restart
dockutil --add /Applications/Slack.app --no-restart
dockutil --add /Applications/Visual\ Studio\ Code.app --no-restart
dockutil --add /Applications/PhpStorm.app --no-restart
dockutil --add /Applications/IntelliJ\ IDEA.app --no-restart
dockutil --add /Applications/DataGrip.app --no-restart
dockutil --add /Applications/iTerm.app

brew uninstall dockutil
