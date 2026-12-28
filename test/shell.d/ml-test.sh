#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export HOME="$test_tmp/home"
export XDG_CONFIG_HOME="$test_tmp/config"
export XDG_STATE_HOME="$test_tmp/state"
export XDG_RUNTIME_DIR="$test_tmp/runtime"
export OMARCHY_PATH="$ROOT"
mkdir -p "$HOME" "$XDG_CONFIG_HOME" "$XDG_STATE_HOME" "$XDG_RUNTIME_DIR"
# The commands under test call helpers like omarchy-i18n by name.
export PATH="$ROOT/bin:$PATH"

intent() {
  "$ROOT/bin/omarchy-ml-intent" --print "$@"
}

[[ $(intent "dim the laptop screen") == "omarchy-brightness-display 20%-" ]] ||
  fail "asking to dim the laptop screen lowers the brightness"
[[ $(intent "shot the left monitor") == "omarchy-capture-screenshot" ]] ||
  fail "asking for a shot runs the screenshot command"
[[ $(intent "search screenshots") == "omarchy-launch-floating-terminal-with-presentation 'omarchy-ml-shot search'" ]] ||
  fail "asking to search screenshots finds one instead of capturing a new one"
[[ $(intent "clipboard history") == "omarchy-shell shell summon omarchy.clipboard" ]] ||
  fail "a sentence can land on the clipboard history action"

# An extension that only overrides "when" must hide the shipped action from
# run-by-asking too, not just from the menu.
mkdir -p "$XDG_CONFIG_HOME/omarchy/extensions"
printf '%s\n' '{"trigger.clipboard-history": {"when": "false"}}' \
  > "$XDG_CONFIG_HOME/omarchy/extensions/omarchy-menu.jsonc"
hidden=$(intent "clipboard history" 2>/dev/null || true)
[[ $hidden != "omarchy-shell shell summon omarchy.clipboard" ]] ||
  fail "an extension that hides a menu action also hides it from run by asking"
rm -f "$XDG_CONFIG_HOME/omarchy/extensions/omarchy-menu.jsonc"

# A vague request must not fall through to a remove row when the install row
# is disabled, but explicit remove wording still reaches it.
intent_bin="$test_tmp/intent-bin"
mkdir -p "$intent_bin"
cat > "$intent_bin/omarchy-cmd-present" <<'SH'
#!/bin/bash
[[ $1 == "ollama" ]]
SH
cat > "$intent_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
[[ $1 == "ollama" ]]
SH
chmod +x "$intent_bin/omarchy-cmd-present" "$intent_bin/omarchy-pkg-present"
if PATH="$intent_bin:$PATH" intent "Ollama" >/dev/null 2>&1; then
  fail "asking for Ollama does not uninstall it"
fi
[[ $(PATH="$intent_bin:$PATH" intent "remove Ollama") == "omarchy-remove-app Ollama omarchy-remove-ai-ollama" ]] ||
  fail "asking to remove Ollama runs the remover"
pass "run by asking respects guards and needs remove wording to remove"

notes="$HOME/Notes"
mkdir -p "$notes"
note="$notes/yesterday.txt"
printf 'ship the patch\n' > "$note"
OMARCHY_ML_TODAY="2026-10-19" python3 - "$note" <<'PY'
import datetime, os, sys
yesterday = datetime.date.fromisoformat("2026-10-19") - datetime.timedelta(days=1)
stamp = datetime.datetime.combine(yesterday, datetime.time(15, 0)).timestamp()
os.utime(sys.argv[1], (stamp, stamp))
PY
quoted=$(OMARCHY_ML_NOTES="$notes" OMARCHY_ML_TODAY="2026-10-19" intent "open yesterday's notes")
[[ $quoted == "xdg-open $note" ]] || fail "yesterday's note opens that file" "$quoted"
pass "intent launcher maps sentences onto commands that already exist"

notify_dir="$test_tmp/notifications"
mkdir -p "$notify_dir"
write_note() {
  local name=$1 app=$2 summary=$3 body=$4
  python3 - "$notify_dir/$name.json" "$app" "$summary" "$body" <<'PY'
import json, sys
path, app, summary, body = sys.argv[1:]
with open(path, "w", encoding="utf-8") as handle:
    json.dump({"app": app, "summary": summary, "body": body}, handle)
PY
}
write_note ci-1 GitHub "build failed" "main"
write_note ci-2 GitHub "build failed" "api"
write_note ci-3 GitHub "pipeline failed" "web"
write_note ci-4 GitHub "build succeeded" "web"
for n in $(seq 1 12); do
  write_note "chat-$n" Slack "new message" "#ops"
done
write_note reminder Omarchy "stand up" ""

digest=$("$ROOT/bin/omarchy-ml-notify-fold" "$notify_dir")
[[ $digest == "3 failed builds, 12 messages from #ops" ]] ||
  fail "notifications fold into one line, counting only the failed builds" "$digest"
write_note digest omarchy-ml-digest "$digest" ""
[[ $("$ROOT/bin/omarchy-ml-notify-fold" "$notify_dir") == "$digest" ]] ||
  fail "a digest is not counted as another notice"

history="$XDG_STATE_HOME/omarchy/notifications/history.json"
mkdir -p "${history%/*}"
jq -s '. + [null, false]' "$notify_dir"/*.json > "$history"
[[ $("$ROOT/bin/omarchy-ml-notify-fold") == "$digest" ]] ||
  fail "notification fold reads the shell's current history store"
pass "notification fold reads both current history and explicit legacy exports"

shot_dir="$test_tmp/shots"
mkdir -p "$shot_dir"
export OMARCHY_ML_SHOT_INDEX="$test_tmp/shots.jsonl"
red="$shot_dir/red.png"
python3 - "$red" <<'PY'
import struct, sys, zlib
def chunk(kind, data):
    return struct.pack(">I", len(data)) + kind + data + struct.pack(">I", zlib.crc32(kind + data) & 0xFFFFFFFF)
ihdr = struct.pack(">IIBBBBB", 1, 1, 8, 2, 0, 0, 0)
raw = zlib.compress(b"\x00\xff\x00\x00")
png = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", ihdr) + chunk(b"IDAT", raw) + chunk(b"IEND", b"")
open(sys.argv[1], "wb").write(png)
PY
"$ROOT/bin/omarchy-ml-shot" index --path "$red" --text "segfault red error dialog" --mtime "$(python3 -c 'import datetime; print(datetime.datetime(2026,10,13,12,0).timestamp())')" >/dev/null
"$ROOT/bin/omarchy-ml-shot" index --path "$shot_dir/blue.png" --text "calendar" --colors blue --mtime "$(python3 -c 'import datetime; print(datetime.datetime(2026,10,14,12,0).timestamp())')" >/dev/null
found=$("$ROOT/bin/omarchy-ml-shot" search "red")
[[ $found == "$red" ]] || fail "a red png is found from its pixels" "$found"
found=$("$ROOT/bin/omarchy-ml-shot" search "that red error from Tuesday")
[[ $found == "$red" ]] || fail "screenshot search finds the red Tuesday capture" "$found"
pass "screenshot search matches color, words, and weekday"

clients="$test_tmp/clients.json"
cat > "$clients" <<'EOF'
[
  {"class": "Alacritty", "workspace": {"id": 1}, "address": "0x1"},
  {"class": "firefox", "workspace": {"id": 1}, "address": "0x2"},
  {"class": "code", "workspace": {"id": 1}, "address": "0x3"}
]
EOF
OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" record
OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" record
cat > "$clients" <<'EOF'
[{"class": "Alacritty", "workspace": {"id": 2}, "address": "0x9"}]
EOF
OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" record
suggestion=$(OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" suggest)
[[ $suggestion == $'1\tAlacritty,firefox,code' ]] ||
  fail "the usual window set wins" "$suggestion"
restore=$(OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" restore --print)
grep -Fq "uwsm-app -- gtk-launch firefox" <<<"$restore" ||
  fail "restore prints a launch for each app" "$restore"
train=$("$ROOT/bin/omarchy-ml-workspace" train --print)
grep -Fq "workspace 9" <<<"$train" ||
  fail "training workspace opens the notebook on workspace 9" "$train"
grep -Fq "omarchy-launch-jupyter" <<<"$train" ||
  fail "training workspace starts Jupyter through its launcher" "$train"
grep -Eq "btop|nvtop" <<<"$train" ||
  fail "training workspace opens a gpu monitor" "$train"
cat > "$clients" <<'EOF'
[{"class": "Alacritty", "workspace": {"id": 9}, "address": "0xabc"}]
EOF
park=$(OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" park --print)
[[ $park == *"special:mltrain,address:0xabc"* ]] ||
  fail "parking moves the training windows off the current workspace" "$park"
pass "workspace restore learns the sets you reopen"

# Restore waits for the workspace switch, focuses only windows on the target
# workspace, and treats app-controlled classes as data.
mkdir -p "$test_tmp/restore-bin"
export OMARCHY_RESTORE_TEST="$test_tmp"
cat >"$test_tmp/restore-bin/hyprctl" <<'SH'
#!/bin/bash
if [[ $1 == "clients" ]]; then
  printf '[{"class":"chrome-discord.com__channels_@me-Default","workspace":{"id":2},"address":"0x50","focusHistoryID":5}]\n'
  exit 0
fi
sleep 0.1
touch "$OMARCHY_RESTORE_TEST/switched"
printf '%s\n' "$*" >>"$OMARCHY_RESTORE_TEST/dispatch"
SH
cat >"$test_tmp/restore-bin/uwsm-app" <<'SH'
#!/bin/bash
[[ -e $OMARCHY_RESTORE_TEST/switched ]] || touch "$OMARCHY_RESTORE_TEST/too-early"
printf '%s\n' "$@" >"$OMARCHY_RESTORE_TEST/launch"
SH
chmod +x "$test_tmp/restore-bin/"*
(
  export XDG_STATE_HOME="$test_tmp/restore-state"
  mkdir -p "$XDG_STATE_HOME/omarchy/ml"
  jq -nc --arg hostile "firefox; touch $test_tmp/unexpected; #" \
    '{workspace:2,apps:["firefox","chrome-discord.com__channels_@me-Default",$hostile]}' >"$XDG_STATE_HOME/omarchy/ml/sessions.jsonl"
  PATH="$test_tmp/restore-bin:$PATH" "$ROOT/bin/omarchy-ml-workspace" restore
)
for attempt in {1..20}; do
  [[ -s $test_tmp/launch || -e $test_tmp/unexpected ]] && break
  sleep 0.05
done
[[ ! -e $test_tmp/unexpected ]] || fail "a saved class cannot run a shell command"
[[ ! -e $test_tmp/too-early ]] || fail "restore waits for the workspace switch"
[[ -f $test_tmp/launch && $(<"$test_tmp/launch") == $'--\ngtk-launch\nfirefox' ]] ||
  fail "restore launches a saved desktop entry by argument"
grep -Fq "focuswindow address:0x50" "$test_tmp/dispatch" ||
  fail "restore focuses the Discord web app already on the workspace"
pass "workspace restore dispatches before launching and treats saved classes as data"

gpu_bin="$test_tmp/gpu-bin"
mkdir -p "$gpu_bin"
cat > "$gpu_bin/nvidia-smi" <<'SH'
#!/bin/bash
if [[ ${1:-} == *query-compute-apps* ]]; then
  [[ -n ${GPU_APPS:-} ]] && printf '%s\n' "$GPU_APPS"
  exit 0
fi
[[ -n ${GPU_LINE:-} ]] && printf '%s\n' "$GPU_LINE"
exit 0
SH
cat > "$gpu_bin/sudo" <<'SH'
#!/bin/bash
case "$1" in
  mkdir) ;;
  tee) cat >> "$LIMITS_OUT" ;;
  *) printf 'Unexpected sudo call: %s\n' "$*" >&2; exit 1 ;;
esac
SH
chmod +x "$gpu_bin/nvidia-smi" "$gpu_bin/sudo"

[[ $(PATH="$gpu_bin:$PATH" GPU_LINE="86, 14336, 24576, 71" "$ROOT/bin/omarchy-ml-gpu-status") == "86% 14/24G 71°" ]] ||
  fail "gpu status parses the real nvidia-smi numbers into the bar line"
if PATH="$gpu_bin:$PATH" GPU_LINE="" "$ROOT/bin/omarchy-ml-gpu-status" >/dev/null 2>&1; then
  fail "gpu status stays quiet when no card answers"
fi
pass "gpu status is one line for the bar"

printed_torch_index() {
  local output
  output=$(OMARCHY_ML_GPU="$1" "$ROOT/bin/omarchy-install-ml-pytorch" --print-index) || return
  printf '%s\n' "${output%%$'\n'*}"
}

index_line=$(printed_torch_index nvidia)
[[ $index_line == "https://download.pytorch.org/whl/cu132" ]] ||
  fail "pytorch names the cuda wheel index" "$index_line"
[[ $(printed_torch_index rocm) == "https://download.pytorch.org/whl/rocm7.1" ]] ||
  fail "pytorch names the rocm wheel index"
[[ $(printed_torch_index cpu) == "https://download.pytorch.org/whl/cpu" ]] ||
  fail "pytorch names the cpu wheel index"
pass "pytorch tells you which wheel index it will use"

plan=$("$ROOT/bin/omarchy-install-ml-gpu" --print-plan nvidia)
[[ $plan == *"cuda"* && $plan == *"nvidia-container-toolkit"* && $plan == *"check nvidia-smi"* ]] ||
  fail "nvidia install names the toolkit and the check" "$plan"
rocm_plan=$("$ROOT/bin/omarchy-install-ml-gpu" --print-plan rocm)
[[ $rocm_plan == *"hip-runtime-amd"* && $rocm_plan == *"rocm-smi-lib"* && $rocm_plan == *"check rocm-smi"* ]] ||
  fail "rocm install names the userland and the check" "$rocm_plan"
pass "gpu install refuses to claim success before the card answers"

ollama_bin="$test_tmp/ollama-bin"
ollama_dropin="$test_tmp/ollama.conf"
ollama_service_log="$test_tmp/ollama-service"
mkdir -p "$ollama_bin"
cat > "$ollama_bin/systemctl" <<'SH'
#!/bin/bash
[[ $1 == "cat" && $2 == "ollama.service" ]]
SH
cat > "$ollama_bin/sudo" <<'SH'
#!/bin/bash
case "$*" in
  "mkdir -p /etc/systemd/system/ollama.service.d" | "chgrp ollama "* | "chmod 755 "* | "chmod 775 "*)
    ;;
  "tee /etc/systemd/system/ollama.service.d/omarchy-models.conf")
    cat > "$OMARCHY_TEST_OLLAMA_DROPIN"
    ;;
  "systemctl daemon-reload" | "systemctl restart ollama.service")
    printf '%s\n' "$*" >> "$OMARCHY_TEST_OLLAMA_SERVICE_LOG"
    ;;
  setfacl\ -m\ u:ollama:x\ *)
    ;;
  *)
    printf 'Unexpected sudo call: %s\n' "$*" >&2
    exit 1
    ;;
esac
SH
chmod +x "$ollama_bin/systemctl" "$ollama_bin/sudo"

run_ollama_helper() {
  OMARCHY_TEST_OLLAMA_DROPIN="$ollama_dropin" OMARCHY_TEST_OLLAMA_SERVICE_LOG="$ollama_service_log" \
    PATH="$ollama_bin:$ROOT/bin:$PATH" "$ROOT/bin/$1" "${@:2}"
}

run_ollama_helper omarchy-ml-models >/dev/null
[[ -d $HOME/models ]] || fail "models directory is created"
mkdir -p "$HOME/.cache/huggingface"
if run_ollama_helper omarchy-ml-models --link >"$test_tmp/link.err" 2>&1; then
  fail "linking refuses to hide a cache that already has a directory"
fi
grep -q "mv $HOME/.cache/huggingface" "$test_tmp/link.err" ||
  fail "the refusal tells you how to move the cache"
[[ -L $HOME/.ollama/models ]] || fail "an empty ollama cache becomes a link into models"
grep -Fxq "Environment=OLLAMA_MODELS=$HOME/models/ollama" "$ollama_dropin" ||
  fail "the Ollama service uses the linked models directory"
[[ $(<"$ollama_service_log") == $'systemctl daemon-reload\nsystemctl restart ollama.service' ]] ||
  fail "linking models reloads the unit files and restarts Ollama" "$(cat "$ollama_service_log")"
pass "models stay out of the root disk when you ask"

export OMARCHY_ML_DATA_ROOT="$test_tmp/missing-data"
if run_ollama_helper omarchy-ml-data-disk --print >"$test_tmp/data-missing" 2>&1; then
  fail "a missing dataset disk is not treated as ready"
fi
grep -q "HF_HOME=$test_tmp/missing-data/huggingface" "$test_tmp/data-missing" ||
  fail "the dataset plan names the cache paths"
grep -q "Mount a second drive" "$test_tmp/data-missing" ||
  fail "the dataset plan says how to mount the drive"
export OMARCHY_ML_DATA_ROOT="$test_tmp/data"
mkdir -p "$OMARCHY_ML_DATA_ROOT"
run_ollama_helper omarchy-ml-data-disk >/dev/null
grep -q "OLLAMA_MODELS=$test_tmp/data/models/ollama" "$XDG_CONFIG_HOME/environment.d/omarchy-ml-data.conf" ||
  fail "dataset caches are written for the next login"
grep -Fxq "Environment=OLLAMA_MODELS=$test_tmp/data/models/ollama" "$ollama_dropin" ||
  fail "the Ollama service uses the dataset disk"
[[ $(wc -l < "$ollama_service_log") -eq 4 ]] ||
  fail "configuring the dataset disk reloads and restarts Ollama again" "$(cat "$ollama_service_log")"
pass "dataset disk layout points caches at the second drive"

[[ $(PATH="$gpu_bin:$PATH" GPU_APPS="1234" "$ROOT/bin/omarchy-ml-long-job" once) == inhibit ]] ||
  fail "a running gpu job asks to stay awake"
[[ $(PATH="$gpu_bin:$PATH" GPU_APPS="" "$ROOT/bin/omarchy-ml-long-job" once) == idle ]] ||
  fail "an idle gpu does not hold the lid"

rocm_bin="$test_tmp/rocm-bin"
mkdir -p "$rocm_bin"
cat > "$rocm_bin/omarchy-cmd-present" <<SH
#!/bin/bash
[[ \${1:-} == "nvidia-smi" ]] && exit 1
exec "$ROOT/bin/omarchy-cmd-present" "\$@"
SH
chmod +x "$rocm_bin/omarchy-cmd-present"
cat > "$rocm_bin/rocm-smi" <<'SH'
#!/bin/bash
printf '%s\n' "$ROCM_OUTPUT"
SH
chmod +x "$rocm_bin/rocm-smi"
[[ $(PATH="$rocm_bin:$PATH" ROCM_OUTPUT="No KFD PIDs currently running" "$ROOT/bin/omarchy-ml-long-job" once) == idle ]] ||
  fail "an idle ROCm machine does not hold the lid"
[[ $(PATH="$rocm_bin:$PATH" ROCM_OUTPUT=$'================= Processes =================\nGPU  PID\n0    1234' "$ROOT/bin/omarchy-ml-long-job" once) == inhibit ]] ||
  fail "a running ROCm process asks to stay awake"

limits_out="$test_tmp/limits.out"
: > "$limits_out"
LIMITS_OUT="$limits_out" PATH="$gpu_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-ml-long-job" limits >/dev/null
grep -q "DefaultLimitNOFILE=1048576" "$limits_out" ||
  fail "long jobs raise the user manager's open file limit"
grep -q "* soft nofile 1048576" "$limits_out" ||
  fail "long jobs raise the login open file limit"
pass "long jobs hold sleep only while the gpu is busy"

stub="$test_tmp/bin"
mkdir -p "$stub"
cat > "$stub/pw-record" <<'SH'
#!/bin/bash
touch "${@: -1}"
exec sleep 30
SH
cat > "$stub/whisper-cli" <<'SH'
#!/bin/bash
printf '%s\n' "$*" > "$WHISPER_ARGV"
wav=""
prev=""
for arg in "$@"; do
  if [[ $prev == "-f" ]]; then
    wav=$arg
  fi
  prev=$arg
done
printf 'hello from whisper\n' > "$wav.txt"
SH
cat > "$stub/wtype" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$WHISPER_LOG"
SH
cat > "$stub/ollama" <<'SH'
#!/bin/bash
exit 0
SH
cat > "$stub/xdg-terminal-exec" <<'SH'
#!/bin/bash
printf '%s\n' "$*" > "$CHAT_LOG"
SH
chmod +x "$stub/pw-record" "$stub/whisper-cli" "$stub/wtype" "$stub/ollama" "$stub/xdg-terminal-exec"
export WHISPER_ARGV="$test_tmp/whisper.argv"
export WHISPER_LOG="$test_tmp/whisper.log"
export OMARCHY_WHISPER_MODEL="$test_tmp/model.bin"
printf 'model\n' > "$OMARCHY_WHISPER_MODEL"
PATH="$stub:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-dictation-whisper-cli" start
PATH="$stub:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-dictation-whisper-cli" stop
[[ $(<"$WHISPER_LOG") == "-- hello from whisper" ]] ||
  fail "whisper.cpp types the transcript into the focused window" "$(cat "$WHISPER_LOG" 2>/dev/null)"
rm -f "$WHISPER_LOG"
PATH="$stub:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-dictation-whisper-cli" stop
[[ ! -e $WHISPER_LOG ]] ||
  fail "stopping with nothing recording types the previous transcript"
pass "hold-to-talk types what whisper.cpp heard"

(
  "$ROOT/bin/omarchy-dictation-whisper-cli" model "$OMARCHY_WHISPER_MODEL" >/dev/null
  "$ROOT/bin/omarchy-dictation-whisper-cli" language en >/dev/null
  "$ROOT/bin/omarchy-dictation-whisper-cli" word Omarchy >/dev/null
  "$ROOT/bin/omarchy-dictation-whisper-cli" word --app Alacritty kubectl >/dev/null
  "$ROOT/bin/omarchy-dictation-whisper-cli" word --drop Omarchy >/dev/null

  export PATH="$stub:$ROOT/bin:$PATH"
  export OMARCHY_ML_APP_CLASS=Alacritty
  unset OMARCHY_WHISPER_MODEL
  "$ROOT/bin/omarchy-dictation-whisper-cli" start
  "$ROOT/bin/omarchy-dictation-whisper-cli" stop
  grep -q -- '-l en' "$WHISPER_ARGV" || fail "dictation uses the language you set" "$(cat "$WHISPER_ARGV")"
  grep -q -- '--prompt kubectl' "$WHISPER_ARGV" || fail "the focused app adds its own words" "$(cat "$WHISPER_ARGV")"
  if grep -q 'Omarchy' "$WHISPER_ARGV"; then
    fail "a dropped word is not sent to whisper" "$(cat "$WHISPER_ARGV")"
  fi

  export OMARCHY_ML_APP_CLASS=firefox
  "$ROOT/bin/omarchy-dictation-whisper-cli" start
  "$ROOT/bin/omarchy-dictation-whisper-cli" stop
  if grep -q 'kubectl' "$WHISPER_ARGV"; then
    fail "another app does not inherit the words" "$(cat "$WHISPER_ARGV")"
  fi

  # A settings error must still stop the owned recording.
  printf '{\n' > "$XDG_CONFIG_HOME/omarchy/ml/dictation.json"
  rm -f "$WHISPER_ARGV" "$WHISPER_LOG"
  "$ROOT/bin/omarchy-dictation-whisper-cli" start
  recorder_pid=$(<"$XDG_RUNTIME_DIR/omarchy-whisper/record.pid")
  stop_status=0
  "$ROOT/bin/omarchy-dictation-whisper-cli" stop 2>"$test_tmp/settings.err" || stop_status=$?
  for attempt in {1..20}; do
    kill -0 "$recorder_pid" 2>/dev/null || break
    sleep 0.05
  done
  if kill -0 "$recorder_pid" 2>/dev/null; then
    kill "$recorder_pid" 2>/dev/null || true
    fail "invalid settings leave the recorder running"
  fi
  (( stop_status != 0 )) || fail "invalid settings are reported"
  [[ ! -e $XDG_RUNTIME_DIR/omarchy-whisper/record.pid && ! -e $WHISPER_ARGV && ! -e $WHISPER_LOG ]] ||
    fail "invalid settings clear the recorder without transcribing or typing"
  grep -Fq "Cannot read dictation settings" "$test_tmp/settings.err" ||
    fail "dictation names the settings error" "$(cat "$test_tmp/settings.err")"
  pass "dictation stops recording before reporting invalid settings"

  export CHAT_LOG="$test_tmp/chat.log"
  "$ROOT/bin/omarchy-ml-chat" model qwen2.5 >/dev/null
  "$ROOT/bin/omarchy-ml-chat"
  grep -q 'ollama run qwen2.5' "$CHAT_LOG" || fail "chat opens the model you named" "$(cat "$CHAT_LOG")"
    pass "dictation words and the chat model are yours to set"
)

[[ $("$ROOT/bin/omarchy-launch-jupyter" --print) == "http://127.0.0.1:8888/lab" ]] ||
  fail "jupyter stays on localhost"
note_line=$(grep -F 'omarchy-notification-send' "$ROOT/bin/omarchy-launch-jupyter")
[[ $note_line != *'$url'* && $note_line != *token* ]] ||
  fail "jupyter notification leaves the token out" "$note_line"
grep -Fq 'chmod 600 "$state/jupyter.url"' "$ROOT/bin/omarchy-launch-jupyter" ||
  fail "jupyter url file is owner-only"
pass "jupyter stays local and keeps its token private"

run_node_test <<'JS'
const fs = require('fs')
const source = fs.readFileSync(root + '/shell/plugins/panels/gpu/Service.qml', 'utf8')
const functionText = source.match(/function isPlaced\([^]*?\n  \}/)[0]
const isPlaced = new Function(functionText + '; return isPlaced')()
assert(isPlaced({layout: {right: [{id: 'local.gpu'}]}}, 'local.gpu'), 'a scoped clone detects its own bar placement')
assert(!isPlaced({layout: {right: [{id: 'omarchy.gpu'}]}}, 'local.gpu'), 'a removed clone does not keep polling')
JS

run_node_test <<'JS'
const fs = require('fs'), vm = require('vm')
const source = fs.readFileSync(root + '/shell/plugins/panels/gpu/BarWidget.qml', 'utf8')
const expression = source.match(/readonly property var (?:gpuService|gpu): ([^\n]+)/)[1]
const state = {moduleName: 'local.gpu', bar: {shell: {serviceFor: id => id === 'local.gpu' ? {label: '45%'} : null}}}
assertEqual(vm.runInNewContext(expression, {root: state, bar: state.bar}).label, '45%', 'the cloned widget reads its own scoped service')
JS
