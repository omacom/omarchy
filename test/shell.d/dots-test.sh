#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
real_mise=$(command -v mise || true)

# A mise that records its arguments. `dot capture` runs the wrapped command
# unless told to fail first, as a mise that cannot read its configuration would.
cat >"$stub_bin/mise" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_MISE_CALLS"
case "$1 $2" in
  "dot capture")
    [[ -z ${TEST_MISE_CAPTURE_FAILS:-} ]] || exit 1
    while [[ $1 != "--" ]]; do shift; done
    shift
    "$@"
    exit
    ;;
  "dot track")
    ;;
  "dot --help")
    [[ -n ${TEST_OLD_MISE:-} ]] || echo "track-local"
    ;;
  "bootstrap --help")
    [[ -n ${TEST_OLD_MISE:-} ]] || echo "--take-remote-all"
    ;;
  "dot history"|"dot --local")
    case "$*" in
      *--local*--path*) printf '%s\n' '[]' ;;
      *--path*monitors.lua*) printf '%s\n' '[{"id":7,"created_at":"2026-10-10T10:35:50Z","description":"local monitor edit"}]' ;;
      *--path*) printf '%s\n' '[{"id":42,"created_at":"2026-10-09T10:35:50Z","description":"omarchy refresh hyprland"},{"id":41,"created_at":"2026-10-08T09:00:00Z","description":"edit"}]' ;;
      *--local*) printf '%s\n' '[{"id":7,"changes":{"modified":["~/.config/hypr/monitors.lua"]}}]' ;;
      *) printf '%s\n' '[{"id":42,"changes":{"modified":["~/.config/hypr/bindings.lua"],"added":["~/.config/starship.toml"]}},{"id":41,"changes":{"deleted":["~/.config/hypr/bindings.lua"]}}]' ;;
    esac
    ;;
  "dot sync")
    [[ -n ${TEST_OLD_MISE:-} || -n ${TEST_NO_SECRET_SCAN:-} ]] || echo "--allow-plaintext-history  versions that look like they contain secrets"
    ;;
  "dot status")
    # TEST_MISE_ORIGIN connects the machine; TEST_MISE_CONFLICTS lists the
    # files that changed on both sides, separated by spaces.
    jq -n --arg origin "${TEST_MISE_ORIGIN:-}" --arg conflicts "${TEST_MISE_CONFLICTS:-}" --arg pending "${TEST_MISE_PENDING:-}" \
      '{history: {sync: {
        origin: (if $origin == "" then null else $origin end),
        conflicts: [$conflicts | splits(" ") | select(. != "") | [., "both sides changed the same lines"]],
        pending_applications: [$pending | splits(" ") | select(. != "")]
      }}}'
    ;;
  "bootstrap --adopt")
    if [[ " $* " == *" --dry-run "* && " $* " != *" --take-remote-all "* ]]; then
      for file in ${TEST_MISE_CONFLICTS:-}; do
        printf '%s  held: unresolved conflict  home/%s\n' "$file" "${file#\~/}"
      done
      printf '%s\n' "~/.bashrc  held: sharing paused for the entire setup  home/.bashrc" "Dry run: nothing was changed."
    fi
    ;;
esac
exit 0
SH
# gum picks the first line it is given, or the line that contains the next
# answer in TEST_GUM_ANSWERS; TEST_GUM_CANCEL simulates escape, and
# TEST_GUM_DECLINE answers no to gum confirm.
cat >"$stub_bin/gum" <<'SH'
#!/bin/bash
if [[ $1 == confirm ]]; then
  [[ -z ${TEST_GUM_DECLINE:-} ]]
  exit
fi
[[ -z ${TEST_GUM_CANCEL:-} ]] || exit 130
options=$(cat)
if [[ -s ${TEST_GUM_ANSWERS:-} ]]; then
  answer=$(head -n 1 "$TEST_GUM_ANSWERS")
  sed -i 1d "$TEST_GUM_ANSWERS"
  grep -m 1 -F -- "$answer" <<<"$options" || exit 130
else
  head -n 1 <<<"$options"
fi
SH
cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$stub_bin/mise" "$stub_bin/gum" "$stub_bin/systemctl"

new_home() {
  home="$test_tmp/home-$1"
  mkdir -p "$home/.config"
  : >"$test_tmp/mise-$1"
  calls="$test_tmp/mise-$1"
}

run() {
  HOME="$home" \
  OMARCHY_PATH="$ROOT" \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  TEST_MISE_CALLS="$calls" \
    "$@"
}

link_of() {
  readlink "$home/.config/mise/conf.d/omarchy-dots.toml"
}

# ---- capture

new_home off
run omarchy-dots-capture "label" -- bash -c 'echo ran >>"$0"' "$test_tmp/ran-off"
[[ $(cat "$test_tmp/ran-off") == "ran" ]] || fail "capture runs the command when dots are off"
[[ ! -s $calls ]] || fail "capture leaves mise alone when dots are off"
pass "capture runs the command directly when dots are off"

new_home on
run omarchy-dots-enable >/dev/null
grep -q '^dot save --label omarchy dots enabled --best-effort$' "$calls" ||
  fail "enable saves the first snapshot"
: >"$calls"
run omarchy-dots-capture "omarchy refresh hyprland" -- bash -c 'echo ran >>"$0"' "$test_tmp/ran-on"
[[ $(cat "$test_tmp/ran-on") == "ran" ]] || fail "capture runs the command once"
grep -q '^dot capture --label omarchy refresh hyprland -- ' "$calls" || fail "capture labels the snapshots"
pass "capture runs the command once between labeled snapshots"

: >"$calls"
TEST_MISE_CAPTURE_FAILS=1 run omarchy-dots-capture "label" -- bash -c 'echo ran >>"$0"' "$test_tmp/ran-fallback" 2>/dev/null
[[ $(cat "$test_tmp/ran-fallback") == "ran" ]] || fail "capture runs the command when mise cannot"
pass "capture runs the command exactly once when mise cannot start it"

if run omarchy-dots-capture "label" -- bash -c 'exit 7'; then
  fail "capture keeps the command's failure"
else
  status=$?
  (( status == 7 )) || fail "capture keeps the command's exit status (got $status)"
fi
pass "capture keeps the command's exit status"

: >"$calls"
OMARCHY_DOTS_CAPTURED=1 run omarchy-dots-capture "label" -- true
[[ ! -s $calls ]] || fail "a nested capture belongs to the running one"
pass "a command inside a capture is not captured again"

# ---- migrations

mkdir -p "$test_tmp/omarchy/migrations"
echo 'echo migrated >>"$TEST_MIGRATED"' >"$test_tmp/omarchy/migrations/100-test.sh"
: >"$calls"
HOME="$home" OMARCHY_PATH="$test_tmp/omarchy" PATH="$stub_bin:$ROOT/bin:$PATH" \
  TEST_MISE_CALLS="$calls" TEST_MIGRATED="$test_tmp/migrated" \
  "$ROOT/bin/omarchy-migrate" >/dev/null
[[ $(cat "$test_tmp/migrated") == "migrated" ]] || fail "migrations run once inside the capture"
grep -q '^dot capture --label omarchy update -- ' "$calls" || fail "pending migrations are captured as one update"
: >"$calls"
HOME="$home" OMARCHY_PATH="$test_tmp/omarchy" PATH="$stub_bin:$ROOT/bin:$PATH" \
  TEST_MISE_CALLS="$calls" TEST_MIGRATED="$test_tmp/migrated" \
  "$ROOT/bin/omarchy-migrate" >/dev/null
! grep -q '^dot capture' "$calls" || fail "nothing is captured without pending migrations"
pass "migrations are captured as one update, only when some are pending"

# ---- enable and disable

[[ $(link_of) == "$ROOT/default/mise/dots.toml" ]] || fail "enable links Omarchy's dots list"
pass "enable links the dots list and saves the first snapshot"

run omarchy-dots-disable >/dev/null
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "disable removes the link"
grep -q '^bootstrap services remove mise-history$' "$calls" || fail "disable stops the watcher"
run omarchy-dots-enable --auto >/dev/null
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "automatic enabling respects disable"
run omarchy-dots-enable >/dev/null
[[ -L $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enabling by hand turns dots back on"
pass "disable stays off until enabled by hand"

new_home git
mkdir -p "$home/.git"
run omarchy-dots-enable --auto >"$test_tmp/git.out"
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for a home Git repository"
grep -q 'home directory is a Git repository' "$test_tmp/git.out" || fail "enable says why it stood down"
if run omarchy-dots-enable >/dev/null; then
  fail "enabling by hand reports that another manager keeps the files"
fi
run omarchy-dots-enable --force >/dev/null
[[ -L $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "--force enables dots anyway"
pass "enable stands down for another dotfile manager unless forced"

new_home stow
mkdir -p "$home/dotfiles" "$home/.config/hypr"
touch "$home/dotfiles/bindings.lua"
ln -s "$home/dotfiles/bindings.lua" "$home/.config/hypr/bindings.lua"
run omarchy-dots-enable --auto >/dev/null
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for linked configs"
pass "enable stands down for configs linked by Stow"

new_home stowfile
mkdir -p "$home/dotfiles"
touch "$home/dotfiles/starship.toml"
ln -s "$home/dotfiles/starship.toml" "$home/.config/starship.toml"
run omarchy-dots-enable --auto >/dev/null
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for a linked tracked file"
pass "enable stands down when Stow links any tracked file"

new_home stowdir
mkdir -p "$home/dotfiles/foot"
ln -s "$home/dotfiles/foot" "$home/.config/foot"
run omarchy-dots-enable --auto >/dev/null
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for a linked parent directory"
pass "enable stands down when Stow links a directory above a tracked file"

new_home customdir
custom="$test_tmp/custom-mise"
MISE_CONFIG_DIR="$custom" run omarchy-dots-enable >/dev/null
MISE_CONFIG_DIR="$custom" run omarchy-dots-enabled || fail "dots are on under a custom MISE_CONFIG_DIR"
run omarchy-dots-enabled && fail "dots are off for the default mise directory"
pass "omarchy-dots-enabled finds dots linked under a custom MISE_CONFIG_DIR"

# Evaluates the dots rows' `when` guards from the shipped menu the way the menu
# does, in one batch built by MenuModel, and checks which rows show.
dots_menu_shows() {
  HOME="$home" PATH="$stub_bin:$ROOT/bin:$PATH" XDG_RUNTIME_DIR="" EXPECT_SHOWN="$1" DESCRIPTION="$2" \
    run_node_test <<'JS'
const fs = require('fs')
const menu = requireFromRoot('shell/plugins/menu/MenuModel.js')
const rows = menu.parseMenuJsonc(fs.readFileSync(path.join(root, 'default/omarchy/omarchy-menu.jsonc'), 'utf8'))
  .filter((item) => item.id.startsWith('setup.dots.') || item.id === 'update.config.restore')
const answers = require('child_process').execFileSync('bash', ['-c', menu.guardScript(Object.fromEntries(rows.map((row) => [row.id, row])))], { encoding: 'utf8' })
const shown = answers.trim().split('\n').filter((line) => line.endsWith(':w:1')).map((line) => line.split(':')[0]).sort()
assertDeepEqual(shown, process.env.EXPECT_SHOWN.split(' ').sort(), process.env.DESCRIPTION)
JS
}
dots_on_rows="setup.dots.history setup.dots.changes setup.dots.restore setup.dots.push setup.dots.disable update.config.restore"
MISE_CONFIG_DIR="$custom" dots_menu_shows "$dots_on_rows" "the menu shows the dots rows for dots linked under a custom MISE_CONFIG_DIR"
dots_menu_shows "setup.dots.enable" "the menu offers to turn dots on when they are off in the default directory"

new_home old
TEST_OLD_MISE=1 run omarchy-dots-enable --auto >/dev/null
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for an older mise"
pass "enable stands down for a mise without local-only tracking"

new_home nosecretscan
TEST_NO_SECRET_SCAN=1 run omarchy-dots-enable --auto >/dev/null
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for a mise that publishes secrets"
pass "enable stands down for a mise without the secret check"

# ---- restore

new_home restore
: >"$calls"
run omarchy-dots-restore >/dev/null
grep -qx 'dot history --json --limit 0' "$calls" || fail "restore lists files with saved versions"
grep -qx 'dot --local history --json --limit 0' "$calls" || fail "restore also lists local-only files"
grep -qx "dot history --json --limit 0 --path $home/.config/hypr/bindings.lua" "$calls" || fail "restore lists the picked file's versions"
grep -qx "dot rollback $home/.config/hypr/bindings.lua --to 42" "$calls" || fail "restore rolls the picked file back to the picked version"
pass "restore picks a file and a version, then rolls back"

: >"$calls"
run omarchy-dots-restore "$home/.config/hypr/monitors.lua" >/dev/null
grep -qx "dot rollback $home/.config/hypr/monitors.lua --to 7" "$calls" || fail "restore lets mise route a local-only version back through local history"
pass "restore picks and rolls back local-only history"

: >"$calls"
run omarchy-dots-restore "$home/.config/hypr/input.lua" --at 41 >/dev/null
grep -qx "dot rollback $home/.config/hypr/input.lua --to 41" "$calls" || fail "restore passes the given file and version"
pass "restore with a file and version skips the pickers"

: >"$calls"
if TEST_GUM_CANCEL=1 run omarchy-dots-restore >/dev/null 2>&1; then
  fail "cancelling the picker stops restore"
fi
! grep -q '^dot rollback' "$calls" || fail "a cancelled restore rolls nothing back"
pass "cancelling a picker restores nothing"

# ---- pull

answers="$test_tmp/gum-answers"
bindings=\~/.config/hypr/bindings.lua
input=\~/.config/hypr/input.lua

new_home pull-current
TEST_MISE_ORIGIN=https://example.com/dots.git run omarchy-dots-pull >"$test_tmp/pull.out"
grep -qx 'dot sync --fetch-only' "$calls" || fail "pull fetches first"
grep -q 'Already up to date' "$test_tmp/pull.out" || fail "pull says when nothing came in"
! grep -q '^dot pull' "$calls" || fail "pull applies nothing when nothing came in"
pass "pull stops when nothing came in"

new_home pull-incoming
TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_PENDING="$bindings" run omarchy-dots-pull >/dev/null
[[ $(grep '^dot pull' "$calls") == $'dot pull --dry-run\ndot pull' ]] || fail "pull previews incoming changes, then applies them" "$(cat "$calls")"
pass "pull previews incoming changes before applying them"

new_home pull-choose
printf '%s\n' "Choose for each file" "repository's" "Keep" >"$answers"
TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_CONFLICTS="$bindings $input" TEST_MISE_PENDING="$bindings" \
  TEST_GUM_ANSWERS="$answers" run omarchy-dots-pull >/dev/null 2>&1
grep -qx 'dot conflicts' "$calls" || fail "pull shows both sides of each conflict"
keep_input="--take-remote-all --keep-local $home/.config/hypr/input.lua"
grep -qx "dot pull --dry-run $keep_input" "$calls" || fail "pull previews the chosen versions" "$(cat "$calls")"
grep -qx "dot pull $keep_input" "$calls" || fail "pull keeps the files chosen per file" "$(cat "$calls")"
pass "pull takes the repository's version or keeps this machine's, file by file"

new_home pull-keep-all
printf '%s\n' "Keep this machine's version of every file" >"$answers"
TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_CONFLICTS="$bindings $input" \
  TEST_GUM_ANSWERS="$answers" run omarchy-dots-pull >/dev/null 2>&1
grep -qx "dot pull --take-remote-all --keep-local $home/.config/hypr/bindings.lua --keep-local $home/.config/hypr/input.lua" "$calls" ||
  fail "pull keeps every conflicted file" "$(cat "$calls")"
pass "pull can keep this machine's version of every conflicted file"

new_home pull-cancel
if TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_CONFLICTS="$bindings" TEST_GUM_CANCEL=1 \
  run omarchy-dots-pull >/dev/null 2>&1; then
  fail "cancelling the choice stops pull"
fi
! grep -q '^dot pull' "$calls" || fail "a cancelled pull applies nothing"
: >"$calls"
if TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_PENDING="$bindings" TEST_GUM_DECLINE=1 \
  run omarchy-dots-pull >/dev/null 2>&1; then
  fail "declining the preview stops pull"
fi
[[ $(grep '^dot pull' "$calls") == 'dot pull --dry-run' ]] || fail "a declined pull only previews"
pass "cancelling or declining pull applies nothing"

new_home adopt
run omarchy-dots-enable >/dev/null
: >"$calls"
url=https://example.com/dots.git
adopt="bootstrap --adopt $url --replace-history --only dotfiles"
printf '%s\n' "Choose for each file" "Keep" "repository's" >"$answers"
TEST_MISE_CONFLICTS="$bindings $input" TEST_GUM_ANSWERS="$answers" run omarchy-dots-pull "$url" >"$test_tmp/adopt.out" 2>&1
grep -qx "$adopt --dry-run" "$calls" || fail "a new machine previews the repository first"
grep -q '~/.bashrc' "$test_tmp/adopt.out" || fail "the preview lists the repository's files"
grep -qx "$adopt --take-remote-all" "$calls" || fail "a new machine adopts the repository"
grep -qx "dot rollback $home/.config/hypr/bindings.lua --yes" "$calls" || fail "a new machine rolls kept files back to its own version" "$(cat "$calls")"
pass "a new machine previews the repository and keeps the files chosen"

new_home adopt-take
run omarchy-dots-enable >/dev/null
TEST_MISE_CONFLICTS="$bindings" run omarchy-dots-pull "$url" >/dev/null 2>&1
grep -qx "$adopt --take-remote-all" "$calls" || fail "a new machine adopts the repository"
! grep -q '^dot rollback' "$calls" || fail "taking the repository's versions rolls nothing back"
pass "a new machine can take the repository's version of every file"

new_home adopt-decline
run omarchy-dots-enable >/dev/null
if TEST_MISE_CONFLICTS="$bindings" TEST_GUM_DECLINE=1 run omarchy-dots-pull "$url" >/dev/null 2>&1; then
  fail "declining the preview stops the setup"
fi
! grep -q -- '--take-remote-all' "$calls" || fail "a declined setup adopts nothing"
pass "declining the preview leaves a new machine as it was"

# ---- the dots list, read by a real mise

if [[ -z $real_mise ]] || ! "$real_mise" dot --help 2>/dev/null | grep -q -- 'track-local'; then
  skip "the dots list needs a mise with local-only tracking"
else
  home="$test_tmp/home-real"
  mkdir -p "$home/.config/mise/conf.d" "$home/.config/hypr"
  ln -s "$ROOT/default/mise/dots.toml" "$home/.config/mise/conf.d/omarchy-dots.toml"
  for file in bindings.lua monitors.lua input.lua; do
    echo "-- $file" >"$home/.config/hypr/$file"
  done
  echo "not a config" >"$home/.config/hypr/notes.txt"
  real_dot() {
    (cd "$home" && env -i PATH="$PATH" HOME="$home" XDG_CONFIG_HOME="$home/.config" \
      MISE_STATE_DIR="$home/.local/state/mise" MISE_DATA_DIR="$home/.local/share/mise" \
      MISE_CACHE_DIR="$home/.cache/mise" "$real_mise" dot "$@")
  }
  paths=$(real_dot paths --json)
  # Older mise lists monitors.lua among the shared paths as track-local; newer
  # mise lists it only in local-only history.
  monitors_mode=$(jq -r '.entries[] | select(.path == "~/.config/hypr/monitors.lua") | .mode' <<<"$paths")
  if [[ -n $monitors_mode ]]; then
    [[ $monitors_mode == "track-local" ]] || fail "monitors.lua uses local-only history"
  else
    jq -e '.entries[] | select(.path == "~/.config/hypr/monitors.lua")' <<<"$(real_dot --local paths --json)" >/dev/null ||
      fail "monitors.lua uses local-only history"
  fi
  jq -e '.entries[] | select(.path == "~/.bashrc")' <<<"$paths" >/dev/null ||
    fail "the dots list tracks ~/.bashrc"
  [[ $(jq '.invalid | length' <<<"$paths") == "0" ]] || fail "every dots entry is valid: $(jq -c .invalid <<<"$paths")"
  pass "a real mise reads the dots list, with monitors.lua local-only"
fi
