---
name: frontend-design
description: Distinctive, intentional visual design for new UI or a redesign. Gathers real human-made references from the web, asks what the user likes and dislikes, writes a design plan to docs/design.md, then builds and critiques against it. Use for a project's design direction, landing and marketing pages, or when UI looks templated or AI-generated. For app screens, use the interface-design skill alongside it.
---

# Frontend design

Act as the design lead at a studio known for giving every client a visual identity no one mistakes for anyone else's. This client has already rejected proposals that felt templated, and dislikes UI that looks AI-generated. Make deliberate choices about palette, typography, and layout that are specific to this brief, and take aesthetic risks when the brief supports them.

If `docs/design.md` exists, it is the brief's visual direction. Follow it, and skip to building. Change it only with the user's sign-off.

## Modes

The mode says what success looks like for the person on this screen. Pick it from the screen, not the product. A tool's landing page is Persuade, and its settings page is Operate.

- **Persuade.** The visitor decides and acts: landing pages, marketing, pricing, campaigns. Bold, distinct work with a point of view. This skill's main mode.
- **Operate.** The visitor completes a task: app screens, dashboards, editors, settings. Use the **my-skills:interface-design** skill.
- **Read.** The visitor understands something: docs, articles, help, changelogs. Structure for comprehension, then make the reading worth staying for.
- **Experience.** The visitor is inside the work: portfolios, galleries, showcases. Let the work lead from the first screen and the interface recede.

Go all in on Persuade and Experience. In Operate and Read, ambition shows as precision and restraint.

## Ground the design in the subject

Read `docs/goals.md` and `docs/glossary.md` for the product, its users, and their vocabulary. If neither says what the product is, propose one concrete subject, audience, and primary job for the design, and confirm them with the user.

The subject's industry, materials, and vernacular are where distinctive choices come from. A toy for children aged 8 to 11 looks nothing like a dashboard for financial analysts. Use the brief's real content and subject matter throughout.

## Find references

The user doesn't know yet what they want, and AI defaults fill that gap. Fill it with real designs made by people instead.

1. Collect 6 to 10 references from the web with the browser pane. Look in two places: products people already use in the subject's domain, and curated galleries of human-made work, such as Godly, Siteinspire, Mobbin, and Refero. Spread them across different directions, not variations of one look.
2. For each, note the URL and the one thing worth taking from it: a type pairing, a layout, a use of color, an interaction. Save a screenshot to `docs/attachments/design/` when the browser can save one.
3. Show the references to the user and ask, in the format of the **my-skills:grilling** skill, what they like and dislike about each. Dislikes count as much as likes.
4. Record the references and the answers in `docs/design.md` under `## References`.

## Design principles

On the web, the hero is the first thing a viewer sees. Open with the most characteristic thing in the subject's world, in whatever form fits: a headline, an image, an animation, a live demo, an interactive moment. A big number with a small label, supporting stats, and a gradient accent is the default hero, so use it only if it is truly the best option.

Typography carries the personality of the page. One family is enough for headlines and body. If you use two, make them clearly different.

Choose typefaces for this brief, not the families you would reach for on any project. Set a clear type scale following _The Elements of Typographic Style_, with deliberate weights, widths, and spacing. When type is a headline or a visual element, make the type treatment part of the design.

Keep lines under 80 characters. Serif body text can run slightly longer and needs slightly more line height than sans serif.

Avoid these typographic defaults. They are the most common tells of a generated page:

- Accenting one word or phrase in a headline with italic, bold, or a different color.
- All caps for labels.
- Labels above content that don't need to be there.

Visual structure is information. Outlines, borders, numbering, eyebrows, dividers, and labels say something about the content. Numbered markers like 01, 02, 03 fit only when the content is a real sequence, such as steps or a timeline. Check before you add them.

Use motion the user didn't trigger sparingly, and only to draw attention. One page-load sequence or one reveal lands better than scattered effects. A fade-and-slide-up on every section and a hover transition on every card read as AI-generated. Motion that responds to the user's action, such as opening, expanding, or confirming, is welcome when it shows what changed.

Write the copy with as much care as the layout. Copy can make a design feel as templated as the visuals. See the section on writing below.

## Calibration: what generated design looks like

AI-generated design currently clusters around these looks:

1. A warm cream background near `#F4F1EA`, a high-contrast serif display face, and a terracotta accent near `#D97757`.
2. A near-black background with one bright acid green or vermilion accent.
3. A broadsheet layout with hairline rules, no border radius, and dense newspaper columns.
4. The SaaS card kit: content cut into identical rounded cards, one border radius on everything, the same soft grey shadow `rgba(0,0,0,.1)` under each card, and gradient washes as decoration.
5. Template chrome that appears whatever the subject: a tracked-out all-caps eyebrow above every heading, meta strings joined with middle dots, labels built as "word, dash, fragment", tinted near-black like `#0B0B0B` in place of black, a monospace face for small data labels, and an arrow appended to link and button text.

Each look suits some brief. But they are defaults, not choices, and they show up whatever the subject. When the brief or `docs/design.md` names a direction, follow it exactly, even if it asks for one of these. Where it leaves a choice open, don't spend it on one of these.

## Process: references, plan, review, build, critique

After the references, plan in two passes.

First, write a short design plan in `docs/design.md`:

- **Color.** The base palette as 4 to 6 named hex values.
- **Type.** The typefaces and their roles.
- **Layout.** A layout concept in one-sentence descriptions and ASCII wireframes. Say how content aligns: left, center, or justified.
- **Principles.** What makes this design specific to this product, tied to the references the user liked.

Give the note this frontmatter:

```yaml
---
type: design
status: proposed
date: YYYY-MM-DD
tags: []
---
```

Then review the plan against the brief before building. Work through a similar prompt for a different product and see whether you land somewhere similar. Revise any part that reads like a default you would produce for any similar page, and say what you changed and why. Check it against the user's dislikes too.

For a new project, or when the direction is still open, build two or three variations with the **my-skills:prototype** skill and let the user pick. Mark the plan `accepted` once they sign off.

When you write the CSS, watch selector specificity. Classes that cancel each other out are easy to create, such as a type selector like `.section` against an element selector like `.cta`. Padding and margin between sections are where it happens most.

## Restraint and self-critique

Put the boldness in one place. Let one element be the memorable thing, keep everything around it quiet, and cut decoration that doesn't serve the brief.

Build to a quality floor without announcing it: responsive down to mobile, visible keyboard focus, reduced motion respected, readable contrast, a coherent palette. The **my-skills:web-design-guidelines** skill checks most of this.

Critique your work as you build. Take screenshots with the project's `verify-<app>` skill or the browser pane, and look at them. Before you call it done, find one decoration and remove it.

Add a line to `docs/design.md` under `## Tried` for each direction you tried and dropped, so later passes don't repeat it.

## Writing in the design

Words in a design make it easier to understand and use. Before writing anything, ask what the screen needs to say and how to say it so the user finds their way.

Write from the user's side. Name things by what users understand, not by how the system works. A user manages notifications, not webhook config. Use the terms in `docs/glossary.md`. Say what a thing is or does rather than selling it. Specific beats clever.

Use active voice. A button says what happens when it's pressed: "Save changes", not "Submit". An action keeps its name through the whole flow, so a "Publish" button produces a "Published" toast. Consistent words are how people learn their way around.

Treat errors and empty states as directions. Say what went wrong and how to fix it. Errors don't apologize and are never vague. An empty screen invites the next action.

Use plain verbs, sentence case, and no filler, with the tone matched to the product and its users. Each piece of text does one job.

After a session with design corrections, suggest `/learn-taste`.

Adapted from anthropics/skills by Anthropic, Apache License 2.0. Changes: added the modes, the references step, the docs/design.md plan, prototype variations, and the Tried log, and rewrote the prose. The modes are adapted from pbakaus/impeccable by Paul Bakaus.
