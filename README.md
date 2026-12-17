# Project Name

> If you want to go fast, go deep first.

A language-agnostic, project-type-agnostic template that seeds how
software is worked: every change serves a named user, every choice is
on record, every mistake becomes a guard. Clone it, run through the
checklist, and the repo already runs -- stories, decision records,
guards that learn from defects.

Licensed under [AGPL-3.0](./LICENSE).

## Using this template

On GitHub, this repo is a template repository: the green **Use this
template** button creates a new repo with this tree in one click. Or
clone it and delete the `.git` directory. Then work the checklist
and delete it:

1. **Name it.** Replace `Project Name`, this one-liner, and every
   marked placeholder you find.
2. **Pick your roles.** Every project has at least a user and a dev
   ([plans/README.md](./plans/README.md) names them). Add roles as
   you discover them; set their prefixes in
   `tools/commitlint.sh` (`STORY_PREFIXES`) so every commit cites
   its story.
3. **Enter the environment.** [devenv](https://devenv.sh) is the
   front door: `devenv shell` builds the hash-locked runtime (nix is
   the prerequisite) and wires the git hooks.
4. **Add your stack.** Packages and tasks go in `devenv.nix` (stack
   tasks in their own namespace); the commented stack job in
   `.github/workflows/ci.yml` calls the same tasks. Delete every
   slot you don't use.
5. **Protect the trunk.** Turn on branch protection: require pull
   requests, with the CI **All Checks** job as the single required
   status check.
6. **Seed the rulebook.** Replace the example row in
   [RULEBOOK.md](./RULEBOOK.md) with the rules this repo actually
   enforces, as they prove themselves.
7. **Write the first story** in [plans/stories/](./plans/stories/)
   (the worked example there shows the shape) and queue it on
   [plans/roadmap.md](./plans/roadmap.md).
8. **Delete this checklist** and the marked examples (the example
   rulebook row, the example story, the example open question, the
   example history record) once real ones exist.

Porting into an existing repo instead?
[ADOPTION.md](./ADOPTION.md) is the map.

## Where everything is

| | |
|---|---|
| [Documentation](./docs/README.md) | the docs map, with a when-to-read index |
| [Workflows](./docs/dev/workflows/) | plan, build, ship, fix -- the day-to-day loop |
| [Standards](./docs/dev/standards/) | code, testing, design, writing, documentation |
| [Tooling](./docs/dev/reference/tooling.md) | the toolbelt and how the guards are wired |
| [Rulebook](./RULEBOOK.md) | every enforced rule, its enforcer, its proof |
| [Plans](./plans/README.md) | roadmap, stories, ADRs, specs, history, open questions |
| [Adoption](./ADOPTION.md) | porting pieces of this into an existing repo |
| [Changelog](./CHANGELOG.md) | what changed, for humans |

## Contributing

[CONTRIBUTING.md](./CONTRIBUTING.md), in one line: work flows
[plan -> build -> ship](./docs/dev/workflows/plan.md), and
[fix.md](./docs/dev/workflows/fix.md) is what runs when anything
goes wrong.
