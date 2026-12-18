# The skeleton: four Claude Code agents and their notes

Four Claude Code chats, each with its own skill: the **orchestrator**, the **developer**, **marketing**
and **infrastructure**. They don't talk to each other. They leave notes: **assignments**, **a log
each**, and **one page that says where we are**. And one rule: **they propose, you decide.**

It's Markdown and one shell script: nothing to install beyond Claude Code and git. Copy it into your
project, fill in the gaps and open your first chat with `/orchestrator`.

## How it works

- **One chat per pillar.** Each skill says what its pillar owns, how it starts a session and what it
  never does. The shared rules live in `CLAUDE.md`, which Claude Code reads in every chat.

  | Skill | Owns | Writes in |
  | --- | --- | --- |
  | `/orchestrator` | The vision, the plan and its dates, the decisions, the gates, the assignments and the merges | `orchestration/` |
  | `/developer` | The product: code, tests and technical decisions | `app/` |
  | `/marketing` | The brand, the content, the landing page copy and the community | `marketing/` |
  | `/infrastructure` | Accounts and services, legal and privacy, billing and taxes, the work environment | `infrastructure/` |

- **Notes instead of conversations.** Every session starts by reading
  `orchestration/WHERE-WE-ARE.md`. The orchestrator keeps the plan (`orchestration/plan.md`) and hands
  out the work as assignments (`orchestration/assignments/`). Each pillar writes what it did, decided
  and left open in its own `log.md`, and the orchestrator reads them all at every review.
- **You decide.** Claude proposes, with options and a recommendation, and waits. Nothing is done until
  you've tried it. Creating accounts, passwords, payments, agreements, publishing and writing to your
  list are yours: Claude prepares them and stops. No push and no merge without your yes. Secrets never
  go in the repository or in the chat.
- **The brief.** The developer, marketing and infrastructure chats start by reminding you of what's
  pending on your side, in order and with dates. Say "don't brief me" to skip it.
- **Several chats at once.** Each chat works on its own branch from `develop`, in its own git worktree:
  `orchestration/branches.sh new marketing/launch-post "The launch post"`. Only the orchestrator merges
  them into `develop`, all at once, when you say so; `orchestration/branches.sh list` shows what's
  waiting.

## Get started

1. **Copy it into your repository**, hidden `.claude/` folder included, or create a new repository from
   it with GitHub's "Use this template". If you already have a README, a LICENSE or a `.gitignore`, keep
   yours: add the lines of our `.gitignore` to yours, and keep our license notice with these files (see
   License).
2. **Work on a `develop` branch**, which work branches come out of: `git switch -c develop`. If you'd
   rather use another one, change `BASE` in `orchestration/branches.sh`.
3. **Fill in the gaps**: the `<...>` in `CLAUDE.md` (your project, your language, your time zone) and
   in `app/CLAUDE.md` (how to build and test). If your code doesn't live in `app/`, rename the folder
   and the paths that point to it.
4. **Commit it on `develop`.**
5. **Open Claude Code in your repository and type `/orchestrator`.** The first session is the vision
   session: the goal, the audience, the first version, the date, the business and the gates. It leaves
   a vision, a plan, the where-we-are page and one assignment per pillar, on its own work branch.
6. **When you're happy with them, tell the orchestrator to merge its branch into `develop`**: new chats
   start from `develop`, so that's where they'll find their assignments.
7. **Open one chat per pillar** and hand it its assignment: "`/developer` read the assignment
   `orchestration/assignments/<file>`".

## What's inside

```text
CLAUDE.md                     the rules: the pillars, the notes, how we work
.claude/skills/
  orchestrator/
    SKILL.md                  the vision, the plan, the reviews, the assignments, the merges
    references/
      vision-session.md       the script of the first session
  developer/SKILL.md          the product: code, tests, technical decisions
  marketing/SKILL.md          the brand, the content, the landing page, the list, the community
  infrastructure/SKILL.md     accounts, stores, legal, billing, the environment
orchestration/
  WHERE-WE-ARE.md             one page: where we are, and what each pillar reminds you of
  vision.md                   what you're building, for whom, by when (filled in with the orchestrator)
  plan.md                     milestones, tasks, decisions, risks, metrics and budget
  assignments/
    README.md                 how assignments work, and their template
    2030-01-07-developer-magic-link-sign-in.md   an example (delete it)
  branches.sh                 one work branch per chat, each in its own worktree
  log.md                      the orchestrator's log
app/                          the developer's folder: your code goes here
  CLAUDE.md                   the house rules for the code
  docs/decisions/README.md    the records of technical decisions, and their template
  log.md                      the developer's log
marketing/log.md              marketing's log
infrastructure/log.md         infrastructure's log
```

## Adapt it

- **Other pillars.** A pillar is a skill (`.claude/skills/<name>/SKILL.md`), a folder with its
  `log.md`, a row in the table of `CLAUDE.md`, a prefix in `PILLARS` (in `orchestration/branches.sh`)
  and, if it briefs you, its list in `WHERE-WE-ARE.md`. Rename, merge or drop them to fit your project.
- **A fifth agent.** Same recipe: copy the skill closest to it and rewrite what it owns, where it
  writes, what it never does and what it reminds you of. Support, design, data, testing, sales... What
  would your fifth agent do?
- **Your tools.** The skills don't name any service: add yours where they say "Your tools" (your host,
  your scheduler, your mailing list), with what only you can do in each one.
- **Local files.** If every worktree needs a file that git ignores (a local config), list it in
  `LOCAL_FILES` in `orchestration/branches.sh` and it's copied into each new worktree.
- **Language.** The skills are in English; the notes and the commits can be in yours (set it in
  `CLAUDE.md`).

## Requirements

- Claude Code, with skills (`.claude/skills/<name>/SKILL.md`, called as `/<name>`).
- git 2.31 or newer and bash, for `orchestration/branches.sh`.

## Where it comes from

The four agents behind [paperveloper](https://paperveloper.com), a devlog about building an app with
Claude Code, cleaned up for your own projects.

## License

MIT: use it, change it and share it, in any project; just keep the notice in [LICENSE](LICENSE) with
these files.
