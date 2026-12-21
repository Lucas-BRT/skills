# Recovery after rate limits, timeouts, or partial output

Follow this protocol whenever an external AI CLI exits non-zero, times out, hits a usage limit, or leaves an empty or truncated output file.

## Diagnose before retrying

1. Inspect the saved output file size and trailing lines (`wc -c`, `tail`) to see whether the answer is missing, partial, or actually complete despite a late exit error.
2. Read stderr and exit code to classify the failure:
   - **Rate limit / quota / timeout:** resume the saved session instead of restarting from scratch.
   - **Invalid flag / unknown model / auth failure:** fix the invocation by re-checking `--help` or local model/auth configuration; do not retry unchanged.
   - **Incomplete or truncated output:** check whether a session handle exists so you can ask the same session to finish writing the output file.

## Resume without repeating context

- Use the target CLI's session resume command (verify exact syntax via `--help`) with the saved session identifier.
- Send only a short continuation prompt (for example, asking it to resume from its last step and write the final answer to the output file), never re-pasting the full repository context.
- Keep the no-subagents restriction active in the continuation prompt.
- Write resumed output to a fresh file or verify overwrite behavior so partial useful output is not destroyed blindly.

## Retry cap and handoff

- Attempt at most one automatic resume for transient interruptions; never enter a retry loop that burns remaining quota.
- If a hard usage limit or repeated failure blocks completion, stop immediately and report:
  - The failure reason and exit status.
  - The saved session identifier and exact resume command for later continuation.
  - Any partial output preserved on disk and its path.
