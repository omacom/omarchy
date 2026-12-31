#!/bin/bash

set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export HOME="$test_tmp/home" XDG_CONFIG_HOME="$test_tmp/config" OMARCHY_PATH="$ROOT"
export DICTATION_LOG="$test_tmp/calls" DICTATION_INSTALLED="voxtype superwhisper hex dictate"
mkdir -p "$test_tmp/bin" "$XDG_CONFIG_HOME/omarchy/defaults"
export PATH="$test_tmp/bin:$ROOT/bin:$PATH"
config="$XDG_CONFIG_HOME/omarchy/defaults/dictation"

cat > "$test_tmp/bin/omarchy-cmd-present" <<'SH'
#!/bin/bash
case "$1" in
  omarchy-dictation-*|omarchy-install-dictation-*) command -v "$1" >/dev/null ;;
  *) [[ " $DICTATION_INSTALLED " == *" $1 "* ]] ;;
esac
SH
cat > "$test_tmp/bin/omarchy-cmd-missing" <<'SH'
#!/bin/bash
! omarchy-cmd-present "$1"
SH
cat > "$test_tmp/bin/omarchy-battery-present" <<'SH'
#!/bin/bash
[[ ${HAS_BATTERY:-0} == "1" ]]
SH
cat > "$test_tmp/bin/omarchy-launch-floating-terminal-with-presentation" <<'SH'
#!/bin/bash
printf '%s\n' "$*" > "$DICTATION_INSTALL_LOG"
SH
export DICTATION_INSTALL_LOG="$test_tmp/install"
export VOXTYPE_SETTINGS="$test_tmp/voxtype-settings" XDG_RUNTIME_DIR="$test_tmp" LOCAL_AI_LOG="$test_tmp/local-ai"
mkdir -p "$VOXTYPE_SETTINGS"
printf 'local-key' > "$test_tmp/local-key"
cat > "$test_tmp/bin/omarchy-local-ai" <<'SH'
#!/bin/bash
[[ -n ${LOCAL_VOICE:-} ]] || exit 1
echo "$*" >> "$LOCAL_AI_LOG"
while [[ -e ${LOCAL_AI_LOG%/*}/model-loading ]]; do sleep 0.05; done
echo "{\"label\":\"$LOCAL_VOICE\",\"endpoint\":\"http://127.0.0.1:11436/v1\",\"key_file\":\"${LOCAL_AI_LOG%/*}/local-key\"}"
SH
cat > "$test_tmp/bin/curl" <<'SH'
#!/bin/bash
[[ " $* " == *" --noproxy * "* ]] || echo "proxy allowed" >> "$LOCAL_AI_LOG"
echo "curl ${*: -1} $(wc -c)" >> "$LOCAL_AI_LOG"
SH
chmod +x "$test_tmp/bin/omarchy-local-ai" "$test_tmp/bin/curl"
for backend in voxtype superwhisper dictate; do
  cat > "$test_tmp/bin/$backend" <<'SH'
#!/bin/bash
if [[ $1 == "config" && $2 == "get" ]]; then
  if [[ -e $VOXTYPE_SETTINGS/reading ]]; then
    echo reading >> "$DICTATION_LOG"
    while [[ -e $VOXTYPE_SETTINGS/reading ]]; do sleep 0.05; done
  fi
  cat "$VOXTYPE_SETTINGS/$3" 2>/dev/null || echo local
  exit 0
fi
if [[ $1 == "config" ]]; then echo "$4" > "$VOXTYPE_SETTINGS/$3"; exit 0; fi
printf '%s %s\n' "${0##*/}" "$*" >> "$DICTATION_LOG"
if [[ $1 == "status" ]]; then
  printf '%s\n' "${DICTATION_STATUS-idle}"
  if [[ -n ${STATUS_DELAY:-} ]]; then exec sleep "$STATUS_DELAY"; fi
  if [[ -n ${STATUS_ERROR:-} ]]; then echo "$STATUS_ERROR" >&2; exit 1; fi
  exit 0
fi
if [[ ${0##*/} == "dictate" && -n ${DICTATED:-} && -n ${DICTATE_LIVE:-} ]]; then "${@:2}" "$DICTATED"; fi
if [[ -n ${FAIL_SETUP_STEP:-} && $* == "$FAIL_SETUP_STEP" ]]; then exit 7; fi
if [[ ${0##*/} == "superwhisper" && $1 == "shortcuts" && ${DICTATION_EXIT:-0} == 0 ]]; then
  if [[ $2 == "show" ]]; then
    cat "$SHORTCUT_STATE"
  elif [[ $2 == "set" ]]; then
    chord=$4
    [[ $chord != "none" ]] || chord=""
    updated=$(jq --arg action "$3" --arg chord "$chord" '.shortcuts[$action] = $chord' "$SHORTCUT_STATE")
    jq -e '.shortcuts | .hold != "RightAlt" and (.hold != "" or .toggle != "")' <<< "$updated" >/dev/null || exit 1
    printf '%s\n' "$updated" > "$SHORTCUT_STATE"
  fi
fi
exit "${DICTATION_EXIT:-0}"
SH
done
# Like Hex: control commands exit 3 until `hex start` brings it up,
# `stop --print` hands back the transcript instead of pasting it and exits 1
# when nothing is recording, and `status --json` reports a recording a moment
# after it starts (HEX_STATUS_LAG keeps it reporting idle; HEX_STATUS_EXIT
# makes it fail to answer).
export HEX_STATE="$test_tmp/hex-state"
echo idle > "$HEX_STATE"
cat > "$test_tmp/bin/hex" <<'SH'
#!/bin/bash
[[ $1 == "status" ]] || printf 'hex %s\n' "$*" >> "$DICTATION_LOG"
if [[ $1 == "model" ]]; then
  exit "${HEX_MODEL_EXIT:-0}"
elif [[ $1 == "start" ]]; then
  echo idle > "$HEX_STATE"
elif [[ ! -e $HEX_STATE ]]; then
  exit 3
elif [[ $* == "status --json" ]]; then
  [[ -z ${HEX_STATUS_EXIT:-} ]] || exit "$HEX_STATUS_EXIT"
  if [[ -n ${HEX_STATUS_JSON:-} ]]; then
    echo "$HEX_STATUS_JSON"
  elif [[ $(< "$HEX_STATE") == "dictating" && -z ${HEX_STATUS_LAG:-} ]]; then
    echo '{"capture":{"state":"recording","recording":"dictation"}}'
  else
    echo '{"capture":{"state":"idle","recording":null}}'
  fi
elif [[ $* == "dictation start" ]]; then
  echo dictating > "$HEX_STATE"
elif [[ $* == "dictation stop --print" ]]; then
  if [[ $(< "$HEX_STATE") != "dictating" ]]; then
    echo "hex: dictation isn't recording; nothing to print" >&2
    exit 1
  fi
  echo idle > "$HEX_STATE"
  echo hello
fi
SH
for command in omarchy-pkg-add omarchy-pkg-add-curated omarchy-clipboard-paste-text omarchy-notification-send hyprctl omarchy-restart-hyprctl omarchy-restart-shell; do
  cat > "$test_tmp/bin/$command" <<'SH'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$*" >> "$DICTATION_LOG"
exit "${SETUP_EXIT:-0}"
SH
done
cat > "$test_tmp/bin/systemctl" <<'SH'
#!/bin/bash
if [[ $* == "--user is-active --quiet superwhisper.service" ]]; then
  [[ ${DICTATION_SERVICE_ACTIVE:-1} == 1 ]]
else
  printf '%s %s\n' "${0##*/}" "$*" >> "$DICTATION_LOG"
  exit "${SERVICE_EXIT:-0}"
fi
SH
cat > "$test_tmp/bin/omarchy-hw-vulkan" <<'SH'
#!/bin/bash
exit 1
SH
cat > "$test_tmp/bin/gum" <<'SH'
#!/bin/bash
exit "${CONFIRM_EXIT:-0}"
SH
cat > "$test_tmp/bin/bash" <<'SH'
#!/bin/bash
if [[ $1 == "/usr/share/superwhisper/setup-user" ]]; then
  printf '%s\n' setup-user >> "$DICTATION_LOG"
  exit "${SETUP_EXIT:-0}"
else
  exec /bin/bash "$@"
fi
SH
chmod +x "$test_tmp/bin/"*

check_status() {
  local result label=${1:-unconfigured}
  result=$(omarchy dictation status --json 2> "$test_tmp/error") || fail "$label dictation status succeeds"
  [[ ! -s $test_tmp/error ]] || fail "$label dictation status suppresses diagnostics"
  jq -es --arg backend "$1" --arg state "$2" '
    . == [{backend: (if $backend == "" then null else $backend end), state: $state}]
  ' <<< "$result" >/dev/null || fail "$label dictation status reports only the selection and $2"
}

check_status "" unknown
[[ ! -e $config && ! -e $config.lock && ! -e $DICTATION_INSTALL_LOG ]] || fail "status leaves unconfigured dictation alone"
if omarchy-dictation start 2> "$test_tmp/error"; then
  fail "unset backend must fail even when providers are installed"
fi
[[ ! -e $DICTATION_LOG ]] || fail "recording never configures or installs a backend"
pass "dictation requires explicit configuration"
omarchy-default-dictation superwhisper
[[ $(cat "$DICTATION_INSTALL_LOG") == "omarchy-install-dictation-superwhisper" ]] || fail "Defaults launches backend installer"
[[ ! -e $config ]] || fail "Defaults does not select before setup succeeds"
if omarchy-default-dictation unknown > "$test_tmp/output" 2>&1; then fail "missing installer must fail"; fi
if omarchy-default-dictation '../invalid' > "$test_tmp/output" 2>&1; then fail "invalid backend must fail"; fi
pass "Defaults delegates setup without prematurely selecting a backend"

: > "$DICTATION_INSTALL_LOG"
printf '%s\n' dictate > "$config"
check_status dictate idle
DICTATION_STATUS=recording check_status dictate recording
DICTATION_STATUS=streaming check_status dictate unknown
DICTATION_STATUS=$'idle\nprivate' check_status dictate unknown
STATUS_ERROR=private check_status dictate unknown
STATUS_DELAY=3 check_status dictate unknown
printf '%s\n' voxtype > "$config"
DICTATION_STATUS=recording check_status voxtype recording
DICTATION_STATUS=streaming check_status voxtype recording
DICTATION_STATUS=transcribing check_status voxtype transcribing
DICTATION_STATUS=stopped check_status voxtype unknown
if grep -qvE '^(dictate|voxtype) status$' "$DICTATION_LOG"; then fail "status calls only the one-shot status commands"; fi
pass "dictation status recognizes each backend's replies and discards partial or failed results"

: > "$DICTATION_LOG"
printf '%s\n' hex > "$config"
check_status hex idle
echo dictating > "$HEX_STATE"
check_status hex recording
echo idle > "$HEX_STATE"
HEX_STATUS_JSON='{"status":"status","capture":{"state":"transcribing","recording":null},"extra":"private"}' check_status hex transcribing
HEX_STATUS_JSON='{"status":"error","capture":{"state":"idle","recording":null}}' check_status hex unknown
HEX_STATUS_JSON='{"capture":{"state":"recording","recording":"service"}}' check_status hex unknown
HEX_STATUS_JSON='{"capture":{"state":"idle"}}' check_status hex unknown
HEX_STATUS_JSON='{"capture":{"state":"recording","recording":"dictation"},"capture":{"state":"idle","recording":null}}' check_status hex unknown
HEX_STATUS_JSON='{"capture":{"state":"idle","recording":"dictation","record\u0069ng":null}}' check_status hex unknown
HEX_STATUS_JSON='{"capture":{"state":"idle","recording":null}} {}' check_status hex unknown
HEX_STATUS_JSON='{' check_status hex unknown
HEX_STATUS_EXIT=3 check_status hex unknown
pass "Hex status requires a single complete dictation capture state"

printf '%s\n' superwhisper > "$config"
DICTATION_SERVICE_ACTIVE=1 check_status superwhisper unknown
DICTATION_INSTALLED="" check_status superwhisper unknown
printf '%s\n' '../invalid' > "$config"
check_status "" unknown
printf '%s\n' voxtype > "$config"
DICTATION_INSTALLED="" check_status voxtype unknown
if omarchy dictation status > "$test_tmp/output" 2>&1; then fail "status requires --json"; fi
if omarchy dictation status --json --follow > "$test_tmp/output" 2>&1; then fail "status rejects extra arguments"; fi
[[ ! -s $DICTATION_LOG && ! -s $DICTATION_INSTALL_LOG && $(< "$config") == "voxtype" ]] || fail "status never starts or configures a backend"
pass "unavailable and unsupported backends stay unknown without setup or recording"

for backend in voxtype superwhisper hex dictate; do
  printf '%s\n' "$backend" > "$config"
  [[ $(omarchy-default-dictation) == "$backend" ]] || fail "configured backend is readable"
  : > "$DICTATION_LOG"
  for action in start stop toggle; do omarchy dictation "$action"; done
  if [[ $backend == "voxtype" ]]; then
    expected=$'voxtype record start\nvoxtype status\nvoxtype record stop\nvoxtype status\nvoxtype record start'
  elif [[ $backend == "superwhisper" ]]; then
    expected=$'superwhisper start\nsuperwhisper stop\nsuperwhisper record'
  elif [[ $backend == "dictate" ]]; then
    sed -i 's/ bash -c .* paste$//' "$DICTATION_LOG"
    expected=$'dictate start\ndictate stop\ndictate toggle'
  else
    expected=$'hex dictation start\nhex dictation stop --print\nomarchy-clipboard-paste-text --universal hello\nhex dictation start'
  fi
  [[ $(cat "$DICTATION_LOG") == "$expected" ]] || fail "adapter dispatches recording for $backend"
done
pass "built-in adapters implement start stop and toggle"

printf '%s\n' superwhisper > "$config"
for action in toggle stop; do
  : > "$DICTATION_INSTALL_LOG"
  : > "$DICTATION_LOG"
  DICTATION_INSTALLED="" omarchy dictation "$action"
  if [[ $action == "stop" ]]; then
    sleep 0.3
    [[ ! -s $DICTATION_INSTALL_LOG ]] || fail "stopping doesn't install Superwhisper"
  else
    for _ in {1..50}; do [[ -s $DICTATION_INSTALL_LOG ]] && break; sleep 0.1; done
    [[ $(< "$DICTATION_INSTALL_LOG") == "omarchy-install-dictation-superwhisper" ]] || fail "dictation $action installs a missing Superwhisper"
  fi
  [[ ! -s $DICTATION_LOG ]] || fail "dictation $action doesn't call a missing Superwhisper"
done
pass "using dictation installs Superwhisper when it is missing"

omarchy-clipboard-paste-text() { printf '<%s>' "$@" > "$DICTATION_LOG"; }
export -f omarchy-clipboard-paste-text
types() {
  DICTATED="$1" omarchy-dictation-dictate start
  [[ $(cat "$DICTATION_LOG") == "<--universal><$2>" ]] || fail "$3" "$(cat "$DICTATION_LOG")"
}
types "It costs \$5" "It costs \$5" "typing as you speak leaves a sentence open at a pause"
types " or 5%" " or 5%" "typing as you speak goes on from the last piece"
types "." ". " "typing as you speak ends with a space"
types "是的。" "是的。 " "typing as you speak ends with a space in Chinese"
unset -f omarchy-clipboard-paste-text
pass "Omarchy Dictation ends with a space, so the next one doesn't run into it"

dictate() { echo "$DICTATE_LIVE" > "$DICTATION_LOG"; }
export -f dictate
live() { omarchy-dictation-dictate start; [[ $(cat "$DICTATION_LOG") == "$1" ]] || fail "$2"; }
live 0 "Omarchy Dictation types when you stop"
omarchy-dictation-live >/dev/null
live 1 "live dictation can be toggled on"
omarchy-dictation-live on >/dev/null
live 1 "live dictation stays on when turned on twice"
omarchy-dictation-live off >/dev/null
live 0 "live dictation can be turned off again"
unset -f dictate
pass "live dictation can be toggled"

hyprctl() { echo '{"at": [10, 20], "size": [300, 400]}'; }
grim() { echo "$*" > "$DICTATION_LOG"; echo picture; }
tesseract() { [[ $(cat) == "picture" ]] && echo "From: Siobhan"; }
nice() { "$@"; }
export -f hyprctl grim tesseract nice
[[ $(omarchy-dictation-window) == "From: Siobhan" && $(cat "$DICTATION_LOG") == *"-g 10,20 300x400 -" ]] || fail "dictation reads the focused window"
hyprctl() { echo '{}'; }
if omarchy-dictation-window 2>/dev/null; then fail "without a focused window there is nothing to read"; fi
unset -f hyprctl grim tesseract nice
pass "dictation reads the names in the focused window"

omarchy-launch-editor() { echo "$1" > "$DICTATION_LOG"; }
export -f omarchy-launch-editor
words="$XDG_CONFIG_HOME/omarchy-dictation/words"
omarchy-dictation-words
[[ $(cat "$DICTATION_LOG") == "$words" && $(cat "$words") == "#"* ]] || fail "the word list opens in the editor with a comment saying what goes in it"
echo Siobhan > "$words"
omarchy-dictation-words
[[ $(cat "$words") == "Siobhan" ]] || fail "opening the word list keeps its words"
unset -f omarchy-launch-editor
pass "the word list opens in the editor"

: > "$DICTATION_LOG"
DICTATION_STATUS=streaming omarchy-dictation-voxtype toggle
grep -qx 'voxtype record stop' "$DICTATION_LOG" || fail "toggling a streaming Voxtype stops recording"

: > "$DICTATION_LOG"
omarchy-dictation-hex toggle
[[ $(cat "$DICTATION_LOG") == $'hex dictation stop --print\nomarchy-clipboard-paste-text --universal hello' ]] || fail "toggling a recording Hex pastes its transcript"
: > "$DICTATION_LOG"
omarchy-dictation-hex start
HEX_STATUS_LAG=1 omarchy-dictation-hex stop
[[ $(cat "$DICTATION_LOG") == $'hex dictation start\nhex dictation stop --print\nomarchy-clipboard-paste-text --universal hello' ]] || fail "a quick push-to-talk tap stops Hex before its status reports the recording"
omarchy-dictation-hex start
paste_status=0
SETUP_EXIT=7 omarchy-dictation-hex stop || paste_status=$?
(( paste_status == 7 )) || fail "Hex reports a failed paste after stopping a recording"
output=$(omarchy-dictation-hex stop 2>&1) && [[ -z $output ]] || fail "stopping an idle Hex succeeds quietly"
if HEX_STATUS_EXIT=5 omarchy-dictation-hex stop 2>/dev/null; then
  fail "a failed stop is reported when Hex can't confirm nothing is recording"
fi
: > "$DICTATION_LOG"
omarchy-dictation-hex start
TMPDIR="$test_tmp/missing" omarchy-dictation-hex stop 2>/dev/null
[[ $(cat "$DICTATION_LOG") == $'hex dictation start\nhex dictation stop --print\nomarchy-clipboard-paste-text --universal hello' ]] || fail "Hex still stops when no temporary file can be made"
rm "$HEX_STATE"
omarchy-dictation-hex stop || fail "stopping Hex succeeds when it is not running, so switching away works"
: > "$DICTATION_LOG"
omarchy-dictation-hex start
[[ $(cat "$DICTATION_LOG") == $'hex dictation start\nhex start\nhex dictation start' ]] || fail "starting launches a stopped Hex, then records"
pass "Hex pastes its transcript itself, stops quietly when idle, and starts Hex to record"

cat > "$test_tmp/bin/omarchy-dictation-future-backend" <<'SH'
#!/bin/bash
[[ ! -e /proc/$$/fd/9 ]] || exit 90
printf '%s\n' "$1" >> "$DICTATION_LOG"
exit "${DICTATION_EXIT:-0}"
SH
chmod +x "$test_tmp/bin/omarchy-dictation-future-backend"
cat > "$test_tmp/bin/omarchy-install-dictation-future-backend" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$test_tmp/bin/omarchy-install-dictation-future-backend"
omarchy-default-dictation future-backend
[[ $(cat "$DICTATION_INSTALL_LOG") == "omarchy-install-dictation-future-backend" ]] || fail "third backend installer requires no selector changes"
printf '%s\n' future-backend > "$config"
: > "$DICTATION_LOG"
check_status future-backend unknown
for action in start stop toggle; do omarchy-dictation "$action"; done
[[ $(cat "$DICTATION_LOG") == $'start\nstop\ntoggle' ]] || fail "third backend requires no dispatcher changes"
result=0
DICTATION_EXIT=7 omarchy-dictation start || result=$?
(( result == 7 )) || fail "backend failures propagate"
rm "$test_tmp/bin/omarchy-dictation-future-backend"
if omarchy-dictation start 2> "$test_tmp/error"; then fail "missing adapter must fail"; fi
printf '%s\n' '../invalid' > "$config"
if omarchy-dictation start 2> "$test_tmp/error"; then fail "invalid backend must fail"; fi
pass "external adapters follow the same protocol and errors propagate"

printf '%s\n' voxtype > "$config"
export SHORTCUT_STATE="$test_tmp/shortcuts.json"
printf '%s\n' '{"shortcuts":{"hold":"RightAlt","toggle":"","cancel":"Escape"}}' > "$SHORTCUT_STATE"
if SETUP_EXIT=1 omarchy-install-dictation-superwhisper > "$test_tmp/output" 2>&1; then fail "failed installation must fail"; fi
[[ $(cat "$config") == "voxtype" ]] || fail "failed setup must preserve selection"
if DICTATION_EXIT=7 omarchy-install-dictation-superwhisper > "$test_tmp/output" 2>&1; then fail "failed shortcut setup must fail"; fi
[[ $(cat "$config") == "voxtype" ]] || fail "failed shortcuts must preserve selection"
omarchy-install-dictation-superwhisper
[[ $(omarchy-default-dictation) == "superwhisper" ]] || fail "installer selects Superwhisper"
jq -e '.shortcuts | .hold == "" and .toggle == "Ctrl+Alt+Space"' "$SHORTCUT_STATE" >/dev/null || fail "installer repairs conflicting hold-only profiles"
printf '%s\n' '{"shortcuts":{"hold":"RightAlt","toggle":"RightSuper","cancel":"Escape"}}' > "$SHORTCUT_STATE"
omarchy-install-dictation-superwhisper
jq -e '.shortcuts | .hold == "" and .toggle == "Ctrl+Alt+Space"' "$SHORTCUT_STATE" >/dev/null || fail "installer repairs conflicting profiles with an existing toggle"
omarchy-install-dictation-superwhisper
pass "Superwhisper installer owns setup and saves selection only after success"

: > "$DICTATION_LOG"
omarchy-install-dictation-superwhisper --background
grep -qx setup-user "$DICTATION_LOG" || fail "background setup still configures Superwhisper"
if grep -E '^(superwhisper settings|omarchy-notification-send)' "$DICTATION_LOG"; then fail "background setup opens no window and sends no toast"; fi
if grep -qx 'superwhisper audio set keepMicrophoneReady false' "$DICTATION_LOG"; then fail "desktop setup keeps default keepMicrophoneReady"; fi
pass "first-run Superwhisper setup stays in the background"

mkdir -p "$XDG_CONFIG_HOME/superwhisper"
printf '%s\n' '{"toggleRecordingShortcut":"Alt+Space"}' > "$XDG_CONFIG_HOME/superwhisper/preferences.json"
: > "$DICTATION_LOG"
HAS_BATTERY=1 omarchy-install-dictation-superwhisper --background
grep -qx 'superwhisper audio set keepMicrophoneReady false' "$DICTATION_LOG" || fail "laptop setup disables default keepMicrophoneReady"
printf '%s\n' '{"toggleRecordingShortcut":"Alt+Space","keepMicrophoneReady":true}' > "$XDG_CONFIG_HOME/superwhisper/preferences.json"
: > "$DICTATION_LOG"
HAS_BATTERY=1 omarchy-install-dictation-superwhisper --background
if grep -qx 'superwhisper audio set keepMicrophoneReady false' "$DICTATION_LOG"; then fail "laptop setup preserves explicit keepMicrophoneReady choice"; fi
pass "Superwhisper laptop setup disables keepMicrophoneReady by default without overriding explicit choices"

DICTATION_INSTALLED=superwhisper
CONFIRM_EXIT=1 omarchy-install-dictation-voxtype
[[ $(cat "$config") == "superwhisper" ]] || fail "cancelled installation preserves selection"
omarchy-install-dictation-voxtype
[[ $(omarchy-default-dictation) == "voxtype" ]] || fail "installer selects Voxtype"
DICTATION_INSTALLED="voxtype superwhisper"
: > "$DICTATION_LOG"
omarchy-install-dictation-voxtype
grep -q 'voxtype setup --download --no-post-install' "$DICTATION_LOG" || fail "installed Voxtype retries model setup"
printf '%s\n' 'custom model configuration' > "$XDG_CONFIG_HOME/voxtype/config.toml"
printf '%s\n' superwhisper > "$config"
for step in 'setup --download --no-post-install' 'setup systemd'; do
  if FAIL_SETUP_STEP="$step" omarchy-install-dictation-voxtype > "$test_tmp/output" 2>&1; then fail "incomplete setup must fail"; fi
  [[ $(cat "$config") == "superwhisper" ]] || fail "incomplete setup preserves selection"
done
if SERVICE_EXIT=1 omarchy-install-dictation-voxtype > "$test_tmp/output" 2>&1; then fail "service failure must fail"; fi
[[ $(cat "$config") == "superwhisper" ]] || fail "service failure preserves selection"
omarchy-install-dictation-voxtype
[[ $(cat "$config") == "voxtype" ]] || fail "retry finishes installed Voxtype setup"
[[ $(cat "$XDG_CONFIG_HOME/voxtype/config.toml") == "custom model configuration" ]] || fail "retry preserves custom configuration"
pass "Voxtype retries incomplete model and service setup without replacing configuration"

omarchy-voxtype-local wake
[[ ! -e $LOCAL_AI_LOG ]] || fail "Voxtype's own model wakes nothing"
rm "$XDG_CONFIG_HOME/voxtype/config.toml"
: > "$DICTATION_LOG"
LOCAL_VOICE=parakeet omarchy-install-dictation-voxtype
if grep -q 'voxtype setup --download' "$DICTATION_LOG"; then fail "a local voice model spares Voxtype's own download"; fi
[[ $(cat "$VOXTYPE_SETTINGS"/whisper.{mode,remote_endpoint,remote_model,remote_api_key_file}) == $'remote\nhttp://127.0.0.1:11436/v1\nparakeet\n'"$test_tmp/local-key" ]] ||
  fail "a new Voxtype setup uses the local voice model" "$(tail -n +1 "$VOXTYPE_SETTINGS"/*)"
wait_for_log() {
  for ((i = 0; i < 400; i++)); do ! grep -q "$1" "$2" || return 0; sleep 0.05; done
  fail "waited for $1" "$(cat "$2")"
}
: > "$LOCAL_AI_LOG"
: > "$DICTATION_LOG"
touch "$test_tmp/model-loading" "$VOXTYPE_SETTINGS/reading"
LOCAL_VOICE=parakeet omarchy-dictation-voxtype start
wait_for_log reading "$DICTATION_LOG"
omarchy-dictation-voxtype stop
rm "$VOXTYPE_SETTINGS/reading"
wait_for_log 'resolve voice' "$LOCAL_AI_LOG"
DICTATION_STATUS=recording omarchy-dictation-voxtype toggle
[[ $(grep record "$DICTATION_LOG") == $'voxtype record start\nvoxtype record cancel\nvoxtype record cancel' ]] || fail "a recording that ends before the model has started is dropped at once" "$(cat "$DICTATION_LOG")"
rm "$test_tmp/model-loading"
wait_for_log curl "$LOCAL_AI_LOG"
[[ $(cat "$LOCAL_AI_LOG") == $'resolve voice --model parakeet\ncurl http://127.0.0.1:11436/v1/audio/transcriptions 16000' ]] || fail "a recording wakes the local model" "$(cat "$LOCAL_AI_LOG")"
: > "$DICTATION_LOG"
omarchy-dictation-voxtype stop
grep -qx 'voxtype record stop' "$DICTATION_LOG" || fail "a recording is transcribed once the model is up"
if FAIL_SETUP_STEP='--whisper-mode local setup --download --no-post-install' omarchy-voxtype-local off 2>/dev/null; then fail "a failed download is reported"; fi
[[ $(voxtype config get whisper.mode) == "remote" ]] || fail "a failed download leaves dictation as it was"
voxtype config set engine soniox
: > "$LOCAL_AI_LOG"
LOCAL_VOICE=parakeet omarchy-voxtype-local wake
[[ ! -s $LOCAL_AI_LOG ]] || fail "another engine leaves the voice model asleep"
SERVICE_EXIT=1 LOCAL_VOICE=parakeet omarchy-voxtype-local >/dev/null || fail "switching models works before Voxtype has a service"
[[ $(voxtype config get engine) == "whisper" ]] || fail "the voice service requires the Whisper engine"
omarchy-voxtype-local off
[[ $(voxtype config get whisper.mode) == "local" ]] || fail "Voxtype goes back to its own model"
pass "Voxtype dictates with the local voice model, woken as a recording starts"

: > "$DICTATION_LOG"
if DICTATION_EXIT=7 omarchy-dictation-use superwhisper > "$test_tmp/output" 2>&1; then fail "failed stop must prevent switching"; fi
[[ $(cat "$config") == "voxtype" ]] || fail "failed stop preserves selection"
omarchy-dictation-use superwhisper
[[ $(cat "$DICTATION_LOG") == $'voxtype status\nvoxtype record stop\nvoxtype status\nvoxtype record stop' ]] || fail "switch stops the previous backend"
[[ $(cat "$config") == "superwhisper" ]] || fail "successful stop permits switching"
: > "$DICTATION_LOG"
omarchy-dictation-use superwhisper
[[ ! -s $DICTATION_LOG ]] || fail "reselecting does not interrupt recording"
printf '%s\n' voxtype > "$config"
DICTATION_STATUS=stopped omarchy-dictation-use superwhisper
[[ $(cat "$config") == "superwhisper" ]] || fail "a stopped Voxtype daemon permits switching"
printf '%s\n' superwhisper > "$config"
DICTATION_SERVICE_ACTIVE=0 omarchy-dictation-use voxtype
[[ $(cat "$config") == "voxtype" ]] || fail "a stopped Superwhisper service permits switching"
printf '%s\n' removed-backend > "$config"
omarchy-dictation-use voxtype
[[ $(cat "$config") == "voxtype" ]] || fail "a removed adapter permits recovery"
pass "switching stops recordings, preserves failed stops, and recovers unavailable providers"

# Readers may run throughout a switch, but must never observe a truncated file.
(
  for ((i = 0; i < 200; i++)); do
    selection=$(cat "$config")
    [[ $selection == "voxtype" || $selection == "superwhisper" ]] || exit 1
  done
) &
reader=$!
for ((i = 0; i < 20; i++)); do
  omarchy-dictation-use voxtype
  omarchy-dictation-use superwhisper
done
wait "$reader" || fail "concurrent readers always see a complete selection"
printf '%s\n' voxtype > "$config"
pass "selection updates are atomic for concurrent readers"

mkdir -p "$XDG_CONFIG_HOME/omarchy/defaults"
printf 'XKBLAYOUT=us\n' > "$XDG_CONFIG_HOME/omarchy/keyboard-layouts"
rm -f "$config"
lua - <<'LUA' || fail "dictation shortcuts require a selection without limiting backend names"
local root = os.getenv("ROOT")
local cfg = os.getenv("XDG_CONFIG_HOME") .. "/omarchy/defaults/dictation"
package.path = root .. "/?.lua;" .. package.path
local selected, installed, bindings = nil, true, {}
local function set_selected(value)
  selected = value
  if value then
    local f = assert(io.open(cfg, "w"))
    f:write(value .. "\n")
    f:close()
  else
    os.remove(cfg)
  end
end
o = {
  tiny = function() return false end,
  cmd_missing = function(command)
    assert(command == selected)
    return not installed
  end,
  bind = function(...) table.insert(bindings, {...}) end,
  bind_hold = function(keys, _, press, _, release)
    table.insert(bindings, { keys, false, press })
    table.insert(bindings, { keys, false, release })
  end,
}
dofile(root .. "/default/hypr/bindings/dictation.lua")
assert(#bindings == 0, "unconfigured dictation leaves application keys available")
set_selected("some-backend")
dofile(root .. "/default/hypr/bindings/dictation.lua")
local function binds(keys, command)
  for _, binding in ipairs(bindings) do
    if binding[1] == keys and binding[3] == command then return true end
  end
end
assert(#bindings == 3, "any installed backend receives Alt + Space and Right Alt, and nothing else")
assert(binds("ALT + SPACE", "omarchy-dictation toggle"), "Alt + Space toggles dictation")
assert(binds("ALT + Alt_R", "omarchy-dictation start") and binds("ALT + Alt_R", "omarchy-dictation stop"),
  "Right Alt starts dictation on press and stops it on release")
assert(o.dictation_installed(), "personal dictation keys see the installed backend")
bindings, installed = {}, false
dofile(root .. "/default/hypr/bindings/dictation.lua")
assert(#bindings == 0, "a selected backend that is not installed leaves application keys available")
assert(not o.dictation_installed(), "personal dictation keys release their keys once the backend is gone")
set_selected("superwhisper")
dofile(root .. "/default/hypr/bindings/dictation.lua")
assert(#bindings == 1 and binds("ALT + SPACE", "omarchy-dictation toggle"), "Alt + Space installs Superwhisper, and Right Alt waits for it")
o.tiny, bindings = function() return true end, {}
dofile(root .. "/default/hypr/bindings/dictation.lua")
assert(#bindings == 0, "Tiny has no dictation key to install Superwhisper with")
LUA
pass "Alt + Space toggles dictation and Right Alt records while held, once a backend is installed"

# Hyprland resolves binds against the first layout, so Right Alt is Alt_R when
# US leads and ISO_Level3_Shift when an AltGr layout does. Where any layout
# types with AltGr, Right Alt records only once held alone, so AltGr + 2 still
# types @. Prints each push-to-talk key, and "hold" when it waits like that.
printf 'some-backend\n' > "$config"
push_to_talk() {
  printf 'XKBLAYOUT=%s\nXKBVARIANT=%s\n' "$1" "${2:-}" > "$XDG_CONFIG_HOME/omarchy/keyboard-layouts"
  lua - <<'LUA'
local root = os.getenv("ROOT")
package.path = root .. "/?.lua;" .. package.path
o = {
  tiny = function() return false end,
  cmd_missing = function() return false end,
  bind = function() end,
  bind_hold = function(keys, _, _, _, _, options)
    local alone = options.long_press and options.non_consuming
    print(keys .. (alone and " hold" or ""))
  end,
}
dofile(root .. "/default/hypr/bindings/dictation.lua")
LUA
}
[[ $(push_to_talk us) == "ALT + Alt_R" ]] || fail "US keeps the instant Right Alt hold" "$(push_to_talk us)"
[[ $(push_to_talk dk) == $'ALT + Alt_R hold\nISO_Level3_Shift hold' ]] || fail "a leading AltGr layout holds AltGr alone to dictate" "$(push_to_talk dk)"
[[ $(push_to_talk us,se) == $'ALT + Alt_R hold\nISO_Level3_Shift hold' ]] || fail "AltGr behind US keeps typing @" "$(push_to_talk us,se)"
[[ $(push_to_talk us intl) == $'ALT + Alt_R hold\nISO_Level3_Shift hold' ]] || fail "US International keeps AltGr for typing" "$(push_to_talk us intl)"
mkdir -p "$XDG_CONFIG_HOME/fcitx5"
printf '[Groups/0/Items/0]\nName=keyboard-us\n[Groups/0/Items/1]\nName=keyboard-se\n' > "$XDG_CONFIG_HOME/fcitx5/profile"
[[ $(push_to_talk us) == $'ALT + Alt_R hold\nISO_Level3_Shift hold' ]] || fail "Fcitx Swedish keeps AltGr for typing" "$(push_to_talk us)"
rm -r "$XDG_CONFIG_HOME/fcitx5" "$XDG_CONFIG_HOME/omarchy/keyboard-layouts"
pass "Right Alt records at once on US and once held alone where it is AltGr"

# Fresh users receive the backend choice through the settings package's skel.
cp "$ROOT/config/omarchy/defaults/dictation" "$config"
[[ $(omarchy-default-dictation) == "superwhisper" ]] || fail "fresh users default to Superwhisper"
printf '%s\n' voxtype > "$config"
pass "fresh users have Superwhisper selected until first run"

# First run hands covered languages to Omarchy Dictation, unless it isn't
# installed or Superwhisper is already set up.
first_run() {
  printf 'superwhisper\n' > "$config"
  : > "$DICTATION_LOG"
  (
    omarchy-pkg-present() { [[ " $packages " == *" $1 "* ]]; }
    omarchy-restart-hyprctl() { :; }
    omarchy-install-dictation-superwhisper() { echo "set up $1" >> "$DICTATION_LOG"; }
    eval "omarchy-language() { echo $1; }"
    export packages
    export -f omarchy-pkg-present omarchy-language omarchy-restart-hyprctl omarchy-install-dictation-superwhisper
    XDG_DATA_HOME="$test_tmp/first-run-data" bash "$ROOT/install/user/first-run/dictation.sh"
  )
  echo "$(< "$config") $(grep "^set up" "$DICTATION_LOG")"
}
packages="omarchy-dictation"
for language in en pt-BR zh-TW ja; do
  [[ $(first_run "$language") == "dictate " ]] || fail "$language starts with Omarchy Dictation" "$(first_run "$language")"
done
packages="omarchy-dictation superwhisper-bin"
for language in da sv ru; do
  [[ $(first_run "$language") == "superwhisper set up --background" ]] || fail "$language starts with Superwhisper" "$(first_run "$language")"
done
packages="omarchy-dictation"
[[ $(first_run da) == "superwhisper " ]] || fail "first run leaves a Superwhisper that isn't installed for later"
packages="superwhisper-bin"
[[ $(first_run en) == "superwhisper set up --background" ]] || fail "an image without Omarchy Dictation sets up Superwhisper"
packages="omarchy-dictation superwhisper-bin"
mkdir -p "$test_tmp/first-run-data/superwhisper/app/current"
[[ $(first_run en) == "superwhisper set up --background" ]] || fail "first run keeps a Superwhisper that is already set up"
printf '%s\n' voxtype > "$config"
pass "first run picks the dictation backend by language"

lua - <<'LUA' || fail "desktop integration follows the selected backend without personal Hyprland config"
local root = os.getenv("ROOT")
package.path = root .. "/?.lua;" .. package.path
package.loaded["default.hypr.paths"] = { config_home = "/config" }
local selected, available, loaded = "superwhisper", true, {}
local missing = false
o = { tiny = function() return false end, cmd_missing = function() return missing end }
local real_open, real_dofile = io.open, dofile
io.open = function(path)
  if path == "/config/omarchy/defaults/dictation" then
    if selected then return { read = function() return selected end, close = function() end } end
    return nil
  end
  assert(path == "/config/" .. selected .. "/shortcuts.lua")
  if available then return { close = function() end } end
end
dofile = function(path) table.insert(loaded, path) end
local function load_backend()
  package.loaded["default.hypr.dictation-backend"] = nil
  require("default.hypr.dictation-backend")
end
load_backend()
assert(loaded[1] == "/config/superwhisper/shortcuts.lua")
selected, available = "voxtype", false
load_backend()
assert(#loaded == 1, "a backend with no integration should need no config")
selected, available = "future-backend", true
load_backend()
assert(loaded[2] == "/config/future-backend/shortcuts.lua", "integration must not be limited to named providers")
missing = true
load_backend()
assert(#loaded == 2, "an uninstalled backend must not load a stale bridge")
missing = false
dofile = function() error("broken generated bridge") end
load_backend()
assert(#loaded == 2, "a broken bridge must not abort the desktop configuration")
dofile = function(path) table.insert(loaded, path) end
selected = "../../outside"
load_backend()
assert(#loaded == 2, "a backend must not escape the config directory")
selected = nil
load_backend()
assert(#loaded == 2, "no installed backend must leave configuration usable")
io.open, dofile = real_open, real_dofile
LUA
pass "desktop integration follows the selected backend without personal Hyprland config"

cat > "$test_tmp/bin/systemctl" <<'SH'
#!/bin/bash
exit 0
SH
cat > "$test_tmp/bin/omarchy-pkg-drop" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$DICTATION_LOG"
exit "${REMOVE_EXIT:-0}"
SH
chmod +x "$test_tmp/bin/systemctl" "$test_tmp/bin/omarchy-pkg-drop"
omarchy-remove-dictation-voxtype
[[ ! -e $config ]] || fail "removing Voxtype clears selection"
if omarchy-default-dictation 2> "$test_tmp/error"; then fail "removal must not auto-select another backend"; fi
pass "removal clears selection without automatic fallback"

cat > "$test_tmp/bin/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$DICTATION_LOG"
SH
chmod +x "$test_tmp/bin/omarchy-shell"
export XDG_DATA_HOME="$test_tmp/data"
mkdir -p "$HOME/.local/bin" "$XDG_DATA_HOME/superwhisper/app" "$XDG_DATA_HOME/superwhisper/models" "$XDG_CONFIG_HOME/omarchy/plugins" "$HOME/.agents/skills" "$HOME/.claude/skills"
ln -s /usr/bin/superwhisper "$HOME/.local/bin/superwhisper"
ln -s /opt/superwhisper "$XDG_DATA_HOME/superwhisper/app/current"
ln -s /opt/superwhisper/assets/omarchy-plugin/superwhisper-panel "$XDG_CONFIG_HOME/omarchy/plugins/superwhisper-panel"
ln -s /opt/superwhisper/assets/agent-skill/superwhisper "$HOME/.agents/skills/superwhisper"
ln -s /custom/skill "$HOME/.claude/skills/superwhisper"
printf '%s\n' retained > "$XDG_DATA_HOME/superwhisper/models/model"
printf '%s\n' superwhisper > "$config"
if REMOVE_EXIT=1 omarchy-remove-dictation-superwhisper > "$test_tmp/output" 2>&1; then
  fail "failed package removal must fail"
fi
[[ -L $HOME/.local/bin/superwhisper && $(cat "$config") == "superwhisper" ]] || fail "failed removal preserves selection and links"
omarchy-remove-dictation-superwhisper
[[ ! -e $config ]] || fail "Superwhisper removal clears its selection"
for link in "$HOME/.local/bin/superwhisper" "$XDG_DATA_HOME/superwhisper/app/current" "$XDG_CONFIG_HOME/omarchy/plugins/superwhisper-panel" "$HOME/.agents/skills/superwhisper"; do
  [[ ! -L $link ]] || fail "Superwhisper removal unlinks packaged integration"
done
[[ $(readlink "$HOME/.claude/skills/superwhisper") == "/custom/skill" ]] || fail "custom skills are preserved"
[[ -f $XDG_DATA_HOME/superwhisper/models/model ]] || fail "downloaded models are retained"
printf '%s\n' voxtype > "$config"
omarchy-remove-dictation-superwhisper
[[ $(cat "$config") == "voxtype" ]] || fail "removing Superwhisper preserves another selected backend"
pass "Superwhisper removal clears its selection and owned links while preserving user data and other backends"

printf '%s\n' voxtype > "$config"
if HEX_MODEL_EXIT=1 omarchy-install-dictation-hex > "$test_tmp/output" 2>&1; then fail "failed Hex model download must fail"; fi
[[ $(cat "$config") == "voxtype" ]] || fail "failed Hex setup preserves selection"
omarchy-install-dictation-hex > "$test_tmp/output" 2>&1
[[ $(cat "$config") == "hex" ]] || fail "installer selects Hex"
omarchy-remove-dictation-hex
[[ ! -e $config ]] || fail "Hex removal clears its selection"
printf '%s\n' voxtype > "$config"
omarchy-remove-dictation-hex
[[ $(cat "$config") == "voxtype" ]] || fail "removing Hex preserves another selected backend"
pass "Hex installer selects Hex only after setup succeeds, and removal clears only its own selection"

: > "$DICTATION_LOG"
printf '#!/bin/bash\nexit "${PANTHER_LAKE:-1}"\n' > "$test_tmp/bin/omarchy-hw-intel-ptl"
chmod +x "$test_tmp/bin/omarchy-hw-intel-ptl"
PANTHER_LAKE=0 omarchy-install-dictation-dictate > "$test_tmp/output" 2>&1
grep -qxF "omarchy-pkg-add-curated omarchy-dictation omarchy-dictation-npu" "$DICTATION_LOG" || fail "Panther Lake gets the NPU package too"
omarchy-install-dictation-dictate > "$test_tmp/output" 2>&1
DICTATION_INSTALLED+=" dictate"
grep -qxF "omarchy-pkg-add-curated omarchy-dictation" "$DICTATION_LOG" || fail "installer requests Omarchy Dictation"
[[ $(cat "$config") == "dictate" ]] || fail "installer selects Omarchy Dictation"
: > "$DICTATION_LOG"
if DICTATION_STATUS=recording omarchy-remove-dictation-dictate; then fail "removal must wait for dictation to finish"; fi
[[ $(cat "$config") == "dictate" ]] || fail "recording keeps its hotkeys"
if grep -q '^omarchy-dictation ' "$DICTATION_LOG"; then fail "recording keeps its packages"; fi
omarchy-remove-dictation-dictate
grep -qxF "omarchy-dictation omarchy-dictation-models omarchy-dictation-npu" "$DICTATION_LOG" || fail "removal drops the program and models"
[[ ! -e $config ]] || fail "Omarchy Dictation removal clears its selection"
printf '%s\n' voxtype > "$config"
omarchy-remove-dictation-dictate
[[ $(cat "$config") == "voxtype" ]] || fail "removing Omarchy Dictation preserves another selected backend"
pass "Omarchy Dictation installs, and removal clears only its own selection"
