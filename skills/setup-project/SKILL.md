---
name: setup-project
description: Connect a repo to Linear. Checks the Linear connection, asks which Linear team the repo uses, and records it in the repo's CLAUDE.md so other skills know where to create projects and issues. Use for /setup-project, or when a skill needs Linear and the repo's CLAUDE.md has no Linear section.
disable-model-invocation: true
---

# Setup project

Connect this repo to a Linear team. Other skills read the result from the `## Linear` section of the repo's `CLAUDE.md`.

## 1. Check the Linear connection

Look for the Linear MCP tools, such as `list_teams`, `save_project`, and `save_issue`. They may be deferred, so search for them by name before you decide they are missing.

If they are missing, stop. Tell the user to connect the Linear connector in the app's Connectors settings, or with `/mcp` in a terminal session, and then to start a new session. Do not set up anything else.

## 2. Check for an existing setup

Read `CLAUDE.md` at the repo root. If it already has a `## Linear` section, show it to the user and ask whether to keep it or replace it. Stop if they keep it.

## 3. Pick the team

Call `list_teams`. If the workspace has one team, propose it. If it has several, list them with their keys and ask which one this repo uses. Wait for the answer.

## 4. Write the Linear section

Add this section to `CLAUDE.md` at the repo root. Create the file if it doesn't exist. Leave the rest of the file as it is.

```markdown
## Linear

- Team: <team name> (key <KEY>)
- Each ADR in `docs/adr/` gets a Linear project named after the ADR title. Its description gives the ADR file path, such as `docs/adr/0003-event-sourced-orders.md`.
- Each vertical slice is an issue in its ADR's project. Order between slices uses Linear's "blocked by" relation.
- Use the team's default statuses. Add no labels.
```

Show the user the section you wrote. Don't create any Linear projects or issues during setup.

## How other skills use Linear

- Create a project when an ADR is accepted. Use the ADR title as the project name and the ADR file path in the description. Then put the project URL in the ADR's `linear:` frontmatter field.
- Create one issue per vertical slice in the project. Create blockers first, so each issue can name real issue identifiers in `blockedBy`.
- Never use a GitHub URL or an `obsidian://` link for the ADR. Use the file path.
- Ask before creating anything in Linear. Show the projects and issues you plan to create, then wait for a yes.
