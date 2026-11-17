#!/bin/sh
# Adds the unslop and my-workflow skills to the context at session start.
# Claude Code adds a SessionStart hook's stdout to the context.
root="${CLAUDE_PLUGIN_ROOT:-$(dirname "$0")/..}"

# Print a SKILL.md without its YAML frontmatter.
body() {
  awk 'NR == 1 && $0 == "---" { fm = 1; next } fm && $0 == "---" { fm = 0; next } !fm' "$1"
}

echo "The my-skills plugin loaded these two skills for this session. Follow them in every reply. Apply the my-workflow parts only when the work involves them, such as a code project or Linear."
echo
body "$root/skills/unslop/SKILL.md"
echo
body "$root/skills/my-workflow/SKILL.md"
