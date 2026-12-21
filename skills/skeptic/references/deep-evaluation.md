# Deep evaluation: papers, benchmarks, and experiment design

Use this reference when evaluating research papers, third-party benchmarks, ML or performance approaches, or designing local experiments and ablations.

## Critical reading checklist (papers and benchmarks)

Before transferring a published result to the current project, check:

- **Fair baseline:** did the study compare against a strong, well-tuned simple baseline, or only a weak strawman?
- **Sample size and variance:** are results single runs or repeated measurements with variance/confidence intervals?
- **Benchmark validity:** does the benchmark match the target workload (for example, single-turn QA benchmarks rarely predict multi-turn agent behavior)?
- **Contamination and leakage:** could train/test overlap or prompt-specific tuning explain the gain?
- **Environment match:** compare model family, parameter size, hardware, software versions, and input distribution against this project.
- **Vendor bias:** treat self-reported benchmarks from tool or model vendors as claims to verify against independent evaluations.
- **Reading depth:** mark each cited source as `full source` or `excerpt/summary` so limitations in visibility stay explicit.

## Local experiment and ablation design

When proposing or structuring a local experiment:

1. **Falsifiable hypothesis:** state what result confirms the hypothesis and what result refutes it.
2. **Single-variable change:** isolate one change per arm against a frozen baseline so gains are attributable.
3. **Primary and guardrail metrics:** define one primary target metric plus guardrails (latency, token cost, memory, error rate, or regressions).
4. **Pre-defined decision rule:** state the threshold that justifies adopting the change before running the experiment.
5. **Reproducibility and recording:** fix seeds, dataset versions, and tool versions; record measurements in docs or memory before discarding raw outputs.

## Decision report format

For complex trade-offs, structure the recommendation with:

- **Comparison table:** options scored against the user's actual priorities, with key failure modes.
- **Recommendation and flip condition:** state the recommended option and explicitly specify what evidence or constraint change would flip the decision.
- **Smallest local validation:** propose the cheapest test that resolves the biggest remaining uncertainty.
- **Evidence:** list every source with its reading depth (`full source` vs. `excerpt/summary`).
