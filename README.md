<p align="center">
  <img src="assets/logo.svg" alt="keelson: your strategy, agent tactics" width="560">
</p>

AI agents work fast. But sometimes an agent makes a big decision without you, and you notice
it too late.

keelson is a small set of rules that stops this. It puts every step of the agent into one of
two groups:

<p align="center">
  <img src="assets/strategy-tactics.svg" alt="Strategy: what we do and why, you decide. Tactics: how we do it, the agent decides. The strategy sets the line between them." width="800">
</p>

The agent does the tactics without asking. When a step changes the strategy, it stops and asks
you first.

<p align="center">
  <img src="assets/drift.svg" alt="Two ships sail to the same goal. The straight line is your strategy. Without keelson, the agent removes guest orders to be faster, leaves the line, and you notice too late. With keelson, it asks “Can I remove guest orders?”, you say “No, keep them”, and it goes straight to the goal." width="800">
</p>

## How it works

### 1. The strategy is written down first

You ask for something. Before writing any code, the agent writes a short note, called the
**intent**. One part is the strategy, the other part is the tactics.

<p align="center">
  <img src="assets/intent.svg" alt="You ask: “Make checkout faster”. The note has two parts. Strategy, you decide: Goal, Not doing, Decisions. Tactics, the agent decides: Plan, Assumptions." width="800">
</p>

Some decisions are strategy in every task, for example prices or new dependencies. You name
them once, for the whole project.

### 2. The strategy sets the line

Before each step, the agent asks itself one question: *does this change the strategy?*

- **No:** the step is inside the line. The agent works alone.
- **Yes:** the step is outside the line. The agent asks you first.

<p align="center">
  <img src="assets/line.svg" alt="Inside the line, the agent works alone: load all prices together, add a test, rename a function. This is tactics. Outside the line, you decide: remove guest orders. This is strategy, so the agent asks you." width="800">
</p>

### 3. You answer, and the work goes on

You get a short question with options and a recommendation. Often one letter is enough. The
agent saves your answer in the strategy, so it doesn't ask the same thing again.

<p align="center">
  <img src="assets/ask.svg" alt="1. The agent asks “Can I remove guest orders?” and recommends keeping them. 2. You answer “a”. 3. “Keep guest orders” is saved in the strategy. 4. The work goes on." width="800">
</p>

## Install

Run one line in your terminal.

**Claude Code**

```sh
claude plugin install keelson --marketplace innovestrum/keelson
```

If your Claude Code is older than 2.1.275, write `/plugin marketplace add innovestrum/keelson` in
the chat, and then `/plugin install keelson`.

**Codex**

```sh
npx skills add innovestrum/keelson -g -a codex
```

For another agent that reads `SKILL.md`, put its name in place of `codex`.

Open your project, write **“adopt keelson”** to the agent, and answer three questions:

1. **Where do we keep the notes?** For example, in issues or in a docs folder.
2. **What is strategy in this project?** For example, the roadmap, prices, new dependencies.
3. **Where should the agent ask you?** For now, in the chat.
   <!-- TODO(keelboard#15): add keelboard once agents can push asks to it. -->

The agent adds one page to your `AGENTS.md` and three short skills. They are simple text files
in your project, and you can change them.

## Good to know

- **Your process stays the same.** keelson doesn't change your tracker, tests or code reviews.
- **Some steps always wait for your yes:** push, merge, publish, delete, send and pay. You can
  allow some of them for the whole project.
- **It is a set of rules, not a lock.** An agent can still make a mistake, so keep your
  reviews.
- **Do you have an older version?** Update the plugin and write “upgrade keelson” in your
  project. The agent shows you a plan first. The old gates, milestones and roles are in
  [v0.6.0](https://github.com/innovestrum/keelson/tree/v0.6.0).
- **Next step:** [keelboard](https://github.com/innovestrum/keelboard), a small board that
  keeps all the agent's questions in one place.

[How to work on keelson](AGENTS.md) · [MIT](LICENSE) © InnoVestrum
