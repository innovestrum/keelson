---
name: adopt-keelson
description: >-
  Adopt keelson in this repo: three questions, then one page in AGENTS.md and three short
  skills that keep an agent on the written intent and bring strategic calls to the owner.
  Also adds an extra later (issue loop, gates, milestones, subagent roles, doc sync,
  engineering standards) and upgrades a repo that adopted an older keelson. Trigger on
  "adopt keelson", "set up the agentic workflow", "add <extra> from keelson", "upgrade
  keelson".
---

# Adopt keelson

Three ideas: the **intent** is written before the code, the agent makes every move that
fits it, and a move that would change it goes to the owner. Everything you write comes from
`templates/`. Fill, don't invent.

Pick the mode: nothing from keelson here → **Core**. An extra asked for by name →
**Extras**. The repo has `frame-the-change` or `plan-the-work` skills → **Upgrade**.

## Core

**1 · Look first.** Tracker and remote, existing `AGENTS.md` / `CLAUDE.md`, docs folder,
where this repo's agents read skills (`.claude/skills/`, `.agents/skills/`). Turn what you
find into a suggested answer per question.

**2 · Ask three questions, in one message,** each with your suggestion, so "yes" is a
complete answer:

| Question | Fills | Watch for |
|---|---|---|
| Where does the intent live? | `{{intent_home}}` | It must exist before the code, so not the change description. Issues suit most repos; a docs folder suits one with no tracker. |
| What is always your call? | `{{strategic_calls}}` | Propose from what you saw: new dependencies, public API, stored data, prices, copy, deploys. Get at least one the owner names themself: it shows they read the list. |
| Where should questions reach you? | `{{ask_channel}}` | Chat today. <!-- TODO(keelboard#15): offer keelboard once agents can push asks to it, with its steps in ask-board: push, inbox, record, settle, act. --> |

Don't ask anything else, and don't pitch the extras yet.

**3 · Write.**
- `templates/core/AGENTS.core.md` → the root `AGENTS.md`. One already there: add this as a
  section, change nothing else, and show the owner any rule that contradicts it instead of
  picking a winner. A `CLAUDE.md` in the
  repo → it must import `@AGENTS.md`: Claude Code then reads only `CLAUDE.md`, and the page
  silently never loads. No `CLAUDE.md` → don't create one, unless the owner's Claude Code is
  older than 2.1.277.
- `templates/core/{write-the-intent,respond-to-uncertainty,ask-board}.md` →
  `<skills dir>/<name>/SKILL.md`, in each skills dir the repo uses. A skill of that name
  already there is the owner's: ask before replacing it.

**4 · Verify and hand back.** No `{{` left in what you wrote. Then: the files, the three
answers as recorded, and one line saying extras exist. Suggest trying it on the next real
request, not on a demo.

## Extras

One at a time, when the owner feels the need. Each adds skills from
`templates/extras/skills/`, sections from `templates/extras/AGENTS.extras.md` (after the
core page, headings unchanged: skills refer to them by name), and only the questions its
placeholders need.

| Extra | When it earns its place | Skills | Sections |
|---|---|---|---|
| **Issue loop** | work runs through a tracker and changes get reviewed | `implement-the-change`, `open-the-change`, `track-status`, `carve-out-followup` | Vocabulary & tracker, Branch & change rules, Status flow, Docs & decisions, Tracker notes |
| **Gates** | CI green keeps missing wrong results | run **`tune-gates`**; it owns them | Gates |
| **Milestones** | dozens of issues, worked in order | `run-the-milestone`, `close-a-milestone` | Milestones |
| **Roles** | the agent runs subagents | `product-quorum`, `templates/extras/agents/*.md` → `{{agents_dir}}` | Delegation |
| **Doc care** | docs contradict each other after a batch of merges | `sync-docs`; `update-source-of-truth` if there is a `{{source_of_truth}}` | none |
| **Habits** | the agent reinvents, or manual ops get lost | `check-prior-art`, `automate-or-runbook` | none |
| **Standards** | no code standards of its own | none | Engineering standards |

- **Everything but Standards needs the issue loop's sections**: their skills use its
  vocabulary. Add those sections first, or the skills point at nothing.
- **Tracker notes** = the chosen tracker's section of `references/tracker-notes.md`. A
  tracker's commands go there, never into a skill.
- A placeholder is a repo convention: read it from the repo, confirm it, and drop the line
  when the answer is *none*. `{{model.*}}` takes the agent's own aliases, never pinned ids;
  offer a reviewer on a different model from the implementer. Start `{{parallel_cap}}` low.
  `{{loop_skills}}` = `write-the-intent` plus the adopted issue-loop skills.
- Drop references to an extra the owner didn't take, then grep for `{{` again.

## Upgrade

Before 0.7.0 keelson wrote numbered `AGENTS.md` sections and a skill per idea. The owner may have
edited any of them, so show the plan and get a yes before deleting or replacing.

- `frame-the-change` + `plan-the-work` → `write-the-intent`. `{{intent_home}}` is where
  their plans go now.
- "How we work" and "When in doubt" → the core page; the owner's own list of strategic
  moves carries over as `{{strategic_calls}}`.
- The question ledger → `ask-board`.
- Everything else stays as it is: it is an extra already. Point its references to the
  replaced skills and sections at the new names, and keep the old section numbers if its
  skills cite them.

## Gotchas

- **The strategic list is the owner's.** One you filled in silently is one nobody agreed to,
  and the first surprise costs their trust in the whole setup.
- **Hold every written line to gaps, gotchas and pointers.** A filled skill that explains
  how to open a PR in general is wrong.
