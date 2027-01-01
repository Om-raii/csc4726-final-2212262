#!/bin/bash
set -e

if [ -z "$1" ]; then
echo "Usage: sudo ./backup.sh N"
exit 1

fi

N="$1"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
BACKUP_DIR="/srv/backups"
ARCHIVE="${BACKUP_DIR}/srv_backup_${N}_${TIMESTAMP}.tar.gz"

mkdir -p "$BACKUP_DIR"
chown root:root "$BACKUP_DIR"
chmod 700 "$BACKUP_DIR"

tar -czf "$ARCHIVE" \
--exclude="/srv/backups" \
"/srv/sales${N}" \
"/srv/hr${N}"

chmod 600 "$ARCHIVE"
echo "Created: $ARCHIVE"
ls -lh "$ARCHIVE"

