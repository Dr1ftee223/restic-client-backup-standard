#!/bin/sh
set -eu

if restic snapshots >/dev/null 2>&1; then
  echo "Restic repository already initialized."
else
  restic init
fi