#!/bin/zsh

filename="${1:-$(cat)}"

[[ -e "$filename" ]] && {echo "$filename"; exit 0; }


pattern=$(echo "$filename" | sed 's/^[[:space:].\/]*//' | sed 's:/$::' | tr -d ' '| tr -cd '\0-\177')
~/scripts/plumbing/files.sh | sed '1d' | grep -m1 "$pattern"
