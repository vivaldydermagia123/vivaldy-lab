#!/bin/bash
set -euo pipefail

LOCKDIR="/var/lock/patch_weekly.lock"
LOGFILE="/var/log/patch_weekly.log"
SERVICES=("nginx" "ssh")

log() {
  echo "$(date '+%F %T') $*" | tee -a "$LOGFILE"
}

cleanup() {
  rm -rf "$LOCKDIR"
}
trap cleanup EXIT

# pastiin jalan sebagai root
if [ "$(id -u)" -ne 0 ]; then
  echo "Please run as root: sudo $0"
  exit 1
fi

# lock biar ga overlap
if ! mkdir "$LOCKDIR" 2>/dev/null; then
  log "SKIP: another patch job is already running."
  exit 0
fi

log "===== PATCH START ====="

log "apt update..."
DEBIAN_FRONTEND=noninteractive apt-get update -y >>"$LOGFILE" 2>&1

log "apt upgrade..."
DEBIAN_FRONTEND=noninteractive apt-get upgrade -y >>"$LOGFILE" 2>&1

log "apt autoremove/clean..."
DEBIAN_FRONTEND=noninteractive apt-get autoremove -y >>"$LOGFILE" 2>&1
apt-get clean >>"$LOGFILE" 2>&1

for svc in "${SERVICES[@]}"; do
  if systemctl list-unit-files | grep -q "^${svc}\.service"; then
    log "restarting service: $svc"
    systemctl restart "$svc" >>"$LOGFILE" 2>&1
  else
    log "service not found, skip: $svc"
  fi
done

log "===== PATCH DONE ====="
