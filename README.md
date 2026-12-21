# skills

My own agent skills. Each skill is a directory under `skills/` with a `SKILL.md` and optional on-demand `references/` files.

```
skills/<name>/
├── SKILL.md
└── references/          # optional cold-path templates and checklists
    └── <topic>.md
```

`SKILL.md` starts with frontmatter:

```markdown
---
name: <name>
description: Use when <situation>. <What it does, in one sentence.>
---
```

## Authoring rules

- **Trigger-first `description`:** write when to load the skill in 50 words or fewer (it is injected into every turn).
- **Plain Technical English (STE):** use intact grammar, active imperative sentences, exact technical terms, and no filler. Do not break grammar to save tokens, and do not add external `http://`/`https://` links inside `skills/`.
- **Hot path vs. cold path:** keep daily rules in a concise `SKILL.md` (700 words or fewer). Move rare setup templates, scripts, and audit checklists into topic-focused files under `references/`.
- **Explicit placeholders in templates:** never hardcode stale versions or commit SHAs in templates; use placeholders (`<VERSION>`, `<COMMIT_SHA>`) and instruct the agent to resolve current values at runtime.
- **One purpose per skill:** third-party skills (for example `ai-memory`) stay upstream and are not copied here.

## Validate and install

Validate all skills and scripts locally:

```bash
./check.sh
```

Skills are synced to agents by [dotfiles](https://github.com/Lucas-BRT/dotfiles) (`./setup.sh --agents-only`).
To install by hand into one directory:

```bash
./install.sh ~/.agents/skills            # copy
./install.sh --dry-run ~/.agents/skills  # preview
./install.sh --check ~/.agents/skills    # exit 1 if missing or different
```
