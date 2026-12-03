autoload -Uz add-zsh-hook

_htb_track_usage() {
    local -a words
    local tool arg

    words=(${(z)1})
    tool="${words[1]:-}"

    if [[ "$tool" == "sudo" ]]; then
        words=("${words[@]:1}")
        tool="${words[1]:-}"
    fi

    case "$tool" in
        nmap|ffuf) ;;
        *) return ;;
    esac

    for arg in "${words[@]:1}"; do
        arg="${arg%%=*}"

        if [[ "$arg" =~ '^--?[a-zA-Z0-9][a-zA-Z0-9-]*$' ]]; then
            (umask 077
             printf '%s\n' "$arg" >> "$HOME/.local/share/termassist/$tool.usage")
        fi
    done
}

add-zsh-hook preexec _htb_track_usage
