# Defensive Recommendations
1. 3-2-1 backups with an offline/immutable copy; test restores.
2. EDR with behavioural ransomware rules and tamper protection; do not depend on hashes.
3. Egress allow-listing: block unapproved LLM API endpoints and Tor from servers/workstations that do not need them.
4. Canary files in high-value shares, alerting on any modification.
5. Segmentation, least privilege, MFA on VPN, RDP, backup and hypervisor consoles.
6. Monitor recovery-inhibition commands (vssadmin, wmic shadowcopy, bcdedit, wbadmin).
7. Chunk-level entropy and rate-of-change monitoring to catch partial encryption.
8. IR playbook covering legal, insurance, negotiation and law enforcement.
9. User awareness for AI-written phishing.
