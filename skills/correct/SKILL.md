---
name: correct
description: Find the mistakes agents keep repeating in this repo and make each one impossible. Tries architecture first, then types, then a lint whose error names the fix, then a test, and docs last. Proves each check fails on a real past mistake.
disable-model-invocation: true
---

# Correct

The user keeps correcting agents in this repo for the same mistakes. Change the repo so the next agent can't make them.

Assume every contributor is an agent that sees only the files it opened, copies the nearest example, and takes the shortest path that compiles. Design the repo so a change that looks right from one file is right for the whole repo.

Write the report through the **my-skills:unslop** skill.

## 1. Find the mistake classes

Read recent commits, reverts, review comments, PR threads, the repo's `CLAUDE.md`, the rules in `docs/design.md`, and recent session transcripts under `~/.claude/projects/<project>/`. Group the mistakes into classes. A class counts once it has happened twice.

## 2. Fix each class at the highest level that works

1. **Remove it with architecture.** Give each piece of state one owner and each task one supported way. Hide internals behind a module's `index.ts` so the wrong import fails. Replace lists kept in sync by hand with one source of truth. Delete old ways and dead code an agent would copy.
2. **Block it with types** so the bad state can't be written. The **my-skills:principle-type-system-discipline** skill has the patterns. If bad code still compiles, add a lint or CI check whose error names the file, type, or function to use instead. If the pattern is already common, fail only when a change adds more of it.
3. **Test the behavior.** Fix or delete any test that still passes when the behavior it checks breaks, or that fails when only the internals change.
4. **Write docs or agent rules last**, and only for judgement calls. Nothing fails when an agent skips them.

## 3. Show the plan

Show each class with its evidence, the level you picked, and why a higher level doesn't work. Ask in the format of the **my-skills:grilling** skill before changing anything, since a new module boundary or core type is the user's call.

## 4. Fix and prove

Fix the most frequent classes first, one commit each. Prove each new check fails on a real past mistake: revert to the bad code, or write it again, run the check, and show it fail. Run the same command locally and in CI. An exception goes on the offending line with a reason, an expiry date, and the user's approval.

## 5. Keep the rule table

Keep a `## Rules` table in the repo's `CLAUDE.md` that pairs each rule with what enforces it:

```markdown
| Rule | Enforced by |
| --- | --- |
| Import other modules only through their `index.ts` | `eslint` `no-restricted-imports` in `eslint.config.js` |
| Raised surfaces use `shadow-raised`, never a border | Prose only, docs/design.md |
```

When the user corrects you, fix the mistake and add the rule. If the rule was already there and nothing enforces it, that is a repeat: fix it at the highest level in the same change. Drop a rule once its mistake can't happen.

Adapted from pstack by Lauren Tan.
