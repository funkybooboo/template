# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/2.0.0/),
and this project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).
Changelogs are for humans: curated, notable changes only -- the
dated records in [plans/history/](./plans/history/) hold the detail,
and entries here link there when a reader would want it.

---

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
