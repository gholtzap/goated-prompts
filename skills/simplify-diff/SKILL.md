---
name: simplify-diff
description: Review the current diff for changes that remove code. Cut overdefensive validation, overly general functions, one-time helpers, and low-value tests. Run only when the user asks.
disable-model-invocation: true
---

# Simplify the diff

Review the current diff and look for simplifications that leave less code overall.

Look for:

- Validation that duplicates a check made earlier, or that guards against an error that would already fail clearly downstream.
- Functions that are more general than their callers need.
- Small helpers that are used once and read better inline.
- Tests that are redundant or not valuable enough to keep.

Keep behavior the same. Apply each simplification, then run the checks that cover the changed code.

There may be nothing to simplify. If so, say so and change nothing.
