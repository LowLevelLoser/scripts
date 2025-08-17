#!/usr/bin/env zsh

# ANSI color codes
GREEN="\e[1;92m"
CYAN="\e[36m"
YELLOW="\e[33m"
RESET="\e[0m"

filename="${1:-$(cat)}"

[[ -z "$filename" ]] && { echo "Usage: $0 <filename>" >&2; exit 1; }
[[ ! -e "$filename" ]] && { echo "Error: "$filename" does not exist." >&2; exit 1; }

mime=$(file -b --mime-type "$filename")
category="unknown"

case "$mime" in
    inode/directory) category="directory" ;;
    text/x-shellscript) category="shellscript" ;;
    text/*) category="text" ;;
    application/x-executable | application/x-pie-executable) category="executable" ;;
    audio/*) category="audio" ;;
    video/*) category="video" ;;
    image/*) category="image" ;;
    *) category="other" ;;
esac

typeset -A actions
case "$category" in
    shellscript) actions=(r run e edit d delete m move q quit) ;;
    text)        actions=(e edit d delete m move q quit) ;;
    executable)  actions=(r run d delete m move q quit) ;;
    directory)   actions=(o open d delete m move q quit) ;;
    image|audio|video) actions=(v view d delete m move q quit) ;;
    *)           actions=(d delete m move q quit e edit) ;;
esac

#print menu
printf "${CYAN}File: %s${RESET}\n" "$filename" >&2
printf "${YELLOW}Type: %s${RESET}\n" "$category" >&2

echo "Choose an action:" >&2
for key in ${(k)actions}; do
    printf "${GREEN}%s${RESET}) %s " "$key" "${actions[$key]}" >&2
done
echo >&2

read -k 1 "choice?"

action="${actions[$choice]}"

cmd=""

case "$action" in
    run)
        cmd="./\"$filename\""
        ;;
    edit)
        cmd="${EDITOR:-nano} \"$filename\""
        ;;
    delete)
        if [[ "$category" == "directory" ]]; then
            cmd="rm -rf \"$filename\""
        else
            cmd="rm \"$filename\""
        fi
        ;;
    move)
        cmd="mv \"$filename\" NEW_NAME"
        ;;
    open)
        cmd="cd \"$filename\""
        ;;
    view)
        cmd="xdg-open \"$filename\""
        ;;
    quit)
        exit 0
        ;;
    *)
        if [[ -t 0 ]]; then
            echo "Invalid choice" >&2
        fi
        exit 1
        ;;
esac

echo "$cmd"
