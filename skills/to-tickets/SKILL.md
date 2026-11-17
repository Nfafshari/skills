---
name: to-tickets
description: Break a plan, ADR, or the current conversation into tracer-bullet vertical slices, each declaring its blocking edges, and publish them as Linear issues in the ADR's Linear project with native "blocked by" relations.
disable-model-invocation: true
---

# To Tickets

Break a plan, ADR, or conversation into a set of **tickets**: tracer-bullet vertical slices, each declaring the tickets that **block** it. Each ticket becomes a Linear issue.

Write ticket titles and bodies through the **my-skills:unslop** skill.

## Process

### 1. Gather context

Work from whatever is already in the conversation context. If the user passes a reference (a plan in `docs/plans/`, an ADR in `docs/adr/`, or a Linear URL) as an argument, read its full body. If it's a plan, also read the ADR it links.

### 2. Explore the codebase (optional)

If you have not already explored the codebase, do so to understand the current state of the code. Ticket titles and descriptions should use the vocabulary in `docs/glossary.md`, and respect ADRs in the area you're touching.

Look for opportunities to prefactor the code to make the implementation easier. "Make the change easy, then make the easy change."

### 3. Draft vertical slices

Break the work into **tracer bullet** tickets.

<vertical-slice-rules>

- Each slice cuts a narrow but COMPLETE path through every layer (UI, logic, data, tests): vertical, NOT a horizontal slice of one layer
- Inside each slice, the UI comes first with stubbed data, then the logic behind the interface the UI calls, then the data that replaces the stubs
- A completed slice is demoable or verifiable on its own
- Each slice is sized to fit in a single fresh context window
- Any prefactoring should be done first

</vertical-slice-rules>

Give each ticket its **blocking edges**: the other tickets that must complete before it can start. A ticket with no blockers can start immediately.

**Wide refactors are the exception to vertical slicing.** A **wide refactor** is one mechanical change (rename a column, retype a shared symbol) whose **blast radius** fans across the whole codebase, so a single edit breaks thousands of call sites at once and no vertical slice can land green. Don't force it into a tracer bullet; sequence it as **expand–contract**. First expand: add the new form beside the old so nothing breaks. Then migrate the call sites over in batches sized by blast radius (per package, per directory), each batch its own ticket blocked by the expand, keeping CI green batch to batch because the old form still exists. Finally contract: delete the old form once no caller remains, in a ticket blocked by every migrate batch. When even the batches can't stay green alone, keep the sequence but let them share an integration branch that all block a final integrate-and-verify ticket; green is promised only there.

### 4. Quiz the user

Present the proposed breakdown as a numbered list. For each ticket, show:

- **Title**: short descriptive name
- **Blocked by**: which other tickets (if any) must complete first
- **What it delivers**: the end-to-end behaviour this ticket makes work

Ask the user:

- Does the granularity feel right? (too coarse / too fine)
- Are the blocking edges correct: does each ticket only depend on tickets that genuinely gate it?
- Should any tickets be merged or split further?

Iterate until the user approves the breakdown.

### 5. Find the Linear project

Read the `## Linear` section of the repo's `CLAUDE.md` for the team. If the section is missing, or the Linear tools aren't available, tell the user to run `/setup-project`. Offer to write the approved tickets as a checklist in the plan note under `## Tickets` instead, and stop.

The issues go in the Linear project of the ADR the work carries out. Read the URL from the ADR's `linear:` frontmatter field.

- If the ADR has no project yet, offer to create it: the ADR title as the name, the ADR file path in the description. Then put the project URL in the ADR's `linear:` field.
- If the work carries out no ADR, ask the user which existing project to use, or whether to create the issues with no project.

### 6. Publish the tickets to Linear

Create one issue per ticket in dependency order (blockers first), so each ticket's `blockedBy` can name real issue identifiers. Use Linear's native "blocked by" relation, not text in the body. Use the team's default status and add no labels.

Then add a `## Tickets` section to the plan note, one line per issue: its identifier, title, and URL, in dependency order. Put the project URL in the plan's `linear:` field if it's empty.

Work the **frontier**: any ticket whose blockers are all done. For a purely linear chain that means top to bottom.

Do NOT close or modify any parent issue.

<issue-template>

## What to build

The end-to-end behaviour this ticket makes work, from the user's perspective, not layer-by-layer implementation.

## Acceptance criteria

- [ ] Criterion 1
- [ ] Criterion 2

## Context

Plan: `docs/plans/<feature-slug>.md`. ADR: `docs/adr/NNNN-slug.md`.

</issue-template>

Avoid specific file paths or code snippets in the ticket body, apart from the plan and ADR paths under Context: they go stale fast. Exception: if a prototype produced a snippet that encodes a decision more precisely than prose can (state machine, reducer, schema, type shape), inline it and note briefly that it came from a prototype. Trim to the decision-rich parts, not a working demo, just the important bits.

Adapted from mattpocock/skills by Matt Pocock, MIT License.
