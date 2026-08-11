# Restic Backup Runbook

## Backup

```bash
docker compose run --rm restic ./scripts/backup.sh
```

## List Snapshots

```bash
docker compose run --rm restic ./scripts/snapshots.sh
```

## Check Repository

```bash
docker compose run --rm restic ./scripts/check.sh
```

## Restore Latest Snapshot

```bash
docker compose run --rm restic ./scripts/restore-latest.sh
find tmp/restore -type f -maxdepth 4 -print
```

## Production Notes

- Replace `config/backup-paths.txt` with real paths for the client server.
- Replace local `RESTIC_REPOSITORY` with S3/SFTP/backup-server target.
- Store `RESTIC_PASSWORD` and storage credentials in a password vault or secret store.
- Test restore before rollout.