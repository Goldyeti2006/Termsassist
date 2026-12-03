#!/bin/bash

session=$(tmux display-message -p -t "$TMUX_PANE" '#{session_id}')

cleanup() {
    if [ -n "$session" ]; then
        tmux kill-session -t "$session" 2>/dev/null
    fi
}

trap cleanup EXIT

"${SHELL:-/bin/zsh}" -i
