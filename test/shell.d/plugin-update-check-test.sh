#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

export GIT_AUTHOR_NAME=Test GIT_AUTHOR_EMAIL=test@example.com
export GIT_COMMITTER_NAME=Test GIT_COMMITTER_EMAIL=test@example.com
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null

test_home="$TMPDIR/home"
plugins="$test_home/.config/omarchy/plugins"
origins="$TMPDIR/origins"
mkdir -p "$plugins" "$origins"
# Git reads ignore and attribute files from the home directory too.
export HOME="$test_home"

# The shell is a stand-in that records what it was asked, so a check that
# reloaded plugins would show.
stub_dir="$TMPDIR/stubs"
mkdir -p "$stub_dir"
cat >"$stub_dir/omarchy-shell" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$SHELL_LOG"
STUB
chmod +x "$stub_dir/omarchy-shell"
export SHELL_LOG="$TMPDIR/shell.log"
: >"$SHELL_LOG"

write_plugin() {
  local dir="$1"
  local id="$2"

  mkdir -p "$dir"
  cat >"$dir/manifest.json" <<JSON
{
  "schemaVersion": 1,
  "id": "$id",
  "name": "$id",
  "version": "1.0.0",
  "kinds": ["bar-widget"],
  "entryPoints": { "barWidget": "Widget.qml" },
  "barWidget": {
    "displayName": "$id",
    "category": "Test",
    "allowMultiple": false
  }
}
JSON
  printf 'import QtQuick\nItem {}\n' >"$dir/Widget.qml"
}

# A plugin added from git: its repo, and the checkout `omarchy plugin add` leaves.
add_plugin() {
  local id="$1"

  write_plugin "$origins/$id" "$id"
  git -C "$origins/$id" init --quiet --initial-branch=main
  git -C "$origins/$id" add .
  git -C "$origins/$id" commit --quiet -m "Release 1.0.0"
  git clone --quiet "$origins/$id" "$plugins/$id"
}

# What the plugin's author pushes afterwards.
release() {
  local id="$1"
  local note="$2"

  printf '// %s\n' "$note" >>"$origins/$id/Widget.qml"
  git -C "$origins/$id" commit --quiet -am "$note"
}

check() {
  status=0
  PATH="$stub_dir:$ROOT/bin:$PATH" \
    omarchy-plugin-update "$@" >"$TMPDIR/out" 2>"$TMPDIR/err" || status=$?
}

state() {
  local id="$1"
  git -C "$plugins/$id" rev-parse HEAD
  git -C "$plugins/$id" status --porcelain
  cat "$plugins/$id/Widget.qml"
}

add_plugin acme.clock
add_plugin acme.weather
add_plugin acme.ahead
# A plugin copied in without git has nothing to compare against.
write_plugin "$plugins/acme.copied" acme.copied

check --check
(( status == 1 )) || fail "a check with every plugin current exits 1" "status $status: $(cat "$TMPDIR/err")"
[[ $(cat "$TMPDIR/out") == "Plugins are up to date." ]] ||
  fail "a check with every plugin current says so" "$(cat "$TMPDIR/out")"
pass "a check with every plugin current says so and exits 1"

release acme.clock "Fix the colon"
release acme.weather "Add wind"
release acme.weather "Fix a crash"
# Local commits the author never saw are not updates.
printf '// mine\n' >>"$plugins/acme.ahead/Widget.qml"
git -C "$plugins/acme.ahead" commit --quiet -am "Local tweak"

clock_before=$(state acme.clock)
weather_before=$(state acme.weather)
check --check
(( status == 0 )) || fail "a check with plugins behind exits 0" "status $status: $(cat "$TMPDIR/err")"
[[ $(cat "$TMPDIR/out") == $'acme.clock: 1 new commit\nacme.weather: 2 new commits' ]] ||
  fail "a check lists each plugin that is behind with its commit count, and no other" "$(cat "$TMPDIR/out")"
pass "a check lists each plugin that is behind, counting its commits"

[[ $(state acme.clock) == "$clock_before" && $(state acme.weather) == "$weather_before" ]] ||
  fail "a check changes a plugin's checkout"
[[ ! -s $SHELL_LOG ]] || fail "a check asks the shell to reload plugins" "$(cat "$SHELL_LOG")"
pass "a check leaves every checkout and the running shell as they were"

check --check acme.clock
(( status == 0 )) && [[ $(cat "$TMPDIR/out") == "acme.clock: 1 new commit" ]] ||
  fail "a check of one plugin reports that plugin alone" "status $status: $(cat "$TMPDIR/out")"
check --check acme.ahead
(( status == 1 )) && [[ $(cat "$TMPDIR/out") == "Plugins are up to date." ]] ||
  fail "a plugin with only local commits counts as behind" "status $status: $(cat "$TMPDIR/out")"
pass "a check takes a plugin id, and local commits are not updates"

# The update only fast-forwards, so a plugin it will refuse is marked. That
# is one with commits of its own, and one whose author rewrote the remote's
# history, where the user changed nothing.
release acme.ahead "Add a setting"
check --check acme.ahead
(( status == 0 )) && [[ $(cat "$TMPDIR/out") == "acme.ahead: 1 new commit (history differs from the remote)" ]] ||
  fail "a check does not mark a plugin with local commits that the update cannot fast-forward" "status $status: $(cat "$TMPDIR/out")"

add_plugin acme.rewritten
git -C "$origins/acme.rewritten" commit --quiet --amend -m "Release 1.0.0, again"
check --check acme.rewritten
(( status == 0 )) && [[ $(cat "$TMPDIR/out") == "acme.rewritten: 1 new commit (history differs from the remote)" ]] ||
  fail "a check does not mark a plugin whose remote history was rewritten" "status $status: $(cat "$TMPDIR/out")"
pass "a check marks a plugin that cannot fast-forward, after a local commit or a rewritten remote"

# A remote that cannot be reached is reported on stderr and does not hide the
# plugins that could be checked.
add_plugin acme.gone
git -C "$plugins/acme.gone" remote set-url origin "$TMPDIR/no-such-repo"
check --check
(( status == 0 )) || fail "an unreachable remote hides the plugins that are behind" "status $status"
grep -qx "acme.clock: 1 new commit" "$TMPDIR/out" && grep -qx "acme.weather: 2 new commits" "$TMPDIR/out" ||
  fail "an unreachable remote changes what the check lists" "$(cat "$TMPDIR/out")"
grep -q "fetch failed for 'acme.gone'" "$TMPDIR/err" || fail "an unreachable remote is not reported" "$(cat "$TMPDIR/err")"
check --check acme.gone
(( status == 2 )) || fail "a check that could reach no remote exits 2" "status $status"
[[ ! -s $TMPDIR/out ]] || fail "a check that could reach no remote claims a result" "$(cat "$TMPDIR/out")"
pass "an unreachable remote is reported without hiding the rest, and exits 2 when nothing else is known"

check --check --yes
(( status == 1 )) || fail "a check accepts --yes" "status $status"
grep -q -- "--check applies nothing" "$TMPDIR/err" || fail "refusing --yes with --check does not say why" "$(cat "$TMPDIR/err")"
[[ $(state acme.clock) == "$clock_before" ]] || fail "a refused check changes a plugin's checkout"
pass "a check refuses --yes, since it applies nothing"

# The update itself is untouched by the check: it still applies, validates and
# reloads.
check acme.clock --yes
(( status == 0 )) || fail "updating a plugin after checking it fails" "status $status: $(cat "$TMPDIR/err")"
[[ $(cat "$TMPDIR/out") == "Updated acme.clock." ]] || fail "updating a plugin does not report it" "$(cat "$TMPDIR/out")"
[[ $(git -C "$plugins/acme.clock" rev-parse HEAD) == "$(git -C "$origins/acme.clock" rev-parse HEAD)" ]] ||
  fail "updating a plugin does not bring it to its remote's commit"
[[ $(cat "$SHELL_LOG") == "shell reloadPlugins" ]] || fail "updating a plugin does not reload plugins" "$(cat "$SHELL_LOG")"
check --check acme.clock
(( status == 1 )) || fail "an updated plugin still counts as behind" "status $status: $(cat "$TMPDIR/out")"
pass "updating a plugin still applies it and reloads the shell, and the check then finds it current"
