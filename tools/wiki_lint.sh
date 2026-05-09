#!/usr/bin/env bash
set -euo pipefail

echo "== Wiki pages without frontmatter =="
find wiki -name '*.md' -not -name 'log.md' -print0 |
  while IFS= read -r -d '' file; do
    first_line="$(head -n 1 "$file")"
    if [ "$first_line" != "---" ]; then
      echo "$file"
    fi
  done

echo
echo "== TODO / needs-review markers =="
rg -n "TODO|needs-review|Open Questions|FIXME" wiki || true

echo
echo "== Recent log entries =="
rg '^## \[' wiki/log.md | tail -10 || true
