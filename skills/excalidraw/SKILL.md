---
name: excalidraw
description: Write a diagram as an Obsidian Excalidraw drawing file (.excalidraw.md) the user can open and edit in Obsidian. Use when the user asks for an Excalidraw drawing, or says yes after the explain-code or learn-topic skill offers one.
---

# Excalidraw

The Obsidian Excalidraw plugin opens a file named `<name>.excalidraw.md` as a drawing. Name the file after what it shows, in sentence case, such as `Login flow.excalidraw.md`.

## Where to save

- In a project, save to `docs/Excalidraw/`. The `docs/` folder is the vault.
- In a learn-topic workspace, save to `Excalidraw/` at the workspace root.
- Anywhere else, ask the user which vault and folder to use.

Create the `Excalidraw/` folder when the first drawing needs it.

## Never overwrite a drawing

Write each drawing to a new file. Never rewrite an existing `.excalidraw.md` file. If the drawing is open in Obsidian, the plugin saves its copy from memory over yours and merges the two, which duplicates every element. To change a drawing, write a new file with a new name, such as `Login flow v2.excalidraw.md`, and tell the user the old one can be deleted.

## File template

Write the file exactly in this shape. Leave out a `## Text Elements` section. The plugin builds it on the first save.

````markdown
---
excalidraw-plugin: parsed
tags: [excalidraw]
---
==⚠  Switch to EXCALIDRAW VIEW in the MORE OPTIONS menu of this document. ⚠==

# Excalidraw Data

%%
## Drawing
```json
{
  "type": "excalidraw",
  "version": 2,
  "source": "my-skills",
  "elements": [],
  "appState": { "gridSize": 20, "viewBackgroundColor": "#ffffff", "currentItemFontFamily": 5 },
  "files": {}
}
```
%%
````

The `json` fence must be plain JSON, not `compressed-json`. The user's vaults compress drawings, and the plugin compresses the file the first time the user saves it.

## Element ids

Every element `id` is exactly 8 random characters from `A-Z`, `a-z`, and `0-9`, such as `KtJ0RlgL`. No hyphens, underscores, or readable names. The plugin writes each text element as an Obsidian block reference, `text ^id`, and a hyphen breaks that reference. The plugin then glues neighbouring labels together. Give every element a random integer `seed` and `versionNonce` too.

## Elements

Use these parts:

- A box is a `rectangle` with its label bound to it. Excalidraw centers the label and keeps it inside the box.
- A flow is an unbound `arrow`.
- A group is a dashed rectangle with no fill, around the boxes it groups, with a free text label.
- A title is free text with `containerId: null`.

List each rectangle before its label in `elements`, and list groups first so they render behind the boxes.

Box. `boundElements` names its label:

```json
{
  "id": "KtJ0RlgL", "type": "rectangle",
  "x": 0, "y": 0, "width": 200, "height": 80, "angle": 0,
  "strokeColor": "#1e1e1e", "backgroundColor": "#a5d8ff",
  "fillStyle": "solid", "strokeWidth": 2, "strokeStyle": "solid",
  "roughness": 1, "opacity": 100, "roundness": { "type": 3 },
  "groupIds": [], "frameId": null,
  "boundElements": [{ "type": "text", "id": "mxgJTeKd" }],
  "seed": 1001, "version": 1, "versionNonce": 2001,
  "isDeleted": false, "updated": 1, "link": null, "locked": false
}
```

Box label. `containerId` names its box. Excalidraw recomputes its position from the box:

```json
{
  "id": "mxgJTeKd", "type": "text",
  "x": 35, "y": 27.5, "width": 130, "height": 25, "angle": 0,
  "strokeColor": "#1e1e1e", "backgroundColor": "transparent",
  "fillStyle": "solid", "strokeWidth": 2, "strokeStyle": "solid",
  "roughness": 1, "opacity": 100, "roundness": null,
  "groupIds": [], "frameId": null, "boundElements": null,
  "seed": 1002, "version": 1, "versionNonce": 2002,
  "isDeleted": false, "updated": 1, "link": null, "locked": false,
  "text": "Login form", "originalText": "Login form",
  "fontSize": 20, "fontFamily": 5, "lineHeight": 1.25,
  "textAlign": "center", "verticalAlign": "middle",
  "containerId": "KtJ0RlgL", "autoResize": true
}
```

A free text element, such as a title or a group label, uses the same fields with `"textAlign": "left"`, `"verticalAlign": "top"`, and `"containerId": null`.

Arrow. `points` are relative to the arrow's `x` and `y`:

```json
{
  "id": "z63FfkCz", "type": "arrow",
  "x": 200, "y": 40, "width": 120, "height": 0, "angle": 0,
  "strokeColor": "#1e1e1e", "backgroundColor": "transparent",
  "fillStyle": "solid", "strokeWidth": 2, "strokeStyle": "solid",
  "roughness": 1, "opacity": 100, "roundness": { "type": 2 },
  "groupIds": [], "frameId": null, "boundElements": null,
  "seed": 1003, "version": 1, "versionNonce": 2003,
  "isDeleted": false, "updated": 1, "link": null, "locked": false,
  "points": [[0, 0], [120, 0]], "lastCommittedPoint": null,
  "startBinding": null, "endBinding": null,
  "startArrowhead": null, "endArrowhead": "arrow", "elbowed": false
}
```

Group. A rectangle with `"strokeStyle": "dashed"`, `"backgroundColor": "transparent"`, `"roundness": { "type": 3 }`, and `"boundElements": null`. Two sizes:

- An outer group, such as a whole app or a whole diagram, has stroke `#1e1e1e`. Its label is free text of `fontSize` 36, placed outside, 75 px above the group's top left corner.
- An inner group, such as "browser" or "servers", has stroke `#868e96`. Its label is free uppercase text of `fontSize` 18 in `#868e96`, placed inside, 20 px from the left edge and 10 px from the top edge.

Size a group after you size its boxes. Take the lowest `x` and `y` and the highest `x + width` and `y + height` of the boxes inside it, then add 40 px of padding on each side, and 40 px more at the top for an inside label. A box grows to fit a long label, so never size a group from the default box width.

## Layout

- Make boxes 200 by 80, or 230 by 110 for labels of two or three lines.
- Size a label at about 13 px of width per character at `fontSize` 20, and 25 px of height per line. Make a box at least 60 px wider than its label.
- Leave at least 120 px between boxes so arrows stay readable.
- Draw a build-up series in one file. Place each step to the right of the last, with a free text title "Step 1", "Step 2", and so on, of `fontSize` 32, above it. Each step redraws the previous one and adds one part.
- Use one fill color per kind of part. The user's palette: `#a5d8ff` blue, `#b2f2bb` green, `#ffec99` yellow, `#d0bfff` purple, `#e9ecef` grey for outside actors. Keep it to four colors or fewer per drawing.

## Linking

In a project vault, embed the drawing in the note it explains with `![[<name>.excalidraw]]`, such as a module note in `docs/modules/`. Link it with `[[<name>.excalidraw]]` from a plan or ADR that mentions it. Lessons in a learn-topic workspace are HTML and can't embed it, so give the file path in the lesson and in your reply.

Tell the user the file path after you write it. The drawing only shows in Obsidian, so keep the chat diagram in the reply.
