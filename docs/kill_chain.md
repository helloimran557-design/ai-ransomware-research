# Unified Kill Chain (AI-Enabled Ransomware)

| Stage | Typical activity | AI-related twist (REAL / CONCEPTUAL) | Defender control |
|---|---|---|---|
| Reconnaissance | Target selection | LLM-assisted OSINT [CONCEPTUAL/early reports] | Reduce public exposure |
| Initial access | Phishing, exposed RDP/VPN, vuln exploitation | AI-written lures [REAL] | MFA, patching, mail filtering |
| Execution | Loader runs | Prompt-driven script generation [REAL PoC] | App control, EDR |
| Discovery | Host/share/AD enumeration | Context-aware decisions [PoC] | Log AD queries |
| Prioritisation | Choose files/hosts | AI scoring [CONCEPTUAL] | Canary files, segmentation |
| Defence evasion | Kill AV, delete logs | Adaptive evasion [CONCEPTUAL] | Tamper protection |
| Exfiltration | Data theft (double extortion) | Value-ranked data [CONCEPTUAL] | DLP, egress control |
| Impact | Encryption, shadow copy deletion | Adaptive speed [CONCEPTUAL] | Immutable backups |
| Extortion | Note and negotiation | AI negotiation bot [partly real] | IR + legal playbook |
