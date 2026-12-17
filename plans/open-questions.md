# Open Questions

Decisions not yet made. For anyone deciding what deserves thought
before work starts.
When you would read this: before planning work that depends on an
unmade choice, or when you have a question the repo cannot answer
yet.

The boundary: a question that has been answered becomes an ADR in
[design/](./design/) and is deleted from here. A question that is
merely recorded is not being avoided -- it is being kept findable.

Format, one section per question:

```markdown
## <the question, as a question>

- **Blocks:** <story ids or "nothing yet">
- **Context:** what a decider needs to know
- **Options:** what has been considered so far, honestly labeled
```

<!-- The entry below is an example. Replace it with your first real
     open question. -->

## Example: should this repo ship a lite mode for small experiments?

- **Blocks:** nothing yet
- **Context:** the full ceremony (stories, ADRs, rulebook, history)
  costs a weekend-script some overhead. The counter-argument: the
  ceremony is the point, and repos grow.
- **Options:** keep full ceremony everywhere (current answer);
  document what to drop for experiments; decide per repo at
  instantiation.
