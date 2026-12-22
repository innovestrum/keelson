---
name: adopt-keelson
description: >-
  Set up keelson in this repo: three questions, then one page in AGENTS.md and three short
  skills that keep an agent on the written intent and bring strategic calls to the owner.
  Also upgrades a repo that adopted keelson 0.x. Trigger on "adopt keelson", "set up
  keelson", "upgrade keelson".
---

# Adopt keelson

The **intent** is written before the code, the agent makes every move that fits it, and a
move that would change it goes to the owner. Everything you write comes from `templates/`.
Fill, don't invent.

The repo already has `frame-the-change` or `plan-the-work` skills → read **Upgrade** first.

## 1 · Look first

Tracker and remote, existing `AGENTS.md` / `CLAUDE.md`, docs folder, where this repo's
agents read skills (`.claude/skills/`, `.agents/skills/`). Turn what you find into a
suggested answer per question.

## 2 · Ask three questions, in one message

Each with your suggestion, so "yes" is a complete answer. Ask nothing else.

| Question | Fills | Watch for |
|---|---|---|
| Where does the intent live? | `{{intent_home}}` | It must exist before the code, so not the change description. Issues suit most repos; a docs folder suits one with no tracker. |
| What is always your call? | `{{strategic_calls}}` | Propose from what you saw: new dependencies, public API, stored data, prices, copy, deploys. Get at least one the owner names themself: it shows they read the list. |
| Where should questions reach you? | `{{ask_channel}}` | Chat today. <!-- TODO(keelboard#15): offer keelboard once agents can push asks to it, with its steps in ask-board: push, inbox, record, settle, act. --> |

## 3 · Write

- `templates/agents-page.md` → the root `AGENTS.md`. One already there: add this as a
  section, change nothing else, and show the owner any rule that contradicts it instead of
  picking a winner.
- A `CLAUDE.md` in the repo must import `@AGENTS.md`: Claude Code then reads only
  `CLAUDE.md`, and the page silently never loads. No `CLAUDE.md` → don't create one, unless
  the owner's Claude Code is older than 2.1.277.
- `templates/{write-the-intent,respond-to-uncertainty,ask-board}.md` →
  `<skills dir>/<name>/SKILL.md`, in each skills dir the repo uses. A skill of that name
  already there is the owner's: ask before replacing it.

## 4 · Verify and hand back

No `{{` left in what you wrote. Then the files, and the three answers as recorded. Suggest
trying it on the next real request, not on a demo.

## Upgrade from 0.x

0.x wrote numbered `AGENTS.md` sections and a skill per idea, and the owner may have edited
any of them. Show the plan and get a yes before deleting or replacing.

- `frame-the-change` + `plan-the-work` → `write-the-intent`; `{{intent_home}}` is where
  their plans go now. Point the other skills' references at the new name.
- "How we work" and "When in doubt" → the page. The owner's own list of strategic moves
  carries over as `{{strategic_calls}}`.
- The question ledger → `ask-board`.
- Everything else (gates, status flow, milestones, roles, standards) keeps working and is
  the repo's own from now on. keelson no longer ships it; don't delete it unasked.

## Gotchas

- **The strategic list is the owner's.** One you filled in silently is one nobody agreed to,
  and the first surprise costs their trust in the whole setup.
