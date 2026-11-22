---
name: learn-taste
description: Turn a session's design corrections into rules, each with its reason, and write them to docs/design.md, a project skill, or a lint check. Use for /learn-taste after a design or UI session.
disable-model-invocation: true
---

# Learn taste

Every design correction the user makes is taste the agent didn't have. If nobody writes it down, the next session makes the same mistake and the user corrects it again. This skill finds those corrections, turns each into a rule with its reason, and writes it where the next agent will read it.

It writes rules and nothing else. It never changes component code, and it never adds a rule the user didn't express.

Write the report and the rules through the **my-skills:unslop** skill.

## Rules

1. **Only the user's taste.** Every rule traces back to something the user said, edited, or confirmed. Never add a rule because it seems like good practice. That is your taste, and your taste is what the user was correcting.
2. **Never invent a reason.** If the user gave none, propose one marked _inferred_ and get it confirmed before writing. A wrong reason is worse than none, because the next agent applies it to cases it doesn't fit.
3. **Propose, then stop.** Show every candidate and write only what the user approves. A wrong rule repeats in every future session, the same as the mistake would have.
4. **A check beats a sentence.** If a violation can be found by matching code, such as a banned value, a raw hex where a token belongs, or a forbidden property, propose a lint rule, a token restriction, or a test. The **my-skills:principle-encode-lessons-in-structure** skill has the reasoning.
5. **Write for an agent that wasn't here.** No "like we discussed" or "the card from earlier". Name the kind of component, the value, the token, and the file.

## Phase 1: Collect corrections

Read the current conversation from the first turn. If the user names earlier sessions, read their transcripts too. Claude Code keeps them as JSONL files under `~/.claude/projects/<project>/`.

Explicit corrections are the minority. Look for all five signals:

| Signal | Example | What it tells you |
| --- | --- | --- |
| Explicit correction | "No, semi-transparent shadow, not a border" | The rule, often with the reason |
| Silent edit | The user changed `duration: 400` to `200` in a file you wrote | Your default was wrong and their value is the rule. Find these in notices that a file changed outside your edits, or by diffing a file against what you last wrote |
| Repeated nudge | "Smaller." Then "Still too big." Then "Ok." | Your default was off by the total distance. Record where they landed |
| Revert or rejection | "Undo that", picking variant B over A, deleting something you added | What not to do. The reason is usually missing, so it goes to Phase 3's questions |
| Confirmed choice a fresh agent might miss | "Yes, keep the icon outside the button" | Record it only if a fresh agent would plausibly do otherwise |

For each one, capture the user's exact words or the diff, what you had done, what they wanted, and any reason they gave.

Skip what isn't taste: functional bugs, content specific to one screen, and corrections to your understanding of the task.

Done when every turn is read and every correction is listed with its quote or diff.

## Phase 2: Filter

Walk each correction through this tree:

```
Would a fresh agent building a DIFFERENT component in this repo make the same mistake?
├── No, it's a one-off for this page or campaign → Skipped
└── Yes
    ├── Does an existing rule cover it? Check docs/design.md, CLAUDE.md, and project skills.
    │   ├── Yes, and it says the same thing → The rule failed. Rewrite it stricter,
    │   │   with a number, a token, or "never", instead of adding a duplicate.
    │   ├── Yes, and it contradicts → Conflict. Show both and let the user pick.
    │   └── No → continue
    ├── Can matching code find a violation? → Check candidate.
    │   Keep a one-line rule too, so the reason is written down.
    └── Did the user say it applies to every project? → Ask where their global rules live.
        Otherwise it's a project rule.
```

Done when each correction ends as Skipped, Rewrite, Conflict, Check candidate, or a rule to generalize.

## Phase 3: Generalize and find the reason

Pick the narrowest level that would have prevented the mistake on the next, different component:

| Level | Example | Verdict |
| --- | --- | --- |
| Instance | "The pricing card gets a shadow, not a border" | Too narrow. It only protects this card |
| Class | "Raised surfaces, such as cards, popovers, and menus, separate from the background with `shadow-raised`, never a solid border" | Write this |
| Universal | "Never use borders" | Too broad. It breaks inputs, dividers, and tables |

The same correction on two different components is evidence for the class level. If two levels both seem right, ask.

Write the rule strictly: values and token names from this codebase, "always" or "never", not "prefer" or "try to". Use softer wording only when the user framed it as a preference.

Then the reason. Use the user's words when they gave one. Otherwise write your best guess, mark it _inferred_, and put it in the questions.

Test each rule before proposing it. Read only the rule and its reason, then picture the original task. Would an agent that knows nothing else produce what the user wanted? If it could still produce the wrong version, add the value, the token, or the exception.

Done when each kept rule has a level and a reason marked as the user's or _inferred_.

## Phase 4: Decide where it goes

```
Check candidate?
├── Yes → a lint rule, token restriction, or test, plus a one-line rule in docs/design.md
└── No
    ├── Is the docs/design.md section for this over about 40 lines, AND relevant to only
    │   some tasks? Motion rules don't matter when building a settings form.
    │   └── Yes → move the section into a project skill, and leave a one-line pointer
    └── Default → docs/design.md under ## Rules, in the matching section:
        Surfaces · Color · Typography · Spacing and layout · Motion · Interaction · Copy
```

Create the section if it's missing. If `docs/design.md` doesn't exist, create it with the frontmatter from the **my-skills:frontend-design** skill.

Make sure agents read it. If the repo's `CLAUDE.md` doesn't point to `docs/design.md`, propose adding: `Before building or changing UI, read docs/design.md.`

Entry format:

```md
### Surfaces

- **Raised surfaces, such as cards, popovers, and menus, use `shadow-raised`, never a solid border.**
  Why: a solid border makes a raised surface look flat and heavy. A semi-transparent shadow separates it from the background and works in both themes.
  <!-- 2026-11-12: "no, semi-transparent shadow, not a border" -->
```

The comment holds the date and the user's words. When a later correction conflicts, it shows which rule is newer and what the user said.

## Phase 5: Report and stop

Show the report below, then stop.

## Phase 6: Write on approval

Write only the approved items, and show the diff of `docs/design.md` and any skill or config file. For a check, add it and run it across the codebase. If it flags existing code, report the count and ask whether to make it a warning or fix the violations. Never fix them without asking, since that changes component code.

## Report format

### Rules to add

| # | You said | Rule | Why | Where |
| --- | --- | --- | --- | --- |
| 1 | "no, semi-transparent shadow, not a border" | Raised surfaces use `shadow-raised`, never a solid border | Solid borders look flat and heavy, and shadows work in both themes | docs/design.md, Surfaces |
| 2 | Changed `duration: 400` to `200` in `Dropdown.tsx` | Dropdowns open in 200ms | _inferred:_ 400ms felt slow on a menu opened many times a day | docs/design.md, Motion |

### Needs your answer

Each _inferred_ reason, each unclear level, and each global-or-project question. One line each, in the format of the **my-skills:grilling** skill.

### Conflicts

The existing rule, the new correction, and which one you'd keep.

### Make it a check

Each check candidate with its exact config or test, and what it would flag in the current codebase.

### Skipped

One line per skipped correction and why, so the user can override.

End with: "Say `write all` or `write 1, 3`, and answer the questions above."

If the session had no design corrections, say so in one line. That is a good result.

`/learn-taste prune` reads `docs/design.md` and proposes merges for duplicates, fixes for contradictions, and stricter wording for vague rules. The same propose-then-stop rule applies.
