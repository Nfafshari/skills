---
name: to-plan
description: "Turn the current conversation into a plan note in docs/plans/: no interview, just synthesis of what you've already discussed."
disable-model-invocation: true
---

This skill takes the current conversation context and codebase understanding and produces a plan. Do NOT interview the user; just synthesize what you already know.

Write the plan through the **my-skills:unslop** skill so it reads easily.

## Process

1. Explore the repo to understand the current state of the codebase, if you haven't already. Use the vocabulary in `docs/glossary.md` throughout the plan, and respect any ADRs in `docs/adr/` in the area you're touching.

2. Sketch out the seams at which you're going to test the feature. Existing seams should be preferred to new ones. Use the highest seam possible. If new seams are needed, propose them at the highest point you can. The fewer seams across the codebase, the better - the ideal number is one.

Check with the user that these seams match their expectations.

3. Write the plan to `docs/plans/<feature-slug>.md` using the template below. Create `docs/plans/` if it doesn't exist. Show the user the path when done, and suggest `/to-tickets` to break it into Linear issues.

<plan-template>

---
type: plan
status: proposed
date: YYYY-MM-DD
tags: []
linear: <Linear project URL, when one exists>
---

# {Feature name}

Carries out [[NNNN-adr-slug]]. Touches [[module-note]].

## Problem Statement

The problem that the user is facing, from the user's perspective.

## Solution

The solution to the problem, from the user's perspective.

## User Stories

A LONG, numbered list of user stories. Each user story should be in the format of:

1. As an <actor>, I want a <feature>, so that <benefit>

<user-story-example>
1. As a mobile bank customer, I want to see balance on my accounts, so that I can make better informed decisions about my spending
</user-story-example>

This list of user stories should be extremely extensive and cover all aspects of the feature.

## UI

The screens and components the feature needs, and what each one calls. That list of calls is the interface the business logic must provide. The UI is built first, with stubbed data.

## Implementation Decisions

A list of implementation decisions that were made. This can include:

- The modules that will be built/modified
- The interfaces of those modules that will be modified
- Technical clarifications from the developer
- Architectural decisions
- Schema changes
- API contracts
- Specific interactions

Do NOT include specific file paths or code snippets. They may end up being outdated very quickly.

Exception: if a prototype produced a snippet that encodes a decision more precisely than prose can (state machine, reducer, schema, type shape), inline it within the relevant decision and note briefly that it came from a prototype. Trim to the decision-rich parts, not a working demo, just the important bits.

## Testing Decisions

A list of testing decisions that were made. Include:

- A description of what makes a good test (only test external behavior, not implementation details)
- Which modules will be tested
- Prior art for the tests (i.e. similar types of tests in the codebase)

## Out of Scope

A description of the things that are out of scope for this plan.

## Further Notes

Any further notes about the feature.

</plan-template>

Link the ADR the plan carries out and the module notes it touches with `[[wikilinks]]`. Leave out the "Carries out" link if no ADR applies.

Adapted from `to-spec` in mattpocock/skills by Matt Pocock, MIT License.
