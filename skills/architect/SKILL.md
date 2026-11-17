---
name: architect
description: "Sketch types, signatures, and module structure before code, then stay in the loop while implementation fills in. Use for /architect, 'architect this', 'design this', or non-trivial work where jumping to code would lock in the wrong shape."
disable-model-invocation: true
---

# Architect

Before writing code, trace every system the change touches. Then sketch two different shapes for it: types, signatures, and module boundaries. Judge each shape on three tests: each piece of state has one owner, each task has one way to do it, and callers need to know least.

Show the user both shapes and recommend one, in the format of the **my-skills:grilling** skill. The user picks. Wait for the answer before writing code. Record the choice as an ADR when it passes the three ADR tests in the **my-skills:domain-modeling** skill.

Stay in the loop while the implementation fills in. Redesign instead of patching if workarounds repeat, and bring the new shape back to the user.

For a large or contested design, use the "design it twice" process in the **my-skills:codebase-design** skill instead of sketching alone.

Adapted from pstack by Lauren Tan, MIT License.
