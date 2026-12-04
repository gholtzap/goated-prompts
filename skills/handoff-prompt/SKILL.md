---
name: handoff-prompt
description: Turn the agreed plan into a Markdown handoff prompt for another capable, trusted agent. The user copies and pastes it. Run only when the user asks.
disable-model-invocation: true
---

# Handoff prompt

Write a handoff prompt for another highly capable, trusted agent to carry out the plan agreed in this conversation. Present it as a single Markdown block the user can copy and paste.

Include what the receiving agent cannot know without this conversation:

- The goal and what done looks like.
- The relevant repository, files, and areas of code.
- Decisions already made and the reasons for them.
- Known constraints and anything that was tried and ruled out.

Do not be overly defensive. Trust the agent. Skip step-by-step instructions it can work out itself, and skip warnings it does not need.
