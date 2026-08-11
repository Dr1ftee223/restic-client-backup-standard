Restic Docker Compose for backups

Files created:
- `docker-compose.yml` — compose configuration for backup, prune and check services
- `.env` — contains `RESTIC_PASSWORD` (fill with a strong secret)

Quick start

1. Edit `.env` and set a strong `RESTIC_PASSWORD`:

```bash
nano .env
# set RESTIC_PASSWORD=YourStrongPasswordHere
```

2. Ensure the host folders exist and have correct ownership/permissions:

```bash
sudo mkdir -p /mnt/restic /tmp/restic-restore /home/stilicho/docker
sudo chown -R $(id -u):$(id -g) /mnt/restic /tmp/restic-restore
```

3. Start compose (use `docker compose`):

```bash
cd ~/obsidian
docker compose up -d
```

4. Initialize repository once (if container does not auto-init):

```bash
# open a shell in the backup container and init
docker compose exec backup /bin/sh
# inside container
restic -r /restic init
exit
```

5. Manually run a backup (inside or via host):

```bash
docker compose exec backup /bin/sh -c "restic -r /restic backup /mnt/volumes"
```

6. List snapshots:

```bash
docker compose exec backup restic -r /restic snapshots
```

7. Restore example:

```bash
docker compose exec backup restic -r /restic restore latest --target /tmp-for-restore
# copied to /tmp/restic-restore on host
```

Notes
- The compose setup uses environment variable `RESTIC_PASSWORD` from `.env`. Keep that file protected.
- Adjust volumes in `docker-compose.yml` to match your actual data paths.
- If you prefer non-Docker approach, I can provide a systemd/timer + script version.
