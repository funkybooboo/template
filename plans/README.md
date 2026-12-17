# Plans

The planning layer: how work is proposed, prioritized, and recorded.
For anyone proposing work or wondering where a piece of planning
lives.
When you would read this: before proposing work, or when you cannot
remember which file holds which kind of truth.

| Path | What it holds |
|---|---|
| [roadmap.md](./roadmap.md) | the queue: the work, in order. The list is the plan. |
| [stories/](./stories/) | one file per story; the format and lifecycle are in [stories/README.md](./stories/README.md) |
| [specs/](./specs/) | the reasoning behind stories: research, reviews, the shape of a solution |
| [adrs/](./adrs/) | ADRs: decisions already made, one numbered record each |
| [open-questions.md](./open-questions.md) | decisions not yet made |
| [history/](./history/) | one dated record per shipped story |

## Roles pick prefixes

Work serves roles; the roles are named here. Two base roles ship
with the template, and every software project has at least them:

- **user** -- the people who use what this repo builds.
  Stories: `USER-nn`; docs home: [../docs/user/](../docs/user/)
- **dev** -- the people who change this repo, human and agent alike.
  Stories: `DEV-nn`; docs home: [../docs/dev/](../docs/dev/)

A repo discovers more roles as it grows -- operator, contributor,
household, API client. Adding one is three moves:

1. Name the role and its prefix here.
2. Set the prefix in `tools/commitlint.sh` (`STORY_PREFIXES`).
3. Create its docs home under `docs/`, like the user home.

The admission rule for all of them: nothing is done that does not
make one of the named roles better. Work that cannot name its role
is an open question, not a story.

## The workflow

1. Work is proposed as a story file ([the format](./stories/README.md)).
2. The roadmap queues it; the list is the plan -- edit the order
   whenever the order should change.
3. Every commit cites its story in a `Story: <PREFIX>-NNN` footer
   (enforced by `tools/commitlint.sh` once prefixes are set).
4. When a story ships, its status flips to done and its dated record
   lands in [history/](./history/). The story file stays: shipped
   stories are records.

A dead idea is removed completely: the story file, the roadmap line,
any spec records. Git history is the archive. The repo records no
dead ideas.
