---
name: tdd
description: Test-driven development. Use when building logic or data code test-first, fixing a bug with a regression test, when the user mentions "red-green-refactor" or TDD, or when another skill says to build at the seams.
---

# Test-driven development

TDD is the red to green loop. This skill says what makes that loop produce tests worth keeping: what a good test is, where tests go, the anti-patterns, and the rules of the loop. Consult every section before and during each cycle, not after.

Read `docs/glossary.md` if it exists, so test names use the project's domain terms. Respect the ADRs in `docs/adr/` for the area you're touching.

## What a good test is

A test checks behavior through a public interface, not implementation details. The code behind it can change entirely and the test should still pass. A good test reads like a specification: "user can check out with a valid cart" names a capability, and it survives refactors because it ignores internal structure. The **my-skills:principle-test-behavior-not-implementation** skill has the rule.

See [tests.md](tests.md) for examples and [mocking.md](mocking.md) for when to mock.

## Seams: where tests go

A **seam** is the public boundary you test at, where you observe behavior without reaching inside. Tests live at seams, never against internals.

Test only at agreed seams. In a vertical slice, the seams are the calls the UI makes, listed after the UI is built. If the plan or ticket already names them, use those. Otherwise, write down the seams you propose, with one line each on what a test there catches and what it misses, and confirm them with the user before you write a test.

The stubbed UI step gets no tests. Check it by running the app. Tests against stubs mostly test the stubs.

When the shape of the interface itself is in question, such as how deep the module is or where the seam belongs, read the **my-skills:codebase-design** skill for the vocabulary.

## Anti-patterns

- **Coupled to the implementation.** The test mocks internal collaborators, tests private functions, or checks through a side channel, such as querying the database instead of using the interface. It breaks when you refactor and the behavior hasn't changed.
- **Tautological.** The assertion computes the expected value the same way the code does, such as `expect(add(a, b)).toBe(a + b)`, so it can never disagree with the code. Expected values come from an independent source: a known literal, a worked example, or the plan.
- **Horizontal.** All tests first, then all the code. Bulk tests check imagined behavior and lock in a test structure before you understand the code. Write one test, then the code that passes it, then the next test.

## Rules of the loop

- **Red before green.** Write the failing test first. Run it and confirm it fails for the reason you expect. Then write only enough code to pass it.
- **One seam at a time.** One test and one minimal implementation per cycle.
- **Refactor at review.** Refactoring belongs to the review step, not the red to green cycle.

## Bug fixes

For a bug, the failing test is a regression test: the smallest test that would have caught the bug. Write it before the fix, watch it fail for the reason the user described, fix, and watch it pass. The **my-skills:diagnosing-bugs** skill covers hard bugs.

Prefer no new test to a bad one. Skip the test when it would mostly test mocks, depend on timing or global state, need expensive setup for a small fix, or get deleted right after. Use the closest executable check instead, such as a script, a browser check, or a command that reproduces the bug.

Don't change a test to match a wrong implementation. Don't weaken an assertion unless the intended behavior changed, and say why.

## Report the evidence

Name the test or check that failed before the change and the failure it showed. Name the run that passed after. If you couldn't show a failure first, say why and name the check you used instead.

Adapted from mattpocock/skills by Matt Pocock and pstack by Lauren Tan, MIT License.
