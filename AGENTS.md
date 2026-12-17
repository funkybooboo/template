# AGENTS.md

Router for AI coding agents working in this repository. Humans:
[README.md](README.md) is the front door, [docs/README.md](docs/README.md)
is the docs map. This file points; it holds no rules of its own.

## Setup

```bash
devenv shell          # one-time setup: builds the locked runtime, wires git hooks
```

## Commands

```bash
devenv tasks run guard:lint         # the repo gate: shell syntax, json, ascii, rulebook
devenv tasks run guard:rulebook-check
devenv tasks run secrets:scan
devenv tasks list     # everything else; stack slots are marked
```

## How work flows

The day-to-day loop is four documents:

- Propose or start work: [docs/dev/workflows/plan.md](docs/dev/workflows/plan.md)
- Write code: [docs/dev/workflows/build.md](docs/dev/workflows/build.md)
- Land it: [docs/dev/workflows/ship.md](docs/dev/workflows/ship.md)
- Anything went wrong: [docs/dev/workflows/fix.md](docs/dev/workflows/fix.md)

## What good looks like

- Code and tests: [docs/dev/standards/code.md](docs/dev/standards/code.md),
  [testing.md](docs/dev/standards/testing.md),
  [design.md](docs/dev/standards/design.md)
- Every file's prose: [docs/dev/standards/writing.md](docs/dev/standards/writing.md)
- The toolbelt and the guards: [docs/dev/reference/tooling.md](docs/dev/reference/tooling.md)

## Commit rules

Conventional Commits, validated by `tools/commitlint.sh`. If this
repo names story prefixes, every commit also carries a
`Story: <PREFIX>-NNN` footer. The enforced rules and their proofs:
[RULEBOOK.md](RULEBOOK.md).

## When in doubt

The repo's own docs are the authority; ask the owner before
inventing a convention. The project's needs trump the template.
