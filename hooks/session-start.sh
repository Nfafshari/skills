#!/bin/sh
# Adds the unslop, my-workflow and ponytail skills to the context at session start.
# Claude Code adds a SessionStart hook's stdout to the context.
root="${CLAUDE_PLUGIN_ROOT:-$(dirname "$0")/..}"

# Print a SKILL.md without its YAML frontmatter.
body() {
  awk 'NR == 1 && $0 == "---" { fm = 1; next } fm && $0 == "---" { fm = 0; next } !fm' "$1"
}

echo "The my-skills plugin loaded these three skills for this session. Follow unslop in every reply. Apply my-workflow only when the work involves it, such as a code project or Linear. Apply ponytail whenever you write, change or review code."
echo
body "$root/skills/unslop/SKILL.md"
echo
body "$root/skills/my-workflow/SKILL.md"
echo
body "$root/skills/ponytail/SKILL.md"
