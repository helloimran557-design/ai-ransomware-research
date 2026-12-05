# Topic 2: Target-Priority Ransomware

## Definition
Ransomware that ranks files, hosts and shares by value and encrypts the most damaging ones first, so impact is high even if it is stopped early.

## Evidence
- **[REAL]** Priority behaviours in major families: encrypt local drives then network shares, skip system folders/extensions to keep the host bootable, target databases and backups (LockBit, BlackCat/ALPHV, Conti). Conti leaks showed operators selecting high-value servers and domain assets manually.
- **[CONCEPTUAL]** AI scoring: an ML/LLM model assigns a value score per file (finance, legal, HR, source code) from names, paths, metadata or content, then builds an ordered encryption queue.

## Execution flow
1. Enumerate drives, shares, databases, hypervisors.
2. Score each item (static rules today; model-based in the conceptual variant).
3. Sort queue: backups and databases, then business documents, then the rest.
4. Encrypt in priority order; stop services holding files open.

## Detection ideas
- Early-impact signals: access to backup catalogs, database files, hypervisor datastores before bulk file changes (`detection/sigma/backup_and_service_tampering.yml`).
- Sequential access pattern concentrated on high-value extensions (`.bak .sql .mdb .vmdk .docx .xlsx`) by one process.
- Canary files placed in high-value folders trigger first (`scripts/canary_monitor.py`).

## Mitigations
Segment backups, MFA on backup consoles, least-privilege on shares, canary/honeypot files, offline immutable copies.
