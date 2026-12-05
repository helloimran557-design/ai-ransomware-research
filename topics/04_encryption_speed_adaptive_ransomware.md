# Topic 4: Encryption-Speed Adaptive Ransomware

## Definition
Ransomware that tunes how much of each file it encrypts (and how fast) to finish before defenders react, and to evade entropy-based detection.

## Evidence
- **[REAL]** Intermittent / partial encryption is widespread: LockBit 3.0 and Green, BlackCat/ALPHV (configurable modes such as full, fast, pattern-based), Play and others. Encrypting only chunks of large files cuts time dramatically while still making files unusable.
- **[CONCEPTUAL]** AI-driven adaptation: a model monitors CPU, disk I/O, EDR process telemetry and decides chunk size, thread count and pause intervals live.

## Execution flow
1. Read config (mode, chunk size, percentage).
2. Classify file by size/type; small files full, large files partial.
3. Multi-threaded writes with optional throttling.
4. In the conceptual variant: feedback loop adjusts parameters when detection signals appear.

## Detection ideas
- Whole-file entropy checks can miss partial encryption; use chunk-level entropy and header/size-change analysis (`scripts/entropy_scanner.py --chunks`).
- Rate-of-change: many files modified per minute by one process, new/rare extensions (`detection/sigma/mass_file_rename_extension.yml`).
- Canary files catch partial encryptors regardless of mode.
- Shadow copy / recovery inhibition (`detection/sigma/backup_and_service_tampering.yml`).

## Mitigations
Controlled folder access, EDR rollback features, rate-limit-based kill rules, immutable backups, rapid isolation playbooks.
