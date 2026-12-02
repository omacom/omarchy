#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin"

# The default source is a microphone muted or not as $MIC_STATE says, which
# set-mute toggles. With no file wpctl answers as the real one does with no
# microphone: an error on stderr, nothing on stdout, exit 0.
cat >"$work/bin/wpctl" <<'SH'
#!/bin/bash
printf 'wpctl %s\n' "$*" >>"$CALLS"
state=$(cat "$MIC_STATE" 2>/dev/null)
case "$*" in
  "get-volume @DEFAULT_AUDIO_SOURCE@")
    if [[ -z $state ]]; then
      echo "Translate ID error: '-1' is not a valid ID (returned by default-nodes-api)" >&2
    elif [[ $state == "muted" ]]; then
      echo "Volume: 1.00 [MUTED]"
    else
      echo "Volume: 1.00"
    fi
    ;;
  "set-mute @DEFAULT_AUDIO_SOURCE@ toggle")
    if [[ $state == "muted" ]]; then echo on >"$MIC_STATE"; else echo muted >"$MIC_STATE"; fi
    ;;
esac
SH

cat >"$work/bin/omarchy-brightness-keyboard-mute" <<'SH'
#!/bin/bash
printf 'omarchy-brightness-keyboard-mute %s\n' "$*" >>"$CALLS"
SH

cat >"$work/bin/omarchy-osd" <<'SH'
#!/bin/bash
printf 'omarchy-osd %s\n' "$*" >>"$CALLS"
SH

cat >"$work/bin/omarchy-audio-tuning" <<'SH'
#!/bin/bash
case ${1:-} in
  fronted-sink) exit 1 ;;
  *) exit 0 ;;
esac
SH

# Every call is logged with the locale it ran in. Listings the cases below
# vary come from $SOURCES, $SINKS and $OUTPUTS.
cat >"$work/bin/pactl" <<'SH'
#!/bin/bash
printf '%s pactl %s\n' "${LC_ALL:-unset}" "$*" >>"$CALLS"
case "$*" in
  "list sink-inputs")
    cat <<'OUT'
Sink Input #42
	Sink: 10
	Properties:
		application.name = "Firefox"
		node.name = "Firefox"
OUT
    ;;
  "-f json list sinks")
    cat <<'OUT'
[
  {
    "index": 1,
    "name": "alsa_output.speakers",
    "description": "Speakers",
    "ports": [{"name": "analog-output-speakers", "availability": "available"}],
    "volume": {"front-left": {"value_percent": "50%"}}
  },
  {
    "index": 3,
    "name": "device.audio_group:pw-audio-namespace.4242",
    "description": "Device Audio Group for pw-audio-namespace.4242",
    "ports": [],
    "properties": {"session.audio-group": "pw-audio-namespace.4242"},
    "volume": {"front-left": {"value_percent": "100%"}}
  },
  {
    "index": 2,
    "name": "alsa_output.headphones",
    "description": "Studio\\DAC Headphones",
    "ports": [{"name": "analog-output-headphones", "availability": "available"}],
    "volume": {"front-left": {"value_percent": "70%"}}
  }
]
OUT
    ;;
  "get-default-sink")
    echo "alsa_output.speakers"
    ;;
  "get-sink-volume "*)
    echo "Volume: front-left: 32768 /  50% / -18.06 dB"
    ;;
  "get-sink-mute "*)
    echo "Mute: no"
    ;;
  "list sinks short")
    printf '1\talsa_output.speakers\tPipeWire\ts32le 2ch 48000Hz\tRUNNING\n'
    ;;
  "list sources") cat "$SOURCES" ;;
  "list sinks") cat "$SINKS" ;;
  "list source-outputs") cat "$OUTPUTS" ;;
esac
exit 0
SH
chmod +x "$work/bin"/*

export MIC_STATE="$work/mic" CALLS="$work/calls" SOURCES="$work/sources" SINKS="$work/sinks" OUTPUTS="$work/outputs"
# Keep the volume command's pending steps away from the live session's.
export XDG_RUNTIME_DIR="$work"
export PATH="$work/bin:$ROOT/bin:$PATH"

calls() {
  cat "$CALLS"
}

# --- pactl output is parsed in the C locale, whatever the caller's ---

: >"$CALLS"
LC_ALL=en_US.UTF-8 omarchy-audio-output-set-default 42 alsa_output.speakers 2>/dev/null || true
grep -qx 'C pactl list sink-inputs' "$CALLS" ||
  fail 'audio-output-set-default reads sink-inputs in the C locale' "$(calls)"
grep -q 'pactl move-sink-input 42 alsa_output.speakers' "$CALLS" ||
  fail 'audio-output-set-default moves streams' "$(calls)"
pass 'audio-output-set-default reads sink-inputs in the C locale'

: >"$CALLS"
LC_ALL=en_US.UTF-8 omarchy-audio-output-sink "virtual_sink" >/dev/null 2>&1
grep -qx 'C pactl list sink-inputs' "$CALLS" ||
  fail 'audio-output-sink reads sink-inputs in the C locale' "$(calls)"
pass 'audio-output-sink reads sink-inputs in the C locale'

: >"$CALLS"
LC_ALL=en_US.UTF-8 omarchy-audio-output-switch 2>/dev/null || true
grep -qx 'C pactl -f json list sinks' "$CALLS" ||
  fail 'audio-output-switch reads sinks in the C locale' "$(calls)"
grep -qx 'C pactl get-sink-volume alsa_output.headphones' "$CALLS" ||
  fail 'audio-output-switch reads sink volume in the C locale' "$(calls)"
grep -qx 'C pactl get-sink-mute alsa_output.headphones' "$CALLS" ||
  fail 'audio-output-switch reads sink mute in the C locale' "$(calls)"
grep -Fxq 'omarchy-osd -i volume-medium -m Studio\DAC Headphones' "$CALLS" ||
  fail 'audio-output-switch preserves backslashes in sink descriptions' "$(calls)"
pass 'audio-output-switch reads pactl outputs in the C locale'
grep -q 'device.audio_group' "$CALLS" &&
  fail 'audio-output-switch skips an audio group sink' "$(calls)"
pass 'audio-output-switch skips an audio group sink'

: >"$CALLS"
LC_ALL=en_US.UTF-8 omarchy-audio-output-volume +5 2>/dev/null || true
grep -qx 'C pactl get-sink-volume alsa_output.speakers' "$CALLS" ||
  fail 'audio-output-volume reads sink volume in the C locale' "$(calls)"
XDG_RUNTIME_DIR="$work" LC_ALL=en_US.UTF-8 omarchy-audio-output-volume mute-toggle 2>/dev/null || true
grep -qx 'C pactl get-sink-mute alsa_output.speakers' "$CALLS" ||
  fail 'audio-output-volume reads sink mute in the C locale' "$(calls)"
pass 'audio-output-volume reads pactl outputs in the C locale'

# Key repeat starts runs faster than one finishes. A pactl that keeps the volume
# in a file, and is slow like the real one, shows whether every step lands.
mkdir -p "$work/slow"
cat >"$work/slow/pactl" <<'SH'
#!/bin/bash
sleep 0.02
case "$*" in
  "get-default-sink") echo "alsa_output.speakers" ;;
  "get-sink-volume "*)
    if [[ -n ${READ_GATE:-} ]]; then
      touch "$READ_GATE/entered"
      for ((i = 0; i < 500; i++)); do
        [[ ! -e $READ_GATE/release ]] || exit 1
        sleep 0.01
      done
      exit 1
    fi
    echo "Volume: front-left: 0 /  $(<"$VOLUME")% / 0 dB"
    ;;
  "set-sink-volume "*) echo "${3%\%}" >"$VOLUME" ;;
  "get-sink-mute "*) echo "Mute: no" ;;
esac
SH
chmod +x "$work/slow/pactl"
echo 50 >"$work/volume"
(
  export PATH="$work/slow:$PATH" VOLUME="$work/volume"
  for _ in {1..10}; do
    omarchy-audio-output-volume -1 >/dev/null 2>&1 &
    sleep 0.01
  done
  wait
)
[[ $(<"$work/volume") == 40 ]] ||
  fail 'audio-output-volume applies every step of a held key' "ten -1 steps from 50 left $(<"$work/volume")"
pass 'audio-output-volume applies every step of a held key'

# A failed holder must not leave other presses queued for an unrelated key.
echo 50 >"$work/volume"
mkdir "$work/read-gate"
(
  export PATH="$work/slow:$PATH" VOLUME="$work/volume"
  READ_GATE="$work/read-gate" omarchy-audio-output-volume -1 >/dev/null 2>&1 &
  holder=$!
  for ((i = 0; i < 500; i++)); do
    [[ ! -e $work/read-gate/entered ]] || break
    sleep 0.01
  done
  if [[ ! -e $work/read-gate/entered ]]; then
    touch "$work/read-gate/release"
    wait "$holder" || true
    fail 'audio-output-volume reaches the failed read'
  fi
  omarchy-audio-output-volume -5 >/dev/null 2>&1
  touch "$work/read-gate/release"
  if wait "$holder"; then
    fail 'audio-output-volume reports a failed volume read'
  fi
  omarchy-audio-output-volume +1 >/dev/null 2>&1
)
[[ $(<"$work/volume") == 51 ]] ||
  fail 'audio-output-volume discards stale steps after a failed read' "expected 51, got $(<"$work/volume")"
pass 'audio-output-volume discards stale steps after a failed read'

echo 120 >"$work/volume"
PATH="$work/slow:$PATH" VOLUME="$work/volume" omarchy-audio-output-volume -1 >/dev/null 2>&1
[[ $(<"$work/volume") == 119 ]] ||
  fail 'audio-output-volume lowers boosted volume gradually' "expected 119, got $(<"$work/volume")"
pass 'audio-output-volume lowers boosted volume gradually'

# The pending total is read back from a file; only a plain number may reach
# arithmetic, which would otherwise run a command substitution inside it.
printf 'a[$(touch %s)]\n' "$work/ran" >"$work/omarchy-audio-output-volume.alsa_output.speakers.pending"
omarchy-audio-output-volume +1 >/dev/null 2>&1 || true
[[ ! -e $work/ran ]] || fail 'audio-output-volume never evaluates a tampered pending file'
pass 'audio-output-volume never evaluates a tampered pending file'

: >"$CALLS"
(
  eval "$(sed -n '/^app_streams() {/,/^}/p' "$ROOT/bin/omarchy-audio-tuning")"
  LC_ALL=en_US.UTF-8 app_streams 2>/dev/null >/dev/null
)
grep -qx 'C pactl list sink-inputs' "$CALLS" ||
  fail 'audio-tuning app_streams reads sink-inputs in the C locale' "$(calls)"
pass 'audio-tuning app_streams reads sink-inputs in the C locale'

# --- omarchy-audio-input-mute ---

rm -f "$MIC_STATE"
: >"$CALLS"
if omarchy-audio-input-mute 2>"$work/err"; then
  fail 'input mute with no microphone fails' "$(calls)"
fi
grep -qx 'No microphone found.' "$work/err" || fail 'input mute with no microphone says so' "$(cat "$work/err")"
grep -qx 'omarchy-osd -i microphone-off -m No microphone found' "$CALLS" ||
  fail 'input mute with no microphone shows it' "$(calls)"
! grep -qE 'set-mute|keyboard-mute' "$CALLS" ||
  fail 'input mute with no microphone toggles nothing' "$(calls)"
pass 'input mute says there is no microphone, and toggles nothing'

echo on >"$MIC_STATE"
: >"$CALLS"
omarchy-audio-input-mute || fail 'input mute with a microphone succeeds' "$(calls)"
[[ $(cat "$MIC_STATE") == "muted" ]] || fail 'input mute toggles the microphone' "$(calls)"
grep -qx 'omarchy-brightness-keyboard-mute on' "$CALLS" &&
  grep -qx 'omarchy-osd -i microphone-muted -m Microphone muted' "$CALLS" ||
  fail 'input mute shows the microphone muted after muting it' "$(calls)"
: >"$CALLS"
omarchy-audio-input-mute || fail 'input mute with a muted microphone succeeds' "$(calls)"
[[ $(cat "$MIC_STATE") == "on" ]] || fail 'input mute unmutes a muted microphone' "$(calls)"
grep -qx 'omarchy-brightness-keyboard-mute off' "$CALLS" &&
  grep -qx 'omarchy-osd -i microphone -m Microphone on' "$CALLS" ||
  fail 'input mute shows the microphone on after unmuting it' "$(calls)"
pass 'input mute still toggles a microphone and shows what it became'

# --- omarchy-audio-sink-availability ---

# A headset jack input with nothing plugged in, a virtual source (no ports),
# a filter's source (one port of unknown availability) and the device end of a
# WirePlumber audio group.
cat >"$SOURCES" <<'OUT'
Source #1074
	Name: alsa_input.pci-0000_00_1f.3.analog-stereo
	Ports:
		[In] analog-input-headset-mic: Headset Microphone (type: Headset, priority: 300, availability group: Headset Mic, not available)
	Active Port: [In] analog-input-headset-mic
	Formats:
		pcm
Source #126
	Name: easyeffects_source
	Formats:
		pcm
Source #1102
	Name: effect_output.mic-filter
	Ports:
		[In] Mic: Microphone (type: Mic, priority: 100, availability unknown)
	Active Port: [In] Mic
Source #1180
	Name: device.audio_group:pw-audio-namespace.4242
	Properties:
		node.virtual = "true"
		session.audio-group = "pw-audio-namespace.4242"
	Formats:
		pcm
OUT
cat >"$SINKS" <<'OUT'
Sink #57
	Name: alsa_output.pci-0000_00_1f.3.analog-stereo
	Ports:
		[Out] analog-output-headphones: Headphones (type: Headphones, priority: 300, availability group: Headphone, not available)
	Active Port: [Out] analog-output-headphones
Sink #1181
	Name: device.audio_group:pw-audio-namespace.4242
	Properties:
		node.virtual = "true"
		session.audio-group = "pw-audio-namespace.4242"
	Formats:
		pcm
OUT

: >"$CALLS"
expected=$'alsa_input.pci-0000_00_1f.3.analog-stereo\t0\neasyeffects_source\t1\neffect_output.mic-filter\t1\ndevice.audio_group:pw-audio-namespace.4242\t0'
actual=$(omarchy-audio-sink-availability sources)
[[ $actual == "$expected" ]] || fail 'source availability reports an empty jack input and an audio group unavailable' "$actual"
grep -qx 'C pactl list sources' "$CALLS" || fail 'source availability reads pactl in the C locale' "$(calls)"
pass 'source availability reports an empty jack input and an audio group unavailable'

: >"$CALLS"
actual=$(LC_ALL=de_DE.UTF-8 omarchy-audio-sink-availability)
[[ $actual == $'alsa_output.pci-0000_00_1f.3.analog-stereo\t0\ndevice.audio_group:pw-audio-namespace.4242\t0' ]] || fail 'sink availability reports an empty headphone jack and an audio group unavailable' "$actual"
grep -qx 'C pactl list sinks' "$CALLS" || fail 'sink availability reads pactl in the C locale whatever the caller'"'"'s' "$(calls)"
pass 'sink availability reports an empty headphone jack and an audio group unavailable, in the C locale'

# --- omarchy-audio-input-set-default ---

moved() {
  grep ' pactl move-source-output ' "$CALLS" | awk '{ print $4 }' | tr '\n' ' '
}

# A filter chain's capture half (joined to its source by node.link-group)
# records its device all the time. Choosing an input moves apps, never it.
cat >"$OUTPUTS" <<'OUT'
Source Output #67
	Driver: PipeWire
	Properties:
		node.name = "filter_capture.mic"
		node.group = "filter-chain-100-18"
		node.link-group = "filter-chain-100-18"
		media.name = "Microphone filter"
Source Output #90
	Driver: PipeWire
	Properties:
		application.name = "Firefox"
		node.name = "Firefox"
Source Output #91
	Properties:
		node.name = "native-recorder"
		media.name = "node.link-group = in a title"
OUT
: >"$CALLS"
LC_ALL=en_US.UTF-8 omarchy-audio-input-set-default 113 virtual_mic
grep -qx 'wpctl set-default 113' "$CALLS" || fail 'input set-default selects the node' "$(calls)"
grep -q ' pactl set-default-source virtual_mic$' "$CALLS" || fail 'input set-default names the default source' "$(calls)"
grep -qx 'C pactl list source-outputs' "$CALLS" || fail 'input set-default reads the recordings in the C locale' "$(calls)"
[[ $(moved) == "90 91 " ]] || fail 'input set-default moves apps but not a filter'"'"'s own capture' "$(moved)"
pass 'input set-default moves apps but not a filter'"'"'s own capture'

# Without filters every recording moves, as before, whatever its properties.
cat >"$OUTPUTS" <<'OUT'
Source Output #12
	Properties:
		application.name = "OBS"
Source Output #13
	Properties:
		node.name = "native-recorder"
Source Output #14
	Properties:
		node.name = "filter_capture.mic-copy"
		node.group = "pipewire.dummy"
OUT
: >"$CALLS"
omarchy-audio-input-set-default 43 alsa_input.pci-0000_00_1f.3.analog-stereo
[[ $(moved) == "12 13 14 " ]] || fail 'input set-default still moves every other recording' "$(moved)"
pass 'input set-default still moves every other recording'

# --- omarchy-audio-tuning sink recovery and diagnostics ---

tuning_work="$work/tuning"
tuning_bin="$tuning_work/bin"
tuning_root="$tuning_work/omarchy"
tuning_calls="$tuning_work/calls"
tuning_state="$tuning_work/state"
mkdir -p "$tuning_bin" \
  "$tuning_root/default/audio/tunings/test-laptop" \
  "$tuning_root/default/systemd/user"

printf 'context.modules = []\n' >"$tuning_root/default/audio/filter-chain-host.conf"
printf '[Unit]\nDescription=Test\n' >"$tuning_root/default/systemd/user/omarchy-speaker-tuning.service"
cat >"$tuning_root/default/audio/tunings/test-laptop/tuning.conf" <<'CONF'
description="Test laptop speakers"
match_command="true"
sink_pattern='^alsa_output.test.speaker$'
CONF
printf 'target = "@SPEAKER_SINK@"\n' >"$tuning_root/default/audio/tunings/test-laptop/filter-chain.conf"

cat >"$tuning_bin/pgrep" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$tuning_bin/omarchy-audio-output-sink" <<'SH'
#!/bin/bash
printf 'alsa_output.test.speaker\n'
SH

cat >"$tuning_bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$TUNING_CALLS"
case "$*" in
  "--user is-active --quiet wireplumber.service")
    [[ ${WP_ACTIVE:-1} == "1" ]]
    ;;
  "--user try-restart wireplumber.service")
    : >"$TUNING_STATE/wp-restarted"
    ;;
  "--user restart omarchy-speaker-tuning.service")
    : >"$TUNING_STATE/tuning-started"
    ;;
  "--user is-active --quiet easyeffects.service")
    exit 1
    ;;
  *)
    exit 0
    ;;
esac
SH

cat >"$tuning_bin/pactl" <<'SH'
#!/bin/bash
printf 'pactl %s\n' "$*" >>"$TUNING_CALLS"
case "$*" in
  "info")
    [[ ${AUDIO_SERVER:-1} == "1" ]]
    ;;
  "list sinks short")
    [[ ${AUDIO_SERVER:-1} == "1" ]] || exit 1
    printf '1\talsa_output.usb.mic\tPipeWire\ts32le 2ch 48000Hz\tSUSPENDED\n'
    if [[ ${RECOVER_ON_WP_RESTART:-0} == "1" && -e $TUNING_STATE/wp-restarted ]]; then
      printf '2\talsa_output.test.speaker\tPipeWire\ts32le 2ch 48000Hz\tSUSPENDED\n'
    fi
    if [[ -e $TUNING_STATE/tuning-started ]]; then
      printf '3\tomarchy_speaker_tuning\tPipeWire\tf32le 2ch 48000Hz\tSUSPENDED\n'
    fi
    ;;
  "list sink-inputs")
    exit 0
    ;;
  *)
    exit 0
    ;;
esac
SH

chmod +x "$tuning_bin"/*

run_tuning_on() {
  rm -rf "$tuning_state" "$tuning_work/config"
  mkdir -p "$tuning_state" "$tuning_work/config"
  : >"$tuning_calls"
  PATH="$tuning_bin:$PATH" \
    OMARCHY_PATH="$tuning_root" \
    XDG_CONFIG_HOME="$tuning_work/config" \
    TUNING_CALLS="$tuning_calls" \
    TUNING_STATE="$tuning_state" \
    OMARCHY_AUDIO_TUNING_WAIT_TRIES=2 \
    OMARCHY_AUDIO_TUNING_WAIT_DELAY=0.01 \
    "$@" "$ROOT/bin/omarchy-audio-tuning" on
}

# PipeWire is up, speaker sink is missing (dropped HiFi profile), and reappears
# after restarting WirePlumber.
if run_tuning_on env AUDIO_SERVER=1 WP_ACTIVE=1 RECOVER_ON_WP_RESTART=1 >"$tuning_work/out" 2>"$tuning_work/err"; then
  grep -qx 'systemctl --user try-restart wireplumber.service' "$tuning_calls" ||
    fail 'audio-tuning restarts wireplumber to recover a missing speaker sink' "$(cat "$tuning_calls")"
  grep -q 'target = "alsa_output.test.speaker"' "$tuning_work/config/pipewire/omarchy-speaker-tuning.conf.d/90-tuning.conf" ||
    fail 'audio-tuning renders the recovered speaker sink into the filter chain' "$(cat "$tuning_work/out")"
else
  # Machines without lsp-plugins-lv2 stop at the limiter check after sink recovery.
  grep -qx 'systemctl --user try-restart wireplumber.service' "$tuning_calls" ||
    fail 'audio-tuning restarts wireplumber to recover a missing speaker sink' "$(cat "$tuning_calls")"
  grep -q 'lsp-plugins-lv2 is required' "$tuning_work/err" ||
    fail 'audio-tuning recovers the speaker sink after restarting wireplumber' "$(cat "$tuning_work/err")"
fi
pass 'audio-tuning restarts wireplumber to recover a dropped speaker sink'

# PipeWire is up, but the speaker sink stays missing even after WirePlumber restarts.
if run_tuning_on env AUDIO_SERVER=1 WP_ACTIVE=1 RECOVER_ON_WP_RESTART=0 >"$tuning_work/out" 2>"$tuning_work/err"; then
  fail 'audio-tuning fails when the speaker sink never appears' "$(cat "$tuning_work/out")"
fi
grep -qx 'systemctl --user try-restart wireplumber.service' "$tuning_calls" ||
  fail 'audio-tuning tries restarting wireplumber once when PipeWire is running' "$(cat "$tuning_calls")"
grep -q 'even after restarting WirePlumber' "$tuning_work/err" ||
  fail 'audio-tuning reports that the sink stayed missing after restarting wireplumber' "$(cat "$tuning_work/err")"
! grep -q 'no audio server' "$tuning_work/err" ||
  fail 'audio-tuning does not blame a missing audio server when PipeWire is running' "$(cat "$tuning_work/err")"
pass 'audio-tuning distinguishes a missing speaker sink from a stopped audio server'

# No audio server at all (e.g. TTY/SSH): never restarts WirePlumber and says so.
if run_tuning_on env AUDIO_SERVER=0 WP_ACTIVE=1 RECOVER_ON_WP_RESTART=0 >"$tuning_work/out" 2>"$tuning_work/err"; then
  fail 'audio-tuning fails without an audio server' "$(cat "$tuning_work/out")"
fi
! grep -q 'try-restart wireplumber.service' "$tuning_calls" ||
  fail 'audio-tuning does not restart wireplumber when no audio server is running' "$(cat "$tuning_calls")"
grep -q 'no audio server is running yet' "$tuning_work/err" ||
  fail 'audio-tuning reports when no audio server is running' "$(cat "$tuning_work/err")"
pass 'audio-tuning skips wireplumber restart when no audio server is running'

# Output volume behavior uses the same suite as the other pactl commands.
test_home=$(mktemp -d)
test_bin=$(mktemp -d)

cleanup() {
  rm -rf "$test_home" "$test_bin"
}
trap 'rm -rf "$work"; cleanup' EXIT

export TEST_DATA="$test_home/data"
mkdir -p "$TEST_DATA"

# Mock omarchy-audio-output-sink
cat >"$test_bin/omarchy-audio-output-sink" <<'EOF'
#!/bin/bash
printf '%s\n' "${TEST_SINK:-alsa_output.mock}"
EOF

# Mock pactl
cat >"$test_bin/pactl" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_DATA/pactl.log"

case "$1 $2" in
  "get-sink-volume "*)
    vol=$(cat "$TEST_DATA/volume" 2>/dev/null || echo "50")
    if [[ -n ${TEST_HOLD_VOLUME:-} ]]; then
      touch "$TEST_HOLD_VOLUME"
      while [[ ! -e $TEST_RELEASE_VOLUME ]]; do sleep 0.01; done
    fi
    printf 'Volume: front-left: 32768 / %s%% / -18.06 dB,   front-right: 32768 / %s%% / -18.06 dB\n' "$vol" "$vol"
    ;;
  "get-sink-mute "*)
    mute=$(cat "$TEST_DATA/mute" 2>/dev/null || echo "no")
    printf 'Mute: %s\n' "$mute"
    ;;
  "set-sink-volume "*)
    if [[ -n ${TEST_HOLD_WRITE:-} ]]; then
      touch "$TEST_HOLD_WRITE"
      while [[ ! -e $TEST_RELEASE_WRITE ]]; do sleep 0.01; done
    fi
    vol_arg="$3"
    vol_num="${vol_arg%\%}"
    printf '%s\n' "$vol_num" >"$TEST_DATA/volume"
    ;;
  "set-sink-mute "*)
    mute_arg="$3"
    if [[ $mute_arg == "toggle" ]]; then
      current=$(cat "$TEST_DATA/mute" 2>/dev/null || echo "no")
      if [[ $current == "yes" ]]; then
        printf 'no\n' >"$TEST_DATA/mute"
      else
        printf 'yes\n' >"$TEST_DATA/mute"
      fi
    elif [[ $mute_arg == "0" ]]; then
      printf 'no\n' >"$TEST_DATA/mute"
    else
      printf 'yes\n' >"$TEST_DATA/mute"
    fi
    ;;
  *)
    exit 0
    ;;
esac
EOF

# Mock omarchy-osd
cat >"$test_bin/omarchy-osd" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_DATA/osd.log"
EOF

chmod +x "$test_bin/omarchy-audio-output-sink" "$test_bin/pactl" "$test_bin/omarchy-osd"
export PATH="$test_bin:$PATH"

run_volume() {
  mkdir -p "$test_home/runtime"
  XDG_RUNTIME_DIR="$test_home/runtime" bash "$ROOT/bin/omarchy-audio-output-volume" "$@"
}

reset_state() {
  rm -f "$TEST_DATA/pactl.log" "$TEST_DATA/osd.log"
  printf '50\n' >"$TEST_DATA/volume"
  printf 'no\n' >"$TEST_DATA/mute"
}

# 1. Absolute percentage with %
reset_state
run_volume 60%
[[ $(tail -n 1 "$TEST_DATA/volume") == "60" ]] || fail "sets absolute percentage with %"
grep -q "set-sink-volume alsa_output.mock 60%" "$TEST_DATA/pactl.log" || fail "pactl called with 60%"
grep -q -- "-p 60" "$TEST_DATA/osd.log" || fail "osd called with 60"
pass "sets absolute percentage with %"

# 2. Absolute percentage without %
reset_state
run_volume 75
[[ $(tail -n 1 "$TEST_DATA/volume") == "75" ]] || fail "sets absolute percentage without %"
grep -q "set-sink-volume alsa_output.mock 75%" "$TEST_DATA/pactl.log" || fail "pactl called with 75%"
grep -q -- "-p 75" "$TEST_DATA/osd.log" || fail "osd called with 75"
pass "sets absolute percentage without %"

# 3. Leading zero absolute values (octal bug regression test)
reset_state
run_volume 08%
[[ $(tail -n 1 "$TEST_DATA/volume") == "8" ]] || fail "leading zero 08% does not evaluate to 100%"
grep -q "set-sink-volume alsa_output.mock 8%" "$TEST_DATA/pactl.log" || fail "pactl called with 8%"
grep -q -- "-p 8" "$TEST_DATA/osd.log" || fail "osd called with 8"
pass "normalizes leading zero 08% to decimal"

reset_state
run_volume 09
[[ $(tail -n 1 "$TEST_DATA/volume") == "9" ]] || fail "leading zero 09 does not evaluate to 100%"
grep -q "set-sink-volume alsa_output.mock 9%" "$TEST_DATA/pactl.log" || fail "pactl called with 9%"
pass "normalizes leading zero 09 to decimal"

reset_state
run_volume 00%
[[ $(tail -n 1 "$TEST_DATA/volume") == "0" ]] || fail "leading zero 00% sets 0"
grep -q "set-sink-volume alsa_output.mock 0%" "$TEST_DATA/pactl.log" || fail "pactl called with 0%"
grep -q -- "-i volume-muted -p 0" "$TEST_DATA/osd.log" || fail "osd shows muted icon for 0%"
pass "normalizes leading zero 00% to decimal 0 and muted icon"

# 4. Upper bound clamp for absolute volume
reset_state
run_volume 150%
[[ $(tail -n 1 "$TEST_DATA/volume") == "100" ]] || fail "clamps volume above 100% to 100%"
grep -q "set-sink-volume alsa_output.mock 100%" "$TEST_DATA/pactl.log" || fail "pactl called with 100%"
pass "clamps absolute volume exceeding 100% to 100%"

# 5. --no-osd flag suppresses OSD
reset_state
run_volume --no-osd 42%
[[ $(tail -n 1 "$TEST_DATA/volume") == "42" ]] || fail "sets volume with --no-osd"
[[ ! -f "$TEST_DATA/osd.log" ]] || fail "--no-osd suppresses omarchy-osd invocation"
pass "--no-osd flag suppresses OSD notification"

# 6. Relative raise and lower
reset_state
run_volume +5
[[ $(tail -n 1 "$TEST_DATA/volume") == "55" ]] || fail "+5 steps volume from 50 to 55"
run_volume -10
[[ $(tail -n 1 "$TEST_DATA/volume") == "45" ]] || fail "-10 steps volume from 55 to 45"
run_volume raise
[[ $(tail -n 1 "$TEST_DATA/volume") == "50" ]] || fail "raise steps volume by +5"
run_volume lower
[[ $(tail -n 1 "$TEST_DATA/volume") == "45" ]] || fail "lower steps volume by -5"
pass "relative raise, lower, +N, and -N adjust volume"

# 7. Relative leading zeros
reset_state
run_volume +08
[[ $(tail -n 1 "$TEST_DATA/volume") == "58" ]] || fail "+08 steps volume by decimal 8"
pass "relative step handles leading zeros"

# 8. Relative limits
reset_state
printf '98\n' >"$TEST_DATA/volume"
run_volume +5
[[ $(tail -n 1 "$TEST_DATA/volume") == "100" ]] || fail "+5 clamps at upper limit 100"

printf '3\n' >"$TEST_DATA/volume"
run_volume -5
[[ $(tail -n 1 "$TEST_DATA/volume") == "0" ]] || fail "-5 clamps at lower limit 0"
pass "relative step clamps at 0 and 100 limits"

# 9. Target specific sink with --sink
reset_state
run_volume --sink custom_headphones_sink 35%
[[ $(tail -n 1 "$TEST_DATA/volume") == "35" ]] || fail "--sink sets volume"
grep -q "set-sink-volume custom_headphones_sink 35%" "$TEST_DATA/pactl.log" || fail "pactl called with custom_headphones_sink"
pass "--sink sets volume on the specified sink instead of default"

reset_state
run_volume --no-osd --sink bluetooth_device 70%
[[ $(tail -n 1 "$TEST_DATA/volume") == "70" ]] || fail "--no-osd --sink sets volume"
grep -q "set-sink-volume bluetooth_device 70%" "$TEST_DATA/pactl.log" || fail "pactl called with bluetooth_device"
[[ ! -f "$TEST_DATA/osd.log" ]] || fail "--no-osd with --sink suppresses OSD"
pass "--no-osd and --sink work together"

# 10. --preserve-mute flag preserves sink mute state
reset_state
printf 'yes\n' >"$TEST_DATA/mute"
run_volume --preserve-mute 40%
[[ $(tail -n 1 "$TEST_DATA/volume") == "40" ]] || fail "--preserve-mute sets volume"
[[ $(cat "$TEST_DATA/mute") == "yes" ]] || fail "--preserve-mute keeps sink muted"
grep -q "set-sink-volume alsa_output.mock 40%" "$TEST_DATA/pactl.log" || fail "pactl called with 40%"
if grep -q "set-sink-mute alsa_output.mock 0" "$TEST_DATA/pactl.log"; then
  fail "--preserve-mute must not unmute sink"
fi
pass "--preserve-mute preserves sink mute state"

# 11. Error cases
if run_volume >/dev/null 2>&1; then
  fail "fails when called without arguments"
fi
if run_volume invalid_action >/dev/null 2>&1; then
  fail "fails when called with invalid action"
fi
if run_volume --sink >/dev/null 2>&1; then
  fail "fails when called with trailing --sink without argument"
fi
if run_volume --sink --no-osd 50% >/dev/null 2>&1; then
  fail "fails when called with flag as --sink value"
fi
pass "rejects missing arguments, invalid actions, and invalid --sink usage"

# Hold a relative read open while an absolute choice reaches its apply lock.
real_flock=$(type -P flock)
cat >"$test_bin/flock" <<SH
#!/bin/bash
[[ -z \${TEST_ABSOLUTE_READY:-} ]] || touch "\$TEST_ABSOLUTE_READY"
exec "$real_flock" "\$@"
SH
chmod +x "$test_bin/flock"
printf '50\n' >"$TEST_DATA/volume"
TEST_HOLD_VOLUME="$test_home/relative-ready" TEST_RELEASE_VOLUME="$test_home/release" run_volume --no-osd +5 &
relative_pid=$!
for (( attempt = 0; attempt < 1000; attempt++ )); do
  [[ -e $test_home/relative-ready ]] && break
  sleep 0.01
done
[[ -e $test_home/relative-ready ]] || fail "the relative adjustment reaches its volume read"
TEST_ABSOLUTE_READY="$test_home/absolute-ready" run_volume --no-osd 20% &
absolute_pid=$!
for (( attempt = 0; attempt < 1000; attempt++ )); do
  [[ -e $test_home/absolute-ready ]] && break
  kill -0 "$absolute_pid" 2>/dev/null || break
  sleep 0.01
done
touch "$test_home/release"
wait "$relative_pid" "$absolute_pid"
[[ $(<"$TEST_DATA/volume") == "20" ]] || fail "the absolute choice follows an in-flight relative adjustment"
pass "absolute and relative volume changes share per-output ordering"

printf '50\n' >"$TEST_DATA/volume"
pids=()
for (( step = 0; step < 10; step++ )); do
  run_volume --no-osd +1 &
  pids+=("$!")
done
for pid in "${pids[@]}"; do wait "$pid"; done
[[ $(<"$TEST_DATA/volume") == "60" ]] || fail "every overlapping volume step reaches the output"
pass "overlapping relative adjustments retain every pending step"

# A relative key press arriving during a panel write must apply without another key.
rm -f "$test_home/release-write"
TEST_HOLD_WRITE="$test_home/write-ready" TEST_RELEASE_WRITE="$test_home/release-write" run_volume --no-osd 30% &
absolute_pid=$!
for (( attempt = 0; attempt < 1000; attempt++ )); do
  [[ -e $test_home/write-ready ]] && break
  sleep 0.01
done
[[ -e $test_home/write-ready ]] || fail "the absolute adjustment holds its write"
run_volume --no-osd +5
# The key writer has queued its step and exited while the panel still holds the lock.
touch "$test_home/release-write"
wait "$absolute_pid"
[[ $(<"$TEST_DATA/volume") == "35" ]] || fail "the absolute writer drains a key step queued during its write"
pass "volume key steps do not remain stranded behind an absolute write"
