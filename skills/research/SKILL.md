---
name: research
description: Investigate a question against high-trust primary sources and capture the findings as a note in docs/research/. Use when the user wants a topic researched, docs or API facts gathered, or reading legwork delegated to a background agent.
---

Spin up a **background agent** to do the research, so you keep working while it reads. Start it with a fresh context window.

Its job:

1. Investigate the question against **primary sources** (official docs, source code, specs, first-party APIs), not a secondary write-up of them. Follow every claim back to the source that owns it.
2. Write the findings to a single note at `docs/research/<slug>.md`, citing each claim's source. Write it through the **my-skills:unslop** skill.
3. Start the note with this frontmatter, then the question as the title:

```yaml
---
type: research
status: done
date: YYYY-MM-DD
tags: []
linear: <the Linear issue URL, when the research resolves a ticket>
---
```

Link the glossary terms, modules, and ADRs the findings touch with `[[wikilinks]]`. Create `docs/research/` if it doesn't exist. Outside a project with a `docs/` vault, ask the user where to save the note.

When the agent reports back, give the user the note's path and a two or three sentence summary of the answer.

Adapted from mattpocock/skills by Matt Pocock, MIT License.
