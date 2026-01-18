# Linux Infrastructure Automation Lab

This project demonstrates hands-on Linux infrastructure automation using Bash scripting and cron scheduling, simulating real-world server operations.

## 📌 Features
- Disk usage monitoring with threshold alert
- Automatic service health check and recovery (nginx)
- Secure weekly patch automation with lock mechanism
- Centralized logging and log rotation
- Cron-based scheduling (system and root-level)

## 🛠️ Scripts Overview

### 1. disk_check.sh
Monitors root (`/`) disk usage and logs warnings if usage exceeds a defined threshold.

### 2. nginx_heal.sh
Checks nginx service status and automatically restarts it if found down.

### 3. healthcheck.sh
Wrapper script that executes disk and nginx health checks, scheduled via cron.

### 4. patch_weekly.sh
Production-style patch automation script:
- Prevents overlapping executions using lock directory
- Performs system updates and cleanup
- Safely restarts selected services
- Logs all actions to `/var/log/patch_weekly.log`

## ⏱️ Cron Jobs

### Health Check (User Cron)
Runs every 5 minutes:
```cron
*/5 * * * * /bin/bash /home/vivaldydermagia/vivaldy-lab/scripts/hea*
