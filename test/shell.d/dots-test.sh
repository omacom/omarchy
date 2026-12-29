#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

# Every home here is a fake one under $HOME, so a developer's own mise
# configuration directory must not leak in.
unset MISE_CONFIG_DIR XDG_CONFIG_HOME

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
real_mise=$(command -v mise || true)

# A mise that records its arguments. `dot capture` runs the wrapped command
# unless told to fail first, as a mise that cannot read its configuration would.
cat >"$stub_bin/mise" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"${TEST_MISE_RAW:-/dev/null}"
while (($#)); do
  case "$1" in
    --cd|-C)
      shift
      (($#)) && shift
      ;;
    --cd=*|-C=*)
      shift
      ;;
    *)
      break
      ;;
  esac
done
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
  "dot save")
    # As in mise, --best-effort only warns when the checkpoint cannot be written.
    if [[ -n ${TEST_MISE_SAVE_FAILS:-} ]]; then
      echo "mise WARN  history save: writing the checkpoint" >&2
      [[ " $* " == *" --best-effort "* ]] || exit 1
    fi
    ;;
  "dot paths")
    printf '{"entries":[%s]}\n' "${TEST_MISE_ENTRIES:-}"
    ;;
  "dot files")
    # dots saves everything but tmux
    case "$3" in
      *tmux*) echo '[]' ;;
      *) echo '[{"status":"tracked"}]' ;;
    esac
    ;;
  "bootstrap services")
    if [[ "$3 $4" == "apply --help" ]]; then
      if [[ -z ${TEST_OLD_MISE:-} ]]; then
        if [[ -n ${CLICOLOR_FORCE:-} && -z ${NO_COLOR:-} ]]; then
          printf 'Usage: mise bootstrap services apply [FLAGS] [\033[1;35mNAME\033[0m]…\n'
        else
          echo "Usage: mise bootstrap services apply [FLAGS] [NAME]…"
        fi
      fi
    elif [[ $3 == apply ]]; then
      [[ -z ${TEST_MISE_APPLY_FAILS:-} ]] || exit 1
    fi
    ;;
  "bootstrap --help")
    [[ -n ${TEST_OLD_MISE:-} ]] || echo "--keep-local <PATH>"
    ;;
  "dot history"|"dot --local")
    case "$*" in
      *--local\ paths*) echo '{"entries":[]}' ;;
      *--local*--path*) printf '%s\n' '[]' ;;
      *--path*monitors.lua*) printf '%s\n' '[{"id":7,"created_at":"2026-10-10T10:35:50Z","description":"local monitor edit"}]' ;;
      *--path*) printf '%s\n' '[{"id":42,"created_at":"2026-10-09T10:35:50Z","description":"omarchy refresh hyprland"},{"id":41,"created_at":"2026-10-08T09:00:00Z","description":"edit"}]' ;;
      *--local*) printf '%s\n' '[{"id":7,"changes":{"modified":["~/.config/hypr/monitors.lua"]}}]' ;;
      *) printf '%s\n' '[{"id":42,"changes":{"modified":["~/.config/hypr/bindings.lua"],"added":["~/.config/starship.toml"]}},{"id":41,"changes":{"deleted":["~/.config/hypr/bindings.lua"]}}]' ;;
    esac
    ;;
  "dot sync")
    [[ -n ${TEST_OLD_MISE:-} || -n ${TEST_NO_SECRET_SCAN:-} ]] || echo "--allow-plaintext-history  publish versions that look like they"
    ;;
  "dot status")
    [[ -z ${TEST_MISE_STATUS_FAILS:-} ]] || exit 1
    # TEST_MISE_ORIGIN connects the machine; TEST_MISE_CONFLICTS lists the
    # files that changed on both sides, separated by spaces.
    jq -n --arg origin "${TEST_MISE_ORIGIN:-}" --arg conflicts "${TEST_MISE_CONFLICTS:-}" --arg pending "${TEST_MISE_PENDING:-}" \
      '{history: {sync: {
        origin: (if $origin == "" then null else $origin end),
        mode: "manual",
        conflicts: [$conflicts | splits(" ") | select(. != "") | [., "both sides changed the same lines"]],
        pending_applications: [$pending | splits(" ") | select(. != "")]
      }}}'
    ;;
  "bootstrap --adopt")
    # The plan as JSON on stdout, with full paths, and the rest on stderr: a
    # file that differs is held for a conflict, the others wait for those, and
    # a skipped path is never written.
    if [[ " $* " == *" --dry-run "* && " $* " != *" --take-remote-all "* ]]; then
      {
        for file in ${TEST_MISE_CONFLICTS:-}; do
          printf '%s\n' "$HOME/${file#\~/}"
        done
        [[ -z ${TEST_MISE_SPACED:-} ]] || printf '%s\n' "$HOME/.config/omarchy/extensions/my  file.lua"
      } | jq -Rn --arg home "$HOME" '{paths: ([inputs | {path: ., action: "held", reason: "unresolved conflict", conflict: "unsaved-edits"}] + [
        {path: ($home + "/.bashrc"), action: "held", reason: "sharing paused for the entire setup", conflict: null},
        {path: ($home + "/.config/skipped.conf"), action: "skipped", reason: "not for this machine", conflict: null}])}'
      echo "Dry run: nothing was changed." >&2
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
if [[ $1 == input ]]; then
  printf '%s\n' "${TEST_GUM_INPUT-omarchy-dots}"
  exit
fi
options=$(cat)
if [[ -s ${TEST_GUM_ANSWERS:-} ]]; then
  answer=$(head -n 1 "$TEST_GUM_ANSWERS")
  sed -i 1d "$TEST_GUM_ANSWERS"
  grep -m 1 -F -- "$answer" <<<"$options" || exit 130
else
  head -n 1 <<<"$options"
fi
SH
# No user manager runs unless TEST_SYSTEMD says one does.
cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$TEST_MISE_CALLS"
[[ $* != *show-environment* ]] || printf '%s\n' "HOME=$HOME" "${TEST_SESSION_ENV:-LANG=C}"
[[ -n ${TEST_SYSTEMD:-} ]]
SH
# gh is signed in as tester when TEST_GH is set; TEST_GH_REPO says the
# repository exists and whether it is private (true or false).
cat >"$stub_bin/gh" <<'SH'
#!/bin/bash
printf 'gh %s\n' "$*" >>"$TEST_MISE_CALLS"
[[ $GH_HOST == "github.com" ]] || { echo "gh asked ${GH_HOST:-its default host}" >>"$TEST_MISE_CALLS"; exit 1; }
case "$1 $2" in
  "auth status")
    [[ -n ${TEST_GH:-} ]]
    exit
    ;;
  "api user")
    echo tester
    ;;
  "repo view")
    [[ -n ${TEST_GH_REPO:-} ]] || exit 1
    [[ $* != *isPrivate* ]] || echo "$TEST_GH_REPO"
    ;;
esac
exit 0
SH
# TEST_PACMAN_MISE names the package that owns the mise on PATH, if one does. The
# repositories carry mise-bin and nothing else.
cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
case "$1" in
  -Qqo)
    [[ -n ${TEST_PACMAN_MISE:-} ]] && echo "$TEST_PACMAN_MISE"
    ;;
  -Si)
    [[ $2 == "mise-bin" ]]
    ;;
  *)
    exit 1
    ;;
esac
SH
cat >"$stub_bin/omarchy-dock" <<'SH'
#!/bin/bash
printf 'omarchy-dock %s\n' "$*" >>"$TEST_MISE_CALLS"
SH
chmod +x "$stub_bin/mise" "$stub_bin/gum" "$stub_bin/systemctl" "$stub_bin/gh" "$stub_bin/omarchy-dock" "$stub_bin/pacman"

new_home() {
  home="$test_tmp/home-$1"
  mkdir -p "$home/.config"
  : >"$test_tmp/mise-$1"
  : >"$test_tmp/mise-raw-$1"
  calls="$test_tmp/mise-$1"
  raw="$test_tmp/mise-raw-$1"
}

run() {
  HOME="$home" \
  OMARCHY_PATH="$ROOT" \
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  TEST_MISE_CALLS="$calls" \
  TEST_MISE_RAW="$raw" \
    "$@"
}

link_of() {
  readlink "$home/.config/mise/conf.d/omarchy-dots.toml"
}

# A home with dots already on, and no calls recorded yet.
new_home_on() {
  new_home "$1"
  run omarchy-dots-enable >/dev/null
  : >"$calls"
}

# Fails unless the command exits with the given status.
exits() {
  local expected=$1 description=$2 status=0
  shift 2
  "$@" >/dev/null 2>&1 || status=$?
  (( status == expected )) || fail "$description" "exit status $status, expected $expected"
}

# ---- capture

new_home off
run omarchy-dots-capture "label" -- bash -c 'echo ran >>"$0"' "$test_tmp/ran-off"
[[ $(cat "$test_tmp/ran-off") == "ran" ]] || fail "capture runs the command when dots are off"
[[ ! -s $calls ]] || fail "capture leaves mise alone when dots are off"
pass "capture runs the command directly when dots are off"

new_home on
run omarchy-dots-enable >/dev/null
grep -q '^dot save --label omarchy dots enabled$' "$calls" ||
  fail "enable saves the first snapshot"
: >"$calls"
run omarchy-dots-capture "omarchy refresh hyprland" -- bash -c 'echo ran >>"$0"' "$test_tmp/ran-on"
[[ $(cat "$test_tmp/ran-on") == "ran" ]] || fail "capture runs the command once"
grep -q '^dot capture --label omarchy refresh hyprland -- ' "$calls" || fail "capture labels the snapshots"
pass "capture runs the command once between labeled snapshots"

caller="$test_tmp/caller"
mkdir -p "$caller"
: >"$calls"
run bash -c 'cd "$1" && omarchy-dots-capture "label" -- bash -c '\''pwd > "$0"'\'' "$2"' _ "$caller" "$test_tmp/capture-pwd" >/dev/null
[[ $(cat "$test_tmp/capture-pwd") == "$caller" ]] || fail "capture runs the command in the caller's directory" "$(cat "$test_tmp/capture-pwd")"
pass "capture keeps the caller's directory for the wrapped command"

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
grep -qx 'bootstrap services remove mise-history' "$calls" || fail "disable removes the watcher" "$(cat "$calls")"
run omarchy-dots-enable --auto >/dev/null
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "automatic enabling respects disable"
run omarchy-dots-enable >/dev/null
[[ -L $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enabling by hand turns dots back on"
pass "disable stays off until enabled by hand"

new_home_on disable-status
exits 1 "disable fails when mise cannot read status" env TEST_MISE_STATUS_FAILS=1 HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" TEST_MISE_RAW="$raw" omarchy-dots-disable
[[ -L $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "a failed status read leaves dots on"
[[ ! -e $home/.local/state/omarchy/dots-disabled ]] || fail "a failed status read does not mark dots off"
pass "disable keeps the link when mise cannot read status"

new_home_on disable-connected
TEST_MISE_ORIGIN=https://example.com/dots.git run omarchy-dots-disable >/dev/null
[[ $(link_of) == "$ROOT/default/mise/dots-off.toml" ]] || fail "disable links the file that keeps sharing manual"
run omarchy-dots-enabled && fail "dots are off with only the manual-sharing file linked"
! grep -q '^settings set' "$calls" || fail "disable leaves the user's own mise config alone" "$(cat "$calls")"
TEST_MISE_ORIGIN=https://example.com/dots.git run omarchy-dots-disable >"$test_tmp/disable-again.out"
[[ $(link_of) == "$ROOT/default/mise/dots-off.toml" ]] || fail "disabling again keeps sharing manual"
! grep -q "not Omarchy's link" "$test_tmp/disable-again.out" || fail "disable knows its own manual-sharing file"
exits 1 "enable fails when the first snapshot does" env TEST_MISE_SAVE_FAILS=1 HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" omarchy-dots-enable
[[ $(link_of) == "$ROOT/default/mise/dots-off.toml" ]] || fail "a failed enable keeps sharing manual"
run omarchy-dots-enable >/dev/null
[[ $(link_of) == "$ROOT/default/mise/dots.toml" ]] || fail "enable replaces the manual-sharing file with the dots list"
pass "disable keeps a connected repository manual without writing the user's mise config"

new_home color
NO_COLOR= CLICOLOR_FORCE=1 run omarchy-dots-enable >/dev/null
[[ -L $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable accepts a mise whose help is colored"
pass "enable accepts a mise whose help colors [NAME]"

new_home cwd
run omarchy-dots-enable >/dev/null
grep -q -- "--cd $home " "$raw" || fail "enable asks mise from the home directory" "$(cat "$raw")"
pass "dots commands ask mise from the home directory"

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

new_home stowdeep
mkdir -p "$home/dotfiles" "$home/.config/omarchy/hooks/post-update.d"
touch "$home/dotfiles/notify"
ln -s "$home/dotfiles/notify" "$home/.config/omarchy/hooks/post-update.d/notify"
run omarchy-dots-enable --auto >/dev/null
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for a link deep inside a tracked directory"
new_home stowhidden
mkdir -p "$home/dotfiles" "$home/.config/hypr"
touch "$home/dotfiles/.luarc.json"
ln -s "$home/dotfiles/.luarc.json" "$home/.config/hypr/.luarc.json"
run omarchy-dots-enable --auto >/dev/null
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for a hidden link inside a tracked directory"
pass "enable stands down when Stow links a nested or hidden file in a tracked directory"

new_home mise-origin
TEST_MISE_ORIGIN=https://example.com/mine.git run omarchy-dots-enable --auto >"$test_tmp/mise.out"
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for a mise that already syncs dotfiles"
grep -q 'mise already syncs your dotfiles with https://example.com/mine.git' "$test_tmp/mise.out" || fail "enable says mise already syncs" "$(cat "$test_tmp/mise.out")"
exits 1 "enabling by hand reports the mise setup" env TEST_MISE_ORIGIN=https://example.com/mine.git HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" omarchy-dots-enable
new_home mise-entries
TEST_MISE_ENTRIES='{"path":"~/.config/nvim"}' run omarchy-dots-enable --auto >/dev/null
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for a mise that already tracks dotfiles"
! grep -q '^dot save' "$calls" || fail "standing down saves nothing"
pass "enable stands down for dotfiles mise already tracks or syncs"

new_home mise-ours
run omarchy-dots-enable >/dev/null
run omarchy-dots-disable >/dev/null
TEST_MISE_ORIGIN=https://example.com/dots.git run omarchy-dots-enable >/dev/null
[[ -L $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable comes back on with the repository dots connected"
pass "turning dots back on keeps the repository they connected"

new_home own-file
mkdir -p "$home/.config/mise/conf.d"
echo "# mine" >"$home/.config/mise/conf.d/omarchy-dots.toml"
run omarchy-dots-enable --auto >"$test_tmp/own.out"
exits 1 "enabling by hand refuses to replace the user's file" run omarchy-dots-enable --force
[[ $(cat "$home/.config/mise/conf.d/omarchy-dots.toml") == "# mine" ]] || fail "enable never replaces a file that is not its link"
grep -q "is not Omarchy's link" "$test_tmp/own.out" || fail "enable says the file is not its link"
run omarchy-dots-enabled && fail "a file of the user's own is not dots being on"
run omarchy-dots-disable >/dev/null
[[ $(cat "$home/.config/mise/conf.d/omarchy-dots.toml") == "# mine" ]] || fail "disable leaves a file that is not its link"
pass "enable and disable leave a file of the user's own at the link's path"

new_home save-fails
run omarchy-dots-disable >/dev/null
exits 1 "enable fails when the first snapshot does" env TEST_MISE_SAVE_FAILS=1 HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" omarchy-dots-enable
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "a failed first snapshot removes the new link"
[[ -e $home/.local/state/omarchy/dots-disabled ]] || fail "a failed first snapshot leaves dots marked off"
pass "enable leaves dots off when the first snapshot fails"

new_home watcher
TEST_SYSTEMD=1 run omarchy-dots-enable >/dev/null
[[ $(grep '^bootstrap services apply' "$calls" | grep -v -- '--help') == 'bootstrap services apply mise-history --yes' ]] ||
  fail "enable starts the dots watcher and no other service" "$(cat "$calls")"
: >"$calls"
TEST_SYSTEMD=1 TEST_MISE_APPLY_FAILS=1 run bash "$ROOT/install/user/first-run/dots-watcher.sh" >"$test_tmp/watcher.out" ||
  fail "first run goes on when the watcher cannot start"
grep -q 'Could not start the dots watcher' "$test_tmp/watcher.out" || fail "a watcher that cannot start says how to retry"
: >"$calls"
run omarchy-dots-watcher >/dev/null
! grep -q '^bootstrap services apply' "$calls" || fail "the watcher is not started without a user service manager"
pass "the watcher start changes only the dots watcher, and never fails first run"

# watcher_starts <session environment> [VAR=value...]
watcher_starts() {
  local session=$1
  shift
  : >"$calls"
  run env TEST_SYSTEMD=1 TEST_SESSION_ENV="$session" "$@" omarchy-dots-enable >"$test_tmp/watcher.out" 2>&1
  grep -qx 'bootstrap services apply mise-history --yes' "$calls"
}
moved="$test_tmp/moved mise"
watcher_starts "LANG=C" MISE_STATE_DIR="$moved" && fail "the watcher does not start where only the shell moves mise's state"
grep -q 'environment.d' "$test_tmp/watcher.out" || fail "the watcher says where to set mise's directories" "$(cat "$test_tmp/watcher.out")"
watcher_starts "LANG=C" MISE_CONFIG_DIR="$moved" && fail "the watcher does not start where only the shell moves mise's config"
watcher_starts "MISE_STATE_DIR=\$'$moved'" MISE_STATE_DIR="$moved" || fail "the watcher starts when the session moves mise's state too" "$(cat "$test_tmp/watcher.out")"
watcher_starts "LANG=C" XDG_CONFIG_HOME="$home/.config" XDG_STATE_HOME="$home/.local/state" || fail "the watcher starts when the shell only names the default directories"
pass "the watcher starts only when it would use the directories this shell uses"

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
exits 75 "an older mise defers automatic enabling" env TEST_OLD_MISE=1 TEST_PACMAN_MISE=mise-bin HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" omarchy-dots-enable --auto
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for an older mise"
pass "enable stands down for a mise without local-only tracking"

new_home nosecretscan
exits 75 "a mise without the secret check defers automatic enabling" env TEST_NO_SECRET_SCAN=1 TEST_PACMAN_MISE=mise-bin HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" omarchy-dots-enable --auto
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "enable stands down for a mise that publishes secrets"
pass "enable stands down for a mise without the secret check"

# The enabling migration, run by omarchy-migrate from a tree that holds only it.
new_home migration
dots_migration=$(grep -l 'omarchy-dots-enable --auto' "$ROOT"/migrations/*.sh)
mkdir -p "$test_tmp/omarchy-dots/migrations"
cp "$dots_migration" "$test_tmp/omarchy-dots/migrations/"
migrate_dots() {
  HOME="$home" OMARCHY_PATH="$test_tmp/omarchy-dots" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" \
    "$ROOT/bin/omarchy-migrate" >/dev/null 2>&1
}
dots_marker="$home/.local/state/omarchy/migrations/${dots_migration##*/}"
TEST_OLD_MISE=1 TEST_PACMAN_MISE=mise-bin migrate_dots || fail "an update goes on past a deferred dots migration"
[[ ! -e $dots_marker ]] || fail "the dots migration stays pending while the packaged mise is too old"
TEST_PACMAN_MISE=mise-bin migrate_dots
[[ -e $dots_marker ]] || fail "the dots migration completes with a newer mise"
[[ -L $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "the dots migration turns dots on"
pass "the dots migration waits for a newer packaged mise instead of being skipped for good"

# An update never brings a newer mise to one no package owns, to one from a
# package no repository carries, or back to a machine that removed it, so the
# migration completes there with dots off.
new_home migration-own-mise
dots_marker="$home/.local/state/omarchy/migrations/${dots_migration##*/}"
TEST_OLD_MISE=1 migrate_dots || fail "the dots migration succeeds with an old mise no package owns"
[[ -e $dots_marker ]] || fail "the dots migration completes with an old mise that no package owns"
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "dots stay off with an old mise"
new_home migration-local-package
dots_marker="$home/.local/state/omarchy/migrations/${dots_migration##*/}"
TEST_OLD_MISE=1 TEST_PACMAN_MISE=mise-custom migrate_dots || fail "the dots migration succeeds with an old mise from a package file"
[[ -e $dots_marker ]] || fail "the dots migration completes with an old mise whose package no repository carries"
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "dots stay off with an old mise from a package file"
exits 1 "enabling by hand with an old mise fails" env HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" TEST_OLD_MISE=1 TEST_PACMAN_MISE=mise-custom omarchy-dots-enable
pass "the dots migration does not wait for a mise that no update will replace"

# Every command on PATH but mise.
no_mise="$test_tmp/no-mise-bin"
mkdir -p "$no_mise"
for tool in /usr/bin/* "$(command -v jq)" "$stub_bin/pacman" "$stub_bin/systemctl"; do
  [[ ${tool##*/} == mise ]] || ln -sf "$tool" "$no_mise/${tool##*/}"
done
new_home migration-no-mise
dots_marker="$home/.local/state/omarchy/migrations/${dots_migration##*/}"
HOME="$home" OMARCHY_PATH="$test_tmp/omarchy-dots" PATH="$ROOT/bin:$no_mise" TEST_PACMAN_MISE=mise-bin \
  "$ROOT/bin/omarchy-migrate" >"$test_tmp/no-mise.out" 2>&1 || fail "the dots migration succeeds without mise" "$(cat "$test_tmp/no-mise.out")"
[[ -e $dots_marker ]] || fail "the dots migration completes on a machine that removed mise" "$(cat "$test_tmp/no-mise.out")"
grep -q 'needs mise, which is not installed' "$test_tmp/no-mise.out" || fail "the dots migration says mise is missing" "$(cat "$test_tmp/no-mise.out")"
exits 1 "enabling by hand without mise fails" env HOME="$home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$no_mise" omarchy-dots-enable
pass "the dots migration completes, with dots off, on a machine that removed mise"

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
outside="$test_tmp/outside"
mkdir -p "$outside"
echo x >"$outside/bindings.lua"
run bash -c 'cd "$1" && omarchy-dots-restore bindings.lua --at 41' _ "$outside" >/dev/null
grep -qx "dot rollback $outside/bindings.lua --to 41" "$calls" || fail "restore resolves a relative path against the caller's directory" "$(cat "$calls")"
: >"$calls"
run bash -c 'cd "$1" && omarchy-dots-log bindings.lua' _ "$outside" >/dev/null
grep -qx "dot history --path $outside/bindings.lua" "$calls" || fail "log resolves a relative path against the caller's directory" "$(cat "$calls")"
pass "log and restore resolve a relative path before asking mise from home"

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

new_home pull-off
exits 1 "pull refuses a connected machine with dots off" env TEST_MISE_ORIGIN=https://example.com/dots.git HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" TEST_MISE_RAW="$raw" omarchy-dots-pull
! grep -q '^dot sync\|^dot pull' "$calls" || fail "pull does nothing on a connected machine with dots off"
pass "pull asks for dots to be on before applying from a connected repository"

new_home_on pull-status
exits 1 "pull fails when mise cannot read status" env TEST_MISE_STATUS_FAILS=1 HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" TEST_MISE_RAW="$raw" omarchy-dots-pull
! grep -q '^bootstrap --adopt\|^dot pull' "$calls" || fail "a failed status read does not start an adoption"
pass "pull fails when mise cannot read whether the machine is connected"

new_home_on pull-current
TEST_MISE_ORIGIN=https://example.com/dots.git run omarchy-dots-pull >"$test_tmp/pull.out"
grep -qx 'dot sync --fetch-only' "$calls" || fail "pull fetches first"
grep -q 'Already up to date' "$test_tmp/pull.out" || fail "pull says when nothing came in"
! grep -q '^dot pull' "$calls" || fail "pull applies nothing when nothing came in"
pass "pull stops when nothing came in"

new_home_on pull-incoming
TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_PENDING="$bindings" run omarchy-dots-pull >/dev/null
[[ $(grep '^dot pull' "$calls") == $'dot pull --dry-run\ndot pull' ]] || fail "pull previews incoming changes, then applies them" "$(cat "$calls")"
pass "pull previews incoming changes before applying them"

new_home_on pull-nouveau
mkdir -p "$home/.config/hypr" "$test_tmp/nouveau/0000:01:00.0/drm/card1/card1-HDMI-A-1"
touch "$test_tmp/nouveau/0000:01:00.0/drm/card1/card1-HDMI-A-1/status"
echo "-- from an Intel machine" >"$home/.config/hypr/looknfeel.lua"
TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_PENDING="$bindings" OMARCHY_NVIDIA_MODPROBE_CONFIG=/nonexistent \
  OMARCHY_NOUVEAU_DRIVER_PATH="$test_tmp/nouveau" run omarchy-dots-pull >/dev/null
grep -q 'no_hardware_cursors = true' "$home/.config/hypr/looknfeel.lua" || fail "a pull on a nouveau display keeps the software cursor"
echo "-- from an Intel machine" >"$home/.config/hypr/looknfeel.lua"
OMARCHY_NVIDIA_MODPROBE_CONFIG=/nonexistent OMARCHY_NOUVEAU_DRIVER_PATH="$test_tmp/nouveau" run omarchy-dots-pull https://example.com/dots.git >/dev/null
grep -q 'no_hardware_cursors = true' "$home/.config/hypr/looknfeel.lua" || fail "a first pull on a nouveau display keeps the software cursor"
echo "-- mine" >"$home/.config/hypr/looknfeel.lua"
TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_PENDING="$bindings" OMARCHY_NOUVEAU_DRIVER_PATH=/nonexistent run omarchy-dots-pull >/dev/null
[[ $(cat "$home/.config/hypr/looknfeel.lua") == "-- mine" ]] || fail "a pull adds no cursor setting without a nouveau display"
pass "a pull puts back the software cursor a nouveau display needs, and only there"

new_home_on pull-choose
printf '%s\n' "Choose for each file" "repository's" "Keep" >"$answers"
TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_CONFLICTS="$bindings $input" TEST_MISE_PENDING="$bindings" \
  TEST_GUM_ANSWERS="$answers" run omarchy-dots-pull >/dev/null 2>&1
grep -qx 'dot conflicts' "$calls" || fail "pull shows both sides of each conflict"
keep_input="--take-remote-all --keep-local $home/.config/hypr/input.lua"
grep -qx "dot pull --dry-run $keep_input" "$calls" || fail "pull previews the chosen versions" "$(cat "$calls")"
grep -qx "dot pull $keep_input" "$calls" || fail "pull keeps the files chosen per file" "$(cat "$calls")"
pass "pull takes the repository's version or keeps this machine's, file by file"

new_home_on pull-keep-all
printf '%s\n' "Keep this machine's version of every file" >"$answers"
TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_CONFLICTS="$bindings $input" \
  TEST_GUM_ANSWERS="$answers" run omarchy-dots-pull >/dev/null 2>&1
grep -qx "dot pull --take-remote-all --keep-local $home/.config/hypr/bindings.lua --keep-local $home/.config/hypr/input.lua" "$calls" ||
  fail "pull keeps every conflicted file" "$(cat "$calls")"
pass "pull can keep this machine's version of every conflicted file"

new_home_on pull-cancel
exits 130 "cancelling the choice exits as a cancellation" env TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_CONFLICTS="$bindings" TEST_GUM_CANCEL=1 \
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" omarchy-dots-pull
! grep -q '^dot pull' "$calls" || fail "a cancelled pull applies nothing"
: >"$calls"
exits 130 "declining the preview exits as a cancellation" env TEST_MISE_ORIGIN=https://example.com/dots.git TEST_MISE_PENDING="$bindings" TEST_GUM_DECLINE=1 \
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" omarchy-dots-pull
[[ $(grep '^dot pull' "$calls") == 'dot pull --dry-run' ]] || fail "a declined pull only previews"
pass "cancelling or declining pull applies nothing"

url=https://example.com/dots.git
adopt="bootstrap --adopt $url --replace-history --only dotfiles"
spaced=\~/.config/omarchy/extensions/my\ \ file.lua

new_home adopt
run omarchy-dots-disable >/dev/null
: >"$calls"
printf '%s\n' "Choose for each file" "Keep" "repository's" "Keep" >"$answers"
TEST_MISE_CONFLICTS="$bindings $input" TEST_MISE_SPACED=1 TEST_GUM_ANSWERS="$answers" run omarchy-dots-pull "$url" >"$test_tmp/adopt.out" 2>&1
grep -qx "$adopt --dry-run --json" "$calls" || fail "a new machine previews the repository first"
grep -q '~/.bashrc' "$test_tmp/adopt.out" || fail "the preview lists the repository's files"
grep -qx "  $spaced" "$test_tmp/adopt.out" || fail "the preview keeps a path with spaces whole" "$(cat "$test_tmp/adopt.out")"
! grep -q 'skipped.conf' "$test_tmp/adopt.out" || fail "the preview leaves out a path the adoption skips"
grep -qx "$adopt --take-remote-all --keep-local $home/.config/hypr/bindings.lua --keep-local $home/.config/omarchy/extensions/my  file.lua --yes" "$calls" ||
  fail "a new machine adopts the repository once, keeping the chosen files, spaces included" "$(cat "$calls")"
[[ $(grep -n -m 1 '^dot save' "$calls" | cut -d: -f1) -gt $(grep -n -m 1 -- '--dry-run' "$calls" | cut -d: -f1) ]] ||
  fail "dots turn on only after the preview is accepted"
[[ -L $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "adopting a repository turns dots on"
pass "a new machine previews the repository, then turns dots on and keeps the files chosen"

new_home_on adopt-take
TEST_MISE_CONFLICTS="$bindings" run omarchy-dots-pull "$url" >/dev/null 2>&1
grep -qx "$adopt --take-remote-all --yes" "$calls" || fail "a new machine adopts the repository"
! grep -q -- '--keep-local' "$calls" || fail "taking the repository's versions keeps no file"
pass "a new machine can take the repository's version of every file"

new_home adopt-decline
run omarchy-dots-disable >/dev/null
: >"$calls"
exits 130 "declining the setup exits as a cancellation" env TEST_MISE_CONFLICTS="$bindings" TEST_GUM_DECLINE=1 \
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" omarchy-dots-pull "$url"
! grep -q -- '--take-remote-all' "$calls" || fail "a declined setup adopts nothing"
[[ ! -e $home/.config/mise/conf.d/omarchy-dots.toml ]] || fail "a declined setup leaves dots off"
[[ -e $home/.local/state/omarchy/dots-disabled ]] || fail "a declined setup leaves dots marked off"
! grep -q '^dot save' "$calls" || fail "a declined setup saves nothing"
exits 130 "an empty repository URL exits as a cancellation" env TEST_GUM_INPUT="" \
  HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" omarchy-dots-pull
pass "declining the preview leaves a new machine as it was, dots off included"

# ---- push

stub_env() {
  env HOME="$home" OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" TEST_MISE_CALLS="$calls" "$@"
}

new_home push-off
exits 1 "push needs dots on" stub_env omarchy-dots-push
pass "push asks for dots to be on"

new_home_on push-new
TEST_GH=1 run omarchy-dots-push >/dev/null 2>&1
grep -qx 'gh repo create tester/omarchy-dots --private --description Omarchy dots' "$calls" || fail "the first push creates a private repository" "$(cat "$calls")"
grep -qx 'gh auth setup-git --hostname github.com' "$calls" || fail "the first push lets git use gh's sign-in"
grep -qx 'dot origin set https://github.com/tester/omarchy-dots.git --sync manual' "$calls" || fail "the first push connects the repository, shared by hand"
[[ $(grep '^dot save\|^dot sync$' "$calls" | tail -n 2) == $'dot save --best-effort\ndot sync' ]] || fail "push saves, then publishes" "$(cat "$calls")"
pass "the first push creates and connects a private GitHub repository"

new_home_on push-enterprise
GH_HOST=github.example.com TEST_GH=1 TEST_GUM_INPUT=omarchy-dots run omarchy-dots-push >/dev/null 2>&1 || fail "push works with GH_HOST naming another host" "$(cat "$calls")"
! grep -q '^gh asked' "$calls" || fail "every gh call asks github.com, where the repository URL is" "$(cat "$calls")"
grep -qx 'dot origin set https://github.com/tester/omarchy-dots.git --sync manual' "$calls" || fail "push connects the repository it checked"
pass "push checks and creates the repository on the host it publishes to, whatever GH_HOST says"

new_home_on push-connected
TEST_MISE_ORIGIN=https://example.com/dots.git run omarchy-dots-push >/dev/null
! grep -q '^gh \|^dot origin' "$calls" || fail "a connected machine pushes without setting up a repository"
grep -qx 'dot sync' "$calls" || fail "a connected machine publishes"
pass "push publishes to the repository already connected"

# Nothing may happen after a cancelled or refused setup: no repository, no
# change to the git credential helper, no origin, nothing published.
push_changed_nothing() {
  ! grep -q '^gh repo create\|^gh auth setup-git\|^dot origin\|^dot save\|^dot sync$' "$calls" || fail "$1" "$(cat "$calls")"
}
new_home_on push-cancel
exits 130 "cancelling the repository name cancels push" stub_env TEST_GH=1 TEST_GUM_CANCEL=1 omarchy-dots-push
push_changed_nothing "a cancelled push changes nothing"
exits 130 "an empty repository name cancels push" stub_env TEST_GH=1 TEST_GUM_INPUT="" omarchy-dots-push
push_changed_nothing "an empty repository name changes nothing"
exits 1 "a repository name with a slash is refused" stub_env TEST_GH=1 TEST_GUM_INPUT="other/repo" omarchy-dots-push
push_changed_nothing "a refused repository name changes nothing"
exits 1 "a public repository is refused" stub_env TEST_GH=1 TEST_GH_REPO=false omarchy-dots-push
push_changed_nothing "a public repository changes nothing"
exits 130 "an empty Git URL cancels push" stub_env TEST_GUM_INPUT="" omarchy-dots-push
push_changed_nothing "an empty Git URL changes nothing"
pass "a cancelled or refused repository setup stops push before it changes anything"

new_home_on push-url
TEST_GUM_INPUT=git@example.com:me/dots.git run omarchy-dots-push >/dev/null 2>&1
grep -qx 'dot origin set git@example.com:me/dots.git --sync manual' "$calls" || fail "push without gh connects the given Git URL"
pass "push without gh connects any Git URL"

# ---- diff

new_home_on diff-fresh
run omarchy-dots-diff >"$test_tmp/diff.out" || fail "diff succeeds before any update or reset"
grep -q 'No Omarchy update or reset' "$test_tmp/diff.out" || fail "diff says nothing has been changed yet"
! grep -q '^dot history diff --operation' "$calls" || fail "diff asks mise for an operation only when one is recorded"
pass "diff says so when no update or reset has run yet"

# ---- resets that are captured

new_home_on resets
mkdir -p "$home/.config/hypr" "$home/.config/tmux"
echo "-- mine" >"$home/.config/hypr/bindings.lua"
echo "# mine" >"$home/.config/tmux/tmux.conf"
run omarchy-refresh-config hypr/bindings.lua >/dev/null
grep -q '^dot capture --label omarchy refresh config hypr/bindings.lua -- ' "$calls" || fail "refreshing a config dots saves is captured"
: >"$calls"
run omarchy-refresh-config tmux/tmux.conf >/dev/null
cmp -s "$home/.config/tmux/tmux.conf" "$ROOT/config/tmux/tmux.conf" || fail "a config dots does not save is still refreshed"
! grep -q '^dot capture' "$calls" || fail "refreshing a config dots does not save records no snapshot"
exits 1 "an invalid config path is refused" run omarchy-refresh-config ../outside
exits 1 "a config Omarchy does not ship is refused" run omarchy-refresh-config hypr/nothing.lua
! grep -q '^dot capture' "$calls" || fail "a refused refresh records no snapshot"
pass "refreshing a config snapshots it only when dots saves it and the path is valid"

rm "$home/.config/hypr/bindings.lua" "$home/.config/tmux/tmux.conf"
entries='{"path":"~/.config/hypr","include":["*.lua","*.conf"]},{"path":"~/.config/foot/foot.ini"}'
: >"$calls"
TEST_MISE_ENTRIES=$entries run omarchy-refresh-config hypr/bindings.lua >/dev/null
grep -q '^dot capture --label omarchy refresh config hypr/bindings.lua -- ' "$calls" || fail "bringing back a deleted config is captured" "$(cat "$calls")"
TEST_MISE_ENTRIES=$entries run omarchy-refresh-config foot/foot.ini >/dev/null
grep -q '^dot capture --label omarchy refresh config foot/foot.ini -- ' "$calls" || fail "bringing back a config listed by name is captured" "$(cat "$calls")"
: >"$calls"
TEST_MISE_ENTRIES=$entries run omarchy-refresh-config tmux/tmux.conf >/dev/null
TEST_MISE_ENTRIES=$entries run omarchy-refresh-config hypr/.luarc.json >/dev/null
[[ -f $home/.config/tmux/tmux.conf && -f $home/.config/hypr/.luarc.json ]] || fail "missing configs dots does not save are still written"
! grep -q '^dot capture' "$calls" || fail "a missing config dots does not save records no snapshot" "$(cat "$calls")"
pass "bringing back a deleted config snapshots it when dots saves it"

: >"$calls"
run omarchy-refresh-dock >/dev/null
[[ $(grep '^dot capture\|^omarchy-dock' "$calls") == "dot capture --label omarchy refresh dock -- "*$'\nomarchy-dock defaults' ]] ||
  fail "resetting the dock is captured" "$(cat "$calls")"
pass "resetting the dock snapshots shell.json"

# As root in a user namespace, where one can be made.
if unshare -r true 2>/dev/null; then
  : >"$calls"
  exits 1 "reinstalling configs refuses root" run unshare -r "$ROOT/bin/omarchy-reinstall-configs"
  [[ ! -s $calls ]] || fail "root is refused before anything is written to dots history" "$(cat "$calls")"
  pass "reinstalling configs rejects root before writing dots history"
else
  skip "reinstalling configs as root needs user namespaces"
fi

# ---- real mise: two machines and a repository

# The stubs above check what Omarchy asks of mise. This checks that a real mise
# does it, with machine A and machine B sharing a bare repository on disk. gum
# and gh stay stubs: gh is signed out, so push asks for a Git URL.
real_bin="$test_tmp/real-bin"
mkdir -p "$real_bin"
cp "$stub_bin/gum" "$stub_bin/gh" "$stub_bin/systemctl" "$real_bin/"

real_home() {
  local h="$test_tmp/real-$1"
  mkdir -p "$h/.config/hypr" "$h/.config/omarchy/extensions"
  echo "# bashrc $1" >"$h/.bashrc"
  for file in bindings.lua input.lua monitors.lua; do
    echo "-- $file $1" >"$h/.config/hypr/$file"
  done
  echo "-- my file $1" >"$h/.config/omarchy/extensions/my file.lua"
  echo "not a config" >"$h/.config/hypr/notes.txt"
  printf '%s\n' "$h"
}

# real <home> [VAR=value...] command [args...], with nothing of the developer's
# own environment, and no terminal to answer a question mise might ask.
real() {
  local h=$1
  shift
  (cd "$h" && env -i PATH="$real_bin:$ROOT/bin:$PATH" HOME="$h" XDG_CONFIG_HOME="$h/.config" \
    OMARCHY_PATH="$ROOT" GIT_CONFIG_GLOBAL=/dev/null TEST_MISE_CALLS=/dev/null TMPDIR="${TMPDIR:-/tmp}" \
    MISE_STATE_DIR="$h/.local/state/mise" MISE_DATA_DIR="$h/.local/share/mise" \
    MISE_CACHE_DIR="$h/.cache/mise" "$@" </dev/null)
}

real_sync() {
  real "$1" mise dot status --json | jq -c '.history.sync | [.origin != null, .mode]'
}

if [[ -z $real_mise ]] || ! command -v git >/dev/null ||
  ! grep -qF -- '[NAME]' <<<"$(NO_COLOR=1 "$real_mise" bootstrap services apply --help 2>/dev/null)" ||
  ! grep -q -- '--keep-local' <<<"$(NO_COLOR=1 "$real_mise" bootstrap --help 2>/dev/null)" ||
  ! grep -q -- '--allow-plaintext-history' <<<"$(NO_COLOR=1 "$real_mise" dot sync --help 2>/dev/null)"; then
  skip "dots with a real mise need mise 2026.12.10 or newer"
else
  origin="$test_tmp/origin.git"
  git init -q --bare "$origin"
  a=$(real_home a)
  b=$(real_home b)

  # A narrow terminal wraps mise's help; the checks for a new enough mise hold.
  real "$a" COLUMNS=60 omarchy-dots-enable >/dev/null 2>&1 || fail "enable accepts a real mise in a narrow terminal"
  real "$a" omarchy-dots-enabled || fail "a real mise turns dots on"
  paths=$(real "$a" mise dot paths --json)
  jq -e '.entries[] | select(.path == "~/.bashrc")' <<<"$paths" >/dev/null || fail "the dots list tracks ~/.bashrc"
  [[ $(jq '.invalid | length' <<<"$paths") == "0" ]] || fail "every dots entry is valid: $(jq -c .invalid <<<"$paths")"
  jq -e '.entries[] | select(.path == "~/.config/hypr/monitors.lua")' <<<"$(real "$a" mise dot --local paths --json)" >/dev/null ||
    fail "monitors.lua uses local-only history"
  pass "a real mise reads the dots list, with monitors.lua local-only"

  real "$a" omarchy-dots-diff >"$test_tmp/real-diff.out" 2>&1 || fail "diff succeeds on a fresh install" "$(cat "$test_tmp/real-diff.out")"
  grep -q 'No Omarchy update or reset' "$test_tmp/real-diff.out" || fail "diff on a fresh install says nothing has changed"
  # shellcheck disable=SC2016 # expanded by the inner bash
  real "$a" omarchy-dots-capture "omarchy refresh hyprland" -- bash -c 'echo "-- reset" >>"$HOME/.config/hypr/monitors.lua"; echo "-- reset" >>"$HOME/.config/hypr/bindings.lua"' >/dev/null 2>&1
  real "$a" omarchy-dots-diff >"$test_tmp/real-diff.out" 2>&1
  grep -q 'bindings.lua' "$test_tmp/real-diff.out" || fail "diff shows what a reset changed" "$(cat "$test_tmp/real-diff.out")"
  [[ $(grep -A 8 'Kept on this machine only' "$test_tmp/real-diff.out" | grep -c '^+-- reset\|monitors.lua') -ge 2 ]] ||
    fail "diff shows what a reset changed in monitors.lua" "$(cat "$test_tmp/real-diff.out")"
  # A hand edit to monitors.lua is not the next reset's change.
  echo "-- by hand" >>"$a/.config/hypr/monitors.lua"
  real "$a" omarchy-dots-snapshot >/dev/null 2>&1
  # shellcheck disable=SC2016 # expanded by the inner bash
  real "$a" omarchy-dots-capture "omarchy refresh hyprland" -- bash -c 'echo "-- again" >>"$HOME/.config/hypr/bindings.lua"' >/dev/null 2>&1
  real "$a" omarchy-dots-diff >"$test_tmp/real-diff.out" 2>&1
  grep -q '^+-- again' "$test_tmp/real-diff.out" || fail "diff shows the newest reset" "$(cat "$test_tmp/real-diff.out")"
  ! grep -q 'Kept on this machine only\|by hand' "$test_tmp/real-diff.out" ||
    fail "diff leaves out a local-only file the reset did not change" "$(cat "$test_tmp/real-diff.out")"
  pass "diff shows a reset's changes, local-only files included, and nothing on a fresh install"

  real "$a" TEST_GUM_INPUT="file://$origin" omarchy-dots-push >/dev/null 2>&1 || fail "the first push publishes to a Git URL"
  git -C "$origin" rev-parse --verify -q main >/dev/null || fail "the repository holds what machine A pushed"
  [[ $(real_sync "$a") == '[true,"manual"]' ]] || fail "a connected machine shares by hand: $(real_sync "$a")"
  published=$(git -C "$origin" ls-tree -r --name-only main)
  [[ $published != *monitors.lua* ]] || fail "monitors.lua is never published"
  pass "push publishes to a repository through a real mise, without monitors.lua"

  # Machine B turned dots off, then sets itself up from A's repository.
  real "$b" omarchy-dots-disable >/dev/null
  status=0
  real "$b" TEST_GUM_DECLINE=1 omarchy-dots-pull "file://$origin" >/dev/null 2>&1 || status=$?
  (( status == 130 )) || fail "declining the setup exits as a cancellation (got $status)"
  real "$b" omarchy-dots-enabled && fail "declining the setup leaves dots off"
  [[ $(cat "$b/.bashrc") == "# bashrc b" ]] || fail "declining the setup changes no file"

  # The four files differ on both machines, in path order: take A's .bashrc and
  # bindings.lua, keep B's input.lua and the file with a space in its name.
  printf '%s\n' "Choose for each file" "repository's" "repository's" "Keep" "Keep" >"$answers"
  real "$b" TEST_GUM_ANSWERS="$answers" omarchy-dots-pull "file://$origin" >"$test_tmp/real-adopt.out" 2>&1 ||
    fail "a new machine sets itself up from the repository without a terminal" "$(cat "$test_tmp/real-adopt.out")"
  real "$b" omarchy-dots-enabled || fail "setting up from a repository turns dots on"
  [[ $(cat "$b/.bashrc") == "# bashrc a" ]] || fail "the new machine takes the repository's .bashrc"
  [[ $(head -n 1 "$b/.config/hypr/bindings.lua") == "-- bindings.lua a" ]] || fail "the new machine takes the repository's bindings.lua"
  [[ $(cat "$b/.config/hypr/input.lua") == "-- input.lua b" ]] || fail "the new machine keeps its own input.lua"
  [[ $(cat "$b/.config/omarchy/extensions/my file.lua") == "-- my file b" ]] ||
    fail "the new machine keeps its own file with a space in its name" "$(cat "$test_tmp/real-adopt.out")"
  [[ $(cat "$b/.config/hypr/monitors.lua") == "-- monitors.lua b" ]] || fail "monitors.lua stays this machine's"
  [[ $(real_sync "$b") == '[true,"manual"]' ]] || fail "an adopted repository is shared by hand: $(real_sync "$b")"
  pass "a new machine adopts a repository through a real mise, keeping the files chosen"

  # B's kept files reach A; A's next edit reaches B.
  real "$b" omarchy-dots-push >/dev/null 2>&1 || fail "the new machine pushes its kept files"
  real "$a" omarchy-dots-pull >/dev/null 2>&1 || fail "a connected machine pulls"
  [[ $(cat "$a/.config/hypr/input.lua") == "-- input.lua b" ]] || fail "a kept file reaches the other machine on the next push"
  [[ $(cat "$a/.config/omarchy/extensions/my file.lua") == "-- my file b" ]] || fail "a kept file with a space reaches the other machine"
  real "$a" omarchy-dots-pull >"$test_tmp/real-pull.out" 2>&1 || fail "pulling again succeeds"
  grep -q 'Already up to date' "$test_tmp/real-pull.out" || fail "pulling again finds nothing new" "$(cat "$test_tmp/real-pull.out")"
  pass "a connected machine pulls what another pushed through a real mise"

  # Both machines edit .bashrc; B keeps its own.
  before_edit=$(real "$b" mise dot history --json --limit 0 --path "$b/.bashrc" | jq -r '.[0].id')
  echo "# from a" >>"$a/.bashrc"
  real "$a" omarchy-dots-push >/dev/null 2>&1
  echo "# from b" >>"$b/.bashrc"
  real "$b" omarchy-dots-snapshot >/dev/null 2>&1
  printf '%s\n' "Keep this machine's version of every file" >"$answers"
  real "$b" TEST_GUM_ANSWERS="$answers" omarchy-dots-pull >"$test_tmp/real-conflict.out" 2>&1 ||
    fail "a pull with a conflict applies the choice" "$(cat "$test_tmp/real-conflict.out")"
  [[ $(tail -n 1 "$b/.bashrc") == "# from b" ]] || fail "a kept file keeps this machine's version" "$(cat "$test_tmp/real-conflict.out")"
  pass "a pull keeps this machine's version of a file changed on both, through a real mise"

  # Restore the .bashrc from before B's edit.
  real "$b" omarchy-dots-restore "$b/.bashrc" --at "$before_edit" >/dev/null 2>&1 || fail "restore rolls a file back"
  ! grep -q '# from b' "$b/.bashrc" || fail "restore brings back the earlier version"
  pass "restore brings back an earlier version through a real mise"

  real "$b" omarchy-dots-disable >/dev/null 2>&1
  real "$b" omarchy-dots-enabled && fail "disable turns dots off"
  [[ $(real_sync "$b") == '[true,"manual"]' ]] || fail "turning dots off keeps sharing manual: $(real_sync "$b")"
  status=0
  real "$b" omarchy-dots-pull >/dev/null 2>&1 || status=$?
  (( status == 1 )) || fail "pull refuses a connected machine with dots off (got $status)"
  real "$b" omarchy-dots-enable >/dev/null 2>&1 || fail "dots come back on with their repository connected"
  ! grep -qs 'manual' "$b/.config/mise/config.toml" || fail "disable leaves the user's own mise config alone"
  pass "turning dots off keeps the repository connected and shared only by hand"

  # A marks input.lua as its own: its edits stay off the repository, and B's
  # edits to its copy, which B still shares, no longer reach A.
  printf '%s\n' '[dotfiles]' '"~/.config/hypr/input.lua" = { mode = "track-local" }' >>"$a/.config/mise/config.toml"
  [[ $(real "$a" mise dot paths --json | jq '.invalid | length') == "0" ]] || fail "a per-machine entry of the user's is valid"
  echo "-- only on a" >>"$a/.config/hypr/input.lua"
  real "$a" omarchy-dots-push >/dev/null 2>&1 || fail "a machine with a per-machine file pushes"
  published=$(git -C "$origin" show main:home/.config/hypr/input.lua)
  [[ $published != *"only on a"* ]] || fail "a per-machine file's edits are not published"
  echo "-- from b" >>"$b/.config/hypr/input.lua"
  real "$b" omarchy-dots-push >/dev/null 2>&1 || fail "the other machine still shares its copy"
  printf '%s\n' "Use the repository's version of every file" >"$answers"
  real "$a" TEST_GUM_ANSWERS="$answers" omarchy-dots-pull >"$test_tmp/real-local.out" 2>&1 ||
    fail "a machine with a per-machine file pulls" "$(cat "$test_tmp/real-local.out")"
  [[ $(tail -n 1 "$a/.config/hypr/input.lua") == "-- only on a" ]] ||
    fail "a pull leaves a per-machine file alone" "$(cat "$test_tmp/real-local.out")"
  pass "a file the user marks per-machine is neither published nor replaced by a pull, through a real mise"

  # A user who already tracks and syncs dotfiles with mise is left alone.
  own=$(real_home own)
  mkdir -p "$own/.config/mise" "$own/.config/nvim"
  echo "-- init" >"$own/.config/nvim/init.lua"
  printf '%s\n' '[dotfiles]' '"~/.config/nvim/init.lua" = { mode = "track" }' >"$own/.config/mise/config.toml"
  real "$own" omarchy-dots-enable --auto >"$test_tmp/real-own.out" 2>&1 || fail "automatic enabling stands down quietly"
  real "$own" omarchy-dots-enabled && fail "dots stay off for a user who already tracks dotfiles with mise" "$(cat "$test_tmp/real-own.out")"
  grep -q 'mise already tracks dotfiles of yours' "$test_tmp/real-own.out" || fail "enable says mise already tracks dotfiles"
  pass "dots stay off for dotfiles a real mise already tracks"

  nohistory=$(real_home nohistory)
  mkdir -p "$nohistory/.config/mise"
  printf '%s\n' '[settings.history]' 'enabled = false' >"$nohistory/.config/mise/config.toml"
  status=0
  real "$nohistory" omarchy-dots-enable >/dev/null 2>&1 || status=$?
  (( status == 1 )) || fail "enable fails when mise cannot save (got $status)"
  [[ ! -e $nohistory/.config/mise/conf.d/omarchy-dots.toml ]] || fail "a failed first snapshot leaves no link behind"

  # A full disk, as Git reports it when mise writes the checkpoint.
  full_bin="$test_tmp/full-bin"
  mkdir -p "$full_bin"
  cat >"$full_bin/git" <<SH
#!/bin/bash
if [[ " \$* " == *" commit-tree "* ]]; then
  echo "fatal: No space left on device" >&2
  exit 128
fi
exec "$(command -v git)" "\$@"
SH
  chmod +x "$full_bin/git"
  full=$(real_home full)
  status=0
  real "$full" PATH="$full_bin:$real_bin:$ROOT/bin:$PATH" omarchy-dots-enable >"$test_tmp/real-full.out" 2>&1 || status=$?
  (( status == 1 )) || fail "enable fails when the first checkpoint cannot be written (got $status)" "$(cat "$test_tmp/real-full.out")"
  grep -q 'No space left on device' "$test_tmp/real-full.out" || fail "the first checkpoint write is what failed" "$(cat "$test_tmp/real-full.out")"
  [[ ! -e $full/.config/mise/conf.d/omarchy-dots.toml ]] || fail "a first checkpoint that cannot be written leaves no link behind"
  pass "dots stay off when a real mise cannot save the first snapshot"

  # A deleted config that a refresh brings back is that refresh's change.
  recreated=$(real_home recreated)
  real "$recreated" omarchy-dots-enable >/dev/null 2>&1
  rm "$recreated/.config/hypr/bindings.lua" "$recreated/.config/hypr/monitors.lua"
  real "$recreated" omarchy-refresh-config hypr/bindings.lua >/dev/null 2>&1 || fail "refreshing brings back a deleted config"
  real "$recreated" omarchy-dots-diff >"$test_tmp/real-recreated.out" 2>&1
  grep -q '^+++ .*bindings.lua' "$test_tmp/real-recreated.out" || fail "diff shows a deleted config a refresh brought back" "$(cat "$test_tmp/real-recreated.out")"
  real "$recreated" omarchy-refresh-config hypr/monitors.lua >/dev/null 2>&1
  real "$recreated" mise dot --local history --json --limit 0 | jq -e 'any(.[]; .labels // [] | index("omarchy refresh config hypr/monitors.lua"))' >/dev/null ||
    fail "bringing back a deleted monitors.lua is recorded in local-only history"
  operations=$(real "$recreated" mise dot history --json --limit 0 | jq '[.[] | select(.operation)] | length')
  real "$recreated" omarchy-refresh-config tmux/tmux.conf >/dev/null 2>&1
  [[ $(real "$recreated" mise dot history --json --limit 0 | jq '[.[] | select(.operation)] | length') == "$operations" ]] ||
    fail "writing a missing config dots does not save records no operation"
  pass "a refresh that brings back a deleted config is recorded by a real mise"

  # An untrusted project config in the caller's directory must not stop dots.
  untrusted="$test_tmp/untrusted-project"
  mkdir -p "$untrusted"
  printf '%s\n' '[env]' 'DOTS_UNTRUSTED = "1"' >"$untrusted/mise.toml"
  real_from() {
    local h=$1 dir=$2
    shift 2
    (cd "$dir" && env -i PATH="$real_bin:$ROOT/bin:$PATH" HOME="$h" XDG_CONFIG_HOME="$h/.config" \
      OMARCHY_PATH="$ROOT" GIT_CONFIG_GLOBAL=/dev/null TEST_MISE_CALLS=/dev/null TMPDIR="${TMPDIR:-/tmp}" \
      MISE_STATE_DIR="$h/.local/state/mise" MISE_DATA_DIR="$h/.local/share/mise" \
      MISE_CACHE_DIR="$h/.cache/mise" "$@" </dev/null)
  }
  if real_from "$a" "$untrusted" mise dot status --json >/dev/null 2>&1; then
    fail "an untrusted project config should stop mise in that directory"
  fi
  colored=$(real_home colored)
  real_from "$colored" "$untrusted" CLICOLOR_FORCE=1 omarchy-dots-enable >/dev/null 2>&1 ||
    fail "enable works from an untrusted project when help is colored"
  real_from "$colored" "$untrusted" omarchy-dots-enabled || fail "enable from an untrusted project turns dots on"
  real_from "$a" "$untrusted" omarchy-dots-status >/dev/null 2>&1 || fail "status works from an untrusted project"
  real_from "$a" "$untrusted" omarchy-dots-diff >/dev/null 2>&1 || fail "diff works from an untrusted project"
  real_from "$a" "$untrusted" omarchy-dots-capture "omarchy refresh hyprland" -- bash -c 'pwd > "$0"' "$test_tmp/real-capture-pwd" >"$test_tmp/real-capture.out" 2>&1 ||
    fail "capture works from an untrusted project"
  ! grep -q 'could not snapshot' "$test_tmp/real-capture.out" ||
    fail "capture from an untrusted project snapshots, not only runs, the command" "$(cat "$test_tmp/real-capture.out")"
  [[ $(cat "$test_tmp/real-capture-pwd") == "$untrusted" ]] || fail "capture from an untrusted project keeps that directory"
  echo "-- from untrusted" >>"$a/.config/hypr/bindings.lua"
  real_from "$a" "$untrusted" omarchy-refresh-config hypr/bindings.lua >/dev/null 2>&1 ||
    fail "refreshing a tracked config works from an untrusted project"
  ! grep -q 'from untrusted' "$a/.config/hypr/bindings.lua" || fail "refreshing from an untrusted project resets the config"
  # The version from right before the refresh, as its own operation recorded it.
  saved=$(real "$a" mise dot history --json --limit 0 |
    jq -r 'first(.[] | select(.labels // [] | index("omarchy refresh config hypr/bindings.lua"))).operation.before as $before | .[] | select(.commit == $before) | .id')
  [[ -n $saved ]] || fail "refreshing from an untrusted project records an operation"
  real_from "$a" "$untrusted" omarchy-dots-restore "$a/.config/hypr/bindings.lua" --at "$saved" >/dev/null 2>&1 ||
    fail "restore works from an untrusted project"
  [[ $(tail -n 1 "$a/.config/hypr/bindings.lua") == "-- from untrusted" ]] ||
    fail "restore brings back the edit made before a refresh from an untrusted project"
  real_from "$a" "$untrusted" omarchy-dots-disable >/dev/null 2>&1 || fail "disable works from an untrusted project"
  real "$a" omarchy-dots-enabled && fail "disable from an untrusted project turns dots off"
  [[ $(real_sync "$a") == '[true,"manual"]' ]] || fail "disable from an untrusted project keeps sharing manual: $(real_sync "$a")"
  real "$a" omarchy-dots-enable >/dev/null 2>&1 || fail "dots come back on after the untrusted-project checks"
  pass "dots commands work from an untrusted project, and capture keeps that directory"
fi
