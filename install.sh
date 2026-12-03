#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.local/share/termassist"

for cmd in tmux zsh less bash; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Missing dependency: $cmd"
        exit 1
    fi
done

umask 077
mkdir -p "$DEST"

cp "$ROOT"/scripts/* "$DEST/"
cp "$ROOT"/cheats/*.txt "$DEST/"
cp "$ROOT"/config/tmux-ui.conf "$DEST/"

chmod +x "$DEST"/*.sh

touch "$HOME/.zshrc"

if ! grep -qF '# BEGIN TERMASSIST' "$HOME/.zshrc"; then
    cat >> "$HOME/.zshrc" <<'CONFIG'

# BEGIN TERMASSIST
source "$HOME/.local/share/termassist/usage.zsh"
source "$HOME/.local/share/termassist/auto-cheat.zsh"
alias termassist='bash "$HOME/.local/share/termassist/workspace.sh"'
# END TERMASSIST
CONFIG
fi

echo "TermAssist installed successfully."
echo "Open a new Zsh terminal and run: termassist"
