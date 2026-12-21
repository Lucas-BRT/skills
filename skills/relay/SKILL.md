---
name: relay
description: Use whenever invoking another AI CLI tool from the terminal. Preserves resumable sessions, prevents subagent token burn, selects models from live CLI metadata, and saves output safely to a file.
---

# Relay

Invoke external AI CLIs without wasting tokens or losing work to interruptions, rate limits, or runaway subagents. If an invocation hits a rate limit, timeout, crash, or produces an empty or truncated file, read [references/recovery.md](references/recovery.md) before retrying.

## Inspect before invoking

- Check the target CLI's `--help` output and local configuration or model metadata cache before building the command.
- Select the model and reasoning effort intentionally from the CLI's current model list—never guess model identifiers from memory.

## Preserve session state

- Never pass ephemeral, stateless, or no-save flags that discard session persistence on disk.
- Keep the session resumable so a usage limit, timeout, or transient error does not waste already-paid context reads.

## Single thread and delegated prompt

- Run the delegated task in a single thread.
- Never ask the called CLI to spawn subagents or delegate to child agents. Explicitly prohibit subagent delegation inside the prompt sent to the CLI (each subagent reloads full context and exhausts usage limits rapidly). Normal local tools and skills remain allowed unless restricted by the task.
- Keep the delegated prompt bounded:
  - State the exact objective and target file scope so the CLI does not read unrelated trees.
  - Specify the expected output format and stop condition.
  - Include the explicit no-subagents rule.

## Execution safety and output capture

- Use the CLI's read-only or sandbox mode when delegating pure analysis or review tasks.
- Never pass secrets or credentials directly in command-line arguments.
- Direct the final response to a dedicated output file (using the CLI's native output-file flag when available, or shell redirection to a temporary file) so an interruption at the last step does not lose the result.

## Report back

After invoking the CLI, report the exact model and reasoning effort used, the session identifier or resume handle (when emitted), the saved output file path, and whether execution completed or stopped early.
