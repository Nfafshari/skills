---
name: quick-validate
description: Review the changes since a fixed point on two axes in parallel subagents. Standards checks the diff against this repo's written rules and a baseline of code smells. Spec checks it against the Linear issue, plan, and ADR it carries out. Use for /quick-validate, when the user wants a branch, PR, or work in progress reviewed, or when the implement skill reaches its review step.
---

# Quick validate

Review the diff between `HEAD` and a fixed point on two axes:

- **Standards.** Does the code follow this repo's written rules?
- **Spec.** Does the code do what the issue, plan, and ADR asked for?

Each axis runs in its own subagent with a fresh context window, so one review doesn't color the other. This skill then puts their reports side by side.

This skill checks rules and scope, not correctness. For bugs, run the built-in `/code-review` as well.

## 1. Pin the fixed point

Use the point the user named: a commit, branch, tag, or `HEAD~5`. If they named none, use the merge-base with the default branch. Ask only if that diff is empty.

Run `git rev-parse <fixed-point>` and check that `git diff <fixed-point>...HEAD` is not empty. A bad ref or an empty diff should fail here, not inside two subagents. Note the commit list from `git log <fixed-point>..HEAD --oneline`.

## 2. Find the spec

Look in this order:

1. Linear issue identifiers in the branch name or commit messages, such as `NFA-12`. Fetch the issue and read its acceptance criteria.
2. A path the user passed.
3. The plan and ADR the issue links under Context, or a plan in `docs/plans/` that matches the branch.

If nothing turns up, ask the user. If there is no spec, skip the Spec subagent and say so in the report.

## 3. Find the standards

Collect every source that says how code here should be written:

- The repo's `CLAUDE.md`, and `CONTRIBUTING.md` or `CODING_STANDARDS.md` if they exist.
- The Building features and TypeScript sections of the **my-skills:my-workflow** skill: one folder per module, imports only through a module's `index.ts`, no code comments, UI first.
- The **my-skills:typescript-best-practices** skill for `.ts` and `.tsx` files.
- The **my-skills:principle-minimize-reader-load** skill, and any other principle that fits the change.
- `docs/glossary.md` for names, and the ADRs in `docs/adr/` for the area the diff touches.

Skip any rule that tooling already enforces, such as a lint rule or the typecheck.

The Standards axis also carries this baseline of code smells from Martin Fowler's _Refactoring_, chapter 3. It applies even when the repo documents nothing. A written repo rule always wins over it. Each smell is a judgement call, never a hard violation. Each line gives the smell, then the fix:

- **Mysterious name.** A name that doesn't say what the thing does or holds. Rename it. If no honest name comes, the design is unclear.
- **Duplicated code.** The same logic appears in more than one hunk or file. Extract it and call it from both.
- **Feature envy.** A function that uses another object's data more than its own. Move it to the data it uses.
- **Data clumps.** The same few fields or parameters always travel together. Bundle them into one type.
- **Primitive obsession.** A string or number stands in for a domain concept. Give the concept its own type.
- **Repeated switches.** The same `switch` or `if` chain on the same type appears in several places. Replace it with one map both sites share, or with polymorphism.
- **Shotgun surgery.** One logical change forces edits across many files. Gather what changes together into one module.
- **Divergent change.** One module changes for several unrelated reasons. Split it so each part changes for one reason.
- **Speculative generality.** Abstractions, parameters, or hooks the spec doesn't need. Delete them.
- **Message chains.** Long `a.b().c().d()` walks the caller shouldn't depend on. Hide the walk behind one function on the first object.
- **Middle man.** A function or class that mostly passes calls on. Call the real target directly.
- **Refused bequest.** A subtype that ignores or overrides most of what it inherits. Use composition instead.

## 4. Run both subagents in parallel

Start both in the same message, in the foreground, and wait for both reports.

The Standards prompt includes:

- The diff command and the commit list.
- The list of standards sources from step 3, and the smell baseline pasted in full, since the subagent can't see this skill.
- The brief: "Report, per file or hunk, (a) each place the diff breaks a written rule, citing the file and the rule, and (b) each baseline smell you see, naming it and quoting the hunk. Mark which are hard violations and which are judgement calls. Smells are always judgement calls, and a written repo rule overrides the baseline. Skip anything tooling enforces. Under 400 words. Write through the my-skills:unslop skill."

The Spec prompt includes:

- The diff command and the commit list.
- The issue's identifier and acceptance criteria, and the paths of the plan and ADR.
- The brief: "Report (a) requirements the spec asked for that are missing or partial, (b) behavior in the diff the spec didn't ask for, and (c) requirements that look implemented but wrong. Quote the spec line for each finding. Under 400 words. Write through the my-skills:unslop skill."

## 5. Report

Show the two reports under `## Standards` and `## Spec`, as they came back or lightly cleaned. Don't merge or rerank findings across the axes.

End with one line: the number of findings on each axis, and the worst finding within each. Don't pick one winner across both axes.

A change can pass one axis and fail the other. Code that follows every rule can build the wrong thing, and code that does exactly what the issue asked can break the project's rules. Separate reports keep one from hiding the other.

Adapted from mattpocock/skills by Matt Pocock, MIT License.
