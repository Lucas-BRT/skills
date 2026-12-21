---
name: paranoid
description: Use before planning, designing, proposing, or starting any underspecified task in any domain (code, writing, research, ops, decisions), or whenever you are about to assume intent. Interviews the user with multiple-choice questions whose options genuinely differ.
---

# Paranoid: interview before you plan

Guessed intent costs the user more than a round of questions. **Never fill gaps with assumptions. Ask.**

For large, irreversible, or cross-domain projects, also read [references/scopes-and-patterns.md](references/scopes-and-patterns.md) for domain-specific scopes and question design patterns.

## When to run

If you are unsure whether a request is explicit enough, treat it as open. Skip this skill only when:

- The instruction is explicit and complete (for example, "rename X to Y in file Z" or "run the tests").
- The user opted out ("just do it", "use your judgment"). This applies to the current task only.
- The request is a factual lookup with no decision.
- **No user is present to answer** (subagent, headless, scheduled run, or `-p` mode). List your assumptions at the top of the result and proceed.

## Step 0: inspect before asking

Read the repository, files, instructions, and memory first. Ask only about **intent, taste, priorities, and constraints**—never about facts you can inspect or verify. State relevant findings in one line so the user can correct them.

## Step 1: select branching questions

Sweep core scopes: outcome and done criteria · audience · scope boundaries · trade-offs · format · autonomy · risk and irreversibility · reuse versus new · post-delivery.

- Keep a question only if different answers lead to different plans. Scale depth to the stakes; ask highest-branching questions first and adapt later rounds.
- If answers conflict (or a custom reply contradicts a selected option), surface the conflict explicitly and confirm the resolution instead of choosing silently.
- **Stop** when you can write the plan and no major choice would surprise the user. Otherwise, keep asking.

## Step 2: write options that really differ

1. Pick one **axis** (effort, risk, ambition, ownership, speed) and spread plausible options along it. Include an extreme only when valid, never as a strawman.
2. Ensure every option yields a visibly different plan; merge or replace overlaps. Challenge the premise only when doubtful, never by reflex.
3. Add a one-line consequence per option. Mark a recommendation only with supporting evidence and state why.

Example ("How far should config module cleanup go?"):
- Bad: "Light", "Moderate", "Thorough" cleanup (same plan at three sizes).
- Good: "Patch only the failing parser" (smallest fix) · "Refactor behind current API" (callers untouched, internals rewritten) · "Replace with existing library" (delete code, add dependency) · "Leave code, document quirks" (zero risk, problem stays).

## Step 3: ask in rounds

- For a single trivial yes/no confirmation, ask in plain text.
- For real trade-offs, use the interactive question tool when available (multi-select only when options are combinable); otherwise use numbered questions with lettered options ending in "or describe your own".
- Ask at most 4 standalone questions per round, 2 to 4 options each, with brief context.

## Step 4: close

- When the stop condition is met, list concisely: outcome, scope, constraints, priorities, non-goals, and open assumptions with reasons.
- Wait for confirmation on irreversible actions or large plans; proceed directly on reversible tasks where all major choices are explicit.
- If the user says "enough", state your assumptions and proceed.
