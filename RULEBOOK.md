# Rulebook

The registry of enforced rules: each recurring rule this repo holds,
paired with what enforces it now and the commit that proves the
enforcer fires on a real defect.

The contract:

- A rule with no enforcer is a bug in this file.
- An enforcer never watched fire on a real defect is a guess.
- A check that finds nothing fails: an empty table is a red, not a
  green.

Managed by `tools/rulebook.sh` (`add`, `list`, `check`); checked by
`tools/lint.sh` on every commit and by CI on every push. Exemptions
live in the enforcer cell and carry three things: the reason, an
expiry date, and the approval -- `exempt until 2027-06-01 (reason:
...; operator-approved)`.

| rule | enforcer | proof |
|---|---|---|
| example: no raw SQL string concatenation | parameterized-query lint | abc1234 (example row -- delete me, add your first real rule) |
| commit messages follow Conventional Commits, and cite a story when this repo uses story prefixes | tools/commitlint.sh via .githooks/commit-msg | 0197866 |
| no secrets in commits | gitleaks (pre-commit scan + CI) | 0197866 |
| every shell file parses | tools/lint.sh (bash -n) | 0197866 |
| every tracked JSON file is valid | tools/lint.sh | 0197866 |
| agent-written content is ASCII only | tools/lint.sh (ascii check) | 0197866 |
| grep -c counts carry or-true in error-exit contexts | tools/lint.sh (grep-c trap scan) | 0197866 |
| every enforced rule has an enforcer and a live proof, and this table is never empty | tools/rulebook.sh check | 0197866 |

When a defect appears: fix the class, not the instance; escalate the
enforcer to the least skippable mechanism that works; prove it fires
on the real defect; add the row. The full method lives in
[docs/dev/workflows/fix.md](docs/dev/workflows/fix.md).
| the runtime is locked -- every tool the guards invoke comes from devenv.nix, never the machine | tools/lib.sh re-exec under pinned bash + CI on the locked runtime | fec3423 |
| every relative markdown link points at a file that exists | tools/lint.sh (link resolution) | 834a727 |
| every guard's proof is rerunnable from one command | tools/selftest.sh (guard:selftest, CI selftest job) | backfilled with the sha of the commit that adds this check |
