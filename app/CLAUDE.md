# <Product name>: notes for building it

<What it is in one line, its stack and where the code lives.> This folder is the development pillar: the
shared rules and the other three pillars are in the [root CLAUDE.md](../CLAUDE.md), and how a
development session goes, in the `/developer` skill. On technical matters, this file wins over the
skill.

## Commands

Everything runs from `app/`:

- Build: `<command>`
- Run the tests: `<command>`
- Run it locally: `<command>`

## House rules

- <The architecture: the modules, and what may depend on what.>
- <Conventions: naming, the language of the interface and of the tests.>
- <What is generated and never edited by hand, and how to generate it again.>
- <Where configuration and keys are read from: local files that git ignores, or the environment.
  Never in the code.>

## Checking changes

Before showing anything: it builds, the tests pass, and what's new has its test. That's the minimum,
not a substitute for the human trying it.
