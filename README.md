# AI-Enabled Ransomware: Defensive Research (RedKross Milestone Task 3)

**Researcher:** Imran Gulam Kadir Khan (Student ID 2401) | **Program:** Cybersecurity Malware Research Internship, RedKross Research Foundation

> Ethics notice: this repository contains **analysis, detection content and safe simulations only**. It has no functional malware, no encryption/payload code, no credentials and no samples. All work was done on paper and in isolated lab context.

## Overview
Four assigned topics on how AI/LLMs could change ransomware operations, and how defenders detect them:

| # | Topic | Real-world evidence | Status |
|---|-------|--------------------|--------|
| 1 | Context-Aware AI Ransomware | PromptLock PoC (ESET 2025), NYU "Ransomware 3.0" | Partly real / mostly conceptual |
| 2 | Target-Priority Ransomware | File/extension/process prioritisation in LockBit, BlackCat, Conti | Prioritisation real, AI scoring conceptual |
| 3 | AI Negotiation Bot Ransomware | Leaked Conti chats; reports of AI-assisted negotiation panels | Assisted real (verify), autonomous conceptual |
| 4 | Encryption-Speed Adaptive Ransomware | Intermittent/partial encryption in LockBit, BlackCat, Play | Partial encryption real, AI adaptation conceptual |

## Architecture
```
 Research inputs (vendor reports, papers, MITRE ATT&CK)
        |
        v
 topics/   -> behaviour, execution flow, kill chain per topic
 docs/     -> unified kill chain, MITRE mapping, defensive guide, references
 iocs/     -> behavioural indicators (no sample hashes claimed unverified)
 detection/-> YARA (static) + Sigma (log/behaviour) rules
 scripts/  -> safe tools: entropy scanner, canary-file monitor, rule tester
```

## Repo layout
- `topics/01..04_*.md` per-topic technical research
- `docs/kill_chain.md`, `docs/mitre_mapping.md`, `docs/defensive_recommendations.md`, `docs/references.md`
- `iocs/iocs.md`
- `detection/yara/*.yar`, `detection/sigma/*.yml`
- `scripts/entropy_scanner.py`, `scripts/canary_monitor.py`

## Labelling convention
Each topic marks content as **[REAL]** (documented in the wild or published PoC) or **[CONCEPTUAL]** (hypothetical, reasoned from known techniques).

## How to use safely
Run scripts only on test directories you own. They only read files or watch for changes; nothing is encrypted, deleted or sent anywhere.
