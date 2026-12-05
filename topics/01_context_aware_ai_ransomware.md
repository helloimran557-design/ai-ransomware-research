# Topic 1: Context-Aware AI Ransomware

## Definition
Ransomware that uses an LLM (local or remote) to inspect the host (OS, files, users, installed software) and decide what to do, instead of following a fixed script.

## Evidence
- **[REAL]** PromptLock: first publicly reported AI-powered ransomware PoC (ESET, Aug 2025). Written in Go, calls a locally hosted open-weight model (gpt-oss:20b) through the Ollama API and asks it to generate Lua scripts for enumeration, exfiltration and encryption. Later attributed to NYU Tandon researchers as "Ransomware 3.0", an academic experiment, not a campaign.
- **[CONCEPTUAL]** Fully autonomous context adaptation (choosing victim-specific tactics, evading specific EDR) has not been shown in real attacks.

## Execution flow (PoC-level, high level only)
1. Initial foothold (assumed, any common vector).
2. Host recon: OS, user, file listing, sensitive-content heuristics.
3. Recon summary is sent in a prompt to an LLM endpoint (local Ollama or remote API).
4. LLM returns task scripts; the loader runs them via an embedded interpreter.
5. Files are selected, exfiltrated and encrypted; ransom note is generated using host context.

## What is new for defenders
- Payload differs on every run (polymorphic by generation), so hash/static signatures degrade.
- Network artefact: HTTP calls to LLM endpoints (e.g. port 11434, `/api/generate`, `/api/chat`) from unusual processes.
- Embedded interpreter + prompt strings inside the binary.

## Detection ideas
- Static: YARA for prompt/API strings and embedded Lua interpreter combined with file-enumeration strings (`detection/yara/ai_ransomware_generic.yar`).
- Network: non-browser, non-developer process connecting to Ollama/LLM API hosts (`detection/sigma/llm_api_from_suspicious_process.yml`).
- Behaviour: process spawns interpreter, enumerates many user files, then high-entropy writes (`scripts/entropy_scanner.py`).

## Mitigations
Egress filtering and allow-listing of LLM API destinations, EDR behavioural rules rather than hash IOCs, application control, immutable backups.
