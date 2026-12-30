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
printf '#!/bin/bash\nexit 1\n' >"$test_tmp/absent"
chmod +x "$test_tmp/absent"
mkdir -p "$test_tmp/absent-bin"
cp "$test_tmp/absent" "$test_tmp/absent-bin/omarchy-pkg-present"
if removal=$(PATH="$test_tmp/absent-bin:$PATH" intent "remove llama.cpp" 2>/dev/null); then
  fail "asking to remove an absent package matches nothing" "$removal"
fi
if partial=$(intent "uninstall nonesuch Studio" 2>/dev/null); then
  fail "a partial name never picks another app to remove" "$partial"
fi
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/absent-bin/omarchy-pkg-present"
for sentence in "uninstall google-chrome" "could you uninstall firefox"; do
  removal=$(PATH="$test_tmp/absent-bin:$PATH" intent "$sentence") && [[ $removal == *remove* ]] ||
    fail "a removal request finds the installed app: $sentence" "${removal:-}"
done
for sentence in "uninstall it now" "uninstall Microsoft Word" "don't suspend" "do not suspend" "install ollama" "uninstall the screenshot tool"; do
  if refused=$(PATH="$test_tmp/absent-bin:$PATH" intent "$sentence" 2>/dev/null) && [[ $refused == *remove* || $refused == *suspend* || $refused == *screenshot* ]]; then
    fail "a sentence never runs what it did not ask for: $sentence" "$refused"
  fi
done
mkdir -p "$XDG_CONFIG_HOME/omarchy/extensions"
printf '{ // mine\n  "system.suspend": { "when": "false" }\n}\n' >"$XDG_CONFIG_HOME/omarchy/extensions/omarchy-menu.jsonc"
if hidden=$(intent "suspend" 2>/dev/null); then
  fail "a row hidden by an override does not run" "$hidden"
fi
printf '{ broken\n' >"$XDG_CONFIG_HOME/omarchy/extensions/omarchy-menu.jsonc"
[[ $(intent "clipboard history" 2>/dev/null) == "omarchy-shell shell summon omarchy.clipboard" ]] ||
  fail "a broken menu extension keeps the built-in actions"
rm "$XDG_CONFIG_HOME/omarchy/extensions/omarchy-menu.jsonc"
for sentence in "check reboot status" "start ollama"; do
  if refused=$(PATH="$test_tmp/absent-bin:$PATH" intent "$sentence" 2>/dev/null) && [[ $refused == *reboot* || $refused == *remove* ]]; then
    fail "an ordinary request never reboots or removes: $sentence" "$refused"
  fi
done
printf '{"items":{"system.about":{"action":"wrapped-about"}}}\n' >"$XDG_CONFIG_HOME/omarchy/extensions/omarchy-menu.jsonc"
[[ $(intent "about system") == "wrapped-about" ]] || fail "overrides wrapped in items apply"
rm "$XDG_CONFIG_HOME/omarchy/extensions/omarchy-menu.jsonc"
for pair in "lock screen=omarchy-system-lock" "lock the screen=omarchy-system-lock" "restore workspace=omarchy-ml-workspace restore"; do
  [[ $(intent "${pair%%=*}") == "${pair#*=}" ]] || fail "the named row wins: ${pair%%=*}" "$(intent "${pair%%=*}")"
done
[[ $(intent "notes folder") == *"omarchy-ml-intent notes"* ]] || fail "the notes folder setting opens"
if [[ $(intent "install nonesuch" 2>/dev/null) == *install* ]]; then
  fail "an unknown name does not fall through to another installer"
fi
for sentence in "do not silence notifications" "restart the app" "clipboard"; do
  if loose=$(intent "$sentence" 2>/dev/null) && [[ $loose =~ shutdown|reboot|notification|menu-share ]]; then
    fail "a loose sentence does not act: $sentence" "$loose"
  fi
done
# With the Power panel unavailable, "power" alone must not fall back to a
# shutdown or reboot row, and must not run anything at all.
stub_bin="$test_tmp/stub-bin"
mkdir -p "$stub_bin"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/omarchy-shell"
chmod +x "$stub_bin/omarchy-shell"
if loose=$(PATH="$stub_bin:$PATH" intent "power" 2>/dev/null); then
  fail "a loose sentence does not act: power" "$loose"
fi
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/omarchy-region-global"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/omarchy-toggle-enabled"
chmod +x "$stub_bin/"*
[[ $(PATH="$stub_bin:$PATH" intent "hotkeys") == *"keybindings"* ]] ||
  fail "a search term like hotkeys opens the Keybindings row"
[[ $(PATH="$stub_bin:$PATH" intent "run notes folder") == *"omarchy-ml-intent notes"* ]] ||
  fail "run notes folder opens the notes folder setting"
[[ $(PATH="$stub_bin:$PATH" intent "show notes folder for me") == *"omarchy-ml-intent notes"* ]] ||
  fail "show notes folder for me opens the notes folder setting"
[[ $(PATH="$stub_bin:$PATH" intent "show clear all") == "omarchy-reminder show" ]] ||
  fail "show clear all lists reminders instead of clearing them" "$(PATH="$stub_bin:$PATH" intent "show clear all")"
[[ $(PATH="$stub_bin:$PATH" intent "set Cloudflare") == "omarchy-dns Cloudflare" ]] ||
  fail "set Cloudflare changes DNS instead of installing the CLI" "$(PATH="$stub_bin:$PATH" intent "set Cloudflare")"
[[ $(PATH="$stub_bin:$PATH" intent "restart shell") == "omarchy-restart-shell" ]] ||
  fail "restart shell restarts the shell"
[[ $(PATH="$stub_bin:$PATH" intent "restart browser") == "omarchy-restart-browser" ]] ||
  fail "restart browser restarts the browser"
[[ $(PATH="$stub_bin:$PATH" intent "restart audio") == *"omarchy-restart-audio"* ]] ||
  fail "restart audio restarts audio"
[[ $(PATH="$stub_bin:$PATH" intent "restart trackpad") == *"omarchy-restart-trackpad"* ]] ||
  fail "restart trackpad restarts the trackpad"
if bare=$(PATH="$stub_bin:$PATH" intent "on" 2>/dev/null); then
  fail "bare on does not enable the background loops" "$bare"
fi
[[ $(PATH="$stub_bin:$PATH" intent "background loops on") == "omarchy-theme-bg-loops on" ]] ||
  fail "naming the submenu still enables the background loops"
[[ $(PATH="$stub_bin:$PATH" intent "show menu bar") == "omarchy-toggle-bar" ]] ||
  fail "show menu bar shows the bar while it is hidden" "$(PATH="$stub_bin:$PATH" intent "show menu bar")"
printf '#!/bin/bash\nexit 1\n' >"$stub_bin/omarchy-toggle-enabled"
chmod +x "$stub_bin/omarchy-toggle-enabled"
[[ $(PATH="$stub_bin:$PATH" intent "hide menu bar") == "omarchy-toggle-bar" ]] ||
  fail "hide menu bar hides the bar while it is shown" "$(PATH="$stub_bin:$PATH" intent "hide menu bar")"
printf '{"custom.row":{"label":"Zebra","action":"zebra","aliases":"stripes"}}\n' >"$XDG_CONFIG_HOME/omarchy/extensions/omarchy-menu.jsonc"
[[ $(intent "zebra") == "zebra" ]] || fail "a string alias in an extension is accepted"
[[ $(intent "stripes") == "zebra" ]] || fail "an alias alone selects its row"
rm "$XDG_CONFIG_HOME/omarchy/extensions/omarchy-menu.jsonc"
for sentence in "show reboot" "show shutdown" "open reboot" "will it reboot now?" "restart" "restart suspend" "restart sleep" "restart shutdown" "restart system" "restart on"; do
  if looked=$(intent "$sentence" 2>/dev/null) && [[ $looked == *omarchy-system* ]]; then
    fail "looking at a power row does not run it: $sentence" "$looked"
  fi
done
printf '#!/bin/bash\necho "omarchy.audio omarchy.monitor"\n' >"$stub_bin/omarchy-shell"
chmod +x "$stub_bin/omarchy-shell"
[[ $(PATH="$stub_bin:$PATH" intent "show screen") == "omarchy-shell shell summon omarchy.monitor" ]] ||
  fail "show screen opens Display instead of locking" "$(PATH="$stub_bin:$PATH" intent "show screen")"
[[ $(PATH="$stub_bin:$PATH" intent "restart audio") == *"omarchy-restart-audio"* ]] ||
  fail "restart audio restarts audio even when the Audio panel is openable" "$(PATH="$stub_bin:$PATH" intent "restart audio")"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/omarchy-shell"
chmod +x "$stub_bin/omarchy-shell"
[[ $(intent "could you restore workspace") == "omarchy-ml-workspace restore" ]] || fail "a polite request still matches"
[[ $(intent "show about system") == "omarchy-launch-about" ]] || fail "the About panel can be shown"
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
tr_count() {
  omarchy-i18n --count "$2" "$1" "$2" "${@:3}"
}
[[ $digest == "$(tr_count ml.failedBuilds 3), $(tr_count ml.messagesFrom 12 "#ops")" ]] ||
  fail "notifications fold into one line" "$digest"

history="$HOME/.local/state/omarchy/notifications/history.json"
mkdir -p "${history%/*}"
jq -s '. + [null, false]' "$notify_dir"/*.json > "$history"
[[ $("$ROOT/bin/omarchy-ml-notify-fold") == "$digest" ]] ||
  fail "notification fold reads the shell's current history store"
write_note ci-2 GitHub "build succeeded" "api"
write_note chat-ci Slack "new build workflow" "#ci"
mixed=$("$ROOT/bin/omarchy-ml-notify-fold" "$notify_dir")
[[ $mixed == "$(tr_count ml.failedBuilds 2), $(tr_count ml.builds 1), $(tr_count ml.messagesFrom 13 "#ops, #ci")" ]] || fail "mixed build outcomes and chat sources retain their own counts" "$mixed"
printf '[{"app":"GitHub","summary":"Build #1234 failed"},{"app":"GitHub","summary":"Run #1235 failed"}]' >"$history"
printf '[{"app":"GitHub","summary":"Build #1236 failed"}]' >"${history%/*}/live.json"
[[ $("$ROOT/bin/omarchy-ml-notify-fold") == "$(tr_count ml.failedBuilds 3)" ]] ||
  fail "numbered builds are not channels, and notifications on screen are counted" "$("$ROOT/bin/omarchy-ml-notify-fold")"
rm "${history%/*}/live.json"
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
grep -Fq "workspace 9" <<<"$train" ||
  fail "training workspace opens the notebook on workspace 9" "$train"
grep -Fq "omarchy-launch-jupyter" <<<"$train" ||
  fail "training workspace opens the notebook" "$train"
grep -Eq "btop|nvtop" <<<"$train" ||
  fail "training workspace opens a gpu monitor" "$train"
cat > "$clients" <<'EOF'
[{"class": "Alacritty", "workspace": {"id": 9}, "address": "0xabc"}]
EOF
park=$(OMARCHY_ML_CLIENTS="$clients" "$ROOT/bin/omarchy-ml-workspace" park --print)
[[ $park == *"special:mltrain,address:0xabc"* ]] ||
  fail "parking moves the training windows off the current workspace" "$park"
pass "workspace restore learns the sets you reopen"

[[ $(OMARCHY_ML_GPU_STATUS="86% 14/24G 71°" "$ROOT/bin/omarchy-ml-gpu-status") == "86% 14/24G 71°" ]] ||
  fail "gpu status prints the bar line"
if OMARCHY_ML_GPU_STATUS="" "$ROOT/bin/omarchy-ml-gpu-status" >/dev/null 2>&1; then
  fail "gpu status stays quiet when no card answers"
fi
pci="$test_tmp/pci/0000:01:00.0"
mkdir -p "$pci/power"
echo 0x10de >"$pci/vendor"
echo 0x030000 >"$pci/class"
echo suspended >"$pci/power/runtime_status"
OMARCHY_PCI_DEVICES="$test_tmp/pci" "$ROOT/bin/omarchy-hw-nvidia-suspended" || fail "a sleeping NVIDIA card is reported as suspended"
echo active >"$pci/power/runtime_status"
if OMARCHY_PCI_DEVICES="$test_tmp/pci" "$ROOT/bin/omarchy-hw-nvidia-suspended"; then
  fail "an awake NVIDIA card is not reported as suspended"
fi
gpu_bin="$test_tmp/gpu-bin"
mkdir -p "$gpu_bin"
printf '#!/bin/bash\necho "86, 14336, 24576, 71"\n' >"$gpu_bin/nvidia-smi"
chmod +x "$gpu_bin/nvidia-smi"
[[ $(OMARCHY_PCI_DEVICES="$test_tmp/none" PATH="$gpu_bin:$PATH" "$ROOT/bin/omarchy-ml-gpu-status") == "86% 14/24G 71°" ]] ||
  fail "nvidia-smi output becomes the bar line"
printf '#!/bin/bash\necho "GPU use (%%): 40"\necho "Temperature (Sensor edge) (C): 55.0"\necho "VRAM Total Memory (B): 17179869184"\necho "VRAM Total Used Memory (B): 4294967296"\n' >"$gpu_bin/rocm-smi"
chmod +x "$gpu_bin/rocm-smi"
rm "$gpu_bin/nvidia-smi"
if ! command -v nvidia-smi >/dev/null; then
  [[ $(PATH="$gpu_bin:$PATH" "$ROOT/bin/omarchy-ml-gpu-status") == "40% 4/16G 55°" ]] ||
    fail "rocm-smi output becomes the bar line"
else
  skip "rocm-smi parsing: this machine has a real nvidia-smi, which wins"
fi
pass "gpu status is one line for the bar"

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
  test | cp | python3) exec "$@" ;;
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

printf '[Service]\nEnvironment="OLLAMA_MODELS=%s"\n' "$test_tmp/data/models/ollama" >"$test_tmp/ollama.conf"
remove_bin="$test_tmp/remove-bin"
mkdir -p "$remove_bin" "$test_tmp/data/models/ollama/blobs"
printf '#!/bin/bash\n[[ $1 == "systemctl" || $* == *" /var/lib/ollama" ]] || exec "$@"\n' >"$remove_bin/sudo"
printf '#!/bin/bash\nexit 0\n' >"$remove_bin/omarchy-pkg-drop"
chmod +x "$remove_bin/"*
OMARCHY_OLLAMA_DROPIN="$test_tmp/ollama.conf" PATH="$remove_bin:$PATH" "$ROOT/bin/omarchy-remove-ai-ollama" >/dev/null
[[ ! -e $test_tmp/data/models/ollama && ! -e $test_tmp/ollama.conf ]] ||
  fail "removing Ollama removes the moved models and its override"
mkdir -p "$test_tmp/AI/ollama/blobs"
touch "$test_tmp/AI/ollama/Modelfile"
printf '[Service]\nEnvironment="OLLAMA_MODELS=%s"\n' "$test_tmp/AI/ollama" >"$test_tmp/ollama.conf"
OMARCHY_OLLAMA_DROPIN="$test_tmp/ollama.conf" PATH="$remove_bin:$PATH" "$ROOT/bin/omarchy-remove-ai-ollama" >/dev/null
[[ ! -e $test_tmp/AI/ollama/blobs && -e $test_tmp/AI/ollama/Modelfile ]] ||
  fail "removing Ollama clears a custom store without touching other files"
pass "removing Ollama follows the moved model store"

[[ $(OMARCHY_ML_GPU_BUSY=1 "$ROOT/bin/omarchy-ml-long-job" once) == inhibit ]] ||
  fail "a running gpu job asks to stay awake"
[[ $(OMARCHY_ML_GPU_BUSY=0 "$ROOT/bin/omarchy-ml-long-job" once) == idle ]] ||
  fail "an idle gpu does not hold the lid"
limits_bin="$test_tmp/limits-bin"
mkdir -p "$limits_bin"
cat >"$limits_bin/sudo" <<'SHLIMITS'
#!/bin/bash
if [[ $1 == "install" ]]; then
  mkdir -p "$(dirname "$LIMITS_ROOT${!#}")"
  cat >"$LIMITS_ROOT${!#}"
fi
SHLIMITS
printf '#!/bin/bash\necho "PID header"\necho "No KFD PIDs currently running"\n' >"$limits_bin/rocm-smi"
chmod +x "$limits_bin/"*
# An idle NVIDIA stub keeps the AMD checks running on machines with a real one.
printf '#!/bin/bash\nexit 0\n' >"$limits_bin/nvidia-smi"
chmod +x "$limits_bin/nvidia-smi"
[[ $(PATH="$limits_bin:$PATH" "$ROOT/bin/omarchy-ml-long-job" once) == idle ]] ||
  fail "an idle AMD GPU does not hold sleep"
printf '#!/bin/bash\nprintf "PID\\tPROCESS NAME\\n4242\\tpython\\n"\n' >"$limits_bin/rocm-smi"
[[ $(PATH="$limits_bin:$PATH" "$ROOT/bin/omarchy-ml-long-job" once) == inhibit ]] ||
  fail "an AMD GPU process holds sleep"
LIMITS_ROOT="$test_tmp/limits-root" PATH="$limits_bin:$PATH" "$ROOT/bin/omarchy-ml-long-job" limits >/dev/null
grep -q '^LimitNOFILE=1048576$' "$test_tmp/limits-root/etc/systemd/system/user@.service.d/omarchy-ml.conf" ||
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
for (( attempt = 0; attempt < 100; attempt++ )); do
  [[ -s $WHISPER_LOG ]] && break
  sleep 0.05
done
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
  if command[:2] == ["hyprctl", "dispatch"] and command[2].startswith("hl.dsp.exec_cmd("):
    rows.append({"class": "firefox", "address": "0x2", "workspace": {"id": 7}})
  return subprocess.CompletedProcess(command, 0, "ok")
namespace["subprocess"].run = run
busy = [{"class": "other", "workspace": {"id": 1}}] * 3 + [{"class": "firefox", "workspace": {"id": 3}}]
assert namespace["grouped"](busy) == (3, ["firefox"])
assert namespace["launch_for"]("org.gnome.Nautilus")[-1].endswith("org.gnome.Nautilus.desktop")
namespace["open_row"]({"workspace": 3, "apps": ["firefox", "firefox", "app; touch /tmp/injected #"]}, False)
sent = [c[2] for c in calls if c[:2] == ["hyprctl", "dispatch"]]
assert [c for c in sent if c.startswith("hl.dsp.focus(")] == ['hl.dsp.focus({ workspace = "3" })'], sent
assert len([c for c in sent if c.startswith("hl.dsp.exec_cmd(")]) == 1, sent
moves = [c for c in sent if c.startswith("hl.dsp.window.move(")]
assert moves == ['hl.dsp.window.move({ workspace = "3", follow = false, window = "address:%s" })' % a for a in ("0x1", "0x2")], moves
assert all("touch /tmp" not in str(c) for c in calls)
assert namespace["launch_for"]("org.omarchy.ml-train") == ["xdg-terminal-exec", "--app-id=org.omarchy.ml-train"]
assert namespace["launch_for"]("org.omarchy.ml-gpu")[:2] == ["xdg-terminal-exec", "--app-id=org.omarchy.ml-gpu"]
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
  pass "capture indexes only its saved file and returns before indexing finishes"
)

(
  jupyter_bin=$(mktemp -d)
  trap 'rm -rf "$jupyter_bin"' EXIT
  export OMARCHY_ML_PYTORCH="$jupyter_bin/venv" JUPYTER_TEST_STARTED="$jupyter_bin/started"
  export JUPYTER_TEST_OPENS="$jupyter_bin/opens" JUPYTER_TEST_STARTS="$jupyter_bin/starts"
  mkdir -p "$OMARCHY_ML_PYTORCH/bin" "$jupyter_bin/bin"
  cat >"$OMARCHY_ML_PYTORCH/bin/python" <<'SHJUP'
#!/bin/bash
case "$*" in
  '-m jupyter server list --json')
    if [[ -e $JUPYTER_TEST_STARTED ]]; then
      printf '{"url":"http://127.0.0.1:8888/","token":"%s"}\n' "$(cat "$JUPYTER_TEST_STARTED")"
    fi
    ;;
  '-m jupyter lab '*)
    printf 'start\n' >>"$JUPYTER_TEST_STARTS"
    [[ $* != *token=* ]] || exit 1
    printf '%s' "$JUPYTER_TOKEN" >"$JUPYTER_TEST_STARTED"
    printf 'http://127.0.0.1:8888/lab?token=...\n'
    ;;
esac
SHJUP
  printf '#!/bin/bash\nprintf "%%s\\n" "$1" >>"$JUPYTER_TEST_OPENS"\n' >"$jupyter_bin/bin/xdg-open"
  printf '#!/bin/bash\nexit 0\n' >"$jupyter_bin/bin/omarchy-notification-send"
  chmod +x "$OMARCHY_ML_PYTORCH/bin/python" "$jupyter_bin/bin/"*
  PATH="$jupyter_bin/bin:$PATH" "$ROOT/bin/omarchy-launch-jupyter"
  PATH="$jupyter_bin/bin:$PATH" "$ROOT/bin/omarchy-launch-jupyter"
  [[ $(cat "$JUPYTER_TEST_STARTS") == "start" ]] || fail "reopening Jupyter reuses its running server"
  url="http://127.0.0.1:8888/lab?token=$(cat "$JUPYTER_TEST_STARTED")"
  expected="$url"$'\n'"$url"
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

"$ROOT/bin/omarchy-ml-intent" teach "evening mode" -- omarchy-brightness-display 10%- >/dev/null
[[ $("$ROOT/bin/omarchy-ml-intent" --print "evening mode please") == "omarchy-brightness-display 10%-" ]] ||
  fail "a taught phrase runs the command you saved"
[[ $("$ROOT/bin/omarchy-ml-intent" --print "dim the laptop screen") == "omarchy-brightness-display 20%-" ]] ||
  fail "a built-in sentence still runs when you have not taught it"

"$ROOT/bin/omarchy-ml-intent" teach "evening" -- omarchy-brightness-display 5%- >/dev/null
[[ $("$ROOT/bin/omarchy-ml-intent" --print "evening mode") == "omarchy-brightness-display 10%-" ]] ||
  fail "the longer taught phrase wins"

notes="$HOME/Journal"
mkdir -p "$notes"
note="$notes/yesterday.txt"
printf 'ship it\n' > "$note"
"$ROOT/bin/omarchy-ml-intent" notes "$notes" >/dev/null
OMARCHY_ML_TODAY="2026-10-19" python3 - "$note" <<'PY'
import datetime, os, sys
yesterday = datetime.date.fromisoformat("2026-10-19") - datetime.timedelta(days=1)
stamp = datetime.datetime.combine(yesterday, datetime.time(15, 0)).timestamp()
os.utime(sys.argv[1], (stamp, stamp))
PY
quoted=$(OMARCHY_ML_TODAY="2026-10-19" "$ROOT/bin/omarchy-ml-intent" --print "open yesterday's notes")
[[ $quoted == "xdg-open $note" ]] || fail "notes come from the folder you set" "$quoted"
pass "intent phrases and the notes folder are yours to set"

)

(
  export TAUGHT_ARGS="$test_tmp/taught-args"
  mkdir -p "$test_tmp/teach-bin"
  printf '#!/bin/bash\nprintf "%%s\\0" "$@" >"$TAUGHT_ARGS"\n' >"$test_tmp/teach-bin/capture-args"
  chmod +x "$test_tmp/teach-bin/capture-args"
  "$ROOT/bin/omarchy-ml-intent" teach 'open documents' -- "$test_tmp/teach-bin/capture-args" "$HOME/My Documents/file.txt" '$(touch injected)' >/dev/null
  "$ROOT/bin/omarchy-ml-intent" 'open documents'
  mapfile -d '' -t taught <"$TAUGHT_ARGS"
  [[ ${#taught[@]} == 2 && ${taught[0]} == "$HOME/My Documents/file.txt" && ${taught[1]} == '$(touch injected)' ]] || fail "taught argv must retain spaces and literal shell syntax"
  "$ROOT/bin/omarchy-ml-intent" teach lock -- printf locked >/dev/null
  if ! result=$("$ROOT/bin/omarchy-ml-intent" --print 'clock settings' 2>"$test_tmp/clock.err"); then
    grep -q "No matching action" "$test_tmp/clock.err" || fail "an unrelated sentence declines cleanly" "$(<"$test_tmp/clock.err")"
  fi
  [[ $result != "printf locked" ]] || fail "lock must not match inside clock"
  if "$ROOT/bin/omarchy-ml-intent" --print 'do not lock' >/dev/null 2>&1; then
    fail "a negated taught phrase does not run"
  fi
  "$ROOT/bin/omarchy-ml-intent" teach 'read input' -- cat >/dev/null
  [[ $(printf 'read input\nstill here\n' | "$ROOT/bin/omarchy-ml-intent") == "still here" ]] || fail "the action keeps the caller's input"
  pass "taught phrases preserve argv and match whole words"
)

python3 - "$ROOT" "$test_tmp" <<'PYPTY'
import errno, os, pathlib, pty, sys
root, scratch = map(pathlib.Path, sys.argv[1:])
bin_dir = scratch / "prompt-bin"
bin_dir.mkdir(exist_ok=True)
(bin_dir / "gum").write_text("#!/bin/bash\n[[ -t 0 ]] || exit 91\nprintf 'dim the laptop screen\\n'\n")
(bin_dir / "gum").chmod(0o755)
(bin_dir / "omarchy-brightness-display").write_text("#!/bin/bash\nprintf 'query-prompt-reached\\n'\n")
(bin_dir / "omarchy-brightness-display").chmod(0o755)
pid, fd = pty.fork()
if pid == 0:
  os.environ["PATH"] = str(bin_dir) + ":" + os.environ["PATH"]
  os.execv("/opt/homebrew/bin/bash" if sys.platform == "darwin" else "/bin/bash", ["bash", str(root / "bin/omarchy"), "ml", "intent"])
output = b""
try:
  while True:
    data = os.read(fd, 4096)
    if not data: break
    output += data
except OSError as error:
  if error.errno != errno.EIO: raise
finally:
  os.close(fd)
_, status = os.waitpid(pid, 0)
assert os.waitstatus_to_exitcode(status) == 0 and b"query-prompt-reached" in output, output
print("ok - bare omarchy ml intent reaches its terminal query prompt")
PYPTY
