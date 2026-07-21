#!/usr/bin/env bash

CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
AFFIRMATION=$("$CURRENT_DIR/daily_affirmations_plugin.sh")

WIDTH=$(tmux show-option -gqv @daily_affirmations_scroll_width)
WIDTH="${WIDTH:-30}"

SPEED=$(tmux show-option -gqv @daily_affirmations_scroll_speed)
SPEED="${SPEED:-1}"

LEN=${#AFFIRMATION}

# Short enough to fit as-is, no need to scroll.
if [ "$LEN" -le "$WIDTH" ]; then
  echo "$AFFIRMATION"
  exit 0
fi

GAP="     "
LOOP="${AFFIRMATION}${GAP}"
LOOP_LEN=${#LOOP}

# Offset derived from wall-clock time (not a stored counter) so the scroll
# stays smooth and in sync even if status-line refreshes are irregular.
OFFSET=$(( ($(date +%s) * SPEED) % LOOP_LEN ))

DOUBLED="${LOOP}${LOOP}"
echo "${DOUBLED:$OFFSET:$WIDTH}"
