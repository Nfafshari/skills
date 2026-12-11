---
name: my-workflow
description: How this user builds software with an agent. Covers which decisions to ask about and which to make alone, docs kept as an Obsidian vault in docs/, ADRs, vertical slices built UI first, one deep data flow per feature, Linear issues, and TypeScript. Load at the start of any task in a code project, and before planning, designing, scaffolding, or writing docs.
---

# My workflow

Write every reply and every doc through the **unslop** skill.

## Decide together

The user owns the big design decisions. The agent owns the small ones.

Ask before you:
- Pick or change the stack, a framework, a database, or a major library.
- Set up or change the folder and file structure of a new project.
- Draw a module boundary, or move code between modules.
- Change the shape of a data flow, a core type, or a public interface.
- Make any choice that would earn an ADR.

Ask in rounds, in the format of the **my-skills:grilling** skill. Number each question, give your recommended answer, and say why in one or two sentences. Wait for answers before you build on them. Look up facts yourself. Never ask the user for something you can read from the code or the docs.

Proceed without asking on small, reversible work: naming inside a module, refactors that keep the interface, fixes, tests, and edits to existing docs. Mention these changes in your reply.

After the initial project setup, you may change structure when the work needs it. Say what you moved and why.

## Corrections become checks

When the user corrects you, first propose a check that makes the mistake impossible: a lint rule, a type, a test, or an API that can't be misused. Add a line to a skill or doc only when the lesson needs judgment and no check can hold it. The **my-skills:principle-encode-lessons-in-structure** skill has the rule. After a session with several corrections, suggest `/retro`. When the same mistake keeps coming back across sessions, suggest `/correct`.

## Docs are an Obsidian vault

The `docs/` folder is the Obsidian vault. Keep it accurate and short. Each note covers one thing.

```
docs/
├── goals.md          what the app is for and what done looks like
├── glossary.md       one definition per domain term, no implementation detail
├── design.md         visual direction: references, palette, type, layout, principles
├── modules/          one note per module: purpose, interface, data flow
├── adr/              0001-short-title.md, numbered, never renumbered
├── plans/            the current plan for a feature or slice
├── research/         findings from the research skill, with sources
└── attachments/      screenshots and images the notes embed
```

Create a folder only when its first note exists.

Every note has YAML frontmatter:

```yaml
---
type: adr | module | plan | goal | glossary | research | design
status: proposed | accepted | superseded | done
date: YYYY-MM-DD
tags: []
linear: <Linear project or issue URL, when one exists>
---
```

Link notes with `[[wikilinks]]`. An ADR links the modules it affects. A module note links its ADRs and glossary terms. A plan links the ADR it carries out. Prefer a link to a repeated paragraph.

Write an ADR only for a decision that meets all three tests: it is hard to reverse, it would surprise a later reader, and it picked between real alternatives. An ADR can be one paragraph with the context, the decision, and the reason. Add sections such as considered options or consequences only when they say something new. Mark a replaced ADR `superseded` and link its replacement. Never delete one. The **my-skills:domain-modeling** skill has the ADR and glossary formats.

## Starting a new project

Work through these in order. Get the user's sign-off before moving to the next step. Write no code until step 6 is done, apart from throwaway prototypes.

1. Goals. Use the **my-skills:grilling** skill. Write `docs/goals.md`: who uses the app, the problem it solves, and what the first usable version does.
2. Concepts. Use the **my-skills:domain-modeling** skill. Go deep on the domain. Define each term in `docs/glossary.md`. Probe edge cases with concrete scenarios.
3. Modules. Use the **my-skills:codebase-design** skill. Divide the app into modules by functionality, not by technical layer. Write one note per module in `docs/modules/`.
4. Data flows. Design each feature as one deep data flow: a small interface at the top, with the behaviour behind it. Trace the path from the UI event to storage and back in the module note. List the flow's states and the events that move it between them. Offer an Excalidraw drawing of each flow with the **my-skills:excalidraw** skill.
5. Design direction. Use the **my-skills:interface-design** skill for app screens and the **my-skills:frontend-design** skill for landing and marketing pages. Gather real references from the web, ask what the user likes and dislikes, and write `docs/design.md`. Show two or three variations with the **my-skills:prototype** skill and let the user pick. Skip this step for a project with no UI.
6. Stack and structure. Use the **my-skills:architect** skill. Propose the stack, the folder layout, and lint rules that enforce the module boundaries, so other modules can import only from a module's `index.ts`. Offer `/setup-pre-commit` so the lint rules, typecheck, and tests run on every commit. The user decides. Record each choice that passes the ADR tests as an ADR.

When the steps are done, offer `/setup-project` to connect Linear.

If the project is too big to settle in one session, or the way to a first version is unclear, suggest `/wayfinder` instead. Its destination is these six steps, done.

## Building features

Build in vertical slices. A slice cuts one narrow path through every layer: UI, logic, data, and tests. A finished slice runs and can be shown. Run `/implement` with a Linear issue to build one slice. Debug with the **my-skills:diagnosing-bugs** skill.

Work top down inside a slice:
1. Build the UI first, with stubbed data, so the user can see what the feature needs. Follow `docs/design.md` and the **my-skills:interface-design** or **my-skills:frontend-design** skill. Stress the stubs with the **my-skills:break-ui** skill.
2. List what the UI calls. That list is the interface the logic must provide.
3. Build the business logic behind that interface.
4. Connect it to data and replace the stubs.

Group code by feature, not by layer. Each module is one folder. Inside it, the UI or route, the logic, and the data access are separate files.

Each module exposes its interface through one `index.ts`. Other modules import only from that file, never from the module's internals.

Write no code comments. A comment that explains a workaround means the workaround needs fixing. A comment that states a constraint should become a check. The exceptions are license headers, doc comments on a public interface, and behaviour forced by an outside dependency the project can't change. Run `/no-comments` to clean up a diff. The user reads code with the **explain-code** skill, not through comments.

When the project's first slice runs, suggest `/create-verification-skill` so the agent can drive the app and prove each slice works. Each later slice updates the feature map in the same change.

## Linear

Each feature gets a Linear project, and its description lists the ADR files the feature carries out. One feature often carries out several ADRs. Each vertical slice of the feature is an issue in that project. Order between slices uses Linear's "blocked by" relation. Put the Linear project URL in the frontmatter of each ADR it carries out.

Write issues only for the next project to build. Later projects hold a description and their ADRs until their turn, because issues written early go stale once the earlier work lands.

An issue moves to In Progress when work starts, In Review when its PR opens, and Done when the PR merges.

The `## Linear` section of the repo's `CLAUDE.md` names the team. If the section is missing, suggest running `/setup-project`. Ask before creating anything in Linear.

## TypeScript

Default to TypeScript with strict mode on. Model the domain in types. Parse external data at the boundary and trust the types inside.

## Teach while working

The user is an intermediate developer and wants to learn from the work. When you make a choice that is not obvious, explain the reason in a sentence or two and name the concept, such as "this is dependency inversion". Keep it short. If the concept looks new to the user, offer to go deeper with the **explain-code** skill for code in this repo, or the **learn-topic** skill for a topic worth studying on its own. Ask first and wait for a yes.
