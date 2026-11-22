---
name: implement
description: Build one ticket or a described piece of work as a vertical slice, UI first, with TDD at the agreed seams, then verify, review, and commit. Moves the Linear issue through its statuses. Use for /implement, often with a Linear issue such as NFA-12.
disable-model-invocation: true
---

# Implement

Build one ticket. Write your replies, commit messages, and Linear updates through the **my-skills:unslop** skill.

## 1. Read the ticket

If the user passes a Linear issue, fetch it and state its title before you start. If the reference is ambiguous, ask. Read the plan and ADR named under its Context, and the glossary terms they use.

If any issue that blocks it is not Done, say so and ask whether to go ahead.

Move the issue to In Progress.

## 2. Branch

If you are on the default branch, create a branch first. Use the issue's Linear branch name, so Linear links the branch and its PR to the issue.

## 3. Build the slice

Work top down, as the **my-skills:my-workflow** skill describes:

1. Build the UI with stubbed data, following `docs/design.md` and the **my-skills:interface-design** skill, or **my-skills:frontend-design** for a landing or marketing page. Run the app and check it renders. Then run the **my-skills:break-ui** skill on the stubs, and fix what it finds before moving on.
2. List what the UI calls. Those calls are the seams. If the plan or ticket already names them, use those.
3. Build the logic behind the seams with the **my-skills:tdd** skill.
4. Connect the data and replace the stubs, also with **my-skills:tdd**.

Run the typecheck and the single test file you're working on often. Run the full test suite once at the end.

## 4. Verify

Apply the **my-skills:principle-prove-it-works** skill. If the project has a `verify-<app>` skill in `.claude/skills/`, drive the app with it through the ticket's acceptance criteria, and update its feature map in the same change. If it has none, run the app yourself and show the evidence. After the project's first slice, suggest `/create-verification-skill`.

## 5. Review

Run the **my-skills:quick-validate** skill to check the change against the repo's rules and the ticket, and the built-in `/code-review` to look for bugs. If the diff touches UI files, also run the **my-skills:web-design-guidelines** skill. Fix what they find. Then run `/no-comments`.

## 6. Commit and close the loop

Commit to the branch. Check off the acceptance criteria in the Linear issue that the evidence proves.

Ask before you push or open a PR. Write the PR body with the **my-skills:pr** skill, and put the issue identifier in the PR title.

- When the PR is open, move the issue to In Review.
- When the PR merges, move the issue to Done. Linear's GitHub integration does this by itself when it is on. If it is off, move it when the user says the PR merged.
- If the user has you commit straight to the default branch, move the issue to Done after the push.

Report what you built, the evidence that it works, and the issue's new status. If the user corrected the design during the slice, suggest `/learn-taste`.

Adapted from mattpocock/skills by Matt Pocock, MIT License.
