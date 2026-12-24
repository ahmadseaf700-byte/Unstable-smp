#!/usr/bin/env bash
set -euo pipefail

# Run this on the persistent Minecraft host, from the server directory.
WORLD_DIR="${WORLD_DIR:-world}"
BACKUP_DIR="${BACKUP_DIR:-backups}"
KEEP_BACKUPS="${KEEP_BACKUPS:-7}"

if [[ ! -d "$WORLD_DIR" ]]; then
  echo "World directory '$WORLD_DIR' was not found." >&2
  exit 1
fi

if ! [[ "$KEEP_BACKUPS" =~ ^[1-9][0-9]*$ ]]; then
  echo "KEEP_BACKUPS must be a positive integer." >&2
  exit 1
fi

mkdir -p "$BACKUP_DIR"
timestamp="$(date -u +%Y%m%d-%H%M%S)"
archive="$BACKUP_DIR/world-$timestamp.tar.gz"

# For a consistent backup, stop the server first or run this during a maintenance
# window. Copying a world while Minecraft is actively writing to it can be inconsistent.
tar -czf "$archive" -- "$WORLD_DIR"
test -s "$archive"

# Keep only the newest KEEP_BACKUPS archives.
mapfile -t old_backups < <(find "$BACKUP_DIR" -maxdepth 1 -type f -name 'world-*.tar.gz' -printf '%T@ %p\n' | sort -rn | awk -v keep="$KEEP_BACKUPS" 'NR > keep {sub(/^[^ ]+ /, ""); print}')
for file in "${old_backups[@]}"; do
  rm -f -- "$file"
done

echo "Backup created: $archive"
du -h "$archive"
