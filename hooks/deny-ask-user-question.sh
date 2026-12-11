#!/bin/sh
# PreToolUse hook for AskUserQuestion. The matcher in hooks.json is an exact tool name, so this script runs for no other tool.
cat <<'EOF'
{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"The user blocks the AskUserQuestion dialog. Ask design decisions as a grilling round written in chat, per the my-workflow and grilling skills. Number the questions **Q1**, **Q2** and so on. Give each one a **recommended:** answer and say why in one or two sentences. Then end your turn and wait for the answers."}}
EOF
