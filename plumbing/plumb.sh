#!/bin/zsh

tmux show-buffer | tr -d ' '| ~/scripts/plumbing/names.sh | ~/scripts/plumbing/file_menu.sh
