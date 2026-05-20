#!/usr/bin/env bash
# Service session-end hook
# Trims session log to last 20 entries

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
LOG="$ROOT/.claude/session-log.md"

[ -f "$LOG" ] || exit 0

count=$(grep -c "^## Session" "$LOG" 2>/dev/null || echo 0)

if [ "$count" -gt 20 ]; then
  python3 -c "
import re
content = open('$LOG').read()
blocks = re.split(r'(?=^## Session)', content, flags=re.MULTILINE)
blocks = [b for b in blocks if b.strip()]
trimmed = blocks[-20:]
open('$LOG', 'w').write('\n'.join(trimmed))
print('Session log trimmed to 20 entries')
"
fi
