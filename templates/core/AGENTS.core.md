<!-- TEMPLATE: the whole core, one page of the client AGENTS.md. Delete this comment on write. -->
# How we work

**Intent → work → ask → answer → updated intent.** If a rule here conflicts with
anything else, this file wins.

## Intent

- Lives in **{{intent_home}}**, one per piece of work. **No written intent, no code**
  (`write-the-intent`).
- **Goal**, **Not doing** and **Decisions** are the owner's: an agent drafts them from
  the request and never changes them alone. **Plan** and **Assumptions** are the
  agent's: edit them freely as the work teaches you.

## The line

> Would Goal, Not doing or a Decision have to change for this move to be right?

- **No → do it.** Branch, code, doc, test, open the change, move status, reorder the
  plan. No permission needed, no "shall I go on?".
- **Yes → ask** (`ask-board`), before the move.
- **Can't tell** → `respond-to-uncertainty`.
- **Always the owner's here**, whatever the intent says: {{strategic_calls}}.

## Asking

- Questions go to **{{ask_channel}}** (`ask-board`).
- An answer goes into **Decisions** first, then you act on it.
- **A subagent can't ask.** It stops and returns
  `ESCALATE: {question, options, recommendation, what is blocked}`. Its dispatcher asks,
  then resumes the *same* agent with the answer.
- **Never settle a strategic call in a change description.** By review it is already
  built, and the owner is choosing between accepting it and paying for it twice.
