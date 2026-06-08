#!/bin/bash
input=$(cat)

MODEL=$(echo "$input" | jq -r '.model.display_name // "unknown"')
PCT=$(echo "$input" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
COST=$(echo "$input" | jq -r '.cost.total_cost_usd // 0')

# Context bar with color
RED='\033[31m'; YELLOW='\033[33m'; GREEN='\033[32m'; CYAN='\033[36m'; DIM='\033[2m'; RESET='\033[0m'

FILLED=$((PCT / 10))
EMPTY=$((10 - FILLED))
BAR=$(printf '▓%.0s' $(seq 1 $FILLED 2>/dev/null))$(printf '░%.0s' $(seq 1 $EMPTY 2>/dev/null))

if [ "$PCT" -ge 60 ]; then CLR=$RED
elif [ "$PCT" -ge 40 ]; then CLR=$YELLOW
else CLR=$GREEN; fi

BRANCH=$(git branch --show-current 2>/dev/null || echo "?")

echo -e "${CYAN}${MODEL}${RESET} ${DIM}│${RESET} ${BRANCH} ${DIM}│${RESET} ${CLR}${BAR}${RESET} ${PCT}% ${DIM}│${RESET} \$$(printf '%.2f' "$COST")"
