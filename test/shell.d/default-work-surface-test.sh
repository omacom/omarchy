#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
test_home="$test_tmp/home"
calls="$test_tmp/calls"
mkdir -p "$mock_bin" "$test_home/Work"

export HOME=$test_home
export PATH="$mock_bin:$ROOT/bin:$PATH"
export OMARCHY_TEST_CALLS=$calls
export OMARCHY_TEST_STATE=$test_tmp/state
# T3 Code's CLI is looked up under T3CODE_HOME, so an inherited one would reach
# the T3 Code of whoever runs the tests.
export T3CODE_HOME=$test_home/.t3

# Each stand-in writes one line, its name and arguments joined by "|", so a
# path with spaces in it reads back whole.
stub() {
  printf '#!/bin/bash\n(IFS="|"; printf "%%s|%%s\\n" "${0##*/}" "$*") >>"$OMARCHY_TEST_CALLS"\n%s\n' "$2" >"$mock_bin/$1"
  chmod +x "$mock_bin/$1"
}

# Waits are real but short.
stub sleep '/usr/bin/sleep 0.02'
stub omarchy-notification-send ''
stub omarchy-default-agent 'echo "${OMARCHY_TEST_DEFAULT_AGENT-claude}"'
# The agent's terminal stays open, as a real one does, unless it fails.
stub omarchy-agent 'echo "cwd=$PWD" >>"$OMARCHY_TEST_CALLS"; [[ ${OMARCHY_TEST_FAIL:-} == "agent" ]] && exit 1; /usr/bin/sleep 5'
stub omarchy-launch-terminal-herdr '[[ ${OMARCHY_TEST_FAIL:-} == "herdr" ]] && exit 1; [[ ${OMARCHY_TEST_FAIL:-} == "herdr-ready" ]] && { /usr/bin/sleep 0.05; exit 23; }; touch "$OMARCHY_TEST_STATE.herdr"'
# Starting T3 Code writes its CLI on the first launch, as the real app does.
stub setsid 'mkdir -p "$T3CODE_HOME/bin"; cp "$OMARCHY_TEST_STATE.t3cli" "$T3CODE_HOME/bin/t3"'
stub xdg-open ''

# herdr answers once its window has started. Its panes report where each shell
# is now, which moves when someone runs cd, so the test sets them.
cat >"$mock_bin/herdr" <<'SH'
#!/bin/bash
case "$1 $2" in
"workspace list")
  [[ -e $OMARCHY_TEST_STATE.herdr || ${OMARCHY_TEST_HERDR_READY:-false} == "true" ]] || exit 1
  echo "{\"result\":{\"workspaces\":${OMARCHY_TEST_WORKSPACES:-[]}}}"
  ;;
"pane list")
  [[ ${OMARCHY_TEST_FAIL:-} == "panes" ]] && { echo "pane list broke" >&2; exit 19; }
  echo "{\"result\":{\"panes\":${OMARCHY_TEST_PANES:-[]}}}"
  ;;
*)
  (IFS="|"; printf 'herdr|%s\n' "$*") >>"$OMARCHY_TEST_CALLS"
  if [[ ${OMARCHY_TEST_FAIL:-} == "open" ]]; then
    echo "no such workspace" >&2
    exit 19
  fi
  ;;
esac
SH
chmod +x "$mock_bin/herdr"

# T3 Code's CLI fails, printing its reason on stdout as the real one does, until
# the app answers after OMARCHY_TEST_T3_DELAY calls, or never.
cat >"$OMARCHY_TEST_STATE.t3cli" <<'SH'
#!/bin/bash
count=$(cat "$OMARCHY_TEST_STATE.t3" 2>/dev/null || echo 0)
echo $((count + 1)) >"$OMARCHY_TEST_STATE.t3"
if [[ ${OMARCHY_TEST_T3_DELAY:-0} == "never" ]] || ((count < ${OMARCHY_TEST_T3_DELAY:-0})); then
  echo "ERROR: DesktopAppUnreachableError: Could not reach the T3 Code desktop app."
  exit 1
fi
(IFS="|"; printf 't3|%s\n' "$*") >>"$OMARCHY_TEST_CALLS"
# A thread starts on the message read from stdin and prints its id as JSON.
if [[ "$1 $2" == "thread start" ]]; then
  printf 'message=%s\n' "$(cat)" >>"$OMARCHY_TEST_CALLS"
  if [[ ${OMARCHY_TEST_FAIL:-} == "thread" ]]; then
    echo "No project contains $4." >&2
    exit 1
  fi
  echo '{"threadId":"thread-7","projectId":"project-3","runId":"run-1"}'
fi
SH
chmod +x "$OMARCHY_TEST_STATE.t3cli"

reset() {
  : >"$calls"
  rm -f "$OMARCHY_TEST_STATE.herdr" "$OMARCHY_TEST_STATE.t3"
}

# Background launches can land a moment after the command under test returns.
assert_called() {
  local attempt
  for ((attempt = 0; attempt < 40; attempt++)); do
    grep -qxF -- "$2" "$calls" && return 0
    /usr/bin/sleep 0.05
  done
  fail "$1" "wanted: $2"$'\n'"got:"$'\n'"$(cat "$calls")"
}

assert_not_called() {
  ! grep -q -- "$2" "$calls" || fail "$1" "did not want: $2"$'\n'"got:"$'\n'"$(cat "$calls")"
}

alpha="$test_home/Work/alpha"
beta="$test_home/Work/beta"
spaced="$test_home/Work/my project"
mkdir -p "$alpha" "$beta/src" "$spaced"

# Choosing.
[[ -z $(omarchy-default-work-surface) ]] || fail "an unset surface reads back as nothing"
mkdir -p "$test_tmp/cwd/omarchy-launch-work-surface-x"
printf '#!/bin/bash\n' >"$test_tmp/cwd/omarchy-launch-work-surface-x/evil"
chmod +x "$test_tmp/cwd/omarchy-launch-work-surface-x/evil"
for id in bogus "x/evil" ""; do
  if (cd "$test_tmp/cwd" && omarchy-default-work-surface "$id" >/dev/null 2>&1); then
    fail "the id '$id' is refused"
  fi
done
[[ -z $(omarchy-default-work-surface) ]] || fail "a refused id writes nothing"
pass "unset reads back as nothing, and an id with no launcher or naming a path is refused"

# Calling.
for args in "--promt=x" "--promt x $alpha" "$alpha $beta" "-- $alpha $beta" "--prompt" "--dir"; do
  status=0
  # shellcheck disable=SC2086 # each case is split into its arguments on purpose
  omarchy-launch-work-surface $args 2>/dev/null || status=$?
  ((status == 2)) || fail "'$args' is a usage error" "status $status"
done
pass "an unknown flag, a second folder or a flag missing its value is a usage error"

# The terminal, when nothing is chosen.
reset
start=$EPOCHREALTIME
omarchy-launch-work-surface --prompt "Fix the tests" -- "$spaced"
elapsed=$(awk -v a="$start" -v b="$EPOCHREALTIME" 'BEGIN { print int(b - a) }')
((elapsed < 3)) || fail "the launcher returns while the agent's terminal stays open" "took ${elapsed}s"
assert_called "the agent gets the prompt, and keeps the folder even when it is home" "omarchy-agent|--pick|--here|--prompt|Fix the tests"
assert_called "the agent starts in the project" "cwd=$spaced"
pass "the default agent opens in the project with the prompt, and the launcher returns while it runs"

if output=$(OMARCHY_TEST_FAIL=agent omarchy-launch-work-surface "$alpha" 2>&1); then
  fail "an agent terminal that fails to start fails the launch"
fi
[[ $output == *"didn't start"* ]] || fail "it says the terminal didn't start" "$output"
if output=$(OMARCHY_TEST_DEFAULT_AGENT="" omarchy-launch-work-surface "$alpha" 2>&1); then
  fail "with no default agent the launch fails"
fi
[[ $output == *"No default agent yet"* ]] || fail "it says to choose an agent" "$output"
pass "a terminal that fails, or no default agent yet, is reported rather than counted as opened"

# An outside surface.
cat >"$mock_bin/omarchy-launch-work-surface-demo" <<'SH'
#!/bin/bash
printf 'demo|%s|prompt=%s\n' "$1" "${OMARCHY_WORK_SURFACE_PROMPT:-}" >>"$OMARCHY_TEST_CALLS"
echo "opened $1"
exit "${OMARCHY_TEST_DEMO_STATUS:-0}"
SH
chmod +x "$mock_bin/omarchy-launch-work-surface-demo"
omarchy-default-work-surface demo
reset
stdout=$(omarchy-launch-work-surface --prompt "Ship it" "$spaced" 2>/dev/null)
assert_called "an outside surface gets the folder and the prompt" "demo|$spaced|prompt=Ship it"
[[ -z $stdout ]] || fail "what an outside launcher prints stays off stdout" "$stdout"
status=0
OMARCHY_TEST_DEMO_STATUS=7 omarchy-launch-work-surface "$alpha" >/dev/null 2>&1 || status=$?
((status == 1)) || fail "an outside launcher that fails is a failure to open" "status $status"
rm "$mock_bin/omarchy-launch-work-surface-demo"
if output=$(omarchy-launch-work-surface "$alpha" 2>&1); then
  fail "a chosen surface whose launcher was removed fails"
fi
[[ $output == *"'demo' has no launcher"* ]] || fail "it names the missing surface" "$output"
pass "an outside surface gets the folder and prompt, keeps to the contract, and a removed one is named"

# Herdr.
omarchy-default-work-surface herdr

reset
# A directory may be absent (or null) when Herdr cannot read a pane's cwd.
# Unrelated panes with unknown directories must not prevent finding this one.
export OMARCHY_TEST_PANES="[{\"workspace_id\":\"w2\"},{\"cwd\":null,\"workspace_id\":\"w3\"},{\"cwd\":\"$beta/src\",\"workspace_id\":\"w9\"},{\"cwd\":\"/elsewhere\",\"workspace_id\":\"w4\"}]"
omarchy-launch-work-surface "$beta"
assert_called "a project whose shell moved into a subfolder is still found" "herdr|workspace|focus|w9"
assert_not_called "it is not opened twice" "workspace|create"

reset
export OMARCHY_TEST_PANES="[{\"cwd\":\"$alpha\",\"workspace_id\":\"w4\"},{\"cwd\":\"$alpha\",\"workspace_id\":\"w7\"},{\"cwd\":\"$alpha/x\",\"workspace_id\":\"w7\"}]"
omarchy-launch-work-surface "$alpha"
assert_called "the workspace with most panes in the project wins" "herdr|workspace|focus|w7"

reset
export OMARCHY_TEST_PANES="[{\"cwd\":\"$alpha\",\"workspace_id\":\"w2\"},{\"cwd\":\"$alpha/src\",\"workspace_id\":\"w5\"}]"
export OMARCHY_TEST_WORKSPACES="[{\"workspace_id\":\"w2\",\"label\":\"other\"},{\"workspace_id\":\"w5\",\"label\":\"alpha\"}]"
omarchy-launch-work-surface "$alpha"
assert_called "on a tie, the workspace named after the project wins" "herdr|workspace|focus|w5"
unset OMARCHY_TEST_WORKSPACES

reset
export OMARCHY_TEST_PANES="[{\"cwd\":\"$test_home/Work/alphabet\",\"workspace_id\":\"w3\"}]"
omarchy-launch-work-surface "$alpha"
assert_called "a folder that only starts with the name is another project" \
  "herdr|workspace|create|--cwd|$alpha|--label|alpha|--focus"
pass "herdr finds an open project by where its shells are, subfolders included"

reset
if output=$(OMARCHY_TEST_FAIL=panes omarchy-launch-work-surface "$beta" 2>&1); then
  fail "a failed pane lookup fails the launch"
fi
[[ $output == *"pane list broke"* ]] || fail "it says why" "$output"
assert_not_called "a failed lookup creates nothing" "workspace|create"
reset
if output=$(OMARCHY_TEST_FAIL=herdr omarchy-launch-work-surface "$beta" 2>&1); then
  fail "a herdr window that fails to start fails the launch"
fi
[[ $output == *"Herdr didn't start."* ]] || fail "it says herdr didn't start" "$output"
# A persistent server can already answer while its window fails to open.
reset
if output=$(OMARCHY_TEST_FAIL=herdr-ready OMARCHY_TEST_HERDR_READY=true omarchy-launch-work-surface "$beta" 2>&1); then
  fail "a ready server does not hide a window launch failure"
fi
[[ $output == *"Herdr didn't start."* ]] || fail "it says the window failed" "$output"
assert_not_called "a failed window does not focus or create a project" 'herdr|workspace|'
reset
export OMARCHY_TEST_PANES="[{\"cwd\":\"$beta\",\"workspace_id\":\"w9\"}]"
status=0
output=$(OMARCHY_TEST_FAIL=open omarchy-launch-work-surface "$beta" 2>&1) || status=$?
((status == 1)) || fail "a focus herdr refuses is a failure to open" "status $status"
[[ $output == *"no such workspace"* ]] || fail "it passes on herdr's reason" "$output"
pass "a failed lookup, a herdr that won't start, or a focus it refuses stops with the reason"

# T3 Code.
mkdir -p "$test_home/.local/share/t3code"
touch "$test_home/.local/share/t3code/T3-Code.AppImage"
omarchy-default-work-surface t3code

reset
OMARCHY_TEST_T3_DELAY=2 omarchy-launch-work-surface "$alpha"
assert_called "T3 Code is started" "setsid|uwsm-app|--|gtk-launch|t3code"
assert_called "the project reaches T3 Code once its CLI appears" "t3|app|$alpha"
pass "on T3 Code's first launch the project still reaches the app"

reset
if output=$(OMARCHY_TEST_T3_DELAY=never omarchy-launch-work-surface "$alpha" 2>&1); then
  fail "T3 Code gives up when the app never answers"
fi
[[ $output == *"DesktopAppUnreachableError"* ]] || fail "it passes on T3's own reason" "$output"
pass "a T3 Code that never answers fails with T3's own reason"

# A prompt starts a thread of its own, and the window moves to it.
reset
mkdir -p "$T3CODE_HOME/userdata"
echo "env-1" >"$T3CODE_HOME/userdata/environment-id"
status=0
output=$(omarchy-launch-work-surface --prompt "Why did it crash?" "$spaced" 2>&1) || status=$?
((status == 0)) || fail "a prompt sent to T3 Code is an open" "status $status: $output"
assert_called "the folder opens first" "t3|app|$spaced"
assert_called "the agent starts in the folder" "t3|thread|start|--json|$spaced|-"
assert_called "the prompt reaches it whole" "message=Why did it crash?"
assert_called "the window moves to the agent's thread" "xdg-open|t3code://threads/env-1/thread-7"
[[ -z $output ]] || fail "a prompt that arrives says nothing" "$output"
pass "T3 Code starts the agent on the prompt and shows its thread"

reset
omarchy-launch-work-surface "$alpha"
assert_not_called "no prompt starts no thread" "thread|start"
assert_not_called "no prompt moves no window" "xdg-open"
pass "T3 Code without a prompt only opens the folder"

reset
rm "$T3CODE_HOME/userdata/environment-id"
status=0
output=$(omarchy-launch-work-surface --prompt "Why did it crash?" "$alpha" 2>&1) || status=$?
((status == 0)) || fail "a running agent is an open, even when its window can't be moved" "status $status"
assert_not_called "no environment id moves no window" "xdg-open"
[[ $output == *"thread-7"* ]] || fail "it names the thread to open" "$output"
pass "without T3's environment id the agent still runs, and its thread is named"

reset
status=0
output=$(OMARCHY_TEST_FAIL=thread omarchy-launch-work-surface --prompt "Why did it crash?" "$alpha" 2>&1) || status=$?
((status == 1)) || fail "a prompt T3 Code refuses is a failure" "status $status"
[[ $output == *"No project contains"* ]] || fail "it passes on T3's reason" "$output"
pass "a prompt T3 Code won't start fails with T3's own reason"
