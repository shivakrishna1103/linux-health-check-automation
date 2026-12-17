#!/bin/bash

set -euo pipefail

REPORT="$HOME/devops-labs/day1/reports/health_report.txt"

mkdir -p "$(dirname "$REPORT")"

{
    echo "==== LINUX SERVER HEALTH REPORT ====="

    echo "Hostname:$(hostname)"

    echo "Date:$(date)"

    echo "CPU cores: $(nproc)"

    echo "Uptime:$(uptime -p)"

    echo " "

    echo " ==== MEMORY USAGE ==== "

    free -h

    echo " "

    echo " ==== TOP PROCESSES ===="

    ps -eo pid,comm,%cpu,%mem \
	    --sort=-%cpu | head -n 6

    echo " "

    echo " ==== REPORT COMPLETED ==== "

} | tee "$REPORT"
