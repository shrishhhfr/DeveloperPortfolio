#!/usr/bin/env bash
# Author: SHRISTI
set -euo pipefail

if [[ $# -eq 0 ]]; then
    printf 'Usage: ./backup.sh <folder>\n' >&2
    exit 1
fi

source_dir="$1"
if [[ ! -d "$source_dir" ]]; then
    printf 'Error: folder does not exist: %s\n' "$source_dir" >&2
    exit 1
fi

source_dir=$(realpath -- "$source_dir")
backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"

timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
archive="$backup_dir/backup_${timestamp}.tar.gz"

if tar -czf "$archive" -C "$(dirname "$source_dir")" "$(basename "$source_dir")"; then
    size=$(du -h "$archive" | awk '{print $1}')
    printf 'Backup created successfully: %s (size: %s)\n' "$(basename "$archive")" "$size"
    printf '%s SUCCESS %s size=%s\n' "$timestamp" "$(basename "$archive")" "$size" >> "$backup_dir/backup.log"
else
    status=$?
    printf '%s FAILED source=%s status=%s\n' "$timestamp" "$source_dir" "$status" >> "$backup_dir/backup.log"
    printf 'Error: backup failed for %s\n' "$source_dir" >&2
    exit "$status"
fi
