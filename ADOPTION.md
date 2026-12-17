# Adoption

For the agent or human porting pieces of this template into an
existing repo.
When you would read this: you maintain a repo that did not start
here, and you want what this template has.

The stance up front: these are foundations, not walls.
Port what the receiving repo's needs justify.
Reconcile with the conventions that repo already has -- when the
repo and the template disagree, the repo's lived experience wins
until its owner says otherwise.

## The pieces, and what each depends on

| Piece | What it is | Depends on |
|---|---|---|
| `tools/` (the toolbelt) | commitlint, rulebook, lint gate, lib | nothing outside `tools/` |
| `.githooks/` + `devenv shell` | commit hooks on a locked runtime | `tools/commitlint.sh`, `tools/lint.sh` |
| `RULEBOOK.md` + `tools/rulebook.sh` | the registry of enforced rules | the lint gate for enforcement in CI |
| `docs/` role homes | the reader-first doc tree | nothing; port the pattern, not the content |
| `docs/dev/workflows/` | plan / build / ship / fix | `plans/` for the artifacts they reference |
| `plans/` (stories, roadmap, design, history, open-questions) | the planning layer | the story-footer rule in `tools/commitlint.sh` |
| CI gate | lint + rulebook + secrets | `tools/lint.sh`, `tools/rulebook.sh` |

## How to port a piece

1. Copy it and its dependencies from the table above.
2. Wire the guard that runs it (the hook, the CI job, the devenv
   task) -- an unwired tool is prose.
3. Seed the piece with the receiving repo's reality: real roles and
   prefixes, a first story, the rules that repo actually enforces.
   Never carry over this repo's example rows as if they were rules.
4. Prove it fires there: run the toolbelt's self-test
   (`tools/selftest.sh`) after the port, then break something on
   purpose and watch the repo's own checks fail. A rule ported
   without its proof step is a guess.
5. Record what you did -- in the receiving repo, in its own
   conventions.

## When NOT to port

- The repo already has a working equivalent -- reconcile instead of
  duplicating.
- The repo's owners did not ask for the ceremony. The template
  serves its owner's repos; nobody owes it to strangers.

## Keeping up with the template

The template's versions are its git tags and its GitHub releases --
the files inside the tree are seeds, not the template's own
records. To see what changed since a repo adopted a piece, compare
the release it adopted against the latest, and port forward what
still fits.
