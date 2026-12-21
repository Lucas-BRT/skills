# skills

My own agent skills. Each skill is a directory under `skills/` with a `SKILL.md`.

```
skills/<name>/SKILL.md
```

`SKILL.md` starts with frontmatter:

```markdown
---
name: <name>
description: Use when <situation>. <What it does, in one sentence.>
---
```

- Write the `description` as *when to use it*. The agent reads it to decide whether to load the skill.
- One purpose per skill. Move long reference material to files next to `SKILL.md`.
- Third-party skills (for example ai-memory) stay upstream and are not copied here.

## Install

Skills are synced to agents by [dotfiles](https://github.com/Lucas-BRT/dotfiles) (`./setup.sh --agents-only`).
To install by hand into one directory:

```bash
./install.sh ~/.agents/skills            # copy
./install.sh --dry-run ~/.agents/skills  # preview
./install.sh --check ~/.agents/skills    # exit 1 if missing or different
```
