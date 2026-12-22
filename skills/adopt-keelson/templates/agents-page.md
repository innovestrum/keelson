<!-- TEMPLATE: a section of the client AGENTS.md. Delete this comment on write. -->
# How we work

Every move is one of two kinds, and the kind says who decides.

| | What it is | Who decides |
|---|---|---|
| **Strategy** | what we do and why | the owner |
| **Tactics** | how we do it | the agent |

If a rule here conflicts with anything else, this file wins.

## Strategy

- **For the whole project:** {{strategy}}.
- **For one piece of work:** **Goal**, **Not doing** and **Decisions** in its intent. The
  agent drafts them from the request and never changes them alone.
- Intents live in **{{intent_home}}**, one per piece of work. **No written intent, no code**
  (`write-the-intent`).

## The line

> Does this move change the strategy?

- **No → tactics: do it.** Branch, code, doc, test, commit, change the Plan and Assumptions.
- **Yes → strategy: ask** (`ask-board`), before the move.
- **Can't tell** → `respond-to-uncertainty`.

**Hard to take back → stop for the owner's yes, even when it is tactics:** push, merge,
publish, deploy, delete, send, pay. Finish the work, show it, then ask. A standing yes counts
only if the owner wrote it under **Strategy**.

## Asking

- Questions go to **{{ask_channel}}** (`ask-board`).
- An answer goes into **Decisions** first, then you act on it.
- **A subagent can't ask.** It stops and returns
  `ESCALATE: {question, options, recommendation, what is blocked}`. Its dispatcher asks,
  then resumes the *same* agent with the answer.
- **Never settle a strategic call in a change description.** By review it is already
  built, and the owner is choosing between accepting it and paying for it twice.
