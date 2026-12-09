#!/usr/bin/env bash
# Author: SHRISTI
set -euo pipefail

name="${STUDENT_NAME:-SHRISTI}"
roll="${ROLL_NUMBER:-Withheld in public copy}"
cpu_model=$(lscpu | awk -F: '/Model name/ {sub(/^[[:space:]]+/, "", $2); print $2; exit}')
cores=$(nproc)
memory=$(free -h | awk 'NR == 2 {printf "Total: %s, Used: %s", $2, $3}')

printf 'System Information Report\n'
printf 'Name: %s | Roll No.: %s | Date: %s\n\n' "$name" "$roll" "$(date '+%Y-%m-%d')"
printf 'CPU: %s\nCores: %s\nMemory: %s\n\n' "$cpu_model" "$cores" "$memory"
printf 'Top 3 processes by CPU usage:\n'
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
printf '\nReport generated successfully.\n'
