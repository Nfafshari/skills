#!/bin/sh
# UserPromptSubmit hook. Names the my-skills skills whose trigger words appear in the prompt.
# Claude Code adds this hook's stdout to the context. Every prompt gets the preference line.
# shortcut: reads the prompt with sed because jq is not on every machine; a prompt with an escaped quote is cut there, so a later keyword can be missed.
prompt=$(sed -nE 's/.*"prompt"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)".*/\1/p' | tr '[:upper:]' '[:lower:]')
echo "my-skills: before you start, check the skill list for a my-skills skill that fits this task and load it with the Skill tool. When a my-skills skill and another skill or a built-in command cover the same job, use the my-skills one."

[ -n "$prompt" ] || exit 0

matches=$(
  while IFS='|' read -r skill pattern; do
    printf '%s\n' "$prompt" | grep -Eq "$pattern" && echo "- $skill"
  done <<'EOF'
diagnosing-bugs|\b(debug|diagnose|broken|bug|crash(es|ing)?|throws?|failing|regression|too slow)\b
quick-validate|\b(review|validate)\b.*\b(diff|branch|pr|change|changes|work)\b
blast-radius|what (could|would|might) (this|it) break|blast radius|safe to (merge|ship)
explain-code|\b(explain|teach me|walk me through|help me (really )?understand)\b
how|\bhow (does|do|is)\b.*\b(work|wired|flow)|where should .* live
why|\bwhy (does|did|do|is|are|was|were|we)\b
tdd|\btdd\b|test.first|red.green
research|\bresearch\b|look up the docs|find (out|sources)
prototype|\bprototype\b|mock ?up
domain-modeling|\b(glossary|adr|domain model|terminology)\b
codebase-design|deep module|\bseam\b|module (boundary|interface)
architect|\barchitect\b|sketch (the )?(types|signatures)
interface-design|\b(ui|screen|dashboard|settings page|component)\b
frontend-design|landing page|marketing (page|site)|\bredesign\b
break-ui|stress.test (the|this) (ui|screen|component)|edge cases? .*\b(ui|screen|component)\b|worst.case data
web-design-guidelines|accessib|\ba11y\b
design-eng|\b(animation|hover state|transition|polish)\b
recall|where (did )?i (leave|left) off|catch me up|recall my work
grilling|\bgrill\b|poke holes|stress.test (my|the|this) (plan|idea|design)
implement|\bnfa-[0-9]+\b|\bimplement\b
pr|pull request|\bpr (body|description)\b|open a pr
excalidraw|excalidraw|\bdiagram\b
writing-for-agents|\bskill\.md\b|claude\.md|agents\.md|(write|edit) a skill
setup-project|connect .*linear|set ?up linear
typescript-best-practices|\btypescript\b|\.tsx?\b
EOF
)
[ -n "$matches" ] || exit 0

echo "These my-skills skills match words in the prompt. Load each one that fits. Skip one that plainly does not fit."
echo "$matches"
