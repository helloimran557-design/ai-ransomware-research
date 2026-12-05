#!/usr/bin/env python3
"""Safe canary (honeypot) file monitor. Creates harmless decoy files in a folder YOU choose and
alerts if any is modified, renamed or deleted. Polling only; no encryption, no network."""
import argparse, hashlib, os, time

DECOYS = ['_canary_finance.xlsx', '_canary_backup.bak', '_canary_notes.docx']

def sha(p):
    try:
        with open(p, 'rb') as f: return hashlib.sha256(f.read()).hexdigest()
    except OSError:
        return None

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('folder', help='test folder you own')
    ap.add_argument('--interval', type=float, default=2.0)
    a = ap.parse_args()
    base = {}
    for d in DECOYS:
        p = os.path.join(a.folder, d)
        if not os.path.exists(p):
            with open(p, 'w') as f: f.write('canary decoy - do not edit\n')
        base[p] = sha(p)
    print('Monitoring', list(base))
    while True:
        for p, h in base.items():
            if sha(p) != h:
                print(f'[ALERT] canary changed/removed: {p} (possible ransomware activity)')
                base[p] = sha(p)
        time.sleep(a.interval)

if __name__ == '__main__':
    main()
