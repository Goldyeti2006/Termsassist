#!/bin/bash

tool="$1"
dir="$HOME/.local/share/termassist"

GREEN='\033[38;5;114m'
YELLOW='\033[38;5;221m'
DIM='\033[2m'
RESET='\033[0m'
BOLD='\033[1m'

clear

printf "${GREEN}${BOLD}%s${RESET}\n" "${tool^^}"
printf "${DIM}TERMASSIST COMMAND REFERENCE${RESET}\n"
printf "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n"

printf "\n${YELLOW}FREQUENTLY USED${RESET}\n\n"

if [ -s "$dir/$tool.usage" ]; then
    sort "$dir/$tool.usage" |
    uniq -c |
    sort -nr |
    head -n 8 |
    while read -r count flag; do
        size=$((count > 15 ? 15 : count))
        printf "%-10s ${GREEN}" "$flag"
        for ((i=0; i<size; i++)); do
            printf "█"
        done
        printf "${RESET} %s\n" "$count"
    done
else
    printf "${DIM}No usage recorded yet.${RESET}\n"
fi

printf "\n${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━${RESET}\n\n"

while IFS= read -r line; do
    if [[ "$line" == \[* || "$line" == ===* ]]; then
        printf "${YELLOW}${BOLD}%s${RESET}\n" "$line"
    else
        printf "%s\n" "$line"
    fi
done < "$dir/$tool.txt"
