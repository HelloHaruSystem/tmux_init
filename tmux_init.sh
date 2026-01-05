#!/bin/bash

# Kill all existing tmux sessions
if tmux ls &>/dev/null; then
  echo "Killing all existing tmux sessions..."
  tmux kill-server
fi

# Create my 3 standard sessions
tmux new-session -d -s vim
tmux new-session -d -s terminal
tmux new-session -d -s background

# Attach to the 'Terminal' session
tmux attach -t terminal
