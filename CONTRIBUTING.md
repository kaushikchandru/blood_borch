# Contributing

Thanks for helping improve borch.

## Development setup

- Install the Blood toolchain version declared in `package.blood`.
- Clone `https://github.com/kaushikchandru/blood_borch.git` and work from its root.
- Run `blood check --all-errors`, `blood lint`, and `blood test` before opening a pull request.

## Pull requests

- Keep changes focused and explain the user or agent workflow they improve.
- Add regression tests for behavior changes and bug fixes.
- Update README or relevant docs when command behavior or agent-facing contracts change.
- Do not commit generated binaries, local `.borch` state, credentials, or project-specific secrets.
- Include the Blood version and platform used for validation in the pull request description.

## Reporting issues

Include borch version, Blood version, operating system, exact command, expected behavior, actual behavior, and a minimal reproduction. Redact secrets and private source code.
