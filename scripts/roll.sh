#!/usr/bin/env bash
# Dice roller. Usage: scripts/roll.sh 1d20+5 | scripts/roll.sh 2d20 | scripts/roll.sh 1d20+5 2d6+3
# Prints each die, and the total when there is a modifier.
set -euo pipefail
if [ "$#" -eq 0 ]; then set -- 1d20; fi
for spec in "$@"; do
  if ! [[ "$spec" =~ ^([1-9][0-9]*)?d([1-9][0-9]*)([+-][0-9]+)?$ ]]; then
    echo "Cannot read '$spec' (try 1d20+5)" >&2; exit 1
  fi
  count="${BASH_REMATCH[1]:-1}"; sides="${BASH_REMATCH[2]}"; mod="${BASH_REMATCH[3]}"
  out=""; sum=0
  for ((i = 0; i < count; i++)); do
    die=$(( RANDOM % sides + 1 )); out="$out $die"; sum=$((sum + die))
  done
  if [ -n "$mod" ]; then
    echo "$spec:$out ($mod) = $(( sum + ${mod:0:1}10#${mod:1} ))"
  else
    echo "$spec:$out"
  fi
done
