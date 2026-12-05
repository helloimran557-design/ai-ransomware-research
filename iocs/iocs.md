# Indicators (behavioural; no unverified hashes)
Note: AI-generated payloads change every run, so behavioural indicators are more reliable than hashes. Fill in vendor-published hashes from ESET's PromptLock report only after verifying them.

## Network
- Connections to `*:11434` (Ollama default) or paths `/api/generate`, `/api/chat` from non-developer hosts
- Traffic to public LLM API domains from servers with no business need
- Tor/.onion negotiation portals referenced in ransom notes

## Host
- `vssadmin delete shadows /all /quiet`, `wmic shadowcopy delete`, `bcdedit /set {default} recoveryenabled no`, `wbadmin delete catalog`
- Service stops for SQL, backup and hypervisor services
- Mass rename/new extension on many files in minutes; README/restore-files notes in many folders
- `wevtutil cl` log clearing
- Embedded interpreter (Lua) or large prompt text strings in a Go binary
