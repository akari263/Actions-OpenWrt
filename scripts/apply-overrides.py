#!/usr/bin/env python3
"""Apply package/config overrides to an OpenWrt .config file.

Usage: apply-overrides.py [config] [overrides-list]
Defaults: d2550.config, d2550-overrides.list
"""
import re
import sys

CONFIG = sys.argv[1] if len(sys.argv) > 1 else 'd2550.config'
LIST = sys.argv[2] if len(sys.argv) > 2 else 'd2550-overrides.list'
SYM = re.compile(r'^(?:# )?(CONFIG_[A-Za-z0-9_.+-]+?)(?:=| is not set$)')


def symbol(line):
    m = SYM.match(line)
    return m.group(1) if m else None


def main():
    targets = {}
    deletes = set()
    for raw in open(LIST, encoding='utf-8'):
        item = raw.rstrip('\n').rstrip('\r')
        if not item.strip():
            continue
        if item.startswith('DEL '):
            deletes.add(item[4:].strip())
            continue
        sym = symbol(item)
        if sym is None:
            raise SystemExit('bad override line: %r' % item)
        targets[sym] = item

    lines = open(CONFIG, encoding='utf-8').read().splitlines()
    out = []
    for line in lines:
        sym = symbol(line)
        if sym is not None and (sym in targets or sym in deletes):
            continue
        out.append(line)
    for sym in sorted(targets):
        out.append(targets[sym])

    with open(CONFIG, 'w', encoding='utf-8', newline='\n') as fh:
        fh.write('\n'.join(out) + '\n')
    print('applied %d overrides, %d deletions to %s' % (len(targets), len(deletes), CONFIG))


if __name__ == '__main__':
    main()
