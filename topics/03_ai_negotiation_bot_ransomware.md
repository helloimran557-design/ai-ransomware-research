# Topic 3: AI Negotiation Bot Ransomware

## Definition
Use of an LLM chatbot to handle victim chat, pressure tactics and price negotiation on a leak/negotiation portal.

## Evidence
- **[REAL]** Human-run negotiation portals are standard (Conti, LockBit, Black Basta). Leaked Conti and Black Basta chats show scripted negotiation playbooks, discount tactics and deadlines.
- **[REAL, verify before citing]** Security press/vendor reports in 2025 describe some RaaS groups (e.g. Global Group) adding AI-assisted negotiation panels. Cite only after confirming the primary source in your references.
- **[CONCEPTUAL]** Fully autonomous bots that profile victim revenue/insurance, set price and escalate threats without humans.

## Workflow
1. Victim opens the portal using a unique ID from the ransom note.
2. Bot greets in victim's language, explains "proof" and deadline.
3. Bot answers questions, counter-offers within operator-set limits, escalates to a human for edge cases.
4. Operator receives summaries and payment status.

## Defender impact
- Lower cost for attackers: more victims negotiated in parallel, multilingual, 24/7.
- Negotiation text may show LLM artefacts (consistent tone, instant replies), useful for threat-intel and for negotiators.
- Defensive use: negotiators and IR teams should not rely on reply timing or style to judge actor skill.

## Detection and response
- Block/monitor Tor and known portal domains at egress (indicator list in `iocs/iocs.md`).
- Ransom-note string rule (`detection/yara/ransom_note_strings.yar`).
- IR playbook: preserve chats, involve legal and law enforcement, check sanctions exposure before any payment decision.

## Mitigations
Ransomware-specific IR retainer, decision tree on payment, cyber-insurance contacts, tested restoration so negotiation is not the only option.
