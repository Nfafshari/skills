#!/bin/sh
# Fails when a skill printed at session start is too big to reach the context whole.
# Claude Code saves larger hook output to a file and shows only a 2 KB preview.
limit=9000
dir="$(dirname "$0")"
status=0
for skill in unslop my-workflow ponytail; do
  size=$("$dir/session-start.sh" "$skill" | wc -c | tr -d ' ')
  if [ "$size" -gt "$limit" ]; then
    echo "FAIL $skill: $size bytes, over the $limit byte limit. Shorten the skill." >&2
    status=1
  else
    echo "ok   $skill: $size bytes"
  fi
done
exit $status
