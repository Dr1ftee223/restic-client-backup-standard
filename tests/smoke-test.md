# Smoke Test Record

Date:
Engineer:
Host:

## Commands Run

```bash
cp .env.example .env
nano .env
mkdir -p tmp/source tmp/repo tmp/restore
printf 'restic smoke test %s\n' "$(date -Is)" > tmp/source/example.txt
docker compose run --rm restic ./scripts/init-repo.sh
docker compose run --rm restic ./scripts/backup.sh
docker compose run --rm restic ./scripts/snapshots.sh
docker compose run --rm restic ./scripts/check.sh
docker compose run --rm restic ./scripts/restore-latest.sh
find tmp/restore -type f -maxdepth 4 -print
```

## Result

- [ ] Repository initialized
- [ ] Backup completed
- [ ] Snapshot visible
- [ ] Check passed
- [ ] Restore completed
- [ ] Restored data verified

## Notes
