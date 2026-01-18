#!/bin/bash
set -euo pipefail

THRESHOLD=80
LOG="$HOME/health.log"

# ambil persen disk root "/" tanpa tanda %
USED=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

TS="$(date '+%F %T')"

if [ "$USED" -ge "$THRESHOLD" ]; then
  echo "$TS WARNING: Disk / usage ${USED}% (>= ${THRESHOLD}%)" >> "$LOG"
  exit 1
else
  echo "$TS OK: Disk / usage ${USED}% (< ${THRESHOLD}%)" >> "$LOG"
  exit 0
fi
