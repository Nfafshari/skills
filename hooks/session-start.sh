#!/bin/sh
# Prints one skill for the SessionStart hook: session-start.sh unslop | my-workflow | ponytail.
# One skill per hook command keeps each output under Claude Code's hook output cap. Output over it
# is saved to a file and only a 2 KB preview reaches the context. check-size.sh enforces the cap.
root="${CLAUDE_PLUGIN_ROOT:-$(dirname "$0")/..}"

case "$1" in
  unslop) echo "The my-skills plugin loaded unslop for this session. Follow it in every reply." ;;
  my-workflow) echo "The my-skills plugin loaded my-workflow for this session. Apply it when the work involves it, such as a code project or Linear." ;;
  ponytail) echo "The my-skills plugin loaded ponytail for this session. Apply it whenever you write, change or review code." ;;
  *) echo "session-start.sh: unknown skill '$1'" >&2; exit 1 ;;
esac
echo

awk 'NR == 1 && $0 == "---" { fm = 1; next } fm && $0 == "---" { fm = 0; next } !fm' "$root/skills/$1/SKILL.md"
