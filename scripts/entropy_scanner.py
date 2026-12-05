#!/usr/bin/env python3
"""Safe detection helper: reports high-entropy files and, with --chunks, files where only
some chunks are high entropy (partial/intermittent encryption). Read-only; never modifies files."""
import argparse, math, os
from collections import Counter

def entropy(b: bytes) -> float:
    if not b: return 0.0
    n = len(b)
    return -sum(c/n * math.log2(c/n) for c in Counter(b).values())

def scan_file(path, chunk=4096, max_chunks=256):
    ents = []
    try:
        with open(path, 'rb') as f:
            for _ in range(max_chunks):
                d = f.read(chunk)
                if not d: break
                ents.append(entropy(d))
    except OSError:
        return None
    return ents

def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('directory')
    ap.add_argument('--threshold', type=float, default=7.5)
    ap.add_argument('--chunks', action='store_true', help='flag mixed low/high entropy (partial encryption)')
    a = ap.parse_args()
    for root, _, files in os.walk(a.directory):
        for name in files:
            p = os.path.join(root, name)
            e = scan_file(p)
            if not e: continue
            avg = sum(e)/len(e)
            high = sum(1 for x in e if x >= a.threshold)
            if avg >= a.threshold:
                print(f'[HIGH-ENTROPY] {p} avg={avg:.2f}')
            elif a.chunks and len(e) > 4 and 0 < high < len(e):
                print(f'[MIXED/PARTIAL?] {p} high_chunks={high}/{len(e)}')
            # note: compressed formats (zip, jpg, mp4) are naturally high entropy; review manually

if __name__ == '__main__':
    main()
