---
name: blast-radius
description: "Find what a change could break somewhere else before it ships, beyond the diff, and prove the one fact it's safe because of by running real code instead of writing it up. Use for /blast-radius, 'what could this break', or reviewing a small diff you don't trust."
disable-model-invocation: true
---

# Blast radius

Find what a change breaks somewhere else, before it ships.

The **my-skills:how** skill tells you what the code does. The **my-skills:why** skill tells you why it has that shape. This skill tells you what the change breaks somewhere else.

Listing the callers is not the job. Grep finds those in a second. The job is the breakage grep won't show you.

## Don't trust your own writeup

A writeup that sounds right proves nothing. It reads as convincing whether or not it's true. So don't hand back only the writeup. Find the one or two facts the change's safety depends on and prove them by running code.

### How sure are you

For each fact the safety depends on, get it as far down this list as is cheap, and say where it stopped.

1. You said so. Worth nothing on its own.
2. You pointed at the line. A real `file:line`, or the library's own source.
3. You showed the bad case can't happen. You walked the failure step by step and it doesn't reach.
4. You ran it. A script or test that calls the real code and fails loudly if you're wrong.
5. You reproduced it in the running app.

Step 4 is usually one small script that imports the same library the app ships and calls the exact function you're worried about. Step 5 can use the project's `verify-<app>` skill if it has one.

## Steps

1. Read the change: the diff, the symbols it adds, changes, and deletes, and what it now does differently, including what the diff doesn't spell out. Read the PR and its commits.
2. Find the one fact it's safe because of. Most changes that look risky are safe because of one fact, such as "this call only drops cache entries that are already dead and does nothing else". If that fact holds, most of the risky cases clear at once. Spend your time here, not on a long list of maybes.
3. Look where grep stops. Read the source of the library you call, and check its pinned version and any local patch. Work out when things run: microtasks, unmount and teardown, render order. Follow what a symbol search misses: the JSON an API returns, a database column, a wire format, another language reading the same bytes, a feature flag, code three calls downstream.
4. Be honest about each risk. Give it a real chance of happening and a real cost if it does. Keep the risks you confirmed. List the ones you checked and cleared separately. Cite a real `file:line`. A search that finds nothing is still an answer. Never make up a caller or an API.
5. Prove the one fact. Write a script or test that runs the real code, run it, and paste what happened.

## What to hand back

- **What it does.** What changed, including the part that isn't obvious.
- **The one fact it's safe because of.** State it, say which step of the list you got it to, and show the proof. If you couldn't prove it, write "unproven".
- **Risks.** For each: how it breaks, the `file:line`, how likely and how bad, and how to check. Paste the proof for the ones that matter.
- **Cleared.** What you checked and why it's fine.
- **Before you merge.** The cheapest test or repro that catches the real bug, including the script you wrote.

Write it through the **my-skills:unslop** skill, cite real code, and strip anything private before it goes anywhere public.

Adapted from pstack by Lauren Tan, MIT License.
