---
name: pr
description: Write a pull request body with a summary visual, before and after evidence, steps to test it, and the merge danger. Use whenever you write a PR body or open a PR.
metadata:
  credits:
    skill: show-me
    author: Dex Horthy
    organisation: Humanlayer
    url: "https://github.com/humanlayer/skills/blob/main/plugins/show-me/skills/show-me/SKILL.md"
---

# PR body

Write the PR body with this template, through the **my-skills:unslop** skill. Skip preambles and keep prose short. Use the terms in `docs/glossary.md`.

```markdown
Fixes NFA-12

## Summary

<diagram, diff sketch, or tree>

## Evidence

- **Before:** <screenshot, output, or failing test run>
  **After:** <screenshot, output, or passing test run>

## How to test

1. <step a reviewer follows>
2. <what they should see>

## Merge danger

**Door:** <one-way or two-way>

<optional: why>

**Blast radius:** <one word>

<optional: what the merge could affect>
```

## Sections

### Linear line

Start with `Fixes <issue identifier>` for each Linear issue the PR completes. "Fixes" is one of Linear's magic words. With the GitHub integration on, Linear moves the issue to In Review when the PR opens and to Done when it merges. Use `Part of <identifier>` for an issue the PR only advances, so Linear links it without closing it. Put the identifier in the PR title too.

### Summary

Pick the smallest view that makes the main point clear.

- Show logic or an algorithm as pseudocode:

```text
on(save)
  if content is unchanged
    return cached result
  write new content
  return fresh result
```

- Show runtime control flow as a call tree:

```text
submitForm
  createSession
    persistPrompt
    launchAgent
  navigateToSession
```

- Show UI structure as a component tree, with the state and module boundaries that matter:

```text
<SessionPage> (src/sessions/SessionPage.tsx)
  useSessionEvents()
  <SessionToolbar>
    <RunSkillButton> (src/ui)
```

- Show file responsibility or a broad refactor as a shallow file tree:

```text
src/
├── commands/       parses user actions
├── sessions/       owns session state
└── transport/      sends API requests
```

- Show how components talk to each other, or a data flow, with Mermaid:

```mermaid
sequenceDiagram
    participant User
    participant UI
    participant Server
    User->>UI: choose command
    UI->>Server: send expanded prompt
    Server-->>UI: stream result
```

- Use `diff` when the point is what changes and the surrounding shape already exists. Match the diff to the topic.

For a component change:

```diff
 <SessionPage>
   useSessionEvents()
   <SessionToolbar>
+    <RunSkillButton />
   <SessionTimeline>
+    <SkillResultCard />
```

For a file layout change:

```diff
 src/
 ├── commands/
+│   └── show-me.ts
 ├── sessions/
-└── transport.ts
+└── transport/
+    ├── client.ts
+    └── stream.ts
```

For a call tree change:

```diff
 submitForm
   createSession
     persistPrompt
+    expandSkillMention
     launchAgent
-  navigateToSession
+  navigateToSession
+    subscribeToEvents
```

For a state or control flow change:

```diff
 on(save)
-  write content
+  if content is unchanged
+    return cached result
+  write new content
+  invalidate cache
```

- Show the whole block when most of it is new, when cut context would hide ownership or order, or when the reader needs a target shape to copy:

```ts
function expandSkill(command: string): string {
  const skillName = command.slice(1);
  return `use the ${skillName} skill`;
}
```

Put each visual next to the short text it supports. Keep only the calls, files, props, states, and boundaries the reader needs. Most PRs need one visual, some need two. Don't use them all.

### Evidence

Show that the change works, before and after.

For a visual change, screenshots are the strongest evidence when the environment can take them. If the project has a `verify-<app>` skill in `.claude/skills/`, use the screenshots and output it produced.

Next best is output from running code: test results or console output. Show the exact test that failed before and passes after, as pseudocode.

### How to test

Numbered steps a reviewer can follow to see the change work on their own machine: what to run, where to click, and what they should see. Name the features by their names in the feature map, if the project has one. For a change with no visible behavior, give the command that proves it.

### Merge danger

Say whether the change is a one-way or a two-way door. You can walk back through a two-way door but not a one-way door. A PR that is cheap to roll back is low risk. Destructive actions, data migrations, and hard-to-reverse decisions are one-way doors.

The blast radius is what the change could affect beyond the diff, such as layout shift, breakage for consumers of an API, or mobile layout. Consider all of it.

If the door is one-way, or the change touches a shared module, a data format, or a public API, suggest running `/blast-radius` before merge.

Adapted from mattpocock/skills by Matt Pocock, MIT License. See [CREDITS.md](CREDITS.md).
