#!/bin/bash

session="termassist"
dir="$HOME/.local/share/termassist"

if [ -n "$TMUX" ]; then
    echo "Already inside tmux."
    exit 1
fi

if ! tmux has-session -t "=$session" 2>/dev/null; then
    main=$(tmux new-session -d -s "$session" \
        -n workspace -P -F '#{pane_id}' \
        'sleep 86400')

    tmux split-window -d -h -p 35 -t "$main" \
        "bash '$dir/render.sh' nmap | less -R"

    tmux respawn-pane -k -t "$main" \
        "bash '$dir/main-shell.sh'"

    tmux select-pane -t "$main"
fi

tmux source-file "$dir/tmux-ui.conf"
exec tmux attach-session -t "=$session"
