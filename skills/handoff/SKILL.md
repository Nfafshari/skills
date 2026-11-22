---
name: handoff
description: Write the current session as a handoff document a fresh session can pick up from. Pass what the next session will be used for.
argument-hint: "What will the next session be used for?"
disable-model-invocation: true
---

# Handoff

Write a handoff document so a fresh session can continue this work. Write it through the **my-skills:unslop** skill.

Save it to the OS temp directory (`$TMPDIR`, else `/tmp`), not the repo, as `handoff-<short-topic>-YYYY-MM-DD.md`. Give the user the full path.

If the user passed arguments, they describe what the next session will focus on. Tailor the document to that.

## What goes in

- **Goal.** What the user is trying to do, in one or two sentences.
- **Where it stands.** What is done, what is in progress, and what is not started. Name the branch and say whether the working tree has uncommitted changes.
- **Decisions.** Choices made in this session that the next one must not reopen, each with its reason in one line.
- **Open questions.** What waits on the user, and what you were unsure about.
- **Next step.** The single most useful thing to do first.
- **Pointers.** Paths and URLs for everything already written down: plans in `docs/plans/`, ADRs, `docs/design.md`, research notes, Linear issues and projects, commits, PRs.
- **Suggested skills.** The skills the next session should load, and when.

Don't repeat what those artifacts already say. Point to them by path or URL. The handoff holds what exists nowhere else: decisions not yet recorded, dead ends tried, and the reasoning behind the current approach.

Redact secrets and personal data, such as API keys, passwords, tokens, and email addresses.

Adapted from mattpocock/skills by Matt Pocock.
