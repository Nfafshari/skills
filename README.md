# my-skills

Private Claude Code plugin holding skills I like.

## Install

```
/plugin marketplace add Nfafshari/skills
/plugin install my-skills@nfafshari-skills
```

After pushing new skills: `/plugin marketplace update nfafshari-skills`

## Adding a skill

Create `skills/<skill-name>/SKILL.md`:

```markdown
---
name: skill-name
description: What it does and when Claude should use it.
---

Instructions...
```

Supporting files (scripts, references, templates) go alongside `SKILL.md` in the same folder.

## Skills

| Skill | What it does |
|---|---|
| `my-workflow` | How I build software: when to ask, docs as an Obsidian vault, vertical slices UI first, deep data flows, Linear. |
| `setup-project` | Connects a repo to a Linear team and records it in the repo's `CLAUDE.md`. User-invoked. |
| `grilling` | Interviews you about a plan in rounds of numbered questions, each with a recommended answer. From Matt Pocock. |
| `grill-with-docs` | Runs `grilling` and `domain-modeling` together. From Matt Pocock. |
| `domain-modeling` | Challenges terms and writes `docs/glossary.md` and ADRs as you design. Adapted from Matt Pocock. |
| `codebase-design` | Vocabulary for deep modules, seams, and adapters, plus "design it twice". From Matt Pocock. |
| `frontend-design` | Visual direction that avoids generated-looking UI: real references from the web, your likes and dislikes, a plan in `docs/design.md`, then build and critique. Adapted from Anthropic. |
| `interface-design` | Product UI such as dashboards, app screens, and settings: intent, the product's world, hierarchy, tokens, states, and checks before showing. Adapted from Damola Akinleye. |
| `design-eng` | Interaction and motion polish: when to animate, easing, durations, springs, press states, popovers. |
| `break-ui` | Feeds UI realistic worst-case data behind a dev-only toggle and reports what broke, with fixes. |
| `learn-taste` | Turns your design corrections into rules with reasons in `docs/design.md`, or into lint checks. User-invoked. |
| `web-design-guidelines` | Reviews UI code against about 100 rules on accessibility, focus, forms, motion, typography, and performance, and offers lint rules for repeat findings. Adapted from Vercel. |
| `prototype` | Throwaway prototype to answer a logic or UI question. From Matt Pocock. |
| `to-plan` | Turns the conversation into a plan note in `docs/plans/`. User-invoked. Adapted from Matt Pocock's `to-spec`. |
| `to-tickets` | Breaks a plan into vertical slices and creates Linear issues with "blocked by" relations. User-invoked. Adapted from Matt Pocock. |
| `wayfinder` | Plans work too big for one session as a map of decision tickets in Linear, then resolves them one at a time. User-invoked. Adapted from Matt Pocock. |
| `implement` | Builds one Linear issue as a slice, UI first, with TDD at the seams, then verifies, reviews, and commits. Moves the issue through In Progress, In Review, and Done. Adapted from Matt Pocock. |
| `tdd` | Red to green loop at agreed seams, what makes a good test, when to mock, and regression tests for bugs. Adapted from Matt Pocock and pstack. |
| `diagnosing-bugs` | Six phases for hard bugs: build a feedback loop that goes red, minimise, rank hypotheses, instrument, fix at the root, clean up. Adapted from Matt Pocock. |
| `quick-validate` | Reviews a diff in two parallel subagents: Standards against the repo's written rules and a code smell baseline, Spec against the Linear issue, plan, and ADR. Adapted from Matt Pocock's `code-review`. |
| `pr` | PR body with a summary visual, before and after evidence, how to test, and merge danger, plus a `Fixes` line for Linear. Adapted from Matt Pocock. |
| `blast-radius` | Finds what a change could break beyond the diff and proves the one fact its safety depends on by running code. User-invoked. Adapted from pstack. |
| `setup-pre-commit` | Husky and lint-staged with Prettier, lint, typecheck, and tests on every commit. User-invoked. Adapted from Matt Pocock. |
| `research` | Background agent reads primary sources and writes a note in `docs/research/`. Adapted from Matt Pocock. |
| `architect` | Sketches two shapes for a change before code, recommends one, and lets you pick. User-invoked. Adapted from pstack. |
| `in-your-own-words` | Restates your goals and the problem in its own words. User-invoked. From pstack. |
| `typescript-best-practices` | TypeScript rules and examples: discriminated unions, branded types, no `as` casts, boundary parsing. From pstack. |
| `principle-*` | Thirteen short principles the agent loads when they apply: foundational thinking, model the domain, experience first, sequence verifiable units, type system discipline, boundary discipline, test behavior, subtract before you add, prove it works, encode lessons in structure, fix root causes, attack the premise, minimize reader load. From pstack. |
| `no-comments` | Spawns the `comment-sicko` agent to strip comments from a diff, then fixes the workarounds they excused. User-invoked. From pstack. |
| `create-verification-skill` | Generates a project skill with a feature map and an app driver, so the agent can prove each slice works. User-invoked. Adapted from pstack. |
| `handoff` | Writes the session as a handoff file a fresh session can pick up, pointing to plans, ADRs, and Linear instead of repeating them. Adapted from Matt Pocock. |
| `recall` | Rebuilds your context on a topic from past sessions, Linear, git, and `docs/`, as a short brief with the next move. User-invoked. Adapted from pstack. |
| `ketchup` | Catches you up on everything since your last message and lists each decision waiting on you. User-invoked. Adapted from pstack. |
| `bro` | Re-explains the last message in plain words with the project's terms. User-invoked. Adapted from pstack and Matt Pocock. |
| `retro` | Reviews a session and proposes fixes to the repo and the skills, checks before prose. User-invoked. Adapted from Matt Pocock and pstack. |
| `correct` | Finds mistakes agents keep repeating and makes each impossible, proving every new check on a real past mistake. User-invoked. Adapted from pstack. |
| `writing-for-agents` | How to write skills and `CLAUDE.md`: descriptions, context cost, steps with clear done conditions, moving reference out of the main file. From Matt Pocock. |
| `unslop` | Cuts AI tells from replies and docs. Adapted from pstack. |
| `ponytail` | Lazy senior dev mode: the smallest complete change, no unrequested abstractions, a test for non-trivial logic. Levels lite, full, ultra. From [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) (MIT). |
| `learn-topic` | Multi-session course on a topic: mission, lessons, reference sheets, learning records. Adapted from Matt Pocock's `teach`. |
| `explain-code` | Plain explanation of how and why code in this repo works, with step-by-step diagrams. Adapted from pstack's `teach`. |
| `excalidraw` | Writes a diagram as an Obsidian Excalidraw drawing. Offered by `explain-code` and `learn-topic`. |
| `how` | Explores the codebase to explain how a subsystem works. Used by `explain-code`. From pstack. |
| `why` | Reads commits and PRs to explain why code is the way it is. Used by `explain-code`. From pstack. |

## Hook

`hooks/session-start.sh` runs at session start, resume, `/clear`, and after compaction. It adds the text of `unslop`, `my-workflow` and `ponytail` to the context, about 3,000 tokens, so all three apply in every session without being invoked. `ponytail` applies only when code is written, changed or reviewed.

Each skill is its own hook command. Claude Code saves hook output over its size cap to a file and passes only a 2 KB preview to the model, so one combined output of all three skills never arrived whole. `hooks/check-size.sh` fails when a skill grows past 9,000 bytes, and CI runs it on every pull request. Run it before you lengthen one of these three skills.

`hooks/deny-ask-user-question.sh` is a PreToolUse hook that denies every `AskUserQuestion` call, so agents ask design decisions as a grilling round in chat, as `my-workflow` says. It also blocks the Claude app's own multiple-choice cards.

`hooks/route-skills.sh` is a UserPromptSubmit hook. On every prompt it tells Claude to look for a fitting my-skills skill first and to prefer it over another skill or built-in command with the same job. It also names the skills whose trigger words appear in the prompt, from a table in the script. `hooks/test-route-skills.sh` checks the table against sample prompts, and CI runs it. Add a row there when a skill keeps going unused.
