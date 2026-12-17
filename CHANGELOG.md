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
