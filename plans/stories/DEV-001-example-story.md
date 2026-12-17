# DEV-001: Prove the guards from one command

<!-- EXAMPLE STORY: this is the worked instance of the story format --
     real content, shipped in the template. A repo instantiating from
     the template replaces it with its own first story and deletes
     this file (the README checklist's last step). -->

As a dev, I want one command that fires every guard on a real
violation, so that I never have to trust a check nobody watched fire.

## Acceptance criteria

### AC1: every guard is proven

Given a clone of the toolbelt, when `tools/selftest.sh` runs, then
commitlint rejects each bad message shape and accepts the good ones,
the rulebook check fails on a missing file, an empty table, a broken
row, and an expired exemption, and the lint gate fails on a real
shell syntax error, a real bad JSON file, a real non-ASCII file, and
a real dangling link -- each failure naming its violation.

### AC2: the proof is rerunnable

Given any later change to a guard, when CI runs, then the self-test
runs with it and fails if the guard stopped firing.

### AC3: clean runs leave no trace

Given an unmodified repo, when the self-test finishes, then the
working tree is unchanged and the full gate passes green.

## Status

done
