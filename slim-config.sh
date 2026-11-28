#!/bin/bash
# Disable OpenClash and the full SSR Plus package set from the generated .config
# Usage: slim-config.sh [path/to/.config]
set -e

CONFIG="${1:-openwrt/.config}"
[ -f "$CONFIG" ] || { echo "slim-config: $CONFIG not found" >&2; exit 1; }

python3 - "$CONFIG" <<'PY'
import re
import sys

path = sys.argv[1]
pattern = re.compile(
    r'^(CONFIG_(?:DEFAULT_|PACKAGE_)?(?:'
    r'luci-app-openclash|'
    r'luci-app-ssr-plus[^=]*|'
    r'luci-i18n-ssr-plus-zh-cn|'
    r'shadowsocksr-libev-ssr-(?:local|redir)'
    r'))=y$'
)

removed = []
with open(path, 'r', encoding='utf-8', errors='surrogateescape') as f:
    lines = f.readlines()

with open(path, 'w', encoding='utf-8', errors='surrogateescape') as f:
    for line in lines:
        stripped = line.rstrip('\n')
        m = pattern.match(stripped)
        if m:
            f.write('# %s is not set\n' % m.group(1))
            removed.append(m.group(1))
        else:
            f.write(line)

print('slim-config: disabled %d package(s)' % len(removed))
for name in removed:
    print('  - %s' % name)
PY
