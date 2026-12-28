# borch JSON agent interface

The JSON interface lets coding agents use borch without parsing human-readable terminal output. It is provider-neutral and does not call an AI model.

## Invocation

Append `--json` to a supported command. JSON is written to stdout as one document followed by a newline. Errors are written as JSON to stdout when `--json` is present; process exit codes remain authoritative.

Supported in protocol revision 0.1:

- `borch --version --json` (works outside a project)
- `borch capabilities --json` (works outside a project)
- `borch doctor --json` (checks the toolchain outside a project and reports project availability)
- `borch status --json`
- `borch plan [GOAL] --json`
- `borch task TITLE --test TEST [--file PATH]... --json`
- `borch next --json`
- `borch inspect TASK_ID --json`
- `borch context [FILE] --budget N --json`
- `borch verify [TASK_ID] --json`
- `borch done [--force] --json`
- `borch retry [TASK_ID] --json`

## Success envelope

Responses use a command-specific `data` object:

```json
{
  "success": true,
  "command": "next",
  "data": {}
}
```

Errors use:

```json
{
  "success": false,
  "command": "task",
  "exit_code": 2,
  "error": {
    "code": "COMMAND_OR_ENVIRONMENT_ERROR",
    "message": "No plan yet"
  }
}
```

## Exit codes

- `0`: command succeeded.
- `1`: a check or workflow could not proceed successfully.
- `2`: invalid command/arguments or environment error.

Agents must check both the exit code and `success` before proceeding.

## Task workflow

1. `borch capabilities --json` discovers supported commands and task states.
2. `borch doctor --json` reports the detected Blood toolchain and whether the current directory is inside a Blood project.
3. `borch status --json` reports the project and installed plugins.
4. `borch context --budget 800 --json` returns compact project context.
5. `borch plan --json` returns the current plan when one exists.
6. `borch next --json` activates the next ready task and returns its task contract.
7. `borch inspect TASK_ID --json` returns the selected task contract.
8. Implement only the assigned task, run `borch verify --json` to check without completing, then use `borch done --json` to verify and complete.

The task contract includes the task ID, title, proof title, declared files, dependencies, state, retry count and execution instructions. It intentionally omits the internal source fingerprint. The `next` command persists activation before returning the contract.

Example `next` response (illustrative values):

```json
{
  "success": true,
  "command": "next",
  "data": {
    "goal": "add a price calculator",
    "task_count": 2,
    "task": {
      "id": 1,
      "title": "calculate line total",
      "proof": "total multiplies quantity by price",
      "files": ["src/price.blood", "src/price_tests.blood"],
      "dependencies": [],
      "state": "Active",
      "retries": 0
    },
    "instructions": [
      "Implement only the assigned task.",
      "Use the declared files as the intended change scope.",
      "Add or update the required test when one is specified.",
      "Run borch done to verify and finalize the task."
    ]
  }
}
```

## Compatibility

The human-readable CLI remains the default. JSON fields are additive only within the documented response objects. New fields may be added in compatible releases; existing field meanings should not change within a minor release. The `capabilities` response advertises `protocol_version: "0.1"`. Agents should inspect it before relying on command or field semantics.


## Workflow operations (protocol 0.1)

The following commands are also machine-readable:

- `borch verify [TASK_ID] --json` runs the active task's checks without completing it. The response reports `passed`; a failed verification exits with code 1.
- `borch done --json` verifies and marks the active task complete. It does not silently claim success when verification fails. The agent requests the next task separately with `borch next --json`.
- `borch retry [TASK_ID] --json` reopens blocked tasks. Omit the ID to reopen all blocked tasks, or provide an ID to reopen only that task.

`borch capabilities --json` works outside a Blood project. `borch doctor --json` checks the Blood installation outside a project and includes `project_available: false`; inside a project it also reports project details.

Errors use the attempted command name in the top-level `command` field, with `success: false`, `exit_code: 2`, and an `error` containing stable `code` and `message` fields. Exit code 2 indicates a command or environment error; workflow verification failures return exit code 1.
