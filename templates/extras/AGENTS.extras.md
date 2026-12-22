<!--
  TEMPLATE: sections the extras add to a client AGENTS.md, after the core page. Write only
  those the adopted extra names (adopt-keelson, "Extras"). Skills refer to sections by
  heading, so keep the headings as they are. Delete the comments on write.
-->

## Vocabulary & tracker

- Tracker: **{{tracker}}**. Work item = **{{issue}}**. Change request = **{{change}}**.
- Board: **{{board}}**; status field **{{status_field}}**. The board is the source of
  truth for workflow state — don't mirror it to labels (unless *Tracker notes* says
  the board *is* labels).

## Branch & change rules

- Trunk-based: **`{{default_branch}}`** stays green and releasable. Work on
  **`{{branch_pattern}}`**. Isolation: **{{isolation}}**.
- Every {{change}} **references its {{issue}}** in the body (the auto-close keyword,
  e.g. `Closes #<n>`), and uses the title format **`{{change_title_format}}`**.
- Merge style: **{{merge_style}}**.
- Required green checks before merge: **{{quality_gates}}**.
- Frozen paths — a {{change}} touching them merges only on the user's ack:
  **{{frozen_paths}}**.
- **Size is a conversation trigger, not a target.** Past ~{{size_cap}} added lines,
  split separable concerns into linked {{issues}}; if the work is one cohesive thing
  (a sweeping rename, a vendored import, an ADR adoption), label it
  **`{{oversize_label}}`** and say why in the body. Never strip content that earns
  its keep just to fit.

## Status flow

Move the {{issue}} on **{{status_field}}** at each lifecycle moment:
intent written → **{{status.planning}}**, work opens → **{{status.in_progress}}**,
{{change}} up for review → **{{status.in_review}}**, merged & criteria met →
**{{status.done}}**; blocked → **{{status.blocked}}**, dropped →
**{{status.deferred}}**. Tick acceptance boxes only with cited evidence.

- **Queue:** `{{priority_field}}` — `{{priority.now}}` → `{{priority.next}}` →
  `{{priority.later}}`. **Dependencies:** {{dependency_link}}. Every {{issue}} carries a
  status and a priority from the moment it's filed.
- **Buckets** (parking parents, never worked as the active {{milestone}}):
  `{{backlog_bucket}}` for "later / unsure", plus {{buckets}}.
- **Labels:** `{{needs_user_label}}` = waits on the user; `{{triage_label}}` = awaits
  placement by the coordinator.

## Docs & decisions

- **Doc system: {{docs_system}}** (in-repo / external wiki / mixed). Source of truth for
  product/architecture/process lives at **`{{docs_root}}`**. A change that alters
  behaviour updates the relevant doc **in the same {{change}}**.
- A Decision that outlives its work (new framework/service, major library swap, divergence
  from a documented path) also gets an ADR in **`{{adr_dir}}`**, numbered monotonically;
  mark superseded ones. An ADR is a file write: open the {{isolation}} first, or it strands
  outside the {{change}}.

## Engineering standards

<!-- InnoVestrum standards — adopt as-is, trimmed, or extended in the interview. -->
- **Code quality** — clean-code, DRY, SOLID, KISS, YAGNI, GRASP. Keep cyclomatic and
  cognitive complexity, coupling, and inheritance depth low. Comments explain only
  the non-obvious.
- **Architecture** — OOP via composition/inheritance/polymorphism; dependency
  injection & inversion of control; extensible but not over-engineered; prefer modern
  libraries.
- **Process** — ask before hardcoding a value to fix a bug (surface it in config, not
  inline). Keep `README.md` current. Tag temporary workarounds `TODO(ref):` with a
  removal trigger.
- **Cloud / infra** — 12-factor, cloud-native; Alpine-based images unless there's a
  hard reason.
- **Authoring** — write gaps, gotchas, pointers; cut what a competent agent already
  knows. Senior-engineer handover note, not a tutorial.

## Milestones

Work groups under **{{milestone}}s**, worked in order. Each has an **exit criterion**
met with evidence before the next opens. Don't pull future-{{milestone}} scope
without recorded approval on the {{issue}}.

## Gates <!-- rows for adopted gates only; tune-gates writes this section -->

Post-change verification beyond CI:
- **`review-gate`** — after CI is green on a {{change}} that produced an artifact,
  review it against its spec; self-heal small drift, escalate structural.
- **`source-change-gate`** — when the {{change}} edits `{{source_of_truth}}` itself,
  realize it, confirm the intended change, escalate collateral drift to other elements.
- **`source-sync-gate`** — check `{{source_of_truth}}` and its implementation haven't
  drifted.
- **`parity-gate`** — at {{milestone}} close, check `{{targets}}` stay equivalent.
- **`sync-docs`** — after a batch of merges, reconcile cross-document contradictions
  in `{{docs_root}}`.

## Delegation

The skills are shared by the main session and its subagents; this section says **who**
runs them. Role definitions live in `{{agents_dir}}`.

| Role | Runs | Hands back |
|---|---|---|
| **Main — orchestrator** | run-the-milestone (sweep, triage, dispatch, re-plan), write-the-intent for a new request, ask-board, merge, track-status close-out, close-a-milestone, product-quorum | the recap and end-of-run summary; every call that is the user's |
| **loop-runner** | write-the-intent (Plan) → implement-the-change → open-the-change → gates | a green, gated {{change}} + `follow-ups` + `blockers found`, or `ESCALATE` — never merges |
| **researcher** | analysis before code, on the {{issue}} it's handed | a proposal + evidence + open questions; no edits, {{change}}s or tracker writes |
| **gate-reviewer** | one adopted gate, on a fresh context | findings |
| **scout · gate-runner · change-watcher** | no lifecycle skills | compact records; never decide |

- **Delegate code work by default** — one loop-runner per {{issue}}, up to
  **{{parallel_cap}}** in parallel on disjoint files, each dispatch naming its siblings.
  **Collision hot spots** — never two in flight on one: {{hot_spots}}. Main works inline
  only on: {{inline_exceptions}}.
- **Resume a runner only** for its escalation answer or a pre-merge fix. The next stacked
  {{change}}, a post-merge rebase or a follow-up is a fresh dispatch: a long-lived context
  costs more than a short brief.
- **Escalation** is the core's `ESCALATE` contract (*Asking*). A tactical, reversible choice
  isn't one: take the conservative option and record it under the intent's Assumptions.
- **Needs research first** (experiments on data, comparing variants) → researcher before
  loop-runner; code starts after the user picks a variant.
- **Main never opens a screenshot or image artifact.** It links it, names the region in
  words, and asks scout to describe one it must judge — images are the costliest thing to
  keep in a long-running context.
- **Nested dispatch is foreground-only.** A background child reports to the top-level
  session, not to the subagent that dispatched it. Background dispatch is main's alone;
  a notification for an agent main didn't dispatch gets forwarded to its dispatcher.
- **Review on a different model where you can.** Stacked judgment on one model shares
  its blind spots; gate-reviewer runs on {{model.reviewer}}.

## Tracker notes

<!-- The establisher folds the chosen tracker's section from references/tracker-notes.md here. -->
{{tracker_notes}}

---

*Authoring rule for everything here:* **gaps, gotchas, pointers only** — never tell
an agent how to do what it already knows. Cut generic syntax and obvious procedure;
re-cut after drafting.
