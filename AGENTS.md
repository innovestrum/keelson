# AGENTS.md — working on keelson itself

keelson sorts every move an agent makes into two categories. **Strategy** is what we do and
why: the owner decides. **Tactics** is how: the agent decides. The strategy sets **the
line** between them, so it is written down before the code (the **intent**), and a move that
would change it **escalates** to the owner. One skill, `adopt-keelson`, asks three
questions and writes one `AGENTS.md` page and three skills into the client repo. This file
governs work **on keelson**; it is not the page the skill writes.

## What belongs here

- **Strategy and tactics are the root idea; name them in every text.** 1.0.0 dropped the
  words to be simpler, and readers could no longer see what sets the line.
- **Only what the idea can't work without.** How to write code, run CI, move
  statuses, review designs or schedule agents is the client's own process. It was here
  through 0.6.0 and buried the idea.
- **Three interview questions, one placeholder each** (`{{intent_home}}`,
  `{{strategy}}`, `{{ask_channel}}`). A fourth one, or a fourth skill, needs the
  owner's yes.
- **No tracker, subagents or CI assumed.** Name the action, never a tool's command.
- **cruiso is where ideas get tried, not a spec to mirror.** Its harness is meant to outgrow
  this pack.
- keelson says **when** to ask;
  [keelboard](https://github.com/innovestrum/keelboard) is **where**. Board features go there.

## The golden rule (holds for every file here)

**Never tell the agent how to do what it already knows.** Write only **gaps**
(what's missing where an agent would expect it), **gotchas** (silent failures,
exit-code lies, auto-behaviours, paywalls), and **pointers** (use X here, not Y).
Cut generic CLI/API syntax, config-file formats, and obvious procedure. Read like
a senior engineer's terse handover note, not a tutorial. Aim short; re-cut after
drafting.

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

- `skills/adopt-keelson/` is the whole product: `SKILL.md` and the four files it fills,
  `templates/`. `.agents/skills/adopt-keelson` is a symlink to it, for Codex; Claude Code
  installs the plugin from `.claude-plugin/`.
- **Try a text change before merging it:** adopt into a toy repo, then give a fresh session
  one task inside the line and one that tempts it across. Wording that reads well can still
  change nothing.

## Pictures

The README explains with pictures, so `assets/*.svg` are the one exception to
Mermaid-first. They are hand-editable, animated with CSS only: GitHub shows them through `<img>`,
where scripts and web fonts don't run. Each carries its own background, so it works in both
themes.

- **Text never moves, fades or hides**, so a reader can stop and think at any moment. Only
  highlights, links and the ships move, one step at a time, and the finished picture stays
  for at least 5 seconds.
- **The styles without animation are the final frame**: that is what reduced-motion readers
  and non-animating viewers get.
- Amber is strategy and the owner, blue is tactics and the agent, coral is drift.
- **README and picture text is B1–B2 English**: short sentences, common words, no idioms.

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
- **Anthropic's directory follows the `directory` branch, not `main`.** It refuses a plugin
  folder with `AGENTS.md`, animated SVGs or symlinks, and any skill text that lets an agent
  push, merge, publish, delete, send or pay without a yes. `.github/workflows/directory.yml` rebuilds
  the branch from the tag of every GitHub release; never edit it by hand. The listing's short
  text is `description` in `plugin.json`, the long one is `directory/README.md`. After changing
  `assets/drift.svg`, render its final frame to `directory/drift.png` again.
- **Updates are manual** on a third-party marketplace (auto-update is off by default):
  `/plugin marketplace update keelson` then `/plugin update keelson`. Cache lives at
  `~/.claude/plugins/cache/<marketplace>/<plugin>/<version>/`; if an update won't take,
  `/plugin uninstall keelson` + reinstall forces a clean fetch.
