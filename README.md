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
| `grill-with-docs` | Runs `grilling` and `domain-modeling` together. User-invoked. From Matt Pocock. |
| `domain-modeling` | Challenges terms and writes `docs/glossary.md` and ADRs as you design. Adapted from Matt Pocock. |
| `codebase-design` | Vocabulary for deep modules, seams, and adapters, plus "design it twice". From Matt Pocock. |
| `prototype` | Throwaway prototype to answer a logic or UI question. From Matt Pocock. |
| `to-plan` | Turns the conversation into a plan note in `docs/plans/`. User-invoked. Adapted from Matt Pocock's `to-spec`. |
| `to-tickets` | Breaks a plan into vertical slices and creates Linear issues with "blocked by" relations. User-invoked. Adapted from Matt Pocock. |
| `unslop` | Cuts AI tells from replies and docs. Adapted from pstack. |
| `learn-topic` | Multi-session course on a topic: mission, lessons, reference sheets, learning records. Adapted from Matt Pocock's `teach`. |
| `explain-code` | Plain explanation of how and why code in this repo works, with step-by-step diagrams. Adapted from pstack's `teach`. |
| `excalidraw` | Writes a diagram as an Obsidian Excalidraw drawing. Offered by `explain-code` and `learn-topic`. |
| `how` | Explores the codebase to explain how a subsystem works. Used by `explain-code`. From pstack. |
| `why` | Reads commits and PRs to explain why code is the way it is. Used by `explain-code`. From pstack. |
