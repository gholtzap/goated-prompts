---
name: document-api
description: Do an API and inline documentation pass on the current diff, written as if it were public developer documentation, and make new or changed names idiomatic for the language. Run only when the user asks.
disable-model-invocation: true
---

# API and documentation pass

Do an API and inline documentation pass on the current diff.

## Documentation

Document the diff in the idiomatic style of its language, as if it were going to be released as public developer documentation. Use the language's standard doc comment format (for example, Go doc comments, JSDoc or TSDoc, Rust doc comments, Python docstrings).

- Write high quality, readable, well explained documentation that is not complicated.
- Say what a thing does and when to use it before how it works.
- Avoid em dashes, overuse of semicolons, and jargon.
- Do not restate what the name or signature already says.

## Names

Make sure every new or changed variable, function, type, class, and module name is idiomatic for the language. Follow the project's existing conventions where they exist. Update every reference when you rename something.
