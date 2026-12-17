# Plan

For anyone about to propose or start a piece of work.
When you would read this: you have an idea, a need, or an answer to an
open question, and you are about to turn it into work.

## The admission rule

Nothing is done that does not make one of the named roles better. The
roles for this repo are named in [plans/README.md](../../../plans/README.md)
-- if a piece of work cannot say who it benefits, it is not work yet;
it is an idea, and it belongs in
[plans/open-questions.md](../../../plans/open-questions.md) until it can.

## Write the story

A story is one file in [plans/stories/](../../../plans/stories/):

```markdown
# <PREFIX>-NNN: short title

As a <role>, I want <capability>, so that <benefit>.

## Acceptance criteria

Given <a state>, when <an action>, then <an outcome>.
```

The rules that make a story healthy:

- **Vertical slices.** A story delivers something its role can see.
  "Build the API" is not a story; "as a user, I can request my data
  over the API" is. Splitting a big story is finding the smaller
  user-visible slice, not the architectural layer.
- **A criterion is a scenario.** Given / when / then, so done is
  checkable, not a feeling.
- **Independent and small.** If a story needs another story done
  first, or cannot fit in a few focused sessions, split it.
- **Negotiable.** The story captures the need; how to meet it is a
  conversation between the roles and the builders.

A spike is a story too -- a dev-role story whose deliverable is
knowledge: research, a prototype, a comparison. Its record lands in
[plans/specs/](../../../plans/specs/), and what it teaches graduates
into a story or an ADR.

## Queue it

The roadmap, [plans/roadmap.md](../../../plans/roadmap.md), is the
sole plan-of-record: the list, in order, is the plan. Add the story to
the list where it should land -- edit the order whenever the order
should change. Two places record nothing else: open questions go in
[plans/open-questions.md](../../../plans/open-questions.md), decisions
already made go in [plans/adrs/](../../../plans/adrs/) as ADRs; the reasoning behind a story is a spec in [plans/specs/](../../../plans/specs/).

## Dead ideas

An idea that dies is removed completely: the story file, the roadmap
line, any design records. Git history is the archive; the repo records
no dead ideas.

## After planning

Read [build.md](./build.md) before writing code.

The project's needs trump the template: adapt this workflow, but keep
the admission rule.
