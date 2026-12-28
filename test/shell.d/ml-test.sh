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
export PATH="$ROOT/bin:$PATH"
mkdir -p "$HOME" "$XDG_CONFIG_HOME" "$XDG_STATE_HOME" "$XDG_RUNTIME_DIR"

# Expected digest phrases come from the catalog the script itself uses, so
# rewording an English entry cannot break these assertions.
i18n_count() {
  omarchy-i18n --count "$1" "$2" "$1" "${@:3}"
}

intent() {
  "$ROOT/bin/omarchy-ml-intent" --print "$@"
}

[[ $(intent "dim the laptop screen") == "omarchy-brightness-display 20%-" ]] ||
  fail "asking to dim the laptop screen lowers the brightness"
[[ $(intent "shot the left monitor") == "omarchy-capture-screenshot" ]] ||
  fail "asking for a shot runs the screenshot command"
[[ $(intent "clipboard history") == "omarchy-shell shell summon omarchy.clipboard" ]] ||
  fail "a sentence can land on the clipboard history action"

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
for n in $(seq 1 12); do
  write_note "chat-$n" Slack "new message" "#ops"
done
write_note reminder Omarchy "stand up" ""

digest=$("$ROOT/bin/omarchy-ml-notify-fold" "$notify_dir")
expected_digest="$(i18n_count 3 ml.failedBuilds), $(i18n_count 12 ml.messagesFrom "#ops")"
[[ $digest == "$expected_digest" ]] ||
  fail "notifications fold into one line" "$digest"

history="$HOME/.local/state/omarchy/notifications/history.json"
mkdir -p "${history%/*}"
jq -s '. + [null, false]' "$notify_dir"/*.json > "$history"
[[ $("$ROOT/bin/omarchy-ml-notify-fold") == "$digest" ]] ||
  fail "notification fold reads the shell's current history store"
write_note ci-2 GitHub "build succeeded" "api"
write_note chat-ci Slack "new build workflow" "#ci"
mixed=$("$ROOT/bin/omarchy-ml-notify-fold" "$notify_dir")
expected_mixed="$(i18n_count 2 ml.failedBuilds), $(i18n_count 1 ml.builds), $(i18n_count 13 ml.messagesFrom "#ops, #ci")"
[[ $mixed == "$expected_mixed" ]] || fail "mixed build outcomes and chat sources retain their own counts" "$mixed"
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
# A deleted capture leaves its index row behind but must not be returned.
if "$ROOT/bin/omarchy-ml-shot" search "calendar" >/dev/null 2>&1; then
  fail "a deleted screenshot is not returned by search"
fi
# An equal score goes to the newer capture, not the first row in the index.
red2="$shot_dir/red2.png"
cp "$red" "$red2"
"$ROOT/bin/omarchy-ml-shot" index --path "$red2" --text "segfault red error dialog" --mtime "$(python3 -c 'import datetime; print(datetime.datetime(2026,10,15,12,0).timestamp())')" >/dev/null
found=$("$ROOT/bin/omarchy-ml-shot" search "red")
[[ $found == "$red2" ]] || fail "a tie in score goes to the newer capture" "$found"
pass "screenshot search matches color, words, and weekday"

clients="$test_tmp/clients.json"
cat > "$clients" <<'EOF'
[
  {"class": "Alacritty", "workspace": {"id": 1}, "address": "0x1"},
  {"class": "firefox", "workspace": {"id": 1}, "address": "0x2"},
  {"class": "code", "workspace": {"id": 1}, "address": "0x3"}
]
EOF
OMARCHY_ML_ACTIVE_WORKSPACE=1 OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" record
OMARCHY_ML_ACTIVE_WORKSPACE=1 OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" record
cat > "$clients" <<'EOF'
[{"class": "Alacritty", "workspace": {"id": 2}, "address": "0x9"}]
EOF
OMARCHY_ML_ACTIVE_WORKSPACE=2 OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" record
suggestion=$(OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" suggest)
[[ $suggestion == $'1\tAlacritty,firefox,code' ]] ||
  fail "the usual window set wins" "$suggestion"
mkdir -p "$HOME/.local/share/applications"
printf '[Desktop Entry]\nType=Application\nName=Firefox\nExec=firefox\nStartupWMClass=firefox\n' >"$HOME/.local/share/applications/firefox.desktop"
restore=$("$ROOT/bin/omarchy-ml-workspace" restore --print)
grep -Fq "gio launch" <<<"$restore" ||
  fail "restore prints a launch for each app" "$restore"
train=$("$ROOT/bin/omarchy-ml-workspace" train --print)
grep -Fq 'workspace = "9"' <<<"$train" ||
  fail "training workspace opens the notebook on workspace 9" "$train"
grep -Fq "omarchy-launch-jupyter" <<<"$train" ||
  fail "training workspace opens the notebook through its launcher" "$train"
grep -Eq "btop|nvtop" <<<"$train" ||
  fail "training workspace opens a gpu monitor" "$train"
cat > "$clients" <<'EOF'
[{"class": "Alacritty", "workspace": {"id": 9}, "address": "0xabc"}]
EOF
park=$(OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" park --print)
[[ $park == *'workspace = "special:mltrain"'* && $park == *'window = "address:0xabc"'* ]] ||
  fail "parking moves the training windows off the current workspace" "$park"
pass "workspace restore learns the sets you reopen"

[[ $(OMARCHY_ML_GPU_STATUS="86% 14/24G 71°" "$ROOT/bin/omarchy-ml-gpu-status") == "86% 14/24G 71°" ]] ||
  fail "gpu status prints the bar line"
if OMARCHY_ML_GPU_STATUS="" "$ROOT/bin/omarchy-ml-gpu-status" >/dev/null 2>&1; then
  fail "gpu status stays quiet when no card answers"
fi
pass "gpu status is one line for the bar"

# A suspended NVIDIA card must not be woken by a status query.
gpu_sysfs="$test_tmp/sysfs"
mkdir -p "$gpu_sysfs/card1/device/power"
printf '0x10de\n' >"$gpu_sysfs/card1/device/vendor"
printf 'suspended\n' >"$gpu_sysfs/card1/device/power/runtime_status"
gpu_bin="$test_tmp/gpu-bin"
gpu_called="$test_tmp/nvidia-smi-called"
mkdir -p "$gpu_bin"
cat >"$gpu_bin/nvidia-smi" <<SH
#!/bin/bash
: >"$gpu_called"
printf '10, 1024, 8192, 50\n'
SH
chmod +x "$gpu_bin/nvidia-smi"
if OMARCHY_ML_GPU_SYSFS="$gpu_sysfs" PATH="$gpu_bin:$PATH" "$ROOT/bin/omarchy-ml-gpu-status" >/dev/null 2>&1 || [[ -e $gpu_called ]]; then
  fail "a suspended nvidia card is left asleep instead of queried"
fi
# If another NVIDIA card is active, status still queries and reports it.
mkdir -p "$gpu_sysfs/card2/device/power"
printf '0x10de\n' >"$gpu_sysfs/card2/device/vendor"
printf 'active\n' >"$gpu_sysfs/card2/device/power/runtime_status"
active_status=$(OMARCHY_ML_GPU_SYSFS="$gpu_sysfs" PATH="$gpu_bin:$PATH" "$ROOT/bin/omarchy-ml-gpu-status")
[[ $active_status == "10% 1/8G 50°" && -e $gpu_called ]] ||
  fail "an active nvidia card is still reported when another card is suspended" "$active_status"
pass "gpu status leaves a runtime-suspended card asleep"

index_output=$(OMARCHY_ML_GPU=nvidia "$ROOT/bin/omarchy-install-ml-pytorch" --print-index)
index_line=${index_output%%$'\n'*}
[[ $index_line == "https://download.pytorch.org/whl/cu132" ]] ||
  fail "pytorch names the cuda wheel index" "$index_line"
index_output=$(OMARCHY_ML_GPU=rocm "$ROOT/bin/omarchy-install-ml-pytorch" --print-index)
[[ ${index_output%%$'\n'*} == "https://download.pytorch.org/whl/rocm7.1" ]] ||
  fail "pytorch names the rocm wheel index"
index_output=$(OMARCHY_ML_GPU=cpu "$ROOT/bin/omarchy-install-ml-pytorch" --print-index)
[[ ${index_output%%$'\n'*} == "https://download.pytorch.org/whl/cpu" ]] ||
  fail "pytorch names the cpu wheel index"
pass "pytorch tells you which wheel index it will use"

plan=$("$ROOT/bin/omarchy-install-ml-gpu" --print-plan nvidia)
[[ $plan == *"cuda"* && $plan == *"nvidia-container-toolkit"* && $plan == *"check nvidia-smi"* ]] ||
  fail "nvidia install names the toolkit and the check" "$plan"
rocm_plan=$("$ROOT/bin/omarchy-install-ml-gpu" --print-plan rocm)
[[ $rocm_plan == *"hip-runtime-amd"* && $rocm_plan == *"rocm-smi-lib"* && $rocm_plan == *"check rocm-smi"* ]] ||
  fail "rocm install names the userland and the check" "$rocm_plan"
pass "gpu install refuses to claim success before the card answers"

model_bin="$test_tmp/model-bin"
mkdir -p "$model_bin"
export MODEL_SERVICE_CALLS="$test_tmp/model-service-calls" MODEL_SERVICE_STORE="$test_tmp/old-models"
mkdir -p "$MODEL_SERVICE_STORE/blobs"
printf 'saved model\n' >"$MODEL_SERVICE_STORE/blobs/sha256-existing"
cat >"$model_bin/systemctl" <<'SHMODEL'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$MODEL_SERVICE_CALLS"
if [[ $1 == "show" ]]; then printf 'OLLAMA_MODELS=%s\n' "$MODEL_SERVICE_STORE"; fi
exit 0
SHMODEL
cat >"$model_bin/sudo" <<'SHMODEL'
#!/bin/bash
printf 'sudo %s\n' "$*" >>"$MODEL_SERVICE_CALLS"
case $1 in
  tee) cat >"$2" ;;
  mktemp) mktemp "${MODEL_SERVICE_CALLS}.stage.XXXXXX" ;;
  mv) mv "$3" "$MODEL_SERVICE_CALLS.dropin" ;;
  test | bash) exec "$@" ;;
  mkdir) if [[ $* != *"/etc/systemd/"* ]]; then exec "$@"; fi ;;
esac
SHMODEL
cat >"$model_bin/id" <<'SHMODEL'
#!/bin/bash
if [[ $1 == "ollama" ]]; then exit 0; fi
exec /usr/bin/id "$@"
SHMODEL
chmod +x "$model_bin/"*
models_run() {
  PATH="$model_bin:$PATH" "$ROOT/bin/omarchy-ml-models" "$@"
}
models_run >/dev/null
[[ -d $HOME/models ]] || fail "models directory is created"
mkdir -p "$HOME/.cache/huggingface"
if models_run --link >"$test_tmp/link.err" 2>&1; then
  fail "linking refuses to hide a cache that already has a directory"
fi
grep -q "mv $HOME/.cache/huggingface" "$test_tmp/link.err" ||
  fail "the refusal tells you how to move the cache"
[[ -L $HOME/.ollama/models ]] || fail "an empty ollama cache becomes a link into models"
grep -q 'sudo systemctl daemon-reload' "$MODEL_SERVICE_CALLS" || fail "model links reload the service drop-in"
grep -q 'sudo chown -R ollama:ollama' "$MODEL_SERVICE_CALLS" || fail "the service can write its model directory"
[[ $(cat "$HOME/models/ollama/blobs/sha256-existing") == "saved model" ]] || fail "moving the service must preserve downloaded models"
[[ -s $MODEL_SERVICE_STORE/blobs/sha256-existing ]] || fail "the original model store stays intact"
rm "$HOME/.ollama/models"
ln -s "$test_tmp/existing-elsewhere" "$HOME/.ollama/models"
: >"$MODEL_SERVICE_CALLS"
if models_run --link >"$test_tmp/link-other.err" 2>&1; then fail "a different existing model link must be rejected"; fi
[[ ! -s $MODEL_SERVICE_CALLS ]] || fail "a conflicting model link must not reconfigure the service"
pass "models stay out of the root disk when you ask"

export OMARCHY_ML_DATA_ROOT="$test_tmp/missing-data"
if "$ROOT/bin/omarchy-ml-data-disk" --print >"$test_tmp/data-missing" 2>&1; then
  fail "a missing dataset disk is not treated as ready"
fi
grep -q "HF_HOME=$test_tmp/missing-data/huggingface" "$test_tmp/data-missing" ||
  fail "the dataset plan names the cache paths"
grep -q "Mount a second drive" "$test_tmp/data-missing" ||
  fail "the dataset plan says how to mount the drive"
export OMARCHY_ML_DATA_ROOT="$test_tmp/data"
mkdir -p "$OMARCHY_ML_DATA_ROOT"
OMARCHY_OLLAMA_DROPIN="$test_tmp/ollama.conf" "$ROOT/bin/omarchy-ml-data-disk" >/dev/null
grep -q "OLLAMA_MODELS=$test_tmp/data/models/ollama" "$XDG_CONFIG_HOME/environment.d/omarchy-ml-data.conf" ||
  fail "dataset caches are written for the next login"
grep -q "OLLAMA_MODELS=$test_tmp/data/models/ollama" "$test_tmp/ollama.conf" ||
  fail "ollama.service is pointed at the second drive"
pass "dataset disk layout points caches at the second drive"

[[ $(OMARCHY_ML_GPU_BUSY=1 "$ROOT/bin/omarchy-ml-long-job" once) == inhibit ]] ||
  fail "a running gpu job asks to stay awake"
[[ $(OMARCHY_ML_GPU_BUSY=0 "$ROOT/bin/omarchy-ml-long-job" once) == idle ]] ||
  fail "an idle gpu does not hold the lid"
"$ROOT/bin/omarchy-ml-long-job" limits >/dev/null
grep -q "DefaultLimitNOFILE=1048576" "$XDG_CONFIG_HOME/systemd/user.conf.d/omarchy-ml.conf" ||
  fail "long jobs raise the open file limit"
pass "long jobs hold sleep only while the gpu is busy"

stub="$test_tmp/bin"
mkdir -p "$stub"
cat > "$stub/pw-record" <<'SH'
#!/bin/bash
wav="${@: -1}"
trap 'sleep 0.1; printf complete >"$wav"; exit 0' TERM
touch "$wav"
while true; do sleep 0.05; done
SH
cat > "$stub/whisper-cli" <<'SH'
#!/bin/bash
wav=""
prev=""
for arg in "$@"; do
  if [[ $prev == "-f" ]]; then
    wav=$arg
  fi
  prev=$arg
done
[[ $(cat "$wav") == "complete" ]] || exit 91
printf 'hello from whisper\n' > "$wav.txt"
SH
cat > "$stub/wtype" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$WHISPER_LOG"
SH
chmod +x "$stub/pw-record" "$stub/whisper-cli" "$stub/wtype"
export XDG_RUNTIME_DIR="$test_tmp/runtime"
mkdir -p "$XDG_RUNTIME_DIR"
export WHISPER_LOG="$test_tmp/whisper.log"
export OMARCHY_WHISPER_MODEL="$test_tmp/model.bin"
printf 'model\n' > "$OMARCHY_WHISPER_MODEL"
PATH="$stub:$PATH" "$ROOT/bin/omarchy-dictation-whisper-cli" start
PATH="$stub:$PATH" "$ROOT/bin/omarchy-dictation-whisper-cli" stop
[[ $(<"$WHISPER_LOG") == "-- hello from whisper" ]] ||
  fail "whisper.cpp types the transcript into the focused window" "$(cat "$WHISPER_LOG" 2>/dev/null)"
PATH="$stub:$PATH" "$ROOT/bin/omarchy-dictation-whisper-cli" stop
[[ $(<"$WHISPER_LOG") == "-- hello from whisper" ]] ||
  fail "a second stop types the recording again" "$(cat "$WHISPER_LOG" 2>/dev/null)"
printf '#!/bin/bash\nexit 0\n' >"$stub/omarchy-pkg-drop"
printf '#!/bin/bash\nexit 0\n' >"$stub/hyprctl"
chmod +x "$stub/omarchy-pkg-drop" "$stub/hyprctl"
PATH="$stub:$PATH" "$ROOT/bin/omarchy-dictation-whisper-cli" start
PATH="$stub:$PATH" "$ROOT/bin/omarchy-remove-dictation-whisper-cli"
[[ $(<"$WHISPER_LOG") == "-- hello from whisper" ]] || fail "removal must cancel without typing another transcript"
[[ ! -e $XDG_RUNTIME_DIR/omarchy-whisper/record.pid && ! -e $XDG_RUNTIME_DIR/omarchy-whisper/dictate.wav ]] || fail "removal stops and cleans the active recording"
pass "hold-to-talk types what whisper.cpp heard"

[[ $("$ROOT/bin/omarchy-launch-jupyter" --print) == "http://127.0.0.1:8888/lab" ]] ||
  fail "jupyter stays on localhost"
mkdir -p "$XDG_CONFIG_HOME/omarchy/extensions"
cat > "$XDG_CONFIG_HOME/omarchy/extensions/omarchy-menu.jsonc" <<'EOF'
{ "system.about": { "label": "About", "action": "omarchy-launch-about-custom" } }
EOF
about=$("$ROOT/bin/omarchy-ml-intent" --print "about system")
[[ $about == "omarchy-launch-about-custom" ]] ||
  fail "a menu override replaces the shipped action" "$about"
cat > "$XDG_CONFIG_HOME/omarchy/extensions/omarchy-menu.jsonc" <<'EOF'
{ "system.suspend": { "disabled": "true" } }
EOF
if intent "suspend the machine" 2>/dev/null | grep -q "omarchy-system suspend"; then
  fail "an action disabled by override must not run from a sentence"
fi
pass "menu overrides replace shipped actions"

# The workspace restores counts and placement through the real production functions.
python3 - "$ROOT" "$test_tmp" <<'PYTEST'
import ast, json, os, pathlib, subprocess, sys
root, scratch = map(pathlib.Path, sys.argv[1:])
source = (root / "bin/omarchy-ml-workspace").read_text().split("<<'PY'\n", 1)[1].rsplit("\nPY", 1)[0]
namespace = {}
exec(compile(source.split("\nargs =", 1)[0], "workspace", "exec"), namespace)
applications = scratch / "desktop-data/applications"
applications.mkdir(parents=True)
for name, wmclass in [("org.gnome.Nautilus", "org.gnome.Nautilus"), ("firefox", "firefox")]:
  (applications / (name + ".desktop")).write_text("[Desktop Entry]\nType=Application\nName=Test\nExec=true\nStartupWMClass=" + wmclass + "\n")
os.environ["XDG_DATA_HOME"] = str(applications.parent)
os.environ.pop("OMARCHY_ML_CLIENTS", None)
os.environ.pop("OMARCHY_ML_ACTIVE_WORKSPACE", None)
rows = [{"class": "firefox", "address": "0x1", "workspace": {"id": 1}}]
calls = []
def run(command, **kwargs):
  assert not kwargs.get("shell"), "window classes must never become shell code"
  calls.append(command)
  if command[:2] == ["hyprctl", "activeworkspace"]:
    return subprocess.CompletedProcess(command, 0, json.dumps({"id": 3}))
  if command[:2] == ["hyprctl", "clients"]:
    return subprocess.CompletedProcess(command, 0, json.dumps(rows))
  return subprocess.CompletedProcess(command, 0, "")
def popen(command, **kwargs):
  assert not kwargs.get("shell"), "window classes must never become shell code"
  calls.append(command)
  rows.append({"class": "firefox", "address": "0x2", "workspace": {"id": 7}})
  return None
namespace["subprocess"].run = run
namespace["subprocess"].Popen = popen
busy = [{"class": "other", "workspace": {"id": 1}}] * 3 + [{"class": "firefox", "workspace": {"id": 3}}]
assert namespace["grouped"](busy) == (3, ["firefox"])
assert namespace["launch_for"]("org.gnome.Nautilus")[-1].endswith("org.gnome.Nautilus.desktop")
namespace["open_row"]({"workspace": 3, "apps": ["firefox", "firefox", "app; touch /tmp/injected #"]}, False)
assert [c[2] for c in calls if c[:2] == ["hyprctl", "dispatch"] and "hl.dsp.focus" in c[2]] == ['hl.dsp.focus({ workspace = "3" })']
assert not [c for c in calls if c[:3] == ["hyprctl", "dispatch", "exec"]], "launches must not go through dispatch exec"
launched = [c for c in calls if c[:2] == ["uwsm-app", "--"]]
assert len(launched) == 1, launched
moves = [c[2] for c in calls if c[:2] == ["hyprctl", "dispatch"] and "hl.dsp.window.move" in c[2]]
assert moves == ['hl.dsp.window.move({ workspace = "3", follow = false, window = "address:0x1" })', 'hl.dsp.window.move({ workspace = "3", follow = false, window = "address:0x2" })'], moves
assert all("touch /tmp" not in str(c) for c in calls)
print("ok - workspace save uses the active workspace and restores desktop launchers, counts, and placement safely")
PYTEST


# Omasnap's saved-image notification identifies the actual file, independently of timestamps.
(
  capture_bin=$(mktemp -d)
  trap 'rm -rf "$capture_bin"' EXIT
  export CAPTURE_OUTPUT="$test_tmp/captured with spaces.png" CAPTURE_INDEX_ARGS="$test_tmp/capture-index-args"
  export CAPTURE_INDEX_RELEASE="$test_tmp/index-release" CAPTURE_INDEX_DONE="$test_tmp/index-done"
  cat >"$capture_bin/omasnap" <<'SHCAP'
#!/bin/bash
if [[ " $* " == *" --save "* ]]; then
  touch "$CAPTURE_OUTPUT"
  omarchy-notification-send --app-name omasnap --image "$CAPTURE_OUTPUT" 'Screenshot saved'
fi
SHCAP
  cat >"$capture_bin/omarchy-ml-shot" <<'SHINDEX'
#!/bin/bash
printf '%s\0' "$@" >"$CAPTURE_INDEX_ARGS"
for (( attempt=0; attempt<1000; attempt++ )); do
  [[ -e $CAPTURE_INDEX_RELEASE ]] && break
  sleep 0.01
done
touch "$CAPTURE_INDEX_DONE"
SHINDEX
  printf '#!/bin/bash\nexit 0\n' >"$capture_bin/busctl"
  chmod +x "$capture_bin/"*
  PATH="$capture_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-capture-screenshot" fullscreen copy
  [[ ! -e $CAPTURE_INDEX_ARGS ]] || fail "copy-only captures do not index an older file"
  PATH="$capture_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-capture-screenshot" fullscreen save
  for (( attempt=0; attempt<300; attempt++ )); do
    [[ -s $CAPTURE_INDEX_ARGS ]] && break
    sleep 0.01
  done
  mapfile -d '' -t indexed <"$CAPTURE_INDEX_ARGS"
  [[ ${indexed[*]} == "index --path $CAPTURE_OUTPUT" ]] || fail "the exact saved image reaches the index" "${indexed[*]}"
  [[ ! -e $CAPTURE_INDEX_DONE ]] || fail "capture waited for the indexer"
  touch "$CAPTURE_INDEX_RELEASE"
  for (( attempt=0; attempt<300; attempt++ )); do
    [[ -e $CAPTURE_INDEX_DONE ]] && break
    sleep 0.01
  done
  [[ -e $CAPTURE_INDEX_DONE ]] || fail "the background indexer finishes"
  # Tiny runs no notification server, but a saved capture is still indexed.
  rm -f "$CAPTURE_INDEX_ARGS" "$CAPTURE_INDEX_DONE"
  touch "${XDG_RUNTIME_DIR:?}/omarchy-tiny"
  PATH="$capture_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-capture-screenshot" fullscreen save
  for (( attempt=0; attempt<300; attempt++ )); do
    [[ -s $CAPTURE_INDEX_ARGS ]] && break
    sleep 0.01
  done
  mapfile -d '' -t indexed <"$CAPTURE_INDEX_ARGS"
  [[ ${indexed[*]} == "index --path $CAPTURE_OUTPUT" ]] || fail "tiny sessions still index the saved image" "${indexed[*]}"
  rm -f "${XDG_RUNTIME_DIR:?}/omarchy-tiny"
  touch "$CAPTURE_INDEX_RELEASE"
  pass "capture indexes only its saved file and returns before indexing finishes"
)

(
  jupyter_bin=$(mktemp -d)
  trap 'rm -rf "$jupyter_bin"' EXIT
  export OMARCHY_ML_PYTORCH="$jupyter_bin/venv" JUPYTER_TEST_STARTED="$jupyter_bin/started"
  export JUPYTER_TEST_OPENS="$jupyter_bin/opens" JUPYTER_TEST_STARTS="$jupyter_bin/starts" JUPYTER_TEST_TOKEN="$jupyter_bin/token"
  mkdir -p "$OMARCHY_ML_PYTORCH/bin" "$jupyter_bin/bin"
  cat >"$OMARCHY_ML_PYTORCH/bin/python" <<'SHJUP'
#!/bin/bash
case "$*" in
  '-m jupyter server list --json')
    if [[ -e $JUPYTER_TEST_STARTED ]]; then
      printf '{"url":"http://127.0.0.1:8888/","token":"saved-server-token"}\n'
    fi
    ;;
  '-m jupyter lab '*)
    printf 'start\n' >>"$JUPYTER_TEST_STARTS"
    touch "$JUPYTER_TEST_STARTED"
    for arg in "$@"; do
      case $arg in
        --ServerApp.token=*) printf '%s' "${arg#--ServerApp.token=}" >"$JUPYTER_TEST_TOKEN" ;;
      esac
    done
    # Jupyter masks the configured token in the URLs it prints.
    printf 'http://127.0.0.1:8888/lab?token=...\n'
    ;;
esac
SHJUP
  printf '#!/bin/bash\nprintf "%%s\\n" "$1" >>"$JUPYTER_TEST_OPENS"\n' >"$jupyter_bin/bin/xdg-open"
  printf '#!/bin/bash\nexit 0\n' >"$jupyter_bin/bin/omarchy-notification-send"
  chmod +x "$OMARCHY_ML_PYTORCH/bin/python" "$jupyter_bin/bin/"*
  PATH="$jupyter_bin/bin:$PATH" "$ROOT/bin/omarchy-launch-jupyter"
  first_token=$(<"$JUPYTER_TEST_TOKEN")
  PATH="$jupyter_bin/bin:$PATH" "$ROOT/bin/omarchy-launch-jupyter"
  [[ $(cat "$JUPYTER_TEST_STARTS") == "start" ]] || fail "reopening Jupyter reuses its running server"
  expected=$'http://127.0.0.1:8888/lab?token='"$first_token"$'\nhttp://127.0.0.1:8888/lab?token=saved-server-token'
  [[ $(cat "$JUPYTER_TEST_OPENS") == "$expected" ]] || fail "the actual server URL is opened both times" "$(cat "$JUPYTER_TEST_OPENS")"
  [[ $(stat -c %a "$XDG_STATE_HOME/omarchy/ml/jupyter.url") == "600" ]] || fail "the saved server URL is private"
  pass "Jupyter opens the actual server URL and reuses its credential"
)

(
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

export HOME="$test_tmp/home"
export XDG_CONFIG_HOME="$test_tmp/config"
export XDG_STATE_HOME="$test_tmp/state"
mkdir -p "$HOME" "$XDG_CONFIG_HOME" "$XDG_STATE_HOME"

notify_dir="$test_tmp/notifications"
mkdir -p "$notify_dir"
write_note() {
  local name=$1 app=$2 summary=$3 body=$4
  python3 - "$notify_dir/$name.json" "$app" "$summary" "$body" <<'PY'
import json, sys
path, app, summary, body = sys.argv[1:]
with open(path, "w", encoding="utf-8") as handle:
    json.dump({"app": app, "summary": summary, "body": body, "timestamp": 1}, handle)
PY
}
write_note d1 Discord "ping" "one"
write_note d2 Discord "ping" "two"
write_note s1 Slack "new message" "#ops"
write_note s2 Slack "new message" "#ops"
write_note m1 Mail "inbox" "a"
write_note m2 Mail "inbox" "b"

"$ROOT/bin/omarchy-ml-notify-fold" rule add discord --words discord --label "discord messages" >/dev/null
"$ROOT/bin/omarchy-ml-notify-fold" rule drop mail >/dev/null

digest=$("$ROOT/bin/omarchy-ml-notify-fold" "$notify_dir")
expected_digest="$(i18n_count 2 ml.messagesFrom "#ops"), 2 discord messages"
[[ $digest == "$expected_digest" ]] ||
  fail "a group you add is folded and a group you drop is not" "$digest"

history="$HOME/.local/state/omarchy/notifications/history.json"
mkdir -p "${history%/*}"
jq -s '.' "$notify_dir"/*.json >"$history"
[[ $("$ROOT/bin/omarchy-ml-notify-fold") == "$digest" ]] ||
  fail "the current store uses the same custom fold groups"

"$ROOT/bin/omarchy-ml-notify-fold" rule enable mail >/dev/null
digest=$("$ROOT/bin/omarchy-ml-notify-fold" "$notify_dir")
expected_digest="$(i18n_count 2 ml.emails), $(i18n_count 2 ml.messagesFrom "#ops"), 2 discord messages"
[[ $digest == "$expected_digest" ]] ||
  fail "enabling a built-in group folds it again" "$digest"
pass "notification fold groups are yours to add and drop"

for reserved in ci mail chat other; do
  if "$ROOT/bin/omarchy-ml-notify-fold" rule add "$reserved" --words discord --label custom >"$test_tmp/reserved.log" 2>&1; then
    fail "reserved digest names must be rejected"
  fi
done
printf '%s' "$(cat "$history")" | "$ROOT/bin/omarchy-ml-notify-fold" --history-json >"$test_tmp/replayed.json"
expected_emails=$(i18n_count 2 ml.emails)
expected_messages=$(i18n_count 2 ml.messages)
jq -e --arg emails "$expected_emails" --arg messages "$expected_messages" \
  'any(.[]; .summary == "2 discord messages") and any(.[]; .summary == $emails) and any(.[]; .summary == $messages)' \
  "$test_tmp/replayed.json" >/dev/null || fail "history replay uses the same custom groups"
"$ROOT/bin/omarchy-ml-notify-fold" rule drop mail >/dev/null
printf '%s' "$(cat "$history")" | "$ROOT/bin/omarchy-ml-notify-fold" --history-json >"$test_tmp/replayed.json"
jq -e '([.[] | select(.app == "Mail")] | length) == 2 and any(.[]; .summary == "2 discord messages")' "$test_tmp/replayed.json" >/dev/null || fail "disabled groups retain their original history entries"
pass "history replay honors saved custom groups and disabled defaults"

# A failure on its own is not a build: unrelated errors keep their cards.
write_note b1 DejaDup "Backup failed" "home"
write_note b2 DejaDup "Backup failed" "root"
digest=$("$ROOT/bin/omarchy-ml-notify-fold" "$notify_dir")
[[ $digest != *"$(i18n_count 2 ml.failedBuilds)"* ]] || fail "failures outside CI are not folded into builds" "$digest"
pass "only build-like failures fold into the CI group"

# A word starting with a non-word character, like a #channel, still matches.
"$ROOT/bin/omarchy-ml-notify-fold" rule add ops --words "#ops" --label "ops messages" >/dev/null
digest=$("$ROOT/bin/omarchy-ml-notify-fold" "$notify_dir")
[[ $digest == *"2 ops messages" ]] || fail "a channel word like #ops matches its group" "$digest"
pass "channel words match their notifications"

# A summary of critical alerts keeps their urgency, so it does not expire.
printf '%s' '[{"app":"GitHub","summary":"build failed","body":"main","urgency":2,"timestamp":1},{"app":"GitHub","summary":"build failed","body":"api","urgency":2,"timestamp":2}]' \
  | "$ROOT/bin/omarchy-ml-notify-fold" --history-json >"$test_tmp/critical.json"
jq -e 'any(.[]; .app == "omarchy-ml-digest" and .urgency == 2)' "$test_tmp/critical.json" >/dev/null ||
  fail "a summary of critical alerts keeps their urgency"

# Two folded groups replay as two separate summaries, each its own card.
printf '%s' "$(jq -s '.' "$notify_dir"/d1.json "$notify_dir"/d2.json "$notify_dir"/s1.json "$notify_dir"/s2.json)" \
  | "$ROOT/bin/omarchy-ml-notify-fold" --history-json >"$test_tmp/two-groups.json"
node -e '
  const fs = require("node:fs");
  const load = require(process.argv[1]);
  const Store = load("Store");
  const rows = JSON.parse(fs.readFileSync(process.argv[2], "utf8"))
    .filter(row => row.app === "omarchy-ml-digest")
    .map(row => Store.restored(row));
  if (rows.length !== 2 || new Set(rows.map(row => row.groupKey)).size !== 2) process.exit(1);
' "$ROOT/test/shell.d/notifications/loader.cjs" "$test_tmp/two-groups.json" ||
  fail "two folded groups replay as two separate summaries with distinct group keys"
pass "history replay keeps summaries separate and critical"

)
