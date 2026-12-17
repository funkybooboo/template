# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/2.0.0/),
and this project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).
Changelogs are for humans: curated, notable changes only -- the
dated records in [plans/history/](./plans/history/) hold the detail,
and entries here link there when a reader would want it.

---

## [Unreleased]

### Changed

- `docs/dev/reference/` merged into
  [docs/dev/guides/](./docs/dev/guides/) -- the difference between
  a reference page and a guide was not worth a directory; the
  toolbelt map moved and every link follows.
- The wording pass against the repo's own writing standard: the
  dead-ideas doctrine and the admission rule each have one home
  with links from the rest; the story format lives only in
  stories/README.md; multi-sentence paragraphs are rewrapped one
  sentence per line; "lint gate" is the one term, not "repo gate".

### Added

- `tools/selftest.sh` (`devenv tasks run guard:selftest`, a CI job):
  fires every guard on a real violation -- bad commits, a broken
  rulebook, staged bad files -- and then passes the full gate clean.
  The proofs behind the rulebook are now one command, run on every
  push.
- Dependency and update policy in
  [build.md](./docs/dev/workflows/build.md): advisories are triaged
  on sight, pins roll deliberately and never ahead of compatibility.
- [operate.md](./docs/dev/workflows/operate.md) names the
  verify/converge pair (the read-only drift check vs the mutating
  apply) and gains the state doctrine: unregenerable state has a
  declared, proven backup; extract before wipe.
- Spike stories have a home
  ([plan.md](./docs/dev/workflows/plan.md)): a dev-role story whose
  record lands in plans/specs/.
- Developer guides ([guides/README.md](./docs/dev/guides/README.md))
  carry their part's traps: condition, fix, and where the fix lives.
- The instantiate checklist gains a branch-protection step (All
  Checks as the single required status check).
- Link resolution joined the lint gate: every relative markdown
  link must point at a file that exists. It proved itself on its
  first run, catching pre-v2 links that survived the devenv
  rebuild.
- [docs/dev/workflows/README.md](./docs/dev/workflows/README.md) --
  the high-level loop (intend, build, verify, ship, learn), the
  shape the four workflow files form.
- [docs/dev/workflows/operate.md](./docs/dev/workflows/operate.md)
  -- a marked slot for repos that run a service, device, or
  deployment.
- [docs/dev/guides/README.md](./docs/dev/guides/README.md) -- the
  mocked-out home for feature-specific developer guides.
- The one-sentence-per-line prose convention is back in
  [writing.md](./docs/dev/standards/writing.md): the repo's files
  practice it, so the standard teaches it.

### Fixed

- The README's instantiate checklist still taught `mise`, a
  toolchain v2 deleted -- it now walks `devenv shell` and leads
  with the Use this template button. A pre-v2 `plans/design/`
  link in open-questions.md is repointed at `plans/adrs/`.

## [2.0.0] - 2026-12-17

### Changed

- The toolchain is devenv (nix) and the runtime is locked: every
  tool the repo's tasks and guards invoke -- bash, the GNU text
  utilities, git, python, gitleaks -- comes from `packages` in
  [devenv.nix](./devenv.nix), hash-pinned by the flake lock, never
  installed by the machine. Setup is one `devenv shell`; tasks run
  under `guard:` and `secrets:` namespaces. **Breaking:** nix is
  now a prerequisite of the template.
- [tools/lib.sh](./tools/lib.sh) makes the lock real from any
  shell: it re-execs its caller under the pinned bash and puts the
  profile's tools first on PATH, so the guards run on the locked
  runtime wherever they are invoked.
- plans/design/ is now [plans/adrs/](./plans/adrs/README.md) -- the
  ADR home named for its content.
- CI installs nix + the devenv binary cache and runs the same
  tasks.

### Added

- [plans/specs/](./plans/specs/README.md): the reasoning home --
  research, reviews, and the shape of a solution before it becomes
  a story. Adopting repos gain a named home for pre-story
  reasoning instead of improvising one.

### Removed

- `mise.toml` and the mise wiring -- devenv is the one front door.

---

## [1.0.0] - 2026-12-17

### Changed

- The template now seeds a complete working system instead of
  generic starter files: role-based docs homes
  ([docs/README.md](./docs/README.md)), the day-to-day workflow
  docs ([docs/dev/workflows/](./docs/dev/workflows/)), the craft
  standards ([docs/dev/standards/](./docs/dev/standards/)), and the
  planning layer ([plans/README.md](./plans/README.md)) with roles
  that pick story prefixes.
- Commit discipline moved from husky + commitlint (npm) to
  zero-dependency git hooks in [.githooks/](./.githooks/) backed by
  tools in [tools/](./tools/); the story-footer rule activates per
  repo via `STORY_PREFIXES` in `tools/commitlint.sh`.
- The rule -> enforcer -> proof registry now lives in
  [RULEBOOK.md](./RULEBOOK.md) with `tools/rulebook.sh`; its check
  fails on an empty table.
- License changed from GPL-3.0 to AGPL-3.0.

### Added

- [ADOPTION.md](./ADOPTION.md): the map for porting pieces of this
  template into existing repos.
- [docs/user/](./docs/user/): the worked example of a role docs
  home.

### Removed

- `package.json`, husky, and commitlint -- no dependency chain for
  repo machinery.
- The numbered doc set (00-10); content redistributed into the role
  homes.
