---
name: ketchup
description: Catch the user up on what changed in this session since their last message, in plain words and small visuals, then list every decision waiting on them with what they need to make it from the reply alone.
disable-model-invocation: true
---

# Ketchup

Catch the user up on what changed since the last message they wrote before `/ketchup`, and help them understand each change, not only where it stands. Then lay out every decision waiting on them so they can make it from your reply alone. Notifications and subagent reports are not their messages. Assume the user remembers their last message and nothing after it.

Use the voice of the **my-skills:bro** skill: plain words, short sentences, no jargon. Say what changed for the user, not how you did it. Say "the tests pass", not "CI is green". Leave out hashes, file paths, commands, and test counts unless the user needs one to act. Call each PR, branch, issue, or session by a name the user would know. Write it all through the **my-skills:unslop** skill.

## Gather what changed

Keep this turn read-only. Don't change code, start an app or job, or post anything. Collect your own work since that message, subagent reports, and what other sessions sent. Check the current state of each PR, CI run, Linear issue, or session this one touched. Check each number you will show against its source, and say so if you correct one.

An action item is a decision or step only the user can take: a product or design choice, an approval, an irreversible action, or access you lack. Include any still waiting, even one raised before their last message. Work you can still do yourself is not an action item. Never make one up to fill the reply.

For each item, collect its link, what it changes for users, the evidence behind your pick, its risk, and your pick. Write "unknown" for a fact you don't have.

## Write the reply

Spend the words on the decisions, not the story. Keep what happened under 100 words, not counting pictures. Give each action item about 30 words. Never cut items or shrink them to fit a word count.

1. **Open** with one sentence naming what waits on the user, or saying nothing does. If nothing happened and nothing waits, say so and stop.
2. **Show what happened**, pictures first: screenshots and recordings the work produced, then any diagram that explains a change. Then one short bullet per thing the user asked for: what came of it, and whether it is done, still running, failed, or not checked. Write each line as you'd say it aloud: "Search was slow because of a missing index", not "Search: done". Name any bug found and fixed on the way. Never mark something done that still waits on the user. Then name, in one line, any work left that you can do yourself.
3. **List the action items.** For each, the decision the user owns and your pick, what it changes for users, your evidence, and its risk, even when low: "Low risk, only the colors change." When several items share one decision, such as a set of PRs to merge, write the decision and pick once, then one bullet per item, riskiest first. For a choice between options, give each option with what it gets the user and what it costs. Say what waiting costs only when it is more than a delay.

Ask the decisions in the format of the **my-skills:grilling** skill.

## Visuals

A visual is a picture: a screenshot, a recording, a Mermaid diagram, or a chart. A Markdown table is not a visual.

Draw one when a picture explains faster than sentences: how a system or flow works, a chain of PRs or Linear issues with each one's state, a before and after, or options side by side. Never draw a status list, a list of action items, or boxes with nothing connecting them. Never state a fact twice.

Keep each visual readable at a glance: at most six boxes, at most eight words in each, in plain words. Embed screenshots inline when the change is visible. If a visible change has none, mark its line "No screenshot yet" and say what changed on screen. Never invent a number, and never draw a screen you didn't capture.

Adapted from pstack by Lauren Tan.
