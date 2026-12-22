# AGENTS.md — working on keelson itself

keelson is three ideas for any repo: the **intent** is written before the code, the agent
makes every move inside **the line**, and a move that would change the intent
**escalates** to the owner. It ships **two skills**: **`adopt-keelson`** (three questions,
then the core; later the extras and upgrades) and **`tune-gates`** (the gates extra). This
file governs work **on keelson**; it is not the template the skills write (that is
`templates/core/AGENTS.core.md`).

## Core and extras

- **The core is one page and three skills** (`templates/core/`), useful in any repo, with no
  tracker, subagents or CI assumed. Something joins it only if every adopter needs it and
  one of the three ideas breaks without it. Otherwise it is an extra, or it isn't here.
- **Three interview questions, one placeholder each** (`{{intent_home}}`,
  `{{strategic_calls}}`, `{{ask_channel}}`). A fourth one needs the owner's yes.
- **Extras lean on the core, never the reverse.** A core file doesn't name an extra.
- **cruiso is where ideas get tried, not a spec to mirror.** Its harness is meant to outgrow
  this pack; port a piece only when a second repo would want it.

## The golden rule (holds for every file here)

**Never tell the agent how to do what it already knows.** Write only **gaps**
(what's missing where an agent would expect it), **gotchas** (silent failures,
exit-code lies, auto-behaviours, paywalls), and **pointers** (use X here, not Y).
Cut generic CLI/API syntax, config-file formats, and obvious procedure. Read like
a senior engineer's terse handover note, not a tutorial. Aim short; re-cut after
drafting. This rule is itself ported from the InnoVestrum standards, which the
Standards extra can carry into client repos.

## Engineering standards

InnoVestrum's floor for every change, written here in full; nothing outside the repo adds
to it. The rest of this file is keelson's own rules on top. keelson is Markdown and
symlinks, so the code rules bind whatever code it grows (scripts, checks).

- **Code** — clean code, DRY, SOLID, KISS, YAGNI, GRASP. Keep cyclomatic and cognitive
  complexity, coupling and inheritance depth low. OOP with inheritance, composition and
  polymorphism; dependency injection and inversion of control. Extensible, not
  over-engineered; prefer modern libraries. Comments only for the non-obvious or tricky.
- **Ask before hardcoding** a value to fix a bug or issue.
- **Keep `README.md` current** as the pack evolves.
- **`TODO(ref):` + its removal trigger** on every temporary doc passage or workaround, so
  the marker and what it guards go in one cut when the trigger fires.
- **Before every push**, run the linters and formatters that fail in seconds on the
  changed files, with CI's flags and config; heavy builds and suites stay in CI. Every fix
  known in a round (CI red, review findings, critic items) goes in one push, never one per
  fix.
- **Cloud** — 12-factor and cloud-native; Alpine-based images for containers.
- **Authoring** — the golden rule above, for skills, templates, commands, this file,
  READMEs and ADRs.
- **Diagrams** — Mermaid in fenced ` ```mermaid ` blocks by default; PlantUML only for a
  UML class or abstraction-layer view Mermaid can't draw, and never with
  `skinparam backgroundColor transparent` (invisible on dark themes): an explicit light
  fill and dark text. Colour carries meaning, not decoration: one palette across a doc
  set, the same look for related diagrams, fills only for semantic groups (clusters,
  stages, terminals, decisions), in values that survive light and dark themes.

## How the pieces fit

- **Two skills, one shared template set.** Templates and tracker notes live **once** at the
  plugin root: `templates/core/`, `templates/extras/` (`AGENTS.extras.md`, `skills/`,
  `agents/`) and `references/tracker-notes.md`. Each skill folder symlinks them in
  (`skills/<skill>/templates → ../../templates`, same for `references`) and reads them as if
  local. Don't add a second copy of a template inside a skill folder.
- **`tune-gates` owns the gates**: rounds, which-gate-when selection and the four gate
  templates. `adopt-keelson` points there; change gate logic in `tune-gates` only.
- **Extras refer to client `AGENTS.md` sections by heading, never by number**: a client has
  only the sections it adopted. Renaming a heading means changing every skill that cites it.
- **Templates are plain language with `{{placeholders}}`.** Name the action
  ("create the issue", "open the change", "set status to `<column>`"); never
  hardcode `gh`/`glab`/a tracker's commands. The only `{{placeholders}}` are repo
  conventions (vocabulary, status columns, branch pattern, size cap, paths),
  filled from the interview. The agent derives the tracker's actual commands from
  the chosen tracker + the folded **Tracker notes**.
- **Tracker specifics live once**, in `references/tracker-notes.md` — traps,
  bindings, endpoints only. The establisher folds the chosen section into the
  client `AGENTS.md`.
- **Dual delivery, single copy.** Claude installs the whole plugin to its cache (in-plugin
  symlinks are preserved/dereferenced, so each skill resolves its `templates/`); Codex
  discovers each skill under `.agents/skills/<skill>` — a symlink to the real `skills/<skill>/`
  (Codex follows the nested `templates` symlink within the clone). Root files (`README.md`,
  this `AGENTS.md`, `LICENSE`, packaging) are repo docs only.

## Distribution & updates (read before "fixing" an install)

- **`marketplace.json` uses a `url` source object**, not the bare string `"."` — older
  Claude Code versions reject `"."` with *"source type … your Claude Code version does
  not support"*.
- **Bump `plugin.json` `version` (semver) on every release — it is the update signal.**
  Claude Code keys updates on the version string: an unchanged version means installed
  users keep the cached copy (the stale single-round establisher we hit). Omitting
  `version` (commit-SHA versioning) is documented but proved unreliable in practice —
  pin an explicit semver and **bump it every change**, so the new value out-ranks what
  users have installed.
- **Cut a matching `vX.Y.Z` git tag + GitHub release** per version. Release hygiene, and
  it gives an anchor if the marketplace source is ever pinned to a ref/release channel.
- **Updates are manual** on a third-party marketplace (auto-update is off by default):
  `/plugin marketplace update keelson` then `/plugin update keelson`. Cache lives at
  `~/.claude/plugins/cache/<marketplace>/<plugin>/<version>/`; if an update won't take,
  `/plugin uninstall keelson` + reinstall forces a clean fetch.

## When changing the extras

- **Templates are actor-neutral.** The main session and delegated subagents run the same
  skills, so a template says *escalate* (never "ask the user" / "stop and ask in chat"),
  and orchestrator moves — merge, recap, close-out — live in `track-status`, not in the
  steps a loop-runner runs. Who-does-what is the *Delegation* section, written once.
- **Role templates (`templates/extras/agents/`) carry the contract only** — job, return shape,
  escalation, model as a tier placeholder. Commands and toolchain traps stay in the
  client `AGENTS.md` (*Branch & change rules*, *Tracker notes*), never in a role file.
- **`product-quorum` belongs to the Roles extra**: its views need separate contexts, so it
  isn't written without subagents.
- Keep each template a **thin** port of its cruiso origin — the discipline, not the
  Cruiso-specific detail. If a placeholder isn't a repo convention, it doesn't
  belong; push tracker mechanics to `tracker-notes.md`.
- Each template must read sensibly on its own and defer to the client `AGENTS.md` for
  anything configurable.
- **The four gates are a family** — `review-gate` (spec → implementation),
  `source-change-gate` (the source itself changed; ported from cruiso `design-visual-gate`),
  `source-sync-gate` (source ↔ implementation), `parity-gate` (`{{target}}` ↔ `{{target}}`).
  Each template's boundary footer says which pair it is *not* — keep those in sync when you
  touch one. Gate **selection** logic belongs in `tune-gates`, not the templates.
