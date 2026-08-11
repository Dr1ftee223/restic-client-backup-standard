#!/bin/sh
set -eu

restic backup \
  --files-from "${RESTIC_BACKUP_PATHS_FILE}" \
  --exclude-file "${RESTIC_EXCLUDE_FILE}" \
  --tag is-23-res-501 \
  --tag manual-test