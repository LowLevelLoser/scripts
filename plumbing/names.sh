#!/bin/zsh

filename="${1:-$(cat)}"

[[ -e "$filename" ]] && {echo "$filename"; exit 0; }


#fuck do all the pipes aside from the sed '1d' on filename see glob_file.sh
~/scripts/plumbing/files.sh | sed 's/^[[:space:].\/]*//' | sed 's:/$::' | tr -d ' '| tr -cd '\0-\177' | grep -m1 "$filename"
