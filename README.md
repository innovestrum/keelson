<p align="center">
  <img src="assets/logo.svg" alt="keelson: guardrails against AI agent spec-drift" width="560">
</p>

# keelson: agents that move fast and stay on course

An AI agent starts on your plan, then quietly makes a call that changes it, and carries on.
You find out at review, or three changes later.

keelson is a small set of working rules that stops this. It fits any repo, any tracker and
any agent that reads `AGENTS.md` and skills.

## Three ideas

1. **Intent.** What we want and why is written down before the code.
2. **The line.** A move that fits the intent, the agent just makes. A move that would
   change it belongs to you.
3. **Escalation.** The agent brings you that move as a question with options and a
   recommendation. Your answer goes back into the intent.

```mermaid
flowchart LR
  I[Intent<br/>goal · not doing · decisions] --> W[Agent works]
  W --> Q{Would this move<br/>change the intent?}
  Q -- no --> W
  Q -- yes --> A[/You decide/]
  A -- answer is written down --> I
  classDef agent fill:#e8eef7,stroke:#33415c,color:#0b1324
  classDef line fill:#ece8fb,stroke:#5b4b8a,color:#1e1633
  classDef human fill:#f7e9d0,stroke:#8a5a16,color:#241a0b
  class I,W agent
  class Q line
  class A human
```

**For example,** you ask for a faster checkout. Caching a query is the agent's move. Dropping
guest orders would also make it faster, but it changes what the shop offers, so you get a
question instead of a surprise.

## What you get

One page in your `AGENTS.md` and three short skills:

| Skill | When it runs |
|---|---|
| `write-the-intent` | before any code |
| `respond-to-uncertainty` | when the agent can't tell whose move it is |
| `ask-board` | when the move is yours, and when you have answered |

## Install

Claude Code:

```sh
/plugin marketplace add innovestrum/keelson
/plugin install keelson
```

Codex and other agents that read `SKILL.md`:

```sh
git clone https://github.com/innovestrum/keelson
ln -s "$PWD/keelson/skills/adopt-keelson" ~/.agents/skills/adopt-keelson
ln -s "$PWD/keelson/skills/tune-gates"    ~/.agents/skills/tune-gates   # for the gates extra
```

Then run `adopt-keelson` in your repo. It asks three questions:

1. **Where does the intent live?** Issues, or a docs folder. It has to exist before the code does.
2. **What is always your call?** New dependencies, prices, stored data, public API.
3. **Where should questions reach you?** Chat for now.
   [keelboard](https://github.com/innovestrum/keelboard), a small self-hosted board for
   these questions, is in progress.
   <!-- TODO(keelboard#15): offer keelboard here once agents can push asks to it. -->

## Extras

Add one when you feel the need, not on day one: `add <extra> from keelson`.

| Extra | Add it when |
|---|---|
| **Issue loop** | work runs through a tracker (GitHub, GitLab, Jira, Linear or any other) and changes get reviewed |
| **Gates** | CI is green and the result is still wrong; set up by the `tune-gates` skill |
| **Milestones** | there are dozens of issues to work in order |
| **Roles** | your agent runs subagents, and you want several issues in flight |
| **Doc care** | docs contradict each other after a batch of merges |
| **Habits** | the agent reinvents what exists, or manual procedures get lost |
| **Standards** | the repo has no code standards of its own |

They build on the same three ideas. A gate, for example, asks the line's question again
after the work is done.

## Update

`/plugin marketplace update keelson`, then `/plugin update keelson`. A repo that adopted
keelson before 0.7.0 keeps working as it is; to move it to the three ideas, run
`adopt-keelson` there and ask for an upgrade.

Working on keelson itself: [`AGENTS.md`](AGENTS.md).

## License

[MIT](LICENSE) © InnoVestrum
