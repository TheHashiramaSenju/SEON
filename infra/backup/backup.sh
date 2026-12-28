#!/usr/bin/env bash
# Backup scaffold. Configure credentials and destination via a protected
# environment/secret manager before use. Test restore procedures regularly.
set -Eeuo pipefail

: "\${SEON_DATABASE_URL:?Set SEON_DATABASE_URL securely}"
: "\${SEON_BACKUP_DIR:?Set SEON_BACKUP_DIR to a protected backup location}"

mkdir -p "$SEON_BACKUP_DIR"
timestamp="$(date -u +%Y%m%dT%H%M%SZ)"
pg_dump "$SEON_DATABASE_URL" --format=custom \
  --file="$SEON_BACKUP_DIR/seon-db-$timestamp.dump"

printf 'Database backup created: %s\n' "$SEON_BACKUP_DIR/seon-db-$timestamp.dump"
