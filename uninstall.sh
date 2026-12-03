#!/usr/bin/env bash
set -euo pipefail

if [ -f "$HOME/.zshrc" ]; then
    sed -i '/^# BEGIN TERMASSIST$/,/^# END TERMASSIST$/d' \
        "$HOME/.zshrc"
fi

echo "TermAssist startup configuration removed."
echo "Your cheat sheets and usage data have been preserved."
echo "Open a new terminal to complete uninstallation."
echo "To remove the remaining files, delete:"
echo "$HOME/.local/share/termassist"
