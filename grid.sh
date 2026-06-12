#!/usr/bin/env bash
# ~/grid.sh — spin up (or reattach to) a 2x2 grid session
SESSION="grid"

if tmux has-session -t "$SESSION" 2>/dev/null; then
    exec tmux attach -t "$SESSION"
fi

tmux new-session -d -s "$SESSION"          # pane 1
tmux split-window -h -t "$SESSION"         # left | right
tmux split-window -v -t "$SESSION"         # split right into top/bottom
tmux select-pane  -t "$SESSION":.1         # back to the left pane
tmux split-window -v -t "$SESSION"         # split left into top/bottom
tmux select-layout -t "$SESSION" tiled     # even 2x2
tmux select-pane  -t "$SESSION":.1         # land in top-left
exec tmux attach -t "$SESSION"
