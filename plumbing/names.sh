#!/bin/zsh

filename="${1:-$(cat)}"

[[ -e "$filename" ]] && {echo "$filename"; exit 0; }


~/scripts/plumbing/files.sh | sed 's/^[[:space:].\/]*//' | sed 's:/$::' | tr -d ' '| grep -m1 "$filename"
