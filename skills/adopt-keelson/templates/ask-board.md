---
name: ask-board
description: >-
  Activate when a move changes the strategy and needs the owner, when a subagent returns
  ESCALATE, and when the owner has answered. Main session only: a subagent returns
  ESCALATE instead.
---

## Ask

One decision per ask, in the owner's language, readable without opening the code:

- **Question**: one line.
- **Why now**, and **what waits** for the answer.
- **Options**: each with its consequence for the user or the project, not its
  implementation.
- **Recommendation**: one, with the reason. No recommendation means the research isn't
  finished, unless it is purely the owner's taste or schedule.

Show the thing itself (a screen, sample output, a worked example) where there is one: a
description gets approved and then rejected on sight.

Batch open asks into one message or one board visit. Meanwhile keep working on whatever
doesn't depend on them.

## Take the answer

1. **Write it into the intent's Decisions**, dated, in the owner's words. An answer that
   holds beyond this work also goes into the project's strategy (`AGENTS.md`), so it is
   asked once.
2. **Then act**, or resume the agent that escalated. In the other order, a session that
   dies in between leaves work nobody can explain.

A free-text answer replaces your options: act on the text. "Later" is not a yes: leave the
ask open and what waits for it unbuilt. Silence isn't one either.

## Where asks live: {{ask_channel}}

A numbered list with lettered options, answerable as `1a 2b`. Chat scrolls away, so also
note each open ask in its intent, and rebuild the list from there, never from memory.
