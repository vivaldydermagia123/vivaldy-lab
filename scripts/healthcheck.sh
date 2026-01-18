#!/bin/bash
set -euo pipefail

DIR="$(cd "$(dirname "$0")" && pwd)"

"$DIR/disk_check.sh"
"$DIR/nginx_heal.sh"

