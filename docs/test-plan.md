# Test Plan

## Smoke Test

1. Create `.env` from `.env.example`.
2. Create sample source data in `tmp/source/`.
3. Initialize repository.
4. Run backup.
5. List snapshots.
6. Run repository check.
7. Restore latest snapshot into `tmp/restore/latest/`.
8. Confirm restored file content matches source file content.

## Pass Criteria

- `restic init` succeeds or reports the repository already exists.
- `restic backup` creates a snapshot.
- `restic snapshots` shows at least one snapshot.
- `restic check` succeeds.
- Restored files are readable under `tmp/restore/latest/`.