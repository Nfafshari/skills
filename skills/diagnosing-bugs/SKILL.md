---
name: diagnosing-bugs
description: Diagnosis loop for hard bugs and performance regressions. Use when the user says "diagnose" or "debug this", or reports something broken, throwing, failing, or slow.
---

# Diagnosing bugs

A discipline for hard bugs. Skip a phase only when you can say why.

Read `docs/glossary.md` if it exists, to get the terms for the modules involved. Check the ADRs in `docs/adr/` for the area you're touching.

## Redact

This skill has you show commands, outputs, and captured artifacts. Redact every secret first: write `<REDACTED>` in its place. Build loops that read credentials from environment variables, so the credential never appears in what you show. Captured artifacts carry auth headers, so quote only the lines that carry the signal.

If the redacted output is not enough to diagnose the bug, say so and ask the user.

## Phase 1: Build a feedback loop

This phase is most of the work. With a pass or fail signal that goes red on this bug, you will find the cause, because bisection, hypotheses, and instrumentation all run on that signal. Without one, reading code won't find it.

Spend most of your effort here. Try every way below before you give up.

### Ways to build one, roughly in this order

1. A failing test at whatever seam reaches the bug: unit, integration, or end to end.
2. A curl or HTTP script against a running dev server.
3. A CLI command with a fixture input, diffing stdout against a known good snapshot.
4. A headless browser script, with Playwright or the project's `verify-<app>` skill, that drives the UI and asserts on the DOM, console, or network.
5. A replayed trace. Save a real request, payload, or event log to disk and replay it through the code path alone.
6. A throwaway harness. Start the smallest part of the system that runs the bug's code path, such as one service with mocked dependencies, and call it with one function.
7. A property or fuzz loop. If the bug is "sometimes wrong output", run 1000 random inputs and look for the failure.
8. A bisection harness. If the bug appeared between two known states, such as commits, datasets, or versions, script "start at state X, check, repeat" so `git bisect run` can drive it.
9. A differential loop. Run the same input through the old and new version, or two configs, and diff the outputs.
10. A human in the loop script, as a last resort. If a person must click, copy `scripts/hitl-loop.template.sh` and edit its steps, so the loop stays structured. You read what it captures.

### Tighten the loop

Once you have a loop, improve it:

- Make it faster. Cache setup, skip unrelated startup, narrow the test scope.
- Make the signal sharper. Assert on the specific symptom, not "didn't crash".
- Make it deterministic. Pin time, seed random numbers, isolate the file system, freeze the network.

A 30 second flaky loop is barely better than none. A 2 second deterministic one is what you want.

### Bugs that don't reproduce every time

The goal is a higher reproduction rate, not a clean repro. Run the trigger 100 times, run in parallel, add load, narrow timing windows, add sleeps. A bug that fails half the time is debuggable. One that fails 1% of the time isn't yet, so keep raising the rate.

### When you can't build a loop

Stop and say so. List what you tried. Ask the user for one of these: access to an environment that reproduces it, a redacted artifact such as a HAR file, log dump, or screen recording with timestamps, or permission to add temporary production instrumentation. Don't form hypotheses without a loop.

### Done when the loop can go red

Phase 1 is done when you can name one command, such as a script path, a test command, or a curl, that you have already run at least once. Show the command and its redacted output. The command must be:

- [ ] Red-capable. It runs the actual bug code path and asserts the user's exact symptom, so it goes red on this bug and green once fixed. "Runs without erroring" doesn't count.
- [ ] Deterministic. Same verdict every run. For flaky bugs, a pinned and high reproduction rate.
- [ ] Fast. Seconds, not minutes.
- [ ] Runnable by you. A person in the loop only through `scripts/hitl-loop.template.sh`.

If you notice you're reading code to build a theory before this command exists, stop. Jumping to a hypothesis is the failure this skill prevents. No command, no Phase 2.

## Phase 2: Reproduce and minimise

Run the loop and watch it go red.

Confirm:

- [ ] The loop shows the failure the user described, not a different failure nearby. The wrong bug leads to the wrong fix.
- [ ] The failure reproduces across several runs, or at a rate high enough to debug.
- [ ] You captured the exact symptom: the error message, wrong output, or slow timing. Later phases check the fix against it.

### Minimise

Shrink the repro to the smallest scenario that still goes red. Cut inputs, callers, config, data, and steps one at a time, and run the loop after each cut. Keep only what the failure needs.

A minimal repro leaves fewer parts to suspect in Phase 3, and it becomes the regression test in Phase 5.

Done when every remaining part matters: removing any one of them turns the loop green.

Don't move on until you have reproduced and minimised.

## Phase 3: Hypothesise

Write 3 to 5 ranked hypotheses before you test any of them. With one hypothesis you anchor on the first idea that fits.

Each hypothesis states the prediction that would prove it wrong:

> If <X> is the cause, then <changing Y> will make the bug disappear, or <changing Z> will make it worse.

If you can't state the prediction, sharpen the hypothesis or drop it.

Show the ranked list to the user before testing. They often know something that reranks it, such as "we just changed #3", or know which ones they've already ruled out. Don't wait for an answer if the user is away. Go ahead with your ranking.

If two fixes built on the same premise have failed, apply the **my-skills:principle-attack-the-premise** skill before you write a third.

## Phase 4: Instrument

Each probe tests one prediction from Phase 3. Change one variable at a time.

Tool preference:

1. A debugger or REPL, if the environment supports one. One breakpoint beats ten logs.
2. Targeted logs at the boundaries that tell the hypotheses apart.
3. Never "log everything and grep".

Tag every debug log with a unique prefix, such as `[DEBUG-a4f2]`. Then one grep finds them all at cleanup.

For performance regressions, logs usually mislead. Measure a baseline first with a timing harness, `performance.now()`, a profiler, or a query plan. Then bisect. Measure, then fix.

## Phase 5: Fix and regression test

Apply the **my-skills:principle-fix-root-causes** skill. Fix the first place the system went wrong, not the place the symptom showed up. Fix every place with the same fault.

Write the regression test before the fix, but only at a correct seam. A correct seam runs the real bug pattern as it happens at the call site. If the only seam is too shallow, such as a test with one caller when the bug needs several, a test there gives false confidence.

If no correct seam exists, that is a finding. The architecture is keeping the bug from being locked down. Note it for Phase 6.

If a correct seam exists:

1. Turn the minimised repro into a failing test at that seam, following the **my-skills:tdd** skill.
2. Watch it fail. If you forced the failure by changing code or a fixture, diff against a clean copy to prove the change landed.
3. Apply the fix.
4. Watch it pass.
5. Run the Phase 1 loop against the original, unminimised scenario.

## Phase 6: Cleanup

Before you call it done:

- [ ] The original repro no longer reproduces. Run the Phase 1 loop again.
- [ ] The regression test passes, or the missing seam is written down.
- [ ] All `[DEBUG-...]` logs are removed. Grep the prefix.
- [ ] Throwaway prototypes are deleted, or moved to a folder clearly marked for debugging.
- [ ] The commit or PR message states the hypothesis that turned out correct.
- [ ] You proposed a check that makes this bug impossible or loud next time: a lint rule, a type, a test, or an always-on signal. If no correct seam existed, propose the design change that would create one. Ask before you build it.

Adapted from mattpocock/skills by Matt Pocock, MIT License.
