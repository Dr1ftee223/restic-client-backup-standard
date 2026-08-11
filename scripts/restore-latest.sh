#!/bin/sh
set -eu

rm -rf "${RESTIC_RESTORE_TARGET:?}/latest"
mkdir -p "${RESTIC_RESTORE_TARGET}/latest"
restic restore latest --target "${RESTIC_RESTORE_TARGET}/latest"