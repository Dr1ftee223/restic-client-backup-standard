# Restic Backup Rollout Plan

## Goal
Move from a working proof-of-concept to a reproducible backup standard for 30–40 isolated client servers.

## Scope
- Standard tool: Restic
- Storage: S3-compatible object storage or dedicated backup server
- Encryption: client-side only
- Deduplication: Restic built-in
- Restore: one documented runbook for on-call engineers

## Current state
- Restic compose stack is working in the workspace
- Backup, check, and restore have been verified on a test repository
- Documentation exists in `README-restic.md`, `backup-runbook.md`, and `wiki/analyses/backup-standard.md`

## Next steps

### 1. Finalize storage target
Choose one of:
- S3-compatible object storage (preferred for scalability)
- Dedicated backup server with Restic repository access

Preferred choice:
- S3-compatible object storage

Deliverable:
- chosen storage type
- storage endpoint and repository path
- bucket name and access credentials

### 2. Define per-server backup settings
For each server or client group, capture:
- paths to back up (`/etc`, `/var/www`, `/home`, app data, etc.)
- excluded paths
- retention policy (example: `--keep-daily 7 --keep-weekly 4 --keep-monthly 12`)

Deliverable:
- one template configuration per server type
- one canonical list of backup sources

### 3. Standardize secrets handling
Decide where to store `RESTIC_PASSWORD` and repository credentials:
- secure password vault or secret store
- documented access process for on-call engineers
- rotation policy if needed

Deliverable:
- secret storage standard
- access procedure

### 4. Create final runbook
Extend `backup-runbook.md` with:
- exact restore steps for emergency recovery
- troubleshooting for common failures
- commands to recover a specific path or server
- how to verify the restored data

Deliverable:
- one runbook file that a 3 a.m. engineer can follow

### 5. Do a pilot on 1-2 real servers
- apply the standard to one pilot server
- verify backup execution and snapshots
- perform a restore from pilot data
- adjust the template if needed

Deliverable:
- pilot results
- updated template based on pilot findings

### 6. Prepare rollout package
Package the standard into:
- config template(s)
- `docker-compose.yml` or alternative service definition
- `.env.example`
- backup path checklist
- restore checklist
- troubleshooting notes

Deliverable:
- a single folder or repo section containing the rollout package

## Recommended order for today
1. Choose storage target
2. Define backup sources for one pilot server
3. Extend the runbook with restore and troubleshooting
4. Execute pilot backup and restore

## Additional note
If you prefer, I can now update `backup-runbook.md` with a dedicated emergency restore section and troubleshooting commands immediately. 