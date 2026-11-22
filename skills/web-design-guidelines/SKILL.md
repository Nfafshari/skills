---
name: web-design-guidelines
description: Review UI code against Vercel's Web Interface Guidelines for accessibility, focus, forms, motion, typography, layout, and performance, and report findings as file:line. Use when asked to review UI, check accessibility, audit design or UX, or when the implement skill reviews a diff that touches UI files.
metadata:
  author: vercel
  argument-hint: <file-or-pattern>
---

# Web interface guidelines

Review UI files against the rules in [references/command.md](references/command.md).

## Steps

1. Read [references/command.md](references/command.md) before each review. Don't fetch rules from the network.
2. Read the files the user named. Where the rules say `$ARGUMENTS`, use those files. With no files named, review the UI files in the current diff, and ask only if there are none.
3. Check every rule.
4. Report findings in the `file:line` format the rules file gives.

## Turn findings into lint rules

A finding that comes up twice should become a check. After the review, list the findings a lint rule could catch, such as `eslint-plugin-jsx-a11y` for labels, `alt` text, and click handlers on `div`s, or a custom rule for `transition: all`. Offer to add those rules, following the **my-skills:principle-encode-lessons-in-structure** skill. Ask before you add them.

## Source

The rules are a snapshot of [vercel-labs/web-interface-guidelines](https://github.com/vercel-labs/web-interface-guidelines/blob/434b7f91364665f2f733b310ec54809bf8f37937/command.md) at commit `434b7f9`, with one change: headings and buttons use sentence case, not Title Case. Curly quotes and `…` apply to text rendered in the UI, not to prose the agent writes.

To update the snapshot, download the newer `command.md`, review the diff, and keep the sentence case change.

Adapted from vercel-labs/agent-skills by Vercel, MIT License. See [LICENSE](LICENSE).
