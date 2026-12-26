#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command git
require_command jq

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

HOME_DIR="$TMPDIR/home"
PLUGINS_DIR="$HOME_DIR/.config/omarchy/plugins"
BIN_DIR="$TMPDIR/bin"
CALLS="$TMPDIR/calls"
ORIGIN="$TMPDIR/origin.git"
UPSTREAM="$TMPDIR/upstream"

mkdir -p "$PLUGINS_DIR" "$BIN_DIR"
: >"$CALLS"

cat >"$BIN_DIR/omarchy-shell" <<'SH'
#!/bin/bash
printf 'omarchy-shell %s\n' "$*" >>"$FAKE_CALLS"
exit 0
SH
chmod +x "$BIN_DIR/omarchy-shell"

export GIT_CONFIG_GLOBAL="$TMPDIR/gitconfig"
export GIT_CONFIG_NOSYSTEM=1
: >"$GIT_CONFIG_GLOBAL"
export GIT_AUTHOR_NAME="Tester"
export GIT_AUTHOR_EMAIL="tester@example.com"
export GIT_COMMITTER_NAME="Tester"
export GIT_COMMITTER_EMAIL="tester@example.com"

run_update() {
  HOME="$HOME_DIR" OMARCHY_PATH="$ROOT" PATH="$BIN_DIR:$ROOT/bin:$PATH" \
    FAKE_CALLS="$CALLS" \
    omarchy-plugin-update "$@"
}

git init --quiet --bare -b main "$ORIGIN"
git init --quiet -b main "$UPSTREAM"
git -C "$UPSTREAM" remote add origin "$ORIGIN"

cat >"$UPSTREAM/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "example.autostash",
  "name": "Example Autostash",
  "version": "1.0.0",
  "kinds": ["bar-widget"],
  "entryPoints": {
    "barWidget": "BarWidget.qml"
  }
}
JSON

cat >"$UPSTREAM/BarWidget.qml" <<'QML'
import QtQuick
Item {}
QML

cat >"$UPSTREAM/helper.sh" <<'SH'
#!/bin/bash
echo "v1"
SH

git -C "$UPSTREAM" add manifest.json BarWidget.qml helper.sh
git -C "$UPSTREAM" commit --quiet -m "Initial plugin"
git -C "$UPSTREAM" push --quiet -u origin main

# 1. Conflicting local edit with merge.autostash=true (#24769).
plugin="$PLUGINS_DIR/example.autostash"
git clone --quiet "$ORIGIN" "$plugin"
git -C "$plugin" config merge.autostash true

base_head=$(git -C "$plugin" rev-parse HEAD)

cat >"$plugin/helper.sh" <<'SH'
#!/bin/bash
echo "local edit"
SH

cat >"$UPSTREAM/helper.sh" <<'SH'
#!/bin/bash
echo "upstream v2"
SH
git -C "$UPSTREAM" commit --quiet -am "Upstream v2"
git -C "$UPSTREAM" push --quiet origin main

: >"$CALLS"
stdout_file="$TMPDIR/case1.out"
stderr_file="$TMPDIR/case1.err"
status=0
run_update example.autostash --yes >"$stdout_file" 2>"$stderr_file" || status=$?

(( status != 0 )) ||
  fail "conflicting update with merge.autostash=true exits non-zero" "$(cat "$stdout_file" "$stderr_file")"
stderr=$(cat "$stderr_file")
[[ $stderr == *"cannot fast-forward 'example.autostash'"* ]] ||
  fail "conflicting update with merge.autostash=true reports failure on stderr" "$stderr"
[[ $(git -C "$plugin" rev-parse HEAD) == "$base_head" ]] ||
  fail "conflicting update with merge.autostash=true leaves HEAD unchanged"
[[ -z $(git -C "$plugin" ls-files --unmerged) ]] ||
  fail "conflicting update with merge.autostash=true leaves no unmerged entries" "$(git -C "$plugin" ls-files --unmerged)"
bash -n "$plugin/helper.sh" ||
  fail "conflicting update with merge.autostash=true leaves helper.sh valid" "$(cat "$plugin/helper.sh")"
[[ ! -s $CALLS ]] ||
  fail "conflicting update with merge.autostash=true does not invoke omarchy-shell" "$(cat "$CALLS")"
pass "merge.autostash=true with conflicting local edit fails without corrupting worktree or reloading"

# 2. Pre-existing unmerged state (UU) fails without reloading plugins.
git -C "$plugin" fetch --quiet origin HEAD
git -C "$plugin" stash push -m "local edit" >/dev/null 2>&1
git -C "$plugin" merge --ff-only --no-autostash FETCH_HEAD >/dev/null 2>&1
git -C "$plugin" stash pop >/dev/null 2>&1 || true
[[ -n $(git -C "$plugin" ls-files --unmerged) ]] ||
  fail "pre-existing unmerged fixture creates unmerged index entries"

: >"$CALLS"
stdout_file="$TMPDIR/case2.out"
stderr_file="$TMPDIR/case2.err"
status=0
run_update example.autostash --yes >"$stdout_file" 2>"$stderr_file" || status=$?

(( status != 0 )) ||
  fail "pre-existing unmerged state exits non-zero" "$(cat "$stdout_file" "$stderr_file")"
stderr=$(cat "$stderr_file")
[[ $stderr == *"unresolved merge conflicts"* ]] ||
  fail "pre-existing unmerged state reports unresolved conflicts on stderr" "$stderr"
[[ ! -s $CALLS ]] ||
  fail "pre-existing unmerged state does not invoke omarchy-shell" "$(cat "$CALLS")"
pass "pre-existing unmerged state fails non-zero without reloading plugins"

# 3. Clean fast-forward update succeeds and reloads plugins.
rm -rf "$plugin"
git clone --quiet "$ORIGIN" "$plugin"
before_head=$(git -C "$plugin" rev-parse HEAD)

cat >"$UPSTREAM/helper.sh" <<'SH'
#!/bin/bash
echo "upstream v3"
SH
git -C "$UPSTREAM" commit --quiet -am "Upstream v3"
git -C "$UPSTREAM" push --quiet origin main
expected_head=$(git -C "$UPSTREAM" rev-parse HEAD)

: >"$CALLS"
stdout_file="$TMPDIR/case3.out"
stderr_file="$TMPDIR/case3.err"
status=0
run_update example.autostash --yes >"$stdout_file" 2>"$stderr_file" || status=$?

(( status == 0 )) ||
  fail "clean fast-forward update exits 0" "$(cat "$stdout_file" "$stderr_file")"
[[ $(git -C "$plugin" rev-parse HEAD) == "$expected_head" ]] ||
  fail "clean fast-forward update advances HEAD to upstream commit"
[[ $(git -C "$plugin" rev-parse HEAD) != "$before_head" ]] ||
  fail "clean fast-forward update moves past previous HEAD"
stdout=$(cat "$stdout_file")
[[ $stdout == *"Updated example.autostash."* ]] ||
  fail "clean fast-forward update prints Updated message" "$stdout"
grep -qx 'omarchy-shell shell reloadPlugins' "$CALLS" ||
  fail "clean fast-forward update invokes omarchy-shell shell reloadPlugins" "$(cat "$CALLS")"
pass "clean fast-forward update advances HEAD, prints Updated, and reloads plugins"
