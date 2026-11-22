---
name: interface-design
description: Craft-first design for product UI, such as dashboards, admin panels, app screens, tools, settings, and data views. Covers intent, domain exploration, visual hierarchy, tokens, states, and polish, with decisions saved to docs/design.md. Use when designing, building, or reviewing app UI. For landing and marketing pages, use the frontend-design skill.
---

# Interface design

Build product UI with the craft of the best product teams. What separates their work from generic output is that every decision was made on purpose, the hierarchy is clear, and a hundred small details are right at once.

Write proposals and notes through the **my-skills:unslop** skill.

If `docs/design.md` exists, its decisions are made. Read it and follow it. Change it only with the user's sign-off. If it doesn't exist and the direction is open, run the references step of the **my-skills:frontend-design** skill first, so the direction starts from designs the user picked.

## Modes

The mode says what success looks like for the person on this screen. Pick it from the screen, not the product. A tool's landing page is Persuade, and its settings page is Operate.

- **Persuade.** The visitor decides and acts: landing pages, pricing, campaigns. Bold, distinct work. Use the **my-skills:frontend-design** skill.
- **Operate.** The visitor completes a task: app screens, dashboards, editors, admin, settings. Scannability, consistency, and familiar patterns beat expression. The brand lives in precise details. This skill's main mode.
- **Read.** The visitor understands something: docs, articles, help, changelogs. Structure for comprehension first.
- **Experience.** The visitor is inside the work: portfolios, galleries, showcases. Let the work lead and the interface recede.

In Operate and Read, ambition shows as precision and restraint.

## The problem

You will produce generic output. You have seen thousands of dashboards, and those patterns pull hard. You can follow this whole process and still produce a template: warm colors on cold structures, friendly fonts on generic layouts. Intent lives in prose, but code generation follows patterns, and defaults fill the gap between them. You have to catch yourself, and you need concrete moves that defaults don't make.

The bar: if another AI given a similar prompt would produce much the same screen, you failed. The difference should come from this user, this task, and this product's world, not from novelty for its own sake.

### Where defaults hide

Defaults hide in the parts that feel like infrastructure:

- **Typography feels like a container.** It is the design. The weight of a headline and the texture of a paragraph set the feel before anyone reads a word.
- **Navigation feels like a frame.** It is the product: where you are, where you can go, what matters.
- **Data feels like presentation.** A number on screen isn't design. A progress ring and a stacked label both show "3 of 10". One tells the reader something and the other fills space.
- **Token names feel like implementation detail.** `--ink` and `--parchment` suggest a world. `--gray-700` and `--surface-2` suggest a template. Someone reading only your tokens should be able to guess the product.

## Intent first

Before code, answer these in a short working brief:

- **Who is this person?** Not "users". Where are they when they open this, and what did they do five minutes before? A teacher at 7am with coffee isn't a developer debugging at midnight.
- **What must they do?** The verb: grade these submissions, find the broken deploy, approve the payment. It decides what leads, what follows, and what hides.
- **How should it feel?** In words that mean something. "Clean and modern" means nothing. Warm like a notebook, cold like a terminal, dense like a trading floor, calm like a reading app.

Read `docs/goals.md` and `docs/glossary.md` first. If they don't answer these, ask one short question in the format of the **my-skills:grilling** skill.

Carry the intent through every token. If it's warm, the surfaces, text, borders, accents, and status colors are all warm. If it's dense, the spacing, type size, and information layout are all dense. For each choice of layout, color temperature, typeface, spacing, and hierarchy, you must be able to say why. "It's common" means you defaulted.

## Explore the product's world

The generic path goes from the kind of task to a visual template. The crafted path goes from the task to the product's world, to one signature element, to structure. Produce all four before proposing a direction:

- **Domain.** At least five concepts, metaphors, or words from this product's world. Territory, not features.
- **Color world.** At least five colors that exist in this world. If the product were a physical place, what would you see?
- **Signature.** One visual, structural, or interaction element that could only exist for this product. Keep exploring until you can name one.
- **Defaults.** Three obvious choices for this kind of screen, visual and structural. You can't avoid patterns you haven't named.

The test: remove the product's name from your proposal. Could someone still tell what it's for?

## Propose, then ask

Lead with the exploration and a recommendation:

```
Domain:      5 or more concepts from the product's world
Color world: 5 or more colors from that world
Signature:   one element unique to this product
Rejecting:   default 1, replaced by ..., default 2, replaced by ..., default 3, replaced by ...
Direction:   the approach that ties these together
```

Show it, don't only describe it. Render a small specimen with the **my-skills:prototype** skill or a throwaway HTML page in the browser pane: the palette as swatches, the type scale in the real typeface, the surface levels as stacked cards, the signature as a real component. Then ask whether the direction feels right.

## Visual hierarchy

Hierarchy is the biggest difference between designed and generated. Defaults produce flatness: everything the same size, weight, and spacing, so nothing leads.

- **One focal point per screen.** Name the one thing the person came to do, and make it win through size, contrast, position, or space around it. Demote everything else on purpose.
- **Type scale is a ratio.** Use about 1.2 for dense or calm UI, 1.25 for most product UI, and 1.333 for expressive UI. A 14px base at 1.25 gives caption 11, body 14, h4 16, h3 18, h2 22, h1 28, display 44. Round to whole pixels and the spacing grid.
- **Weight and color do more than size.** One 14px size holds three tiers through weight and opacity: value at 600 and primary color, label at 500 and secondary, meta at 400 and muted. Use size, weight, and color together. If you squint and can't tell headline from body from label, the hierarchy is too weak.
- **Density is a number.** A tool panel with 12 to 16px padding feels like a workbench. The same card at 24px feels like a brochure. Pick the density up front, name the values, and hold them.
- **Vary the rhythm.** Tight control zones give way to open content. Group related things tightly, then put real space between groups. The same card size, gap, and density everywhere is the sound of nobody deciding.
- **Proportions say something.** A 280px sidebar beside full-width content says navigation serves content. A 360px one says they are peers. Choose widths that state a relationship.
- **Restraint.** About 60% dominant neutral, 30% secondary tone, 10% accent. One accent used with intent beats five used without thought. Grey builds structure, and color communicates status, action, or identity. Reach for space and tonal shifts before borders and dividers.
- **Optical sizing.** Tighten letter spacing as type gets bigger, and give body text a line height around 1.5.

## Craft foundations

### Quiet layering

You should barely notice the system working.

- **Surface levels.** Surfaces stack: a dropdown over a card over the page. Number the levels. In dark mode, each step is a few points of lightness, such as base, +7%, +9%, +12%. Light mode stays light and adds shadow instead.
- **Sidebars** use the canvas background with a subtle border, not a different color.
- **Popovers** sit one level above their parent surface.
- **Inputs** are slightly darker than their surroundings, because they receive content.
- **Borders** disappear until you look for them. Low-opacity rgba reads softer than solid hex: around `rgba(255,255,255,0.06)` to `0.12` in dark mode, slightly higher in light mode. Build a progression for standard, soft, emphasis, and focus.

The squint test: blur your eyes. You should still see what sits above what and where sections divide, and nothing should jump out.

### Every pattern has many forms

A metric can be a hero number, an inline stat, a sparkline, a gauge, a progress bar, a delta, or a trend badge. The same sidebar width, card grid, and icon-number-label metric boxes on every screen read as AI-generated. Ask what the one thing users do here is, and which product solves a similar problem well.

### Color comes from somewhere

Walk into the physical version of this product's space. What materials, light, and objects are there? The palette should feel like it came from that place. Temperature is one axis. Also ask quiet or loud, dense or spacious, serious or playful, geometric or organic.

## Before each component

Every time you write UI code, even a small addition, state:

```
Intent:     who this person is, what they must do, how it should feel
Hierarchy:  the focal element, and how it wins
Palette:    colors from the exploration, and why they fit
Depth:      borders, subtle shadows, or layers, and why
Surfaces:   the level scale, and why this temperature
Typography: typeface, size, weight, and color levers, and why
Spacing:    base unit and density
```

If you can't say why for each line, you are defaulting.

## Use what exists

Agents most often damage a codebase by hand-rolling what already exists: a `<div onClick>` button beside the project's real `Button`, a dropdown with no keyboard support beside an installed primitive that has it, the same 14-class Tailwind string on every card. Before building a control or styling an element, look at what the project has.

Controls, in this order:

1. **Native HTML** where it works: `<button>`, `<a>`, `<input>`, `<dialog>`, `<details>`.
2. **A tested headless primitive** for anything stateful and hard to get right: select, combobox, dialog, popover, tooltip, menu, tabs, date picker. Radix UI, React Aria, Ark, Headless UI, Vaul, and `cmdk` are examples in React. Then style it to the direction.
3. **Hand-roll only as a last resort.** Then you owe the whole behavior: arrow keys, Enter, and Escape, focus trap and return, ARIA roles and state, click outside, and scroll lock for overlays.

Styling, in this order:

1. **Use the project's design system** and its variants before a one-off. Match its styling convention.
2. **Extract a component** on the second real reuse of a styled element.
3. **Bind to semantic tokens**, such as `bg-card border-border text-muted-foreground`, not `bg-white border-gray-200 text-gray-500`. Raw values break theming and dark mode.
4. **Inline utilities** are for real one-offs. The same long class string everywhere is a missing component or token.

## Design system essentials

- **Tokens.** Every color traces to a few primitives: foreground, background, border, brand, and status colors for destructive, warning, and success. No stray hex.
- **Four text levels:** primary, secondary, tertiary, muted. Two levels make the hierarchy too flat.
- **Spacing** from a 4px or 8px base unit, in multiples only, scaled by context: icon gaps, inside components, between groups, between areas.
- **Symmetric padding** unless the content needs otherwise.
- **One depth strategy:** borders only, subtle shadows, layered shadows, or surface color shifts. Don't mix them.
- **A radius scale:** small for inputs and buttons, medium for cards, large for modals.
- **Control tokens.** Inputs, selects, and checkboxes get their own background, border, and focus tokens.
- **Dark mode.** Shadows are weak on dark, so lean on borders. Desaturate status colors slightly. Keep one hue and shift only lightness across surfaces.

Write the tokens, depth strategy, and spacing unit to `docs/design.md`.

## Polish

- **Concentric radius.** For nested rounded elements, the outer radius is the inner radius plus the padding.
- **Tabular numbers** on any number that changes or sits in a column: `font-variant-numeric: tabular-nums`.
- **Optical alignment.** When geometric centering looks off, nudge it. Icon-side padding is about 2px less than text-side padding.
- **Every state.** Interactive elements need default, hover, active, focus, and disabled. Data needs loading, empty, and error. Missing states are the fastest sign of unfinished UI. The **my-skills:break-ui** skill finds the data cases.
- **Hit areas** of 44 by 44px, 40 at minimum. Extend small controls with a pseudo-element, and never let two hit areas overlap.
- **Shadows for lift.** In light mode, stack a 1px ring and two soft shadows, such as `0 0 0 1px rgba(0,0,0,.06), 0 1px 2px -1px rgba(0,0,0,.06), 0 2px 4px rgba(0,0,0,.04)`. In dark mode, use one ring: `0 0 0 1px rgba(255,255,255,.08)`. Keep real borders for dividers and inputs.
- **Text wrapping.** `text-wrap: balance` on headings, `text-wrap: pretty` on body text.
- **Font smoothing.** `-webkit-font-smoothing: antialiased` on the root.
- **Image outlines.** A 1px inset outline in `rgba(0,0,0,0.1)`, or `rgba(255,255,255,0.1)` in dark mode.

For motion and interaction detail, use the **my-skills:design-eng** skill. The short version: no animation on actions done many times a day, UI durations under 300ms, a custom ease-out and never ease-in, only `transform` and `opacity`, and respect `prefers-reduced-motion`.

## Avoid

- Borders that are the first thing you see.
- Big jumps between surface levels.
- Flat hierarchy with no focal point.
- The same card size, gap, and density everywhere.
- Spacing off the grid.
- Mixed depth strategies.
- Missing states.
- Dramatic drop shadows.
- Large radius on small elements, and thick decorative borders.
- Gradients and color used as decoration.
- More than one accent color.
- Different hues for different surfaces.
- Default typography, and hierarchy by size alone.
- Layout hacks: negative margins that undo a parent's padding, `calc()` escape hatches, absolute positioning to dodge the layout.

## Workflow

1. Read the existing app, its tokens, its component patterns, and `docs/design.md`.
2. Do the intent and world exploration before choosing layout, color, type, density, and navigation.
3. Propose, render a specimen, and ask.
4. Build, then run the typecheck and tests.
5. Check it visually at desktop and mobile widths with the project's `verify-<app>` skill or the browser pane. Fix overlap, broken spacing, blank states, unreadable text, and generic composition before showing it.
6. Keep updates to the user short. Show the decision and the recommendation, not a long design monologue.

Don't narrate the process or announce which step you are on.

### Checks before showing

If any of these fails, iterate before presenting:

- **Swap test.** Swap your typeface for the usual one and your layout for a standard template. Where nothing would feel different, you defaulted.
- **Squint test.** Blur your eyes. Is the hierarchy still readable, with nothing harsh?
- **Signature test.** Point to five specific elements where the signature appears. "The overall feel" doesn't count.
- **Token test.** Read your CSS variables aloud. Do they belong to this product's world?

## After a task

Offer to save new decisions to `docs/design.md`: the direction and feel, the depth strategy and spacing unit, the type ratio and density values, and component patterns used two or more times, with their measurements, such as `Button primary: 36px high, 12px 16px padding, 6px radius, 14px at 500`.

Hold later work to those values: spacing on the grid, one depth strategy, colors from the palette, documented patterns reused rather than reinvented. After a session with design corrections, suggest `/learn-taste`.

Adapted from dammyjay93/interface-design by Damola Akinleye, MIT License. The modes section is adapted from pbakaus/impeccable by Paul Bakaus.
