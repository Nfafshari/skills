---
name: principle-minimize-reader-load
description: "Apply when reviewing or shaping code that's hard to trace. Count layers between question and answer, and hidden state in the reader's head; collapse one-caller wrappers and shrink mutable scope."
---

# Minimize reader load

Reader load is the work a reader must do to understand code. It has two separate parts: the layers to trace between the question and the answer, and the hidden or mutable state the reader must hold in their head. Keep both low.

- Collapse layers that only forward: wrappers with one caller, adapters with no second implementation, pass-through methods. Inline them.
- Shrink the scope of state: returns over mutations, locals over fields, fields over module state, module state over globals. Derive a value instead of keeping two copies in sync.
- Name an invariant once at the boundary, not in every consumer.

The test: can a new reader answer "where does X come from?" and "what can change X?" in under 30 seconds? If not, cut layers or cut state.

From pstack by Lauren Tan, MIT License.
