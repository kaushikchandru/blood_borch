# Changelog

## 0.1.0 - 2026-12-28

- Add a provider-neutral JSON agent interface with capability discovery, environment diagnostics, project/plugin status, plan/task inspection, task claiming and compact context responses.
- Add structured JSON error responses when `--json` is supplied.
- Add an agent protocol document and update the Blood development skill for JSON-first workflows.
- Add serialization regression tests for agent task, plan, capabilities and error responses.
- Scope task change detection to the task's declared files when `--file` paths are provided.
- Reject unsafe task and context paths, including parent traversal and resolved symlink escapes.
- Require the focused Blood test process to exit successfully before accepting its proof.
- Detect inconsistent plans with more than one active task.
- Reject duplicate task dependencies.
- Add a Blood development skill and contributor/security guidance.
- Correct the generated installer comment so it no longer claims checksum verification that is not performed.
- Fix JSON agent module compile errors on Blood 0.0.25 (unattached doc comment and moved read parameters).
- Write generated files as `0644` and executables as `0755`.
- End JSON responses with a newline.
- Add `borch --version`.
- Add CI, issue templates, and path-safety tests.
- Rewrite the README as Blood Borch, with setup guidance, keywords, and comparison tables.
