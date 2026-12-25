#!/bin/bash

set -euo pipefail
# Background jobs get their own process group, so the preview cleanup sleep
# can be signalled with the stop that started it.
set -m

source "$(dirname "$0")/base-test.sh"

capture="$ROOT/bin/omarchy-capture-screenrecording"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

stub="$tmp/bin"
mkdir -p "$stub" "$tmp/runtime" "$tmp/videos"

cat >"$stub/gpu-screen-recorder" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"${REC_LOG:?}"
for arg in "$@"; do
  [[ $arg == *.mp4 ]] && : >"$arg"
done
sleep 5
SH

cat >"$stub/omarchy-hyprland-monitor-focused" <<'SH'
#!/bin/bash
printf '%s\n' "HDMI-A-1"
SH

cat >"$stub/omarchy-shell" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$stub/omarchy-notification-send" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$stub/omarchy-i18n" <<'SH'
#!/bin/bash
printf '%s\n' "$*"
SH

cat >"$stub/ffprobe" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$stub/ffmpeg" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$stub/pkill" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$stub/gsr-cli" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"${GSR_LOG:?}"
if [[ $1 == "-ipc" && $3 == "stop" ]]; then
  : >"${STOPPED_FILE:?}"
  exit 0
fi
exit 1
SH

cat >"$stub/omarchy-capture-screenrecording-process" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"${PROC_LOG:?}"
# An empty query is "is any recorder running?", which the launch path asks
# before it starts. Only a saved pid is our recorder.
[[ $# -eq 0 ]] && exit 1
[[ -f ${STOPPED_FILE:?} ]] && exit 1
if [[ $* == *"--signal INT"* ]]; then
  : >"${INT_FILE:?}"
  exit 0
fi
[[ -f ${INT_FILE:?} ]] && exit 1
exit 0
SH

chmod +x "$stub"/*

export PATH="$stub:$ROOT/bin:/usr/bin:/bin"
export XDG_RUNTIME_DIR="$tmp/runtime"
export OMARCHY_SCREENRECORD_DIR="$tmp/videos"
export REC_LOG="$tmp/rec.log"
export GSR_LOG="$tmp/gsr.log"
export PROC_LOG="$tmp/proc.log"
export STOPPED_FILE="$tmp/stopped"
export INT_FILE="$tmp/sigint"

"$capture" --fullscreen --resolution=1280x720
grep -Fq -- "-ipc $tmp/runtime/omarchy-gsr.sock" "$REC_LOG" ||
  fail "gpu-screen-recorder is not launched with the Omarchy gsr socket" "$(cat "$REC_LOG")"
pass "gpu-screen-recorder is launched with the Omarchy gsr socket"

if [[ -s $tmp/runtime/omarchy-screenrecord-pid ]]; then
  kill "$(<"$tmp/runtime/omarchy-screenrecord-pid")" 2>/dev/null || true
  wait "$(<"$tmp/runtime/omarchy-screenrecord-pid")" 2>/dev/null || true
fi
rm -f "$tmp/runtime/omarchy-screenrecord-pid" "$tmp/runtime/omarchy-screenrecord-filename" "$REC_LOG"

python3 -c 'import socket,sys; s=socket.socket(socket.AF_UNIX); s.bind(sys.argv[1])' "$tmp/runtime/omarchy-gsr.sock"
printf 'not a video\n' >"$tmp/videos/clip.mp4"
printf '%s\n' "$tmp/videos/clip.mp4" >"$tmp/runtime/omarchy-screenrecord-filename"
printf '%s\n' 4242 >"$tmp/runtime/omarchy-screenrecord-pid"
: >"$GSR_LOG"
: >"$PROC_LOG"

# A saved recording keeps its preview for half a minute in the background, and
# the script waits for that. The stop itself has already printed the path.
"$capture" --stop-recording >"$tmp/saved" &
stop_pid=$!
for ((i = 0; i < 50; i++)); do
  [[ -s $tmp/saved ]] && break
  sleep 0.1
done
# The preview cleanup is started just after the path is printed.
sleep 0.2
/bin/kill -KILL -- "-$stop_pid" 2>/dev/null || true
wait "$stop_pid" 2>/dev/null || true
saved=$(<"$tmp/saved")
[[ $saved == "$tmp/videos/clip.mp4" ]] ||
  fail "a gsr-cli stop still prints the saved recording" "$saved"
grep -Fqx -- "-ipc $tmp/runtime/omarchy-gsr.sock stop" "$GSR_LOG" ||
  fail "stop does not ask gsr-cli to save on the Omarchy socket" "$(cat "$GSR_LOG")"
if grep -q -- '--signal KILL' "$PROC_LOG"; then
  fail "a recorder that gsr-cli already stopped is still killed" "$(cat "$PROC_LOG")"
fi
pass "gsr-cli stop saves the recording without killing it"

rm -f "$tmp/runtime/omarchy-gsr.sock" "$STOPPED_FILE" "$INT_FILE"
: >"$GSR_LOG"
: >"$PROC_LOG"
printf '%s\n' "$tmp/videos/clip.mp4" >"$tmp/runtime/omarchy-screenrecord-filename"
printf '%s\n' 4242 >"$tmp/runtime/omarchy-screenrecord-pid"

"$capture" --stop-recording >"$tmp/saved-int" &
stop_pid=$!
for ((i = 0; i < 50; i++)); do
  [[ -s $tmp/saved-int ]] && break
  sleep 0.1
done
sleep 0.2
/bin/kill -KILL -- "-$stop_pid" 2>/dev/null || true
wait "$stop_pid" 2>/dev/null || true
[[ ! -s $GSR_LOG ]] ||
  fail "a recorder with no gsr socket still calls gsr-cli" "$(cat "$GSR_LOG")"
grep -q -- '--signal INT' "$PROC_LOG" ||
  fail "a recorder with no gsr socket is not stopped with SIGINT" "$(cat "$PROC_LOG")"
if grep -q -- '--signal KILL' "$PROC_LOG"; then
  fail "SIGINT is followed by KILL after the recorder has exited" "$(cat "$PROC_LOG")"
fi
pass "a recorder with no gsr socket still stops on SIGINT"
