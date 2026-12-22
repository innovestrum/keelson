---
name: respond-to-uncertainty
description: >-
  Activate when you can't tell whether a move is tactics or strategy: the request is
  ambiguous, two sources disagree, or the intent doesn't cover what you just found.
---

First match wins:

1. **A source already answers it.** `AGENTS.md` → this work's intent → the more specific
   doc → the general one. Follow the higher one and fix the lower one in the same change.
2. **Tactics, if a wrong pick is cheap:** one small change undoes it and no user would have noticed →
   take the option that is easiest to reverse and write it under **Assumptions**.
3. **Anything else is strategy → `ask-board`.** That covers what users see, scope, money, stored data,
   public contracts, and anything that can't be taken back.

The two mistakes don't cost the same. An unneeded question costs the owner a minute; a
strategic call made silently costs the work built on top of it.
