# Assignments

What one pillar asks of another, in writing, so every chat has what it needs without depending on
another chat's memory. The orchestrator writes most of them; a pillar that needs something from another
writes its own (marketing asks the developer for a screen recording, infrastructure asks the developer
for a setting in the code).

## How

- **One file per assignment**: `YYYY-MM-DD-<pillar>-<topic>.md` (the date it was written and the pillar
  that does it), with its task in the plan (T-...).
- **It has to be on `develop`**: a new chat starts from `develop`, so an assignment written on a work
  branch reaches the other pillar when the orchestrator merges that branch. Tell the human.
- **The human launches it**: they open a new chat, call the pillar's skill and say, for example,
  "`/developer` read the assignment `orchestration/assignments/2030-01-07-developer-magic-link-sign-in.md`".
  The orchestrator launches agents only if the human asks.
- **The pillar that does it** keeps its status and its "How it went" up to date (in progress, done, on
  which branch, what's left) and notes it in its log. The orchestrator carries it to the plan at the
  review.
- **The brief**: what the human has to do for an assignment, the pillar reminds them of at the start of
  every session, until it's done.
- **If the human changes their mind**, what they say goes: the assignment is corrected, not argued.

## Template

```markdown
# Assignment · <topic>

- **To**: /developer | /marketing | /infrastructure | /orchestrator
- **From**: <pillar>, <YYYY-MM-DD>
- **Task**: T-... (milestone M...)
- **Due**: <YYYY-MM-DD>
- **Status**: to do | in progress | done | dropped

## What
<What has to be done, concretely.>

## Why
<What it's for: which decision or milestone asks for it.>

## Done when
<How we know it's done: what the human can try or see.>

## What the human does
<What only the human can do or decide for this, with dates. The pillar reminds them at the start of
every session until it's done.>

## Good to know
<Links, decisions already taken, what not to touch.>

## How it went
<Filled in by the pillar that does it: the branch, what's done, what's left, the questions.>
```
