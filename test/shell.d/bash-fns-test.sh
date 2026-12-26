#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"
source "$ROOT/default/bash/fns/worktrees"
source "$ROOT/default/bash/fns/rsyncing"

work=$(mktemp -d)
watch_pid=""
cleanup() {
  [[ -n $watch_pid ]] && kill "$watch_pid" 2>/dev/null || true
  rm -rf -- "$work"
}
trap cleanup EXIT

# Stub mise and gum so worktree tests stay self-contained
mise_log="$work/mise.log"
mise() { printf '%s\n' "$*" >>"$mise_log"; }
gum() { return 0; }

# 1. ga aborts without running mise trust or changing cwd when git worktree add fails
mkdir -p "$work/repo"
(
  cd "$work/repo"
  git init -q
  git config user.email test@example.com
  git config user.name Test
  git commit -q --allow-empty -m init

  if ga "" >/dev/null 2>&1; then
    exit 1
  fi

  # Create a branch first so `ga` fails on duplicate branch
  git branch taken
  : >"$mise_log"
  before="$PWD"
  if ga taken >/dev/null 2>&1; then
    exit 1
  fi
  [[ $PWD == $before ]] || exit 1
  [[ ! -s $mise_log ]] || exit 1
) || fail "ga returns non-zero without calling mise trust or changing cwd when git worktree add fails"
pass "ga returns non-zero without calling mise trust or changing cwd when git worktree add fails"

# 2. ga + gd support branch names containing `/`
(
  cd "$work/repo"
  ga "feat/sub" >/dev/null 2>&1
  [[ $PWD == "$work/repo--feat-sub" ]] || exit 1
  [[ $(git branch --show-current) == "feat/sub" ]] || exit 1
  gd >/dev/null 2>&1
  [[ $PWD == "$work/repo" ]] || exit 1
  [[ ! -d "$work/repo--feat-sub" ]] || exit 1
  ! git show-ref --verify --quiet refs/heads/feat/sub
) || fail "ga and gd create and cleanly remove worktrees for branches containing /"
pass "ga and gd create and cleanly remove worktrees for branches containing /"

# 3. gd on detached HEAD removes worktree without deleting an unrelated slug-matching branch
(
  cd "$work/repo"
  git branch "feat-sub"
  ga "feat/sub" >/dev/null 2>&1
  if gd >/dev/null 2>&1; then
    exit 1
  fi
  git switch --detach -q || exit 1
  gd >/dev/null 2>&1
  [[ $PWD == "$work/repo" ]] || exit 1
  [[ ! -d "$work/repo--feat-sub" ]] || exit 1
  git show-ref --verify --quiet refs/heads/feat-sub
  git show-ref --verify --quiet refs/heads/feat/sub
) || fail "gd on detached HEAD removes worktree without deleting an unrelated branch"
pass "gd on detached HEAD removes worktree without deleting an unrelated branch"

for branch in unrelated release-toto; do
  (
    cd "$work/repo"
    topic=topic
    [[ $branch == "release-toto" ]] && topic=release/toto
    ga "$topic" >/dev/null 2>&1 || exit 1
    before=$PWD
    git switch -q -c "$branch" || exit 1
    git commit -q --allow-empty -m "only here" || exit 1
    touch draft
    if gd >/dev/null 2>&1; then
      exit 1
    fi
    [[ $PWD == "$before" && -f draft ]] || exit 1
    git show-ref --verify --quiet "refs/heads/$branch" || exit 1
    git show-ref --verify --quiet "refs/heads/$topic"
  ) || fail "gd leaves the worktree and both branches intact after switching to $branch"
  pass "gd leaves the worktree and both branches intact after switching to $branch"
done

(
  cd "$work/repo"
  ga plain >/dev/null 2>&1 || exit 1
  ga nested >/dev/null 2>&1 || exit 1
  git switch -q -c plain--nested || exit 1
  if gd >/dev/null 2>&1; then
    exit 1
  fi
  git switch -q nested || exit 1
  git branch -d plain--nested >/dev/null || exit 1
  gd >/dev/null 2>&1 || exit 1
  [[ $PWD == "$work/repo" && ! -e $work/repo--plain--nested ]] || exit 1
  ! git show-ref --verify --quiet refs/heads/nested || exit 1
  cd "$work/repo--plain" || exit 1
  gd >/dev/null 2>&1 || exit 1
  [[ $PWD == "$work/repo" && ! -e $work/repo--plain ]] || exit 1
  ! git show-ref --verify --quiet refs/heads/plain
) || fail "gd removes nested worktrees only when the branch is unambiguous"
pass "gd removes nested worktrees only when the branch is unambiguous"

(
  cd "$work/repo"
  git branch fix || exit 1
  ga feature--fix >/dev/null 2>&1 || exit 1
  git switch -q fix || exit 1
  git branch -m feature--fix renamed || exit 1
  if gd >/dev/null 2>&1; then
    exit 1
  fi
  git switch -q renamed || exit 1
  git branch -m feature--fix || exit 1
  gd >/dev/null 2>&1 || exit 1
  git show-ref --verify --quiet refs/heads/fix
) || fail "gd distinguishes a double dash in a branch name from nested worktrees"
pass "gd distinguishes a double dash in a branch name from nested worktrees"

(
  cd "$work/repo"
  path="$work/repo--race-one"
  mkdir "$path" || exit 1
  : >"$mise_log"
  if ga race/one >/dev/null 2>&1; then
    exit 1
  fi
  [[ $PWD == "$work/repo" && ! -s $mise_log ]] || exit 1
  ! git show-ref --verify --quiet refs/heads/race/one || exit 1

  # Another process can also take the directory after ga checks it.
  rmdir "$path" || exit 1
  git() {
    if [[ $1 == "worktree" && $2 == "add" ]]; then
      mkdir "$path"
      touch "$path/occupied"
    fi
    command git "$@"
  }
  if ga race/one >/dev/null 2>&1; then
    exit 1
  fi
  [[ $PWD == "$work/repo" && ! -s $mise_log && -f $path/occupied ]]
) || fail "ga refuses both an existing empty directory and a path taken during creation"
pass "ga refuses both an existing empty directory and a path taken during creation"

# 4. gd aborts when ../$root does not exist without invoking git worktree remove
mkdir -p "$work/orphan--branch"
git_log="$work/git.log"
(
  cd "$work/orphan--branch"
  : >"$git_log"
  git() {
    printf '%s\n' "$*" >>"$git_log"
    [[ $1 == "branch" ]] && return 0
    return 99
  }
  if gd >/dev/null 2>&1; then
    exit 1
  fi
  ! grep -q '^worktree remove' "$git_log"
) || fail "gd aborts when parent root directory is missing without invoking git worktree remove"
pass "gd aborts when parent root directory is missing without invoking git worktree remove"

# 5. lsw preserves source and destination paths containing spaces
bash -c 'sleep 30; :' rsw-watch "$work/my src dir" "host:/tmp/my dest dir" &
watch_pid=$!
sleep 0.05
lsw_out=$(lsw)
grep -Fq "$watch_pid: $work/my src dir -> host:/tmp/my dest dir" <<<"$lsw_out" ||
  fail "lsw parses paths with spaces accurately" "$lsw_out"
pass "lsw parses paths with spaces accurately"

# 6. rsw rejects empty, missing, and non-directory sources without starting a watcher
rsw_log="$work/rsw.log"
: >"$work/not-a-dir"
(
  export XDG_RUNTIME_DIR="$work/runtime"
  : >"$rsw_log"
  setsid() { printf 'setsid %s\n' "$*" >>"$rsw_log"; }
  rsync() { printf 'rsync %s\n' "$*" >>"$rsw_log"; }
  inotifywait() { printf 'inotifywait %s\n' "$*" >>"$rsw_log"; }

  out=""
  if out=$(rsw "" "host:/tmp/dest" 2>&1); then
    exit 1
  fi
  [[ $out == "Usage: rsw <source> <destination>" ]] || exit 1

  for src in "$work/missing" "$work/missing/" "$work/not-a-dir"; do
    out=""
    if out=$(rsw "$src" "host:/tmp/dest" 2>&1); then
      exit 1
    fi
    [[ $out == "Error: $src is not a directory." ]] || exit 1
  done

  [[ ! -s $rsw_log ]] || exit 1
  [[ ! -e $work/runtime ]] || exit 1
) || fail "rsw rejects empty, missing, and non-directory sources without starting a watcher"
pass "rsw rejects empty, missing, and non-directory sources without starting a watcher"

# 7. rsw accepts root directory paths without stripping / to empty
(
  export XDG_RUNTIME_DIR="$work/runtime-root"
  setsid() { printf 'setsid %s\n' "$*" >>"$rsw_log"; }
  rsync() { printf 'rsync %s\n' "$*" >>"$rsw_log"; }
  inotifywait() { printf 'inotifywait %s\n' "$*" >>"$rsw_log"; }

  for src in "/" "///"; do
    : >"$rsw_log"
    out=$(rsw "$src" "host:/tmp/dest" 2>&1)
    [[ $out == "Watching / -> host:/tmp/dest" ]] || exit 1
    grep -Fq -- "rsw-watch / host:/tmp/dest" "$rsw_log" || exit 1
  done
) || fail "rsw accepts root directory paths without stripping / to empty"
pass "rsw accepts root directory paths without stripping / to empty"
