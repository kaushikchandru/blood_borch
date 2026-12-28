# Blood development with borch

Use this skill when creating, modifying, testing, or debugging a Blood project.

## First steps

1. Run `borch capabilities --json` to discover supported commands, then run `borch doctor --json` and `borch status --json` when machine-readable output is useful; otherwise use their human-readable forms.
2. Run `borch context --budget 800 --json` for a compact project map.
3. Use `borch find <words>` before inventing APIs; prefer existing project and standard-library signatures.
4. Read the relevant source and nearby tests before editing.
5. Use `borch inspect <TASK_ID> --json` to retrieve a task contract without parsing terminal prose.

## Planning workflow

For a multi-step feature:

1. Create a concise plan with `borch plan "<goal>"`.
2. Add small, independently verifiable tasks with `borch task "<task>" --test "<new test title>" --file <source-path> --file <test-path>`. Use `--no-test` only for work that does not change behavior.
3. Add dependency edges with `--after <task-id>` when a task depends on an earlier task.
4. Run `borch next --json` and work only on the assigned task. Treat the returned task fields as the task contract.
5. Run `borch done`; do not claim completion until verification succeeds.
6. If a task becomes blocked, stop and ask the user before retrying.

Always include every file expected to change in `--file`, including test files. Paths must be project-relative, and their parent directories must already exist. Do not use absolute paths or `..` segments.

## Blood-specific workflow

- Search existing project APIs and Blood signatures with `borch find` before implementing helpers.
- Keep code consistent with neighboring Blood modules and package conventions.
- Add or update Blood tests for behavioral changes.
- Run `blood check`, `blood lint`, and `blood test` (or `borch check`) before reporting success.
- Treat compiler diagnostics as authoritative; do not guess syntax from another language.
- Avoid unrelated formatting or refactoring in a task.

## Reporting

When a command fails, include the exact command, relevant diagnostic, and the smallest useful reproduction. Never mark a task complete merely because files were edited.

## JSON interface

- Add `--json` to supported commands when consuming output programmatically.
- Read the `success` field before using `data`.
- On failure, read `error.message`; do not attempt to parse human terminal text.
- Check the process exit code as well as the response body.
- Do not assume commands not documented as JSON-capable return JSON.
- Keep human-facing explanations separate from the machine-readable stdout stream.
