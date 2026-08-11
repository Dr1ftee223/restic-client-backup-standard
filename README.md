# Restic Client Backup Standard

Clean test repository for IS-23 RES-501.

This repo is for manually building and testing a team backup standard for isolated Linux client servers.
Legacy notes are kept in `legacy-materials/` for reference only; they are not the source of truth.

test

## Structure

```text
restic-client-backup-standard/
├── config/
│   ├── backup-paths.txt
│   └── exclude-patterns.txt
├── scripts/
│   ├── init-repo.sh
│   ├── backup.sh
│   ├── check.sh
│   ├── snapshots.sh
│   └── restore-latest.sh
├── docs/
│   ├── runbook.md
│   └── test-plan.md
├── tests/
│   └── smoke-test.md
├── tmp/
│   ├── source/
│   ├── repo/
│   └── restore/
├── .env.example
├── docker-compose.yml
└── legacy-materials/
```

## Principle

- Restic is the backup engine.
- Encryption happens client-side through the Restic repository password.
- Test data lives only in `tmp/source/`.
- Restored data goes to `tmp/restore/`.
- Local test repository lives in `tmp/repo/`.
- Real secrets must never be committed.

## Quick Manual Test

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