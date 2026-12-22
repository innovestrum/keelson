<p align="center">
  <img src="assets/logo.svg" alt="keelson: fast agents, your calls" width="560">
</p>

AI agents are fast. Sooner or later one makes a call that was yours, keeps going, and you
find out at review.

**keelson teaches an agent to tell its calls from yours.** It makes its own without asking
and brings you the rest before anything is built.

<p align="center">
  <img src="assets/drift.svg" alt="Two ships head for the same goal. Without keelson, one drops guest orders to be faster, drifts off course, and you find out at review. With keelson, the other stops, asks “Can I drop guest orders?”, hears “No, keep them”, and sails straight to the goal." width="800">
</p>

## Three ideas

### 1. Intent: write down what you want

Before any code, the agent turns your request into five short parts. Three are yours, two are
its own.

<p align="center">
  <img src="assets/intent.svg" alt="“Make checkout faster” becomes an intent. Yours, only you change it: Goal, Not doing, Decisions. The agent’s, it edits freely: Plan, Assumptions." width="800">
</p>

### 2. The line: one question for every move

If a move fits the intent, the agent just makes it. If it would change the intent, it is your
call.

<p align="center">
  <img src="assets/line.svg" alt="Would this move change the intent? No, the agent does it: look up prices at once, add a test, rename a helper. Yes, you decide: drop guest orders." width="800">
</p>

### 3. Escalation: a question you can answer in a word

You get options and a recommendation, not a wall of text. Your answer goes into the intent
first, so nobody asks twice.

<p align="center">
  <img src="assets/ask.svg" alt="The agent asks “Can I drop guest orders?” with two options and recommends keeping them. You answer “a”. “Keep guest orders” is written into the intent’s Decisions, and the agent goes on." width="800">
</p>

## Set it up

**Claude Code**

```sh
/plugin marketplace add innovestrum/keelson
/plugin install keelson
```

**Codex and other agents that read `SKILL.md`**

```sh
git clone https://github.com/innovestrum/keelson
ln -s "$PWD/keelson/skills/adopt-keelson" ~/.agents/skills/adopt-keelson
```

Then say **“adopt keelson”** in your repo and answer three questions:

1. Where does the intent live? *Issues, or a docs folder.*
2. What is always your call? *New dependencies, prices, stored data…*
3. Where should questions reach you? *Chat.*
   <!-- TODO(keelboard#15): add keelboard once agents can push asks to it. -->

You get one page in `AGENTS.md` and three short skills: `write-the-intent`,
`respond-to-uncertainty` and `ask-board`. They are plain Markdown in your repo, yours to edit.

## Good to know

- **It is not a development process.** Your tracker, CI, reviews and code style stay as they
  are.
- **It is guidance, not a lock.** An agent can still misjudge a move, so keep your reviews.
- **Coming next:** [keelboard](https://github.com/innovestrum/keelboard), a small self-hosted
  board where the questions wait for you instead of scrolling away in chat.
- **Coming from 0.x?** What you have keeps working. Say “upgrade keelson” to move to the three
  ideas. The old gates, milestones and roles are in
  [v0.6.0](https://github.com/innovestrum/keelson/tree/v0.6.0).

Working on keelson itself: [`AGENTS.md`](AGENTS.md) · [MIT](LICENSE) © InnoVestrum
