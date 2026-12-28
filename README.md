# borch

**The AI development orchestrator for [Blood](https://blood-lang.org/).** borch helps developers and coding agents understand a Blood codebase, plan focused changes, discover existing APIs, and verify work before calling it complete.

borch is provider-independent. It does not call an AI model. Any agent that can run CLI commands can use it.

Current version: **0.1.0**. Built and tested with **Blood 0.0.25** on macOS arm64.

> Blood is still pre-alpha. Treat borch 0.1.0 as an early public preview, and pin the Blood toolchain version declared in `package.blood`.

## Why borch

Coding agents can lose context, make broad edits, invent APIs, or report success without running the right checks. borch gives them a repeatable local workflow:

- compact Blood-specific project context and API discovery
- small tasks with explicit files, dependencies, and test proofs
- one active task at a time
- compiler, lint, project-test, and task-proof verification
- reusable project rules, editor settings, and CI templates

## Requirements

- macOS 15+ on Apple Silicon, or another platform supported by Blood 0.0.25
- Clang 16 or later
- Blood 0.0.25 on `PATH`, or installed later by `borch setup`
- `curl` if the installer needs to fetch Blood

Install Blood from the [official 0.0.25 release](https://github.com/anomalyco/blood/releases/tag/v0.0.25) if you prefer to install it yourself:

```sh
curl -fsSL --proto '=https' https://raw.githubusercontent.com/anomalyco/blood/v0.0.25/tools/install/install.sh -o /tmp/blood-install.sh
sh /tmp/blood-install.sh --version 0.0.25
export PATH="$HOME/.blood/bin:$PATH"
blood --version
```

Review downloaded installers before running them.

## Install

Clone this repository, then build from source:

```sh
git clone https://github.com/kaushikchandru/blood_borch.git
cd blood_borch
sh scripts/install.sh
```

The installer builds `borch` with the Blood version pinned in `package.blood` and writes the binary to `~/.local/bin/borch`, or `$PREFIX/bin/borch` if `PREFIX` is set. Add `~/.local/bin` to `PATH` if needed.

Confirm the install:

```sh
borch --version
borch help
borch doctor
```

## Set up a project

```sh
borch setup my-app          # answer yes/no questions
borch setup my-app --yes    # accept every default
```

Run the same command inside an existing Blood project to add plugins there. Existing files are kept.

A fresh setup creates a workspace with `apps/` and `packages/core`, unit and integration tests, and any plugins you accept. Inside a project, `.borch/run` is a project-local launcher.

## Everyday commands

Start with project discovery:

```sh
borch status
borch context --budget 800
borch find map iterator
borch check
```

| Command | Purpose |
| --- | --- |
| `borch setup [DIR] [--yes]` | Create or extend a project with yes/no plugin questions |
| `borch doctor [--json]` | Diagnose Blood, the skill files, and the current project |
| `borch status [--json]` | List installed plugins |
| `borch context [FILE] [--budget N] [--json]` | Compact project or file summary |
| `borch find WORD... [--limit N]` | Search project, standard library, and package APIs |
| `borch check [--limit N]` | Run compiler, conventions, lint, and tests |
| `borch errors [--limit N]` | Show errors at their place in the source |
| `borch perf [--bench]` | Report copies, complexity, and optional benchmarks |
| `borch plan [GOAL] [--force] [--json]` | Start a plan or show progress |
| `borch task TITLE (--test TITLE \| --no-test) [--file PATH]... [--after ID]... [--json]` | Add a task |
| `borch next [--json]` | Activate the next ready task |
| `borch inspect TASK_ID [--json]` | Show one task contract |
| `borch verify [TASK_ID] [--json]` | Check the active task without completing it |
| `borch done [--force] [--json]` | Verify and complete the active task |
| `borch retry [TASK_ID] [--json]` | Reopen blocked tasks |
| `borch --version` | Print the borch version |
| `borch capabilities --json` | Discover the agent protocol |

## Plan a multi-step change

Declare the files each task is expected to change, including test files:

```sh
borch plan "add a price calculator"
borch task "add price calculation" \
  --test "total multiplies quantity by price" \
  --file packages/core/src/price.blood \
  --file packages/core/src/price_tests.blood
borch task "expose the calculator" \
  --test "calculator is available from the app" \
  --file apps/my-app/src/main.blood \
  --file apps/my-app/src/main_tests.blood \
  --after 1
borch next
borch verify
borch done
borch plan
```

Use `--no-test` only for changes that do not alter behavior. `--file` paths must be project-relative. Parent traversal, absolute paths, symlink escapes, and paths whose parent directory does not yet exist are rejected.

When file paths are declared, borch checks that at least one of those files changed during the task. Tasks without `--file` fall back to a whole-project change check.

A task is blocked after three failed `borch done` attempts. Ask the user before reopening blocked work with `borch retry`.

## JSON agent interface

Commands intended for agent integration support `--json`. JSON mode writes one JSON document to stdout. Failures return a JSON error object. Exit codes stay meaningful:

- `0` success
- `1` a workflow or check did not pass
- `2` a command or environment error

```sh
borch capabilities --json
borch doctor --json
borch status --json
borch plan --json
borch task "implement price calculation" --test "price calculation multiplies quantity" --file src/price.blood --json
borch next --json
borch inspect 1 --json
borch verify --json
borch done --json
borch retry 1 --json
borch context --budget 800 --json
```

The machine-readable command set is `capabilities`, `doctor`, `status`, `plan`, `task`, `next`, `inspect`, `context`, `verify`, `done`, and `retry`. `capabilities` works outside a project. `doctor` can diagnose the Blood installation even when the current directory is not a Blood project.

Successful responses use `success`, `command`, and `data`. Failures use `success`, the attempted `command`, `exit_code`, and `error`.

See [docs/agent-protocol.md](docs/agent-protocol.md) for the response contract. The reusable Blood development skill is in [skills/blood-development/SKILL.md](skills/blood-development/SKILL.md). An MCP adapter can be added later on top of this CLI contract.

## Plugins

- `structure`: workspace with `apps/` and `packages/core`, plus unit and integration tests
- `editor`: Blood syntax highlighting for Cursor, VS Code, Windsurf, or VSCodium
- `naming`: naming and test conventions, enforced by `borch check`
- `context`: a compact project summary for agents
- `errors`: an error view that points to the exact line and column
- `perf`: a benchmark, an allocation budget test, and a performance report
- `rules`: agent rules in `AGENTS.md`, `CLAUDE.md`, and `.cursor/rules/blood.mdc`
- `deploy`: GitHub Actions CI, release, and SSH deployment templates

Review generated CI and deployment scripts before using them with production credentials.

## Development

```sh
blood check --all-errors
blood lint
blood test
blood build -o dist/borch
```

See [CONTRIBUTING.md](CONTRIBUTING.md), [SECURITY.md](SECURITY.md), and [CHANGELOG.md](CHANGELOG.md).

## Security notes

borch runs local toolchain commands and reads or writes project files. Treat plans and project configuration as untrusted input. Generated deploy workflows can use SSH secrets; enable them only after reviewing the scripts.

## License

borch is released under the [MIT License](LICENSE).
