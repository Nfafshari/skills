#!/bin/sh
# Checks that route-skills.sh names the right skills for sample prompts.
hook="$(dirname "$0")/route-skills.sh"
status=0

expect() {
  out=$(printf '{"session_id":"x","cwd":"/debug/review","prompt":"%s"}' "$1" | "$hook")
  for skill in $2; do
    printf '%s\n' "$out" | grep -qx -- "- $skill" || { echo "FAIL \"$1\": missing $skill" >&2; status=1; }
  done
  printf '%s\n' "$out" | grep -q "use the my-skills one" || { echo "FAIL \"$1\": missing the preference line" >&2; status=1; }
  [ -n "$2" ] || ! printf '%s\n' "$out" | grep -q '^- ' || { echo "FAIL \"$1\": expected no skills, got: $out" >&2; status=1; }
}

expect "The popup is broken after the last change" "diagnosing-bugs"
expect "Can you review my diff before I merge?" "quick-validate"
expect "What could this break in the dashboard?" "blast-radius interface-design"
expect "Why did we pick Dexie?" "why"
expect "How does the capture flow work?" "how"
expect "Implement NFA-156" "implement"
expect "Where did I leave off on the capture lifecycle?" "recall"
expect "Write the PR body" "pr"
expect "Add a test for parseDate in TypeScript" "typescript-best-practices"
expect "Thanks, looks good" ""
expect "Rename the variable" ""

[ $status -eq 0 ] && echo "ok   route-skills: all prompts routed"
exit $status
