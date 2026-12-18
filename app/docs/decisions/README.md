# Technical decisions

One file per decision that shapes the code: `NNNN-<short-title>.md`, numbered in order (0001, 0002...).
The developer writes it when the decision is made, and it isn't rewritten afterwards: if the decision
changes, a new record says so and links back to the old one, which is marked as replaced.

## Template

```markdown
# NNNN · <The decision, in one sentence>

**Status:** proposed | accepted (<YYYY-MM-DD>: <how, for example: the human tried the branch and it
was merged into develop>) | replaced by NNNN

## Context

<What was going on, what the human asked for (their words), what forced a choice, and the options
that were on the table.>

## Decision

<What we do, concretely: the names of the types, files and settings involved.>

## Consequences

<What changes, what gets easier or harder, what to watch, and which tests cover it.>
```
