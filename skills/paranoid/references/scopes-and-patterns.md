# Domain scopes and question design patterns

Load this reference when interviewing for large, ambiguous, irreversible, or cross-domain work where missing a dimension would cause major rework.

## Domain-specific scopes to sweep

Pick only scopes where answers change the plan—never run through a list mechanically.

- **Software and architecture:** compatibility/migration requirements, data durability and rollback, failure modes, dependency tolerance, test depth, deployment target, and long-term maintenance ownership.
- **Writing and documentation:** primary reader expertise, tone and length, actionability vs. reference, lifecycle (one-off vs. living doc), and what must remain confidential.
- **Research and experiments:** decision to unblock, acceptable uncertainty, evidence bar (quick check vs. controlled benchmark), cost/time budget, and reproducibility requirements.
- **Operations and infrastructure:** blast radius, downtime tolerance, backup/rollback points, single-machine vs. portable setup, and security or permission boundaries.
- **Product and decisions:** hard constraints vs. preferences, reversibility window (two-way vs. one-way door), success metrics, stakeholders affected, and exit criteria.

## Question anti-patterns to avoid

- **Scale-sliding options:** "Minimal / Balanced / Comprehensive" without explaining what actually changes in architecture, scope, or trade-offs.
- **Double-barreled questions:** combining two independent decisions (for example, format and rollout risk) into one multiple-choice question. Split them or use separate axes.
- **Premature micro-details:** asking about variable names, colors, or file layouts before outcome, boundaries, and architecture are settled.
- **Leading options:** rigging one option as obviously good and turning alternatives into strawmen. Every option must be a choice a reasonable person could defend.
- **Disguised factual questions:** asking the user what a library supports, what the current file contains, or what version is installed—inspect or verify instead.

## Multi-round strategy and conflict handling

- **Round 1 (framing):** settle outcome, boundaries, risk tolerance, and primary axis before touching implementation choices.
- **Round 2+ (narrowing):** ask only follow-ups unlocked by Round 1 answers; drop any question whose answer is now implied.
- **Conflicting answers:** when a custom reply overrides an option picked in another question, state the contradiction in one line, explain the proposed resolution, and confirm before committing to an irreversible plan.
