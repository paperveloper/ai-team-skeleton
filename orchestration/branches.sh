#!/usr/bin/env bash
# Work branches (CLAUDE.md, "How we work"): every chat works on its own branch, which comes out of
# develop, in its own worktree (.claude/worktrees/, ignored by git). Only the orchestrator merges them
# into develop, when the human says so. Needs bash and git 2.31 or newer.
#
#   orchestration/branches.sh new <pillar>/<topic> "<what it brings>"
#       Creates the branch from develop in its own worktree, records what it brings (as the branch's
#       description in git, with today's date) and copies the local files that git doesn't track.
#       Prints the worktree's folder: move into it before changing anything (in Claude Code, with the
#       EnterWorktree tool and that path).
#   orchestration/branches.sh list
#       The work branches not merged into develop yet: what they bring, how many commits, their
#       worktree and whether it has uncommitted changes (those don't get merged). And the worktrees
#       with nothing to merge.
set -euo pipefail

# Adapt these to your project.
BASE="develop"                                            # where work branches come from and go back to
PILLARS="orchestrator developer marketing infrastructure" # the branch prefixes, one per skill
# Files that git ignores but every worktree needs (a local config file, say), relative to the root of
# the repository and separated by spaces. They're copied from the main checkout into each new worktree.
LOCAL_FILES=""

common_dir="$(git rev-parse --path-format=absolute --git-common-dir)"
main_dir="$(cd "$common_dir/.." && pwd -P)"

g() { git -C "$main_dir" "$@"; }

usage() {
  echo "Usage: orchestration/branches.sh new <pillar>/<topic> \"<what it brings>\"" >&2
  echo "       orchestration/branches.sh list" >&2
  exit 2
}

need_base() {
  if ! g show-ref --verify --quiet "refs/heads/$BASE"; then
    echo "There is no $BASE branch yet. Create it first, for example: git branch $BASE main" >&2
    exit 1
  fi
}

new() {
  local branch="$1" what="$2" pillar dir f
  if [ -z "$branch" ] || [ -z "$what" ]; then usage; fi
  pillar="${branch%%/*}"
  case " $PILLARS " in
    *" $pillar "*) ;;
    *)
      echo "The branch starts with its pillar, one of: $PILLARS (for example: marketing/launch-post)." >&2
      exit 2
      ;;
  esac
  if [ "$branch" = "$pillar" ] || [ "$branch" = "$pillar/" ]; then
    echo "Missing the topic: $pillar/<topic>." >&2
    exit 2
  fi
  if ! g check-ref-format --branch "$branch" >/dev/null 2>&1; then
    echo "Not a valid branch name: $branch" >&2
    exit 2
  fi
  need_base
  if g show-ref --verify --quiet "refs/heads/$branch"; then
    echo "The branch $branch already exists. If it's yours, move into its worktree (orchestration/branches.sh list)." >&2
    exit 1
  fi
  dir="$main_dir/.claude/worktrees/$(printf '%s' "$branch" | tr '/' '-')"
  if [ -e "$dir" ]; then
    echo "The folder $dir already exists." >&2
    exit 1
  fi
  g worktree add --quiet -b "$branch" "$dir" "$BASE"
  g config "branch.$branch.description" "$what (since $(date +%Y-%m-%d))"
  for f in $LOCAL_FILES; do
    if [ -e "$main_dir/$f" ]; then
      mkdir -p "$dir/$(dirname "$f")"
      cp -p "$main_dir/$f" "$dir/$f"
    fi
  done
  echo "$dir"
}

list() {
  local porcelain current state branch what ahead last dir any=0 others
  need_base
  porcelain="$(g worktree list --porcelain)"
  current="$(g branch --show-current)"
  [ -n "$current" ] || current="a detached HEAD"
  if [ -z "$(g status --porcelain)" ]; then state="clean"; else state="with uncommitted changes"; fi
  echo "The main checkout ($main_dir): on $current, $state."
  echo
  echo "Work branches with commits not merged into $BASE:"
  for branch in $(g for-each-ref --format='%(refname:short)' --no-merged="$BASE" refs/heads); do
    case "$branch" in main | master) continue ;; esac
    any=1
    what="$(description "$branch")"
    ahead="$(g rev-list --count "$BASE..$branch")"
    last="$(g log -1 --format='%cd: %s' --date=format:'%Y-%m-%d %H:%M' "$branch" | cut -c1-110)"
    dir="$(printf '%s\n' "$porcelain" | awk -v b="branch refs/heads/$branch" '/^worktree /{p=substr($0,10)} $0==b{print p}')"
    echo "- $branch: $what"
    echo "    $ahead commit(s) ahead of $BASE; the last one, $last"
    if [ -n "$dir" ]; then
      echo "    worktree: $dir ($(uncommitted "$dir"))"
    else
      echo "    no worktree"
    fi
  done
  [ "$any" = 1 ] || echo "  none"
  echo
  echo "Worktrees with nothing to merge (just created, or already merged; remove them only with the human's yes):"
  others="$(printf '%s\n' "$porcelain" \
    | awk '/^worktree /{p=substr($0,10)} /^branch /{print p "\t" substr($0,19)}' \
    | while IFS="$(printf '\t')" read -r wt_dir wt_branch; do
        [ "$wt_dir" = "$main_dir" ] && continue
        [ "$(g rev-list --count "$BASE..$wt_branch")" = "0" ] || continue
        echo "- $wt_branch: $(description "$wt_branch")"
        echo "    worktree: $wt_dir ($(uncommitted "$wt_dir"))"
      done)"
  if [ -n "$others" ]; then echo "$others"; else echo "  none"; fi
}

description() {
  local what
  what="$(g config --get "branch.$1.description" || echo "not registered")"
  case " $PILLARS " in
    *" ${1%%/*} "*) ;;
    *) what="$what (no pillar prefix)" ;;
  esac
  echo "$what"
}

uncommitted() {
  local n
  n="$(git -C "$1" status --porcelain | wc -l | tr -d ' ')"
  if [ "$n" = "0" ]; then echo "everything committed"; else echo "$n file(s) not committed: those don't get merged"; fi
}

case "${1:-}" in
  new) new "${2:-}" "${3:-}" ;;
  list) list ;;
  *) usage ;;
esac
