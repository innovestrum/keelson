---
name: tune-gates
description: >-
  Establish or refine a repo's quality gates: an optional extra on top of adopt-keelson's
  core, usable without it — both the CI quality-gate policy (which checks block merge) and the
  verification gates (review, source-change, source-sync, parity). Runs in ≈2–4 rounds,
  is re-runnable to add/tune/drop a gate on a repo that already adopted keelson, and is
  the only place keelson's gates are set up. Trigger on "set up the quality gates",
  "add a gate", "tune the gates", "refine the verification gates".
---

# Tune gates

A gate asks *The line*'s question again after the work is done: does the result still fit
the intent? Two gate families; this skill owns both, end to end, so a repo can come back to
add one, tighten the checks, or drop a gate that no longer fits.

1. **CI quality gates** — the green checks that block merge (lint, test, type, coverage…)
   → `{{quality_gates}}`, plus the *policy* (CI owns them: don't pre-run locally before
   opening; local-verify only during a red-CI debug loop). The checks-string lives in
   `AGENTS.md` → *Branch & change rules*; the policy lives in `open-the-change`.
2. **Verification gates** — the post-CI, agent-run reviews, each a selectable skill:
   - **review-gate** — spec → one implementation; the {{change}} produced a reviewable
     artifact (rendered UI, generated output, a schema, a report).
   - **source-change-gate** — the {{change}} edits the `{{source_of_truth}}` *itself*;
     realize it, confirm intent, catch collateral drift to other elements.
   - **source-sync-gate** — `{{source_of_truth}}` ↔ one implementation drift.
   - **parity-gate** — {{target}} ↔ {{target}} equivalence, at {{milestone}} cadence.

Templates live at `templates/extras/skills/<gate>.md`; the gate substrate is the *Gates*
section of `templates/extras/AGENTS.extras.md` (+ the checks line in *Branch & change
rules*). Fill, don't invent. A repo from an older keelson numbers these sections (§3, §7,
§8): match by title and keep its numbers.

## 1 · Orient & pick the mode
- **Read the repo's `AGENTS.md` if it has one.** Pull vocabulary (`{{change}}`, `{{issue}}`),
  the checks, `{{milestone}}`, *Gates* rows already adopted, `{{adr_dir}}`. This is
  **refine mode** — show the user what's gated now and what's missing; change only the delta.
- **No keelson `AGENTS.md`** → **establish mode**. The gates need a substrate to defer to:
  offer adopt-keelson's core first (three questions), or — if they only want gates — capture
  the minimum (checks + *Gates* rows + the source/target vocabulary the gates read) so the written gate
  skills aren't dangling.
- **Core adopted, issue loop not** → the gates use its vocabulary: add *Vocabulary &
  tracker* and *Branch & change rules* from `templates/extras/AGENTS.extras.md` first.

## 2 · Read the repo shape (drives which gates fit)
Before proposing, learn — don't prescribe:
- **Canonical source?** Design tokens, a schema/spec, an i18n catalogue with a single home →
  `{{source_of_truth}}`. Present → the **source-change + source-sync pair** is in play.
- **How many targets?** Equivalent surfaces shipped across ≥2 `{{targets}}` (apps, platforms,
  services) → parity is in play; one target → it isn't.
- **Reviewable artifacts?** Do changes routinely produce something a human eyeballs (UI,
  generated output) → review-gate is in play.
- **CI checks today.** What blocks merge now (read the CI config / branch protection) — the
  starting point for `{{quality_gates}}`.

## 3 · The rounds
- **G1 · CI quality gates.** Which checks must be green before merge → `{{quality_gates}}`.
  Confirm the policy: CI owns the gates (don't pre-run them locally before opening); a
  local-verify carve-out is expected while debugging a red CI run whose mechanism is unclear.
- **G2 · Verification gates.** Walk the four; **adopt or skip each with the user** per §2:
  - review-gate ← changes produce reviewable artifacts.
  - source-change-gate **and** source-sync-gate ← a `{{source_of_truth}}` exists (adopt as a
    **pair** — preview the source change *and* audit source↔implementation drift; one without
    the other half-covers the source loop — flag it if they pick only one).
  - parity-gate ← ≥2 `{{targets}}`; confirm the cadence ({{milestone}} close, or on-demand
    after a feature lands on both).
  Resolve `{{source_of_truth}}`, `{{target}}`/`{{targets}}` for every adopted gate.
- **G3 · Confirm.** Replay: the checks string, each gate adopted vs skipped, and any gap left
  open. One ack, then write.

## 4 · Fill & write
1. **`AGENTS.md` → *Branch & change rules*** — set *Required green checks before merge:* `{{quality_gates}}`.
2. **`AGENTS.md` → *Gates*** — keep one row per **adopted** gate (render from
   `templates/extras/AGENTS.extras.md`). **Refine mode: edit *Gates* in place** — add/remove rows
   only; never rewrite or reorder the other sections.
3. **Gate skills** — for each adopted gate, render `templates/extras/skills/<gate>.md`
   (placeholders + frontmatter) to each client skill dir as `<dir>/<gate>/SKILL.md`.
   Dropping a gate in refine mode → delete its *Gates* row **and** its skill file.
4. **Policy home** — if `open-the-change` is adopted, ensure its *CI owns the gates* section
   carries the don't-pre-run + local-verify-on-red rule; if the repo skipped that skill, fold
   the rule into *Branch & change rules*.

## 5 · Verify & hand back
- Grep the written/edited files for `{{` — **zero** leftover placeholders.
- Every adopted gate has **both** a *Gates* row and a written skill; every skipped/dropped gate
  has **neither**. No gate references a null binding (see Gotchas).
- Recap: the checks string, gates adopted vs skipped, files written/edited/deleted, and any
  gap left open. If standalone-refine, point the user back at those two sections.

## Gotchas
- **Never write a gate whose binding is empty.** No source-change/source-sync-gate when
  `{{source_of_truth}}` is *none*; no parity-gate for a single `{{target}}`. A gate that
  defers to a blank is worse than no gate.
- **Refine mode is surgical.** Read the existing `AGENTS.md`, patch the checks line, *Gates* and
  the gate skill files only. Clobbering a hand-tuned non-gate section is the failure that makes people
  distrust re-running this.
- **The source pair travels together.** source-change-gate (the source itself moved) and
  source-sync-gate (source ↔ implementation) are two arms of one loop — adopting only one
  leaves a blind spot; say so.
- **Stacked judgment gates aren't independent.** review/source-change/source-sync are model
  judgments — two on the same model + context share a blind spot, so drift that slips the
  implementer can slip the review too. They don't multiply like independent checks; the
  strategic-loop escalation (a move touches design → stop, ask) is the non-judgment backstop
  for the misses they'd both wave through.
- **Don't transcribe CI or tracker commands into the gate skills.** The gates *name* actions;
  how to realize the source, fetch a CI artifact, or open a follow-up live once in
  `AGENTS.md` (→ source conventions / Tracker notes). About to write `gh`/a build command into
  a gate? Push it there.
- **Gates are thin and defer to the standards.** Don't restate code-quality rules inside a
  gate; hold every line to the golden rule (`AGENTS.md`): gaps, gotchas, pointers only.
