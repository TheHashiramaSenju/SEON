#!/usr/bin/env bash
# Restore scaffold. Use only against a deliberate recovery target after review.
set -Eeuo pipefail

: "\${SEON_DATABASE_URL:?Set SEON_DATABASE_URL securely}"
backup_file="\${1:?Usage: restore.sh /path/to/seon-db-backup.dump}"
[[ -f "$backup_file" ]] || { echo "Backup file not found" >&2; exit 1; }

printf 'Target database: %s\n' "${SEON_DATABASE_URL%%\?*}"
printf 'Backup file: %s\n' "$backup_file"
printf 'This operation can overwrite database contents.\n'
read -r -p 'Type RESTORE to continue: ' confirmation
[[ "$confirmation" == "RESTORE" ]] || { echo "Cancelled"; exit 1; }
pg_restore --clean --if-exists --no-owner --dbname="$SEON_DATABASE_URL" "$backup_file"
