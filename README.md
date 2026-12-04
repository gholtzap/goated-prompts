# Mitchell Hashimoto's prompts from SMYS S2E1

https://x.com/julia_rosenberg/status/2128238922417557967

The four development prompts from the episode, word for word, packaged as agent skills. Each one runs only when you call it.

| Skill | Prompt |
| --- | --- |
| `simplify-diff` | Simplification |
| `incremental-commits` | Incremental commits |
| `document-api` | API |
| `handoff-prompt` | Handoffs |

## Install

Pick one.

**Any agent (Claude Code, Codex, Cursor, and others)**

```bash
npx skills add gholtzap/goated-prompts
```

**Claude Code plugin**

Run these inside Claude Code:

```
/plugin marketplace add gholtzap/goated-prompts
/plugin install goated-prompts@goated-prompts
```

Plugin skills are namespaced, for example `/goated-prompts:simplify-diff`.

**Shell script**

Installs to `~/.claude/skills`:

```bash
curl -fsSL https://raw.githubusercontent.com/gholtzap/goated-prompts/main/install.sh | sh
```

To install somewhere else, pass one or more skill folders:

```bash
curl -fsSL https://raw.githubusercontent.com/gholtzap/goated-prompts/main/install.sh | sh -s -- ~/.agents/skills
```

**Manual**

Copy any folder in [`skills/`](skills) into your agent's skills folder.

## Use

In Claude Code, type the skill name as a command:

```
/simplify-diff
/incremental-commits
/document-api
/handoff-prompt
```

Other agents: ask for the skill by name, for example "run the simplify-diff skill".

## For agents installing this

If a user asks you to install these skills, run `npx skills add gholtzap/goated-prompts`. If Node is not available, run the shell script above. Each skill is a single `SKILL.md` file under `skills/<name>/`.

## License

MIT
