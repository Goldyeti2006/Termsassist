autoload -Uz add-zle-hook-widget

_htb_last_tool=""

_htb_cheat_update() {
    [[ -n "$TMUX" ]] || return
    [[ -n "$HTB_CHEAT_PANE" ]] || return

    local -a words
    local tool sheet

    words=(${(z)BUFFER})
    tool="${words[1]:-}"

    if [[ "$tool" == "sudo" ]]; then
        tool="${words[2]:-}"
    fi

    case "$tool" in
        netcat) tool="nc" ;;
        ls|cd|pwd|grep|find|chmod|ps|df|du|ss|ip)
            tool="linux" ;;
        alias|export|source|autoload)
            tool="zsh" ;;
    esac

    [[ "$tool" == [a-zA-Z0-9_-]## ]] || return

    sheet="$HOME/.local/share/termassist/$tool.txt"

    [[ -f "$sheet" ]] || return
    [[ "$tool" == "$_htb_last_tool" ]] && return

    [[ "$HTB_CHEAT_PANE" != "$TMUX_PANE" ]] || return

    if tmux respawn-pane -k -t "$HTB_CHEAT_PANE" \
        "bash '$HOME/.local/share/termassist/render.sh' '$tool' | less -R"
    then
        _htb_last_tool="$tool"
    fi
}

if [[ -n "$TMUX" ]]; then
    export HTB_CHEAT_PANE="$(tmux display-message -p -t '{right-of}' '#{pane_id}' 2>/dev/null)"

    if [[ -n "$HTB_CHEAT_PANE" ]]; then
        setopt extendedglob
        add-zle-hook-widget line-pre-redraw _htb_cheat_update
    fi
fi
