# Blood Borch

[![BloodPkg](https://bloodpkg.org/badge/kaushikchandru/blood_borch.svg)](https://bloodpkg.org/pkg/kaushikchandru/blood_borch/)

**Blood Borch (`borch`) is the AI development orchestrator for the [Blood programming language](https://blood-lang.org/).** It helps developers and coding agents set up a Blood project, understand the codebase, find existing APIs, plan focused changes, and verify work before calling it done.

Blood Borch runs locally. It does not call an AI model, so you can use it with Cursor, Claude, ChatGPT, Copilot, or any agent that can run terminal commands.

Current version: **0.1.0**. Built for **Blood 0.0.25**.

> Blood is still pre-alpha. Treat Blood Borch 0.1.0 as an early public preview, and keep the Blood toolchain pinned to the version in `package.blood`.

**Keywords:** Blood language, Blood programming language, Blood Borch, borch, Blood CLI, Blood project setup, Blood AI agent, Blood coding agent, Blood orchestrator, Blood developer tools, Blood CI, Cursor Blood, agent workflow, token-efficient coding.

## Why use Blood Borch?

Blood is new, so agents often guess syntax, miss standard-library functions, edit too many files, or report success without running the right checks. Blood Borch gives every Blood project the same short workflow:

1. Set up a clean Blood workspace with yes/no questions.
2. Ask for a compact project summary instead of reading whole folders.
3. Search existing Blood, project, and package APIs before writing helpers.
4. Split larger work into small tasks with files, tests, and checks.
5. Accept a change only after compiler, lint, and test verification.

That makes Blood projects easier to start, easier to review, and easier for an AI coding agent to finish correctly.

## Without Blood Borch vs with Blood Borch

| Situation | Without Blood Borch | With Blood Borch |
| --- | --- | --- |
| Starting a Blood project | Create folders, tests, editor settings, and CI by hand | `borch setup` creates the layout and optional plugins |
| Understanding a repo | Read many files and guides | `borch context` returns a compact project map |
| Finding an API | Search docs or invent a helper | `borch find` searches project, `std`, and package signatures |
| Checking agent work | Hope the agent ran the right commands | `borch check` and `borch done` require real verification |
| Larger features | One broad edit with mixed results | One active task at a time, with a named test proof |
| Token use | Agents reread long files and compiler JSON | Short context, find, and check output |
| Editor and CI | Assemble settings and workflows yourself | Optional editor, rules, and GitHub Actions plugins |

## What you get

- A Blood workspace with `apps/`, `packages/core`, unit tests, and integration tests
- Compact context for developers and AI agents
- API search across the project, Blood standard library, and packages
- A task plan that keeps one change in focus
- Compiler, lint, convention, and test checks in one command
- An error view that points to the exact file, line, and column
- Naming rules, editor settings, performance checks, and CI templates
- A JSON interface for Cursor and other coding agents

## Requirements

- A platform supported by Blood 0.0.25, such as macOS 15+ on Apple Silicon
- Clang 16 or later
- Blood 0.0.25 on `PATH`, or let `borch setup` install it
- `curl` if the installer needs to fetch Blood

Install Blood from the [official 0.0.25 release](https://github.com/anomalyco/blood/releases/tag/v0.0.25) if you prefer to install it yourself:

```sh
curl -fsSL --proto '=https' https://raw.githubusercontent.com/anomalyco/blood/v0.0.25/tools/install/install.sh -o /tmp/blood-install.sh
sh /tmp/blood-install.sh --version 0.0.25
export PATH="$HOME/.blood/bin:$PATH"
blood --version
```

Review downloaded installers before running them.

## Install Blood Borch

```sh
git clone https://github.com/kaushikchandru/blood_borch.git
cd blood_borch
sh scripts/install.sh
```

The installer builds `borch` and writes it to `~/.local/bin/borch`, or `$PREFIX/bin/borch` if `PREFIX` is set. Add `~/.local/bin` to `PATH` if needed.

```sh
borch --version
borch help
borch doctor
```

## Set up a Blood project

```sh
borch setup my-app          # answer yes/no questions
borch setup my-app --yes    # accept every default
```

Run the same command inside an existing Blood project to add plugins there. Existing files are kept. Generated files are written as readable `0644` files, and scripts are written as `0755`.

Inside a project, `.borch/run` is a project-local launcher.

## Everyday Blood workflow

```sh
borch status
borch context --budget 800
borch find map iterator
borch check
```

| Command | Purpose |
| --- | --- |
| `borch setup [DIR] [--yes]` | Create or extend a Blood project |
| `borch doctor [--json]` | Diagnose Blood, skill files, and the current project |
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
| `borch --version` | Print the Blood Borch version |
| `borch capabilities --json` | Discover the agent protocol |

## Plan a multi-step Blood change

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

Use `--no-test` only for changes that do not alter behavior. `--file` paths must stay inside the project. A task is blocked after three failed `borch done` attempts. Ask the user before reopening blocked work with `borch retry`.

## Use Blood Borch with Cursor or another coding agent

Agents can call the same CLI and add `--json` for machine-readable output:

```sh
borch capabilities --json
borch doctor --json
borch status --json
borch context --budget 800 --json
borch next --json
borch verify --json
borch done --json
```

JSON responses end with a newline. Exit code `0` means success, `1` means a check did not pass, and `2` means a command or environment error.

See [docs/agent-protocol.md](docs/agent-protocol.md) and [skills/blood-development/SKILL.md](skills/blood-development/SKILL.md).

## Plugins

| Plugin | What it adds |
| --- | --- |
| `structure` | Workspace layout, unit tests, and integration tests |
| `editor` | Blood highlighting for Cursor, VS Code, Windsurf, or VSCodium |
| `naming` | Naming and test conventions used by `borch check` |
| `context` | Compact project summary for agents |
| `errors` | Error view with file, line, and column |
| `perf` | Benchmark, allocation budget test, and performance report |
| `rules` | `AGENTS.md`, `CLAUDE.md`, and Cursor rules |
| `deploy` | GitHub Actions CI, release, and SSH deployment templates |

Review generated CI and deployment scripts before using them with production credentials.

## Development

```sh
blood check --all-errors
blood lint
blood test
blood build -o dist/borch
```

See [CONTRIBUTING.md](CONTRIBUTING.md), [SECURITY.md](SECURITY.md), and [CHANGELOG.md](CHANGELOG.md).

## Security

Blood Borch runs local toolchain commands and reads or writes project files. Treat plans and project configuration as untrusted input. Generated deploy workflows can use SSH secrets; enable them only after reviewing the scripts.

## License

Blood Borch is released under the [MIT License](LICENSE).

[![Listed on blood.so](https://blood.so/badges/kaushikchandru--blood_borch.svg)](https://blood.so/project/kaushikchandru--blood_borch/?utm_source=github&utm_medium=badge)
