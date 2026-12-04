---
name: incremental-commits
description: Split the current work into a stack of reviewable commits, each shipping one coherent increment. Run only when the user asks.
disable-model-invocation: true
---

# Incremental commits

Break the current work into incremental commits that build on each other.

- Avoid commits that are too small to review on their own, and avoid one large commit.
- Make each commit ship one coherent piece of work that a reviewer can understand by itself.
- Order the commits so that each one builds and passes its checks where practical.
- Write each commit message to say what that commit changes and why.

Do not change the final result. The last commit must leave the tree identical to the work you started with. Do not push unless the user asks.
