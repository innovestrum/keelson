---
name: write-the-intent
description: >-
  Activate the moment the user asks for a change ("fix X", "add Y") or you pick up
  existing work, before any code. Writes down the strategy for this work (what and why)
  and the tactics (how), so drift has something to be measured against.
---

Write it in `{{intent_home}}`. If one already exists for this work, update it; two
intents for one piece of work is how they start to disagree.

| Part | Kind | What |
|---|---|---|
| **Goal** | strategy | the outcome a user would notice, and who gains; not the code change |
| **Not doing** | strategy | the nearest things a reader would assume are included |
| **Decisions** | strategy | answers received, one line each, dated |
| **Plan** | tactics | 3–7 concrete moves; more than 7 is usually two pieces of work |
| **Assumptions** | tactics | what you picked where nobody said |

Strategy is the owner's, tactics are yours (`AGENTS.md`).

A small fix needs one line of Goal and one of Plan. Skip only for exploration the user
called throwaway.

1. **Check recent history of what you'll touch.** The value you're about to change may
   have been set on purpose last week. If so, say it in the intent.
2. **Draft all five parts from the user's own words.** Anything in Goal or Not doing that
   they didn't say or clearly imply is a question, not a sentence. So is a Goal that
   conflicts with the project's strategy.
3. **Go or ask.** Every Plan move is tactics → start in the same turn; the request was the
   go-ahead, but not for a push, a merge or anything else hard to take back. One that
   changes the strategy → `ask-board`, quoting that move, and start only the moves that
   don't depend on the answer.

**Found something outside Goal?** It gets its own intent, or a line to the owner. It never
quietly grows this one.

**When the work ends,** read the result against Goal and Not doing, not against Plan: a
finished plan that misses the goal isn't done. If users will notice the change, let a fresh
context do this check. The one that built it shares its own blind spots.
