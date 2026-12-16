#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

remote="$test_tmp/upstream.git"
checkout="$test_tmp/checkout"
upstream_work="$test_tmp/upstream-work"
git init -q --bare -b main "$remote"
git init -q -b main "$checkout"
git -C "$checkout" config user.name User
git -C "$checkout" config user.email user@example.com
printf 'base\n' >"$checkout/conflict.txt"
git -C "$checkout" add conflict.txt
git -C "$checkout" commit -qm base
git -C "$checkout" remote add upstream "$remote"
git -C "$checkout" push -q upstream main
git clone -q "$remote" "$upstream_work"
git -C "$upstream_work" config user.name Upstream
git -C "$upstream_work" config user.email upstream@example.com
printf 'upstream\n' >"$upstream_work/conflict.txt"
git -C "$upstream_work" commit -qam 'upstream edit'
git -C "$upstream_work" push -q origin main
printf 'user resolution\n' >"$checkout/conflict.txt"
git -C "$checkout" commit -qam 'local edit'
git -C "$checkout" fetch -q upstream
if git -C "$checkout" merge --no-edit upstream/main >"$test_tmp/merge-out" 2>&1; then
  fail "the fabricated manual merge did not conflict"
fi

head_before=$(git -C "$checkout" rev-parse HEAD)
status_before=$(git -C "$checkout" status --porcelain)
index_before=$(git -C "$checkout" ls-files -u)
if OMARCHY_PATH="$checkout" bash "$ROOT/bin/omarchy-update-dev" >"$test_tmp/out" 2>"$test_tmp/err"; then
  fail "an update during a manual merge reports success"
fi
grep -q "merge is already in progress" "$test_tmp/err" ||
  fail "an update during a manual merge explains how to continue" "$(cat "$test_tmp/err")"
[[ -e $checkout/.git/MERGE_HEAD ]] || fail "the update keeps the user's merge in progress"
[[ $(git -C "$checkout" rev-parse HEAD) == "$head_before" ]] || fail "the update does not commit the user's merge"
[[ $(git -C "$checkout" status --porcelain) == "$status_before" ]] || fail "the update leaves the manual merge worktree unchanged"
[[ $(git -C "$checkout" ls-files -u) == "$index_before" ]] || fail "the update preserves the user's unresolved index"

git -C "$checkout" merge --abort
pass "an update refuses a manual merge without changing its worktree or index"
