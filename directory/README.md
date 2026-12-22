# keelson

Does your AI agent make big decisions without asking you? Or does it ask about every small step?
keelson gives it one clear rule for when to ask.

- **Strategy** is *what* you want and *why*. **You decide.**
- **Tactics** is *how* to do it. **The agent decides.**

Before each step, the agent asks itself: does this change the strategy? If not, it does the step
alone. If yes, it stops and brings you a short question with options and a recommendation.

For example, you ask for a faster checkout. Without keelson, the agent removes guest orders to be
faster, and you notice too late. With keelson, it asks "Can I remove guest orders?", you say "No,
keep them", and the work goes on.

## Start here

Installing the plugin is not enough: each project needs a short setup. Open your project and write:

> adopt keelson

The agent asks three questions: where to keep the notes, what is strategy in this project, and
where to ask you. Then it adds one page to your `AGENTS.md` and three short skills. They are plain
text files in your project, and you can change them.

## Then work as usual

- "Make checkout faster." The agent writes a short note with the goal and the plan, does the safe
  steps alone, and asks you before it changes what customers can do.
- "Add a test for the empty cart." No questions, it just does it.
- "Upgrade keelson." For a project that uses an older version. You see a plan first.

## Good to know

- The agent waits for your yes before it pushes, merges, publishes, deletes, sends or pays.
- It is a set of rules, not a lock. An agent can still make a mistake, so keep your reviews.
- It is text only. It runs no code of its own and sends no data anywhere.
- Your tracker, tests and code reviews stay the same.

[Pictures and details on GitHub](https://github.com/innovestrum/keelson) ·
[Questions and problems](https://github.com/innovestrum/keelson/issues) · MIT
