#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agents-core.sh"
unset HERMES_HOME

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
work_dir="$test_home/Work/project"
systemctl_log="$test_tmp/systemctl.log"
tui_log="$test_tmp/tui.log"
notify_log="$test_tmp/notify.log"
nm_online_log="$test_tmp/nm-online.log"

mkdir -p "$mock_bin" "$work_dir"

cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_SYSTEMCTL_LOG"
[[ ${OMARCHY_TEST_SYSTEMCTL_FAIL:-false} != "true" ]] || exit 1
unit_dir="${XDG_CONFIG_HOME:-$HOME/.config}/systemd/user"
if [[ ${1:-} == "--user" && ${2:-} == "enable" && -n ${3:-} ]]; then
  mkdir -p "$unit_dir/graphical-session.target.wants"
  ln -sf "$unit_dir/$3" "$unit_dir/graphical-session.target.wants/$3"
elif [[ ${1:-} == "--user" && ${2:-} == "disable" && -n ${3:-} ]]; then
  rm -f "$unit_dir/graphical-session.target.wants/$3"
fi
SH

cat >"$mock_bin/nm-online" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_NM_ONLINE_LOG"
SH

cat >"$mock_bin/omarchy-default-agent" <<'SH'
#!/bin/bash
printf '%s\n' "${OMARCHY_TEST_DEFAULT_AGENT:-agy}"
SH

cat >"$mock_bin/omarchy-agent-account-home" <<'SH'
#!/bin/bash
printf '%s\n' "${OMARCHY_TEST_ACCOUNT_HOME:-}"
SH

cat >"$mock_bin/omarchy-cmd-missing" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_TEST_NOTIFY_LOG"
SH

cat >"$mock_bin/omarchy-launch-tui" <<'SH'
#!/bin/bash
{
  printf 'PWD=%s\n' "$PWD"
  printf 'ARGS='
  printf '%q ' "$@"
  printf '\n'
} >"$OMARCHY_TEST_TUI_LOG"
SH

chmod +x "$mock_bin"/*

run_resume() {
  env -u CLAUDE_CONFIG_DIR -u CODEX_HOME -u GROK_HOME \
    -u OMARCHY_AGENT_CLAUDE_HOME -u OMARCHY_AGENT_CODEX_HOME -u OMARCHY_AGENT_GROK_HOME \
    -u INVOCATION_ID \
    HOME="$test_home" \
    XDG_CONFIG_HOME="$test_home/.config" \
    XDG_STATE_HOME="$test_home/.local/state" \
    OMARCHY_PATH="$ROOT" \
    PATH="$mock_bin:$ROOT/bin:$PATH" \
    OMARCHY_TEST_SYSTEMCTL_LOG="$systemctl_log" \
    OMARCHY_TEST_TUI_LOG="$tui_log" \
    OMARCHY_TEST_NOTIFY_LOG="$notify_log" \
    OMARCHY_TEST_NM_ONLINE_LOG="$nm_online_log" \
    "$ROOT/bin/omarchy-agent-resume" "$@"
}

state_file="$test_home/.local/state/omarchy/agent-resume.json"
unit_file="$test_home/.config/systemd/user/omarchy-agent-resume.service"
wants_link="$test_home/.config/systemd/user/graphical-session.target.wants/omarchy-agent-resume.service"

# Initially inactive
! run_resume --active || fail "inactive before arming"
[[ $(run_resume status) == "Resume on next login is off." ]] || fail "status reports off when disarmed"
[[ $(run_resume status --json) == '{"armed":false}' ]] || fail "status --json reports armed:false when disarmed"
pass "reports disarmed state before arming"

# Arming agy writes 0600 JSON, installs unit with KillMode=process and env guards, and enables it
run_resume set --agent agy --session conv-123 --dir "$work_dir" --prompt "Check boot logs" >/dev/null
run_resume --active || fail "active after arming"
[[ -f $state_file && $(stat -c '%a' "$state_file") == "600" ]] || fail "state file exists with 0600 permissions"
grep -qxF "KillMode=process" "$unit_file" || fail "unit sets KillMode=process so launched app child survives oneshot exit"
grep -qxF "ConditionEnvironment=OMARCHY_PATH" "$unit_file" || fail "unit guards OMARCHY_PATH"
grep -qxF "ConditionEnvironment=WAYLAND_DISPLAY" "$unit_file" || fail "unit guards WAYLAND_DISPLAY"
grep -qxF -- "--user enable omarchy-agent-resume.service" "$systemctl_log" || fail "unit is enabled on set"

status_out=$(run_resume status)
[[ $status_out == *"agent:    agy"* && $status_out == *"session:  conv-123"* ]] ||
  fail "status prints armed metadata" "$status_out"
pass "set arms 0600 state and enables KillMode=process user systemd unit"

# Running disarms without calling daemon-reload (which would reset KillMode=process
# to control-group after removing the unit file) and waits for network under systemd
mkdir -p "$(dirname "$wants_link")"
ln -sf "$unit_file" "$wants_link"
: >"$systemctl_log"
rm -f "$nm_online_log"
runtime_dir="$test_tmp/runtime"
mkdir -p "$runtime_dir"
env -u CLAUDE_CONFIG_DIR -u CODEX_HOME -u GROK_HOME \
  -u OMARCHY_AGENT_CLAUDE_HOME -u OMARCHY_AGENT_CODEX_HOME -u OMARCHY_AGENT_GROK_HOME \
  INVOCATION_ID="test-systemd-invocation" \
  XDG_RUNTIME_DIR="$runtime_dir" \
  HOME="$test_home" \
  XDG_CONFIG_HOME="$test_home/.config" \
  XDG_STATE_HOME="$test_home/.local/state" \
  OMARCHY_PATH="$ROOT" \
  PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_TEST_SYSTEMCTL_LOG="$systemctl_log" \
  OMARCHY_TEST_TUI_LOG="$tui_log" \
  OMARCHY_TEST_NOTIFY_LOG="$notify_log" \
  OMARCHY_TEST_NM_ONLINE_LOG="$nm_online_log" \
  "$ROOT/bin/omarchy-agent-resume" run
! run_resume --active || fail "one-shot resume auto-disarms after run"
[[ ! -e $state_file && ! -L $wants_link ]] || fail "state and wants symlink are removed after run"
[[ -f $unit_file ]] || fail "unit definition stays available for reloads during resume"
[[ ! -s $systemctl_log ]] || fail "run must not call systemctl daemon-reload or disable while running" "$(cat "$systemctl_log")"
grep -qxF -- "-q -t 30" "$nm_online_log" || fail "run waits for network via nm-online under systemd" "$(cat "$nm_online_log" 2>/dev/null || true)"
tui_out=$(cat "$tui_log")
[[ $tui_out == *"PWD=$work_dir"* ]] || fail "run switches to saved working directory" "$tui_out"
[[ $tui_out == *"ARGS=--app-id=org.omarchy.agent --title=◆\\ Antigravity agy --dangerously-skip-permissions --conversation conv-123 --prompt-interactive Check\\ boot\\ logs "* ]] ||
  fail "run launches agy with exact conversation ID and prompt" "$tui_out"
pass "agy resume disarms without daemon-reload, waits for network under systemd, and launches in saved dir"

# Claude preserves explicit CLAUDE_CONFIG_DIR through omarchy-agent for uwsm launch
rm -f "$tui_log"
HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" XDG_STATE_HOME="$test_home/.local/state" \
  OMARCHY_PATH="$ROOT" PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_TEST_SYSTEMCTL_LOG="$systemctl_log" OMARCHY_TEST_TUI_LOG="$tui_log" \
  OMARCHY_TEST_NOTIFY_LOG="$notify_log" \
  CLAUDE_CONFIG_DIR="$test_home/.claude-work" \
  "$ROOT/bin/omarchy-agent-resume" set --agent claude --session sess-456 --dir "$work_dir" --prompt "Inspect crash" >/dev/null
run_resume run
! run_resume --active || fail "claude resume auto-disarms after run"
tui_out=$(cat "$tui_log")
[[ $tui_out == *"ARGS=--app-id=org.omarchy.agent env -u CLAUDE_CONFIG_DIR OMARCHY_AGENT_CLAUDE_HOME=$test_home/.claude-work CLAUDE_CONFIG_DIR=$test_home/.claude-work claude --permission-mode auto --resume sess-456 -- Inspect\\ crash "* ]] ||
  fail "claude resume carries CLAUDE_CONFIG_DIR and pin and passes --resume" "$tui_out"
pass "claude resume preserves account home and pin through uwsm launch"

# Main account (empty home) is preserved even if active account changes before login
rm -f "$tui_log"
OMARCHY_TEST_ACCOUNT_HOME="" run_resume set --agent codex --continue --dir "$work_dir" --prompt "Resume Main" >/dev/null
OMARCHY_TEST_ACCOUNT_HOME="$test_home/.codex-work" run_resume run
tui_out=$(cat "$tui_log")
[[ $tui_out == *"ARGS=--app-id=org.omarchy.agent env -u CODEX_HOME OMARCHY_AGENT_CODEX_HOME= codex --approve-for-me resume --last -- Resume\\ Main "* ]] ||
  fail "codex Main account stays pinned even after switching active account" "$tui_out"
pass "Main account is preserved across account switches before login"

# Missing saved directory aborts with error and notification instead of falling back to another dir
rm -f "$tui_log" "$notify_log"
missing_dir="$test_home/Work/ephemeral"
mkdir -p "$missing_dir"
run_resume set --agent agy --continue --dir "$missing_dir" --prompt "Do not run elsewhere" >/dev/null
rmdir "$missing_dir"
! run_resume run 2>/dev/null || fail "missing saved directory fails instead of substituting another directory"
[[ ! -e $tui_log ]] || fail "missing saved directory does not launch terminal"
grep -qF "$missing_dir" "$notify_log" || fail "missing saved directory notifies the user"
pass "missing saved directory aborts and notifies instead of opening wrong directory"

# Codex --continue with --prompt-file (multi-line) and idempotent off
prompt_file="$test_tmp/prompt.txt"
printf 'Line one\nLine two' >"$prompt_file"
run_resume set --agent codex --continue --dir "$work_dir" --prompt-file "$prompt_file" >/dev/null
status_out=$(run_resume status)
[[ $status_out == *$'  prompt:   Line one\n            Line two'* ]] ||
  fail "status indents multi-line prompts" "$status_out"
run_resume off >/dev/null
! run_resume --active || fail "off disarms state"
[[ ! -e $state_file && ! -e $unit_file ]] || fail "off removes state and unit"
run_resume off >/dev/null

# A thread on a local model comes back on that model
cat >"$mock_bin/omarchy-models" <<'SH'
#!/bin/bash
case $1 in
status)
  if [[ ${OMARCHY_TEST_NO_LAST_LOCAL:-false} == "true" ]]; then
    echo '{"models":{}}'
  else
    echo '{"last":"small","models":{"big":{"unit":"active","sub_state":"running"}}}'
  fi
  ;;
overlay) printf '%s\n' /overlays/pi.config omarchy-local "${3:-last}" ;;
esac
SH
chmod +x "$mock_bin/omarchy-models"
rm -f "$tui_log"
OMARCHY_TEST_DEFAULT_AGENT="" run_resume set --local-model big --continue --dir "$work_dir" >/dev/null ||
  fail "a local model needs no default agent"
[[ $(run_resume status) == *"agent:    pi"* ]] || fail "a local model resumes in pi"
OMARCHY_TEST_DEFAULT_AGENT="local" run_resume set --continue --dir "$work_dir" >/dev/null ||
  fail "default agent local resolves its model"
[[ $(run_resume status) == *"agent:    pi"* && $(run_resume status) == *"model:    small (local)"* ]] ||
  fail "default agent local records pi and the last local model" "$(run_resume status)"
mkdir -p "$test_home/.config/omarchy/defaults"
echo "big" >"$test_home/.config/omarchy/defaults/local-model"
OMARCHY_TEST_DEFAULT_AGENT="local" run_resume set --continue --dir "$work_dir" >/dev/null
[[ $(run_resume status) == *"model:    big (local)"* ]] ||
  fail "default agent local prefers the pinned local model" "$(run_resume status)"
rm -f "$test_home/.config/omarchy/defaults/local-model"
run_resume set --agent local --provider fireworks --continue --dir "$work_dir" >/dev/null
status_out=$(run_resume status)
[[ $status_out == *"agent:    opencode"* && $status_out == *"provider: fireworks"* && $status_out != *"(local)"* ]] ||
  fail "a provider overrides --agent local to opencode" "$status_out"
run_resume set --agent claude --local-model big --continue --dir "$work_dir" >/dev/null
status_out=$(run_resume status)
[[ $status_out == *"agent:    pi"* && $status_out == *"model:    big (local)"* ]] ||
  fail "a local model overrides --agent claude to pi" "$status_out"
run_resume set --agent pi --local-model big --continue --dir "$work_dir" >/dev/null
[[ $(run_resume status) == *"model:    big (local)"* ]] || fail "status shows the local model"
run_resume run
tui_out=$(cat "$tui_log")
[[ $tui_out == *"--provider omarchy-local --model big"* ]] ||
  fail "a local-model thread resumes on its model" "$tui_out"
pass "a thread on a local model resumes on that model"

# --every-login stays armed and enabled after it runs, until off
rm -f "$tui_log"
run_resume set --agent agy --continue --dir "$work_dir" --every-login >/dev/null
[[ -L $wants_link ]] || fail "set enables the systemd wants symlink"
run_resume run
[[ -f $tui_log ]] || fail "an every-login resume launches"
run_resume --active || fail "an every-login resume stays armed after it runs"
[[ -e $unit_file && -L $wants_link ]] || fail "an every-login resume keeps its unit and wants symlink"
run_resume off >/dev/null
! run_resume --active || fail "off disarms an every-login resume"
[[ ! -L $wants_link ]] || fail "off removes the wants symlink"
pass "every-login resume stays armed until off"

rm -f "$tui_log"
run_resume set --agent codex --continue --dir "$work_dir" --prompt-file "$prompt_file" >/dev/null
run_resume run
tui_out=$(cat "$tui_log")
[[ $tui_out == *"codex --approve-for-me resume --last -- \$'Line one\\nLine two' "* ]] ||
  fail "codex --continue passes --last and full prompt after --" "$tui_out"
pass "codex --continue passes multi-line --prompt-file and off is idempotent"

# Session/continue flags across pi, opencode, kilo, and Hermes
rm -f "$tui_log"
run_resume set --agent pi --session pi-1 --dir "$work_dir" --prompt "Check GPU" >/dev/null
run_resume run
[[ $(cat "$tui_log") == *"ARGS=--app-id=org.omarchy.agent pi --session pi-1 Check\\ GPU "* ]] ||
  fail "pi resume passes --session and prompt" "$(cat "$tui_log")"

rm -f "$tui_log"
run_resume set --agent opencode --continue --dir "$work_dir" --prompt "Check logs" >/dev/null
run_resume run
[[ $(cat "$tui_log") == *"ARGS=--app-id=org.omarchy.agent opencode --auto --continue --prompt Check\\ logs "* ]] ||
  fail "opencode --continue passes --continue and --prompt" "$(cat "$tui_log")"

rm -f "$tui_log"
run_resume set --agent kilo --session kl-1 --dir "$work_dir" --prompt "-leading-dash" >/dev/null
run_resume run
[[ $(cat "$tui_log") == *"ARGS=--app-id=org.omarchy.agent kilo --auto --session kl-1 --prompt=-leading-dash "* ]] ||
  fail "kilo resume passes --session and bound --prompt=" "$(cat "$tui_log")"

rm -f "$tui_log"
run_resume set --agent hermes --dir "$work_dir" --prompt "Verify audio" >/dev/null
run_resume run
[[ $(cat "$tui_log") == *"ARGS=--app-id=org.omarchy.agent env -u HERMES_SESSION_SOURCE hermes --profile default chat --yolo --tui --query=Verify\\ audio "* ]] ||
  fail "hermes opens fresh session through omarchy-agent" "$(cat "$tui_log")"
pass "pi, opencode, kilo, and hermes launch with exact flags through omarchy-agent"

mkdir -p "$test_home/.hermes/profiles/work"
touch "$test_home/.hermes/profiles/work/config.yaml"
printf 'work\n' >"$test_home/.hermes/active_profile"
run_resume set --agent hermes --session 's 1' --dir "$work_dir" --prompt '--profile other' >/dev/null
printf 'default\n' >"$test_home/.hermes/active_profile"
[[ $(run_resume status --json | jq -r '.profile') == "work" ]] || fail "pins the active Hermes profile when arming"
run_resume run
[[ $(<"$tui_log") == *"hermes --profile work chat --tui --resume=s\\ 1 --in=$work_dir --query=--profile\\ other "* ]] ||
  fail "Hermes resumes the pinned session in the saved workspace with one literal query" "$(<"$tui_log")"

run_resume set --agent hermes --session existing --provider custom --model lab/model >/dev/null
run_resume run
[[ $(<"$tui_log") == *"hermes --profile default chat --resume=existing " ]] ||
  fail "a named session keeps its own launch policy and directory unless specified" "$(<"$tui_log")"

run_resume set --agent hermes --profile work --provider custom --model lab/model --dir "$work_dir" >/dev/null
[[ $(run_resume status) == *"profile:  work"*"model:    lab/model"*"provider: custom"* ]] || fail "status names the Hermes route"
run_resume run
[[ $(<"$tui_log") == *"PWD=$work_dir"*"hermes --profile work chat --yolo --provider=custom --model=lab/model " ]] ||
  fail "a fresh login chat uses the requested route" "$(<"$tui_log")"

run_resume set --agent hermes --profile work --provider custom --model lab/model --continue --dir "$work_dir" --every-login >/dev/null
run_resume status --json | jq -e '.profile == "work" and .provider == "" and .model == ""' >/dev/null ||
  fail "a continued chat does not advertise new-session overrides"
python3 -I - "$test_home/.hermes/profiles/work/state.db" "$work_dir" <<'PY'
import sqlite3, sys

with sqlite3.connect(sys.argv[1]) as db:
    db.execute('CREATE TABLE sessions(id, cwd, source, message_count, started_at, last_activity_at)')
    db.execute('CREATE TABLE messages(session_id, timestamp)')
    db.execute("INSERT INTO sessions VALUES ('other', ?, 'tui', 3, 1900000001, NULL)", (sys.argv[2] + '2',))
    db.execute("INSERT INTO sessions VALUES ('saved', ?, 'cli', 1, 1900000000, NULL)", (sys.argv[2],))
PY
run_resume run
[[ $(<"$tui_log") == *"hermes --profile work chat --resume=saved --in=$work_dir "* ]] ||
  fail "Hermes continues in the saved workspace without opening OpenCode" "$(<"$tui_log")"
for latest in latest ' Latest '; do
  (cd "$work_dir" && run_resume set --agent hermes --profile work --session "$latest" >/dev/null)
  jq -e --arg dir "$work_dir" '.dir == $dir and .continue_last and .session == ""' "$state_file" >/dev/null ||
    fail "Hermes latest saves the arming directory as a continuation"
  : >"$tui_log"
  run_resume run
  [[ $(<"$tui_log") == *"PWD=$work_dir"*"hermes --profile work chat --resume=saved --in=$work_dir "* ]] ||
    fail "Hermes latest reopens the saved project from a different directory"
done
(cd "$test_home" && run_resume set --agent hermes --session latest >/dev/null)
jq -e --arg home "$test_home" '.dir == $home' "$state_file" >/dev/null || fail "Hermes does not replace home with Work"
jq '.session = "latest" | .continue_last = false | .dir = ""' "$state_file" >"$state_file.old"
mv "$state_file.old" "$state_file"
: >"$tui_log"
! run_resume run 2>/dev/null || fail "rejects a legacy Hermes latest record with no folder"
[[ ! -s $tui_log ]] || fail "does not open a fallback chat at login"
run_resume set --agent hermes --profile work --continue --dir "$work_dir" --every-login >/dev/null
! run_resume set --agent hermes --profile absent --continue 2>/dev/null || fail "does not arm a missing profile"
! run_resume set --agent pi --profile work 2>/dev/null || fail "does not drop a Hermes profile on another agent"
run_resume --active || fail "invalid Hermes route leaves the previous arming intact"
run_resume off >/dev/null
pass "Hermes login resumes keep the profile and workspace and leave the route to the session"

# Validation rejects bad agent/flags and preserves earlier arming if systemctl enable fails
! run_resume set --agent cluade --prompt "bad" 2>/dev/null || fail "rejects unknown agent name at set time"
! run_resume set --session a --continue 2>/dev/null || fail "rejects --session with --continue"
! run_resume set --prompt "a" --prompt-file "$prompt_file" 2>/dev/null || fail "rejects --prompt with --prompt-file"
! run_resume set --agent muse --session s1 --prompt "bad" 2>/dev/null || fail "rejects --session for unsupported harness"

run_resume set --agent agy --session keep-me --dir "$work_dir" --prompt "Keep this" >/dev/null
! OMARCHY_TEST_SYSTEMCTL_FAIL=true run_resume set --agent claude --prompt "fail" 2>/dev/null || fail "fails when systemctl enable fails"
run_resume --active || fail "previous arming survives failed re-arm"
[[ $(jq -r '.session' "$state_file") == "keep-me" ]] || fail "previous state is untouched on failed re-arm"
run_resume off >/dev/null
! OMARCHY_TEST_SYSTEMCTL_FAIL=true run_resume set --agent agy --prompt "fail" 2>/dev/null || fail "fails when initial systemctl enable fails"
[[ ! -e $state_file && ! -e $unit_file ]] || fail "cleans up unit if initial systemctl enable fails"
pass "validates agent and flags at set time and preserves prior state on systemctl failure"

# GUI resume: auto mode follows launch-modes.json (defaulting to GUI when no CLI-only flags),
# --gui forces desktop app with fallback to CLI on exit 3, and --cli forces terminal.
desktop_log="$test_tmp/desktop.log"
cat >"$mock_bin/omarchy-agent-desktop" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$OMARCHY_TEST_DESKTOP_LOG"
exit "${OMARCHY_TEST_DESKTOP_RC:-0}"
SH
chmod +x "$mock_bin/omarchy-agent-desktop"

# A pinned Hermes profile is not a desktop account, even with the GUI default.
rm -f "$tui_log" "$desktop_log"
run_resume set --agent hermes --profile work --dir "$work_dir" --prompt "Profile prompt" >/dev/null
! run_resume set --agent hermes --gui --profile work 2>/dev/null || fail "rejects a desktop launch that would drop a Hermes profile"
! run_resume set --agent hermes --gui --model lab/model 2>/dev/null || fail "rejects a desktop launch that would drop a Hermes model"
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $desktop_log && $(<"$tui_log") == *"hermes --profile work chat --yolo --tui --query=Profile\\ prompt "* ]] ||
  fail "desktop preference cannot override a pinned Hermes profile"
pass "keeps Hermes profile launches separate from GUI account selection"

# A desktop app cannot receive a CLI profile or a custom Hermes root.
mkdir -p "$test_home/custom"
missed=()
for route in work custom default; do
  rm -f "$desktop_log" "$tui_log"
  printf 'default\n' >"$test_home/.hermes/active_profile"
  case $route in
    work) printf 'work\n' >"$test_home/.hermes/active_profile" ;;
    custom) export HERMES_HOME="$test_home/custom" ;;
  esac
  run_resume set --agent hermes --gui --dir "$work_dir" >/dev/null
  unset HERMES_HOME
  if [[ $route == "work" ]]; then
    printf 'default\n' >"$test_home/.hermes/active_profile"
  else
    printf 'work\n' >"$test_home/.hermes/active_profile"
  fi
  OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
  case $route in
    work) expected="hermes --profile work chat --yolo " ;;
    custom) expected="HERMES_HOME=$test_home/custom env -u HERMES_SESSION_SOURCE hermes --profile default chat --yolo " ;;
    default) expected="hermes --profile default chat --yolo " ;;
  esac
  [[ ! -e $desktop_log && -f $tui_log && $(<"$tui_log") == *"$expected" ]] || missed+=("$route")
done
(( ${#missed[@]} == 0 )) || fail "GUI resume loses the saved Hermes route: ${missed[*]}"
printf 'default\n' >"$test_home/.hermes/active_profile"
rm -f "$desktop_log" "$tui_log"
run_resume set --agent hermes --gui --dir "$work_dir" >/dev/null
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $tui_log && $(<"$desktop_log") == "hermes --dir $work_dir" ]] || fail "ordinary Hermes GUI resume still opens the desktop"
pass "Hermes GUI resume keeps the original profile and home across login changes"

rm -f "$mock_bin/omarchy-agent-account-home"
accounts="$test_home/.local/state/omarchy/agents/accounts"
mkdir -p "$accounts"
claude_registry() {
  jq -n --arg home "$test_home/.claude-work" --arg active "$1" --arg seated "$2" \
    '{active:$active,seated:$seated,accounts:[{id:"main",primary:true},{id:"work",home:$home}]}' >"$accounts/claude.json"
}

rm -f "$tui_log" "$desktop_log"
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume set --agent agy --dir "$work_dir" --prompt "Verify boot" >/dev/null
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $tui_log && $(cat "$desktop_log") == "agy --account main --dir $work_dir --prompt Verify boot" ]] ||
  fail "auto mode without session flags opens desktop GUI app for saved account by default" "desktop=$(cat "$desktop_log" 2>/dev/null || true) tui=$(cat "$tui_log" 2>/dev/null || true)"

# Auto mode respects launch-modes.json when user prefers CLI
printf '{"agy/main":"cli"}\n' >"$test_home/.local/state/omarchy/agents/launch-modes.json"
rm -f "$tui_log" "$desktop_log"
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume set --agent agy --dir "$work_dir" --prompt "Stay in terminal" >/dev/null
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $desktop_log && $(cat "$tui_log") == *"agy --dangerously-skip-permissions --prompt-interactive Stay\\ in\\ terminal "* ]] ||
  fail "auto mode respects saved CLI launch preference" "desktop=$(cat "$desktop_log" 2>/dev/null || true) tui=$(cat "$tui_log" 2>/dev/null || true)"

# Explicit --gui overrides saved CLI preference and passes --account, --dir, and --prompt to desktop app
rm -f "$tui_log" "$desktop_log"
run_resume set --agent agy --gui --dir "$work_dir" --prompt "Open Antigravity GUI" >/dev/null
status_out=$(run_resume status)
[[ $status_out == *"mode:     gui"* ]] || fail "status prints explicit gui mode" "$status_out"
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $tui_log && $(cat "$desktop_log") == "agy --account main --dir $work_dir --prompt Open Antigravity GUI" ]] ||
  fail "--gui launches omarchy-agent-desktop even when saved preference is cli" "desktop=$(cat "$desktop_log" 2>/dev/null || true)"

# Account switch before login preserves saved account and its launch preference in both auto and --gui modes
printf '{"claude/work":"gui","claude/main":"cli"}\n' >"$test_home/.local/state/omarchy/agents/launch-modes.json"
rm -f "$tui_log" "$desktop_log"
claude_registry work main
run_resume set --agent claude --dir "$work_dir" --prompt "Work prompt" >/dev/null
claude_registry main main
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $tui_log && $(cat "$desktop_log") == "claude --account work --dir $work_dir --prompt Work prompt" ]] ||
  fail "auto mode preserves saved work account and its GUI preference across account switch" "desktop=$(cat "$desktop_log" 2>/dev/null || true) tui=$(cat "$tui_log" 2>/dev/null || true)"

printf '{"claude/work":"cli","claude/main":"gui"}\n' >"$test_home/.local/state/omarchy/agents/launch-modes.json"
rm -f "$tui_log" "$desktop_log"
claude_registry work main
run_resume set --agent claude --dir "$work_dir" --prompt "Work CLI prompt" >/dev/null
claude_registry main main
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $desktop_log && $(cat "$tui_log") == *"CLAUDE_CONFIG_DIR=$test_home/.claude-work claude --permission-mode auto -- Work\\ CLI\\ prompt "* ]] ||
  fail "auto mode preserves saved work account CLI preference even after switching to GUI main" "desktop=$(cat "$desktop_log" 2>/dev/null || true) tui=$(cat "$tui_log" 2>/dev/null || true)"

rm -f "$tui_log" "$desktop_log"
HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" XDG_STATE_HOME="$test_home/.local/state" \
  OMARCHY_PATH="$ROOT" PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_TEST_SYSTEMCTL_LOG="$systemctl_log" OMARCHY_TEST_TUI_LOG="$tui_log" \
  OMARCHY_TEST_NOTIFY_LOG="$notify_log" OMARCHY_TEST_DESKTOP_LOG="$desktop_log" \
  CLAUDE_CONFIG_DIR="$test_home/.claude-work" \
  "$ROOT/bin/omarchy-agent-resume" set --agent claude --gui --dir "$work_dir" --prompt "Explicit env work GUI" >/dev/null
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $tui_log && $(cat "$desktop_log") == "claude --account work --dir $work_dir --prompt Explicit env work GUI" ]] ||
  fail "--gui resolves explicit CLAUDE_CONFIG_DIR to saved work account ID" "desktop=$(cat "$desktop_log" 2>/dev/null || true)"

# Explicit --gui falls back to CLI when desktop app exits 3 (unavailable)
rm -f "$tui_log" "$desktop_log"
run_resume set --agent agy --gui --dir "$work_dir" --prompt "Fallback to CLI" >/dev/null
jq -n --arg home "$accounts/agy/work" '{active:"work",seated:"work",accounts:[{id:"main",primary:true},{id:"work",home:$home}]}' >"$accounts/agy.json"
cat >"$mock_bin/omarchy-agent-account-use" <<'SH'
#!/bin/bash
echo "$@" >"$HOME/switch"
SH
chmod +x "$mock_bin/omarchy-agent-account-use"
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" OMARCHY_TEST_DESKTOP_RC=3 run_resume run
[[ $(cat "$test_home/switch") == "agy main" ]] || fail "CLI fallback restores the armed Gemini account"
[[ $(cat "$tui_log") == *"agy --dangerously-skip-permissions --prompt-interactive Fallback\\ to\\ CLI "* ]] ||
  fail "--gui falls back to CLI when omarchy-agent-desktop exits 3" "$(cat "$tui_log" 2>/dev/null || true)"

# Explicit --cli overrides default GUI preference
rm -f "$test_home/.local/state/omarchy/agents/launch-modes.json" "$tui_log" "$desktop_log"
run_resume set --agent agy --cli --dir "$work_dir" --prompt "Force terminal" >/dev/null
jq '(.active, .seated) = "main"' "$accounts/agy.json" >"$test_tmp/switched"
mv "$test_tmp/switched" "$accounts/agy.json"
status_out=$(run_resume status)
[[ $status_out == *"mode:     cli"* ]] || fail "status prints explicit cli mode" "$status_out"
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $desktop_log && $(cat "$tui_log") == *"agy --dangerously-skip-permissions --prompt-interactive Force\\ terminal "* ]] ||
  fail "--cli forces terminal launch even when default preference is gui" "desktop=$(cat "$desktop_log" 2>/dev/null || true)"
[[ $(cat "$test_home/switch") == "agy work" ]] || fail "--cli restores the armed Gemini account"

# Main terminal pin (OMARCHY_AGENT_CLAUDE_HOME="") stays pinned to main even after switching active account to work
printf '{"claude/work":"cli","claude/main":"gui"}\n' >"$test_home/.local/state/omarchy/agents/launch-modes.json"
rm -f "$tui_log" "$desktop_log"
claude_registry work main
HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" XDG_STATE_HOME="$test_home/.local/state" \
  OMARCHY_PATH="$ROOT" PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_TEST_SYSTEMCTL_LOG="$systemctl_log" OMARCHY_TEST_TUI_LOG="$tui_log" \
  OMARCHY_TEST_NOTIFY_LOG="$notify_log" OMARCHY_TEST_DESKTOP_LOG="$desktop_log" \
  OMARCHY_AGENT_CLAUDE_HOME="" \
  "$ROOT/bin/omarchy-agent-resume" set --agent claude --dir "$work_dir" --prompt "Pinned main GUI" >/dev/null
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $tui_log && $(cat "$desktop_log") == "claude --account main --dir $work_dir --prompt Pinned main GUI" ]] ||
  fail "OMARCHY_AGENT_CLAUDE_HOME='' pins main account instead of active work account" "desktop=$(cat "$desktop_log" 2>/dev/null || true)"

# Rejects invalid --gui flag combinations
! run_resume set --agent agy --gui --cli --prompt "bad" 2>/dev/null || fail "rejects --gui with --cli"
! run_resume set --agent agy --gui --session conv-1 --prompt "bad" 2>/dev/null || fail "rejects --gui with --session"
! run_resume set --agent agy --gui --continue --prompt "bad" 2>/dev/null || fail "rejects --gui with --continue"
! run_resume set --gui --local-model big --prompt "bad" 2>/dev/null || fail "rejects --gui with --local-model"
! run_resume set --agent local --gui --prompt "bad" 2>/dev/null || fail "rejects --agent local with --gui"
! OMARCHY_TEST_NO_LAST_LOCAL=true run_resume set --agent local --gui --prompt "bad" 2>/dev/null ||
  fail "rejects --agent local with --gui even when no last local model is configured"
! run_resume set --gui --provider fireworks --prompt "bad" 2>/dev/null || fail "rejects --gui with --provider"
! HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" XDG_STATE_HOME="$test_home/.local/state" \
  OMARCHY_PATH="$ROOT" PATH="$mock_bin:$ROOT/bin:$PATH" \
  OMARCHY_TEST_SYSTEMCTL_LOG="$systemctl_log" CLAUDE_CONFIG_DIR="$test_home/.claude-unregistered" \
  "$ROOT/bin/omarchy-agent-resume" set --agent claude --gui --prompt "bad" 2>/dev/null ||
  fail "rejects --gui with unregistered custom CLAUDE_CONFIG_DIR"
pass "supports GUI resume via --gui and launch-modes preference with saved account pinning and CLI fallback"

# Exercise the registry itself. An empty Claude pin follows whoever occupies ~/.claude.
rm -f "$desktop_log" "$tui_log"
claude_registry work work
HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" XDG_STATE_HOME="$test_home/.local/state" \
  OMARCHY_PATH="$ROOT" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_SYSTEMCTL_LOG="$systemctl_log" \
  OMARCHY_AGENT_CLAUDE_HOME="" "$ROOT/bin/omarchy-agent-resume" set --agent claude --gui --dir "$work_dir" --prompt "Seated Work" >/dev/null
claude_registry main work
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $tui_log && $(cat "$desktop_log") == "claude --account work --dir $work_dir --prompt Seated Work" ]] || fail "empty pin follows the seated Claude account" "$(cat "$desktop_log")"

jq -n --arg home "$accounts/codex/work" '{active:"work",accounts:[{id:"main",primary:true},{id:"work",home:$home}]}' >"$accounts/codex.json"
run_resume set --agent codex --dir "$work_dir" --prompt "Renamed" >/dev/null
HOME="$test_home" XDG_STATE_HOME="$test_home/.local/state" omarchy-agent-account-state rename codex work Office >/dev/null
jq --arg home "$accounts/codex/new" '.active = "work" | .accounts += [{id:"work",home:$home}]' "$accounts/codex.json" >"$test_tmp/renamed"
mv "$test_tmp/renamed" "$accounts/codex.json"
printf '{"codex/office":"gui","codex/work":"cli"}\n' >"$test_home/.local/state/omarchy/agents/launch-modes.json"
rm -f "$desktop_log" "$tui_log"
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $tui_log && $(cat "$desktop_log") == "codex --account office --dir $work_dir --prompt Renamed" ]] || fail "desktop resume follows a renamed account" "$(cat "$desktop_log")"

rm -f "$desktop_log"
printf '%s\n' '{"agent":"codex","account_env_name":"CODEX_HOME","account_env_value":"","prompt":"Old Main"}' >"$state_file"
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $desktop_log && $(cat "$tui_log") == *"OMARCHY_AGENT_CODEX_HOME= codex "* ]] || fail "pre-upgrade state keeps its CLI account"
# Explicit CLAUDE_CONFIG_DIR="$HOME/.claude" override stays explicit instead of
# collapsing to an empty pin (which would switch Claude to $HOME/.claude.json).
rm -f "$desktop_log" "$tui_log"
claude_registry main main
HOME="$test_home" XDG_CONFIG_HOME="$test_home/.config" XDG_STATE_HOME="$test_home/.local/state" \
  OMARCHY_PATH="$ROOT" PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_TEST_SYSTEMCTL_LOG="$systemctl_log" \
  CLAUDE_CONFIG_DIR="$test_home/.claude" "$ROOT/bin/omarchy-agent-resume" set --agent claude --cli --dir "$work_dir" --prompt "Explicit default dir" >/dev/null
OMARCHY_TEST_DESKTOP_LOG="$desktop_log" run_resume run
[[ ! -e $desktop_log && $(cat "$tui_log") == *"CLAUDE_CONFIG_DIR=$test_home/.claude claude "* ]] ||
  fail "explicit CLAUDE_CONFIG_DIR=\$HOME/.claude stays explicit on resume" "$(cat "$tui_log" 2>/dev/null || true)"

pass "resume follows the seated and renamed accounts and preserves legacy CLI state"
