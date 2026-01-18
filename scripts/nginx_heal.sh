#!/bin/bash
set -euo pipefail

LOG="$HOME/health.log"
TS="$(date '+%F %T')"

if systemctl is-active --quiet nginx; then
  echo "$TS OK: nginx running" >> "$LOG"
else
  echo "$TS ALERT: nginx DOWN - attempting restart" >> "$LOG"
  sudo systemctl start nginx
  if systemctl is-active --quiet nginx; then
    echo "$TS FIXED: nginx started successfully" >> "$LOG"
  else
    echo "$TS FAIL: nginx still down" >> "$LOG"
    exit 2
  fi
fi
