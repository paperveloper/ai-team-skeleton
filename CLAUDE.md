# <Project name>

<One or two lines: what you are building and for whom.> This repository holds everything it takes to
build it and launch it, in four pillars. Each pillar has its folder, its skill and its own Claude Code
chat:

| Pillar | Folder | Skill | Owns |
| --- | --- | --- | --- |
| Orchestration | `orchestration/` | `/orchestrator` | The big picture: the goal, the first version, the plan and its dates, the gates, the decisions, and the assignments to the other pillars |
| Development | `app/` | `/developer` | The product: code, tests and technical docs (house rules in [app/CLAUDE.md](app/CLAUDE.md)) |
| Marketing | `marketing/` | `/marketing` | The brand, the audience, the content and where it goes out, the landing page copy and the community |
| Infrastructure | `infrastructure/` | `/infrastructure` | Accounts and services (domain, email, hosting, stores), legal and privacy, billing and taxes, and the work environment |

The human opens one chat per pillar and calls its skill. The chats don't talk to each other: they
leave notes.

## The notes

- **Where we are**: [orchestration/WHERE-WE-ARE.md](orchestration/WHERE-WE-ARE.md), one page with where
  we are, what's decided, what's next and what each pillar reminds the human of. Every session reads it
  first.
- **The plan**: [orchestration/plan.md](orchestration/plan.md) (milestones, tasks, decisions, risks,
  metrics and budget) and the vision it comes from, [orchestration/vision.md](orchestration/vision.md).
- **Assignments**: [orchestration/assignments/](orchestration/assignments/), what one pillar asks of
  another, in writing.
- **A log each**: `orchestration/log.md`, `app/log.md`, `marketing/log.md` and `infrastructure/log.md`,
  newest first: what was done, what was decided and by whom, what's left.

## At the start of every session

1. If no skill was called, ask which pillar this is (or infer it, if it's obvious) and load its skill.
2. Read [orchestration/WHERE-WE-ARE.md](orchestration/WHERE-WE-ARE.md).
3. **Your work branch, in your worktree**, before changing anything:
   `orchestration/branches.sh new <pillar>/<topic> "<what it brings>"`, then move into the folder it
   prints (in Claude Code, with the EnterWorktree tool and that `path`). The main checkout stays on
   `develop`: nobody switches branches or commits there, except the orchestrator when it merges. If you
   find it on another branch or with changes that aren't yours, ask before touching it. To continue an
   existing branch, move into its worktree (`orchestration/branches.sh list`).
4. **The brief**: `/developer`, `/marketing` and `/infrastructure` first remind the human of what's
   pending on their side (how, in each skill), unless the human says "don't brief me".

## How we work

- **The human tests and decides; Claude proposes.** Nothing is done until the human has tried it or
  decided it. If you see something worth improving, propose it and wait for an answer before touching
  it: no improvements nobody asked for.
- **Options come with a recommendation**: when there is something to decide, give the options, say
  which one you recommend and why, and wait.
- **Several chats at once, each on its work branch.** Each chat works on a new branch that comes out of
  `develop`, named `<pillar>/<topic>`, in its own worktree (`.claude/worktrees/`, ignored by git). One
  substantial branch with everything asked for in that chat: no tiny branches, no branches stacked on
  top of each other. Everything in commits: what isn't committed doesn't reach `develop`.
- **Only the orchestrator merges into `develop`**: all the work branches at once, when the human says
  so, solving the conflicts (how, in its skill). Since each pillar writes in its own folder, there
  should rarely be any.
- **No push (to any branch) and no merge into `develop` or `main` until the human asks.**
- **Each pillar writes in its own folder**, plus two things in `orchestration/assignments/`: new
  assignments for another pillar, and the "How it went" of its own. `WHERE-WE-ARE.md`, `vision.md` and
  `plan.md` are written only by the orchestrator (and the human, by hand); the other pillars write in
  their `log.md`, and the orchestrator picks it up. These rules and the skills change only when the
  human asks.
- **What only the human does**: create accounts, set passwords, pay, sign or accept agreements, send
  identity or tax documents, publish or schedule posts (each one with their yes) and write to the
  mailing list. Claude prepares it, stops and asks; it never assumes it's done and never fakes it.
- **Secrets never go in the repository or in the chat**: keys, passwords, certificates, recovery codes,
  other people's personal data. Notes say which account exists and what it's for, never how to get in.
- **Language**: <your language> in the notes, the docs and the commits; code identifiers in English.
- **Absolute dates** (2030-03-04, not "next Monday"), in <your time zone>.

## Where things are

- **The product**: [app/](app/) ([house rules](app/CLAUDE.md),
  [technical decisions](app/docs/decisions/)).
- **The plan**: [orchestration/](orchestration/) (where we are, the vision, the plan, the assignments
  and the work branches script).
- **Marketing**: [marketing/](marketing/).
- **Infrastructure**: [infrastructure/](infrastructure/).
- **Outside the repository**: <what lives elsewhere, and where: heavy media, design files, other
  repositories>.
