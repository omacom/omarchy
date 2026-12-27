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
    echo "${SINK_VOLUME:-Volume: front-left: 32768 /  50% / -18.06 dB}"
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

: >"$CALLS"
LC_ALL=en_US.UTF-8 omarchy-audio-output-volume +5 2>/dev/null || true
grep -qx 'C pactl get-sink-volume alsa_output.speakers' "$CALLS" ||
  fail 'audio-output-volume reads sink volume in the C locale' "$(calls)"
XDG_RUNTIME_DIR="$work" LC_ALL=en_US.UTF-8 omarchy-audio-output-volume mute-toggle 2>/dev/null || true
grep -qx 'C pactl get-sink-mute alsa_output.speakers' "$CALLS" ||
  fail 'audio-output-volume reads sink mute in the C locale' "$(calls)"
pass 'audio-output-volume reads pactl outputs in the C locale'

: >"$CALLS"
SINK_VOLUME='Volume: front-left: 32768 /  50% / -18.06 dB,   front-right: 52428 /  80% / -5.81 dB' \
  omarchy-audio-output-volume lower
grep -q 'pactl set-sink-volume alsa_output.speakers 30720 49152$' "$CALLS" ||
  fail 'audio-output-volume scales both channels from the louder one' "$(calls)"
grep -qx 'omarchy-osd -i volume-high -p 75 --audio-sink alsa_output.speakers' "$CALLS" ||
  fail 'audio-output-volume shows the new peak volume for the sink it adjusted' "$(calls)"
pass 'audio-output-volume preserves stereo balance'

: >"$CALLS"
SINK_VOLUME='Volume: front-left: 85459 / 130% / 6.92 dB,   front-right: 85197 / 130% / 6.84 dB' \
  omarchy-audio-output-volume +5
if grep -q 'pactl set-sink-volume' "$CALLS"; then
  fail 'audio-output-volume raise leaves boosted channel levels alone' "$(calls)"
fi
grep -q 'pactl set-sink-mute alsa_output.speakers 0$' "$CALLS" ||
  fail 'audio-output-volume raise unmutes a boosted sink' "$(calls)"
grep -qx 'omarchy-osd -i volume-high -p 130 --audio-sink alsa_output.speakers' "$CALLS" ||
  fail 'audio-output-volume raise shows the boosted level' "$(calls)"
pass 'audio-output-volume raise preserves boosted channels and still unmutes'

# pactl rejects 32 separate values, so a 32-channel sink gets one level for all.
: >"$CALLS"
many_channels=$(printf ', aux%s: 32768 /  50%% / -18.06 dB' {1..31})
SINK_VOLUME="Volume: aux0: 65536 / 100% / 0.00 dB$many_channels" omarchy-audio-output-volume -50
grep -q 'pactl set-sink-volume alsa_output.speakers 50%$' "$CALLS" ||
  fail 'audio-output-volume sets one level on a 32-channel sink' "$(calls)"
pass 'audio-output-volume still adjusts a 32-channel sink'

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

# A headset jack input with nothing plugged in, a virtual source (no ports)
# and a filter's source (one port of unknown availability).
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
OUT
cat >"$SINKS" <<'OUT'
Sink #57
	Name: alsa_output.pci-0000_00_1f.3.analog-stereo
	Ports:
		[Out] analog-output-headphones: Headphones (type: Headphones, priority: 300, availability group: Headphone, not available)
	Active Port: [Out] analog-output-headphones
OUT

: >"$CALLS"
expected=$'alsa_input.pci-0000_00_1f.3.analog-stereo\t0\neasyeffects_source\t1\neffect_output.mic-filter\t1'
actual=$(omarchy-audio-sink-availability sources)
[[ $actual == "$expected" ]] || fail 'source availability reports an empty jack input unavailable' "$actual"
grep -qx 'C pactl list sources' "$CALLS" || fail 'source availability reads pactl in the C locale' "$(calls)"
pass 'source availability reports an empty jack input unavailable'

: >"$CALLS"
actual=$(LC_ALL=de_DE.UTF-8 omarchy-audio-sink-availability)
[[ $actual == $'alsa_output.pci-0000_00_1f.3.analog-stereo\t0' ]] || fail 'sink availability reports an empty headphone jack unavailable' "$actual"
grep -qx 'C pactl list sinks' "$CALLS" || fail 'sink availability reads pactl in the C locale whatever the caller'"'"'s' "$(calls)"
pass 'sink availability reports an empty headphone jack unavailable, in the C locale'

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

cat >"$tuning_bin/ls" <<'SH'
#!/bin/bash
[[ ${1:-} == "/usr/lib/lv2/lsp-plugins.lv2/limiter_stereo.ttl" ]] && exit 0
command -p ls "$@"
SH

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
  "--user show wireplumber.service --property=InvocationID --value")
    if [[ -e $TUNING_STATE/lost-selection ]]; then
      printf 'new\n'
    else
      printf 'old\n'
    fi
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
  "set-default-sink "*)
    printf '%s\n' "${2:-}" >"$TUNING_STATE/default-sink"
    printf '%s\n' "${2:-}" >"$TUNING_STATE/configured-sink"
    ;;
  "get-default-sink")
    cat "$TUNING_STATE/default-sink" 2>/dev/null || true
    ;;
  "list sink-inputs")
    exit 0
    ;;
  *)
    exit 0
    ;;
esac
SH

cat >"$tuning_bin/pw-dump" <<'SH'
#!/bin/bash
ticks=0
[[ -r $TUNING_STATE/get-ticks ]] && ticks=$(cat "$TUNING_STATE/get-ticks")
ticks=$((ticks + 1))
printf '%s\n' "$ticks" >"$TUNING_STATE/get-ticks"
if (( ticks == 1 )); then
  if [[ -n ${RESTART_FALLBACK:-} ]]; then
    : >"$TUNING_STATE/lost-selection"
    rm -f "$TUNING_STATE/configured-sink"
    printf '%s\n' "$RESTART_FALLBACK" >"$TUNING_STATE/default-sink"
  fi
  if [[ -n ${SWITCH_DEFAULT_ON_TICK1:-} ]]; then
    printf '%s\n' "$SWITCH_DEFAULT_ON_TICK1" >"$TUNING_STATE/configured-sink"
    printf '%s\n' "$SWITCH_DEFAULT_ON_TICK1" >"$TUNING_STATE/default-sink"
  fi
fi
configured=$(cat "$TUNING_STATE/configured-sink" 2>/dev/null || true)
if [[ -z $configured ]]; then
  echo '[]'
else
  if (( ${FLUSH_AFTER_TICKS:-0} > 0 && ticks >= ${FLUSH_AFTER_TICKS:-0} )); then
    mkdir -p "$WIREPLUMBER_STATE_DIR"
    printf '[default-nodes]\ndefault.configured.audio.sink=%s\n' "$configured" >"$WIREPLUMBER_STATE_DIR/default-nodes"
  fi
  printf '[{"metadata":[{"subject":0,"key":"default.configured.audio.sink","value":{"name":"%s"}}]}]\n' "$configured"
fi
SH

chmod +x "$tuning_bin"/*

run_tuning_on() {
  rm -rf "$tuning_state" "$tuning_work/config"
  mkdir -p "$tuning_state" "$tuning_work/config"
  if [[ -n ${INITIAL_DEFAULT_SINK:-} ]]; then
    mkdir -p "$tuning_state/wireplumber"
    printf '[default-nodes]\ndefault.configured.audio.sink=%s\n' "$INITIAL_DEFAULT_SINK" >"$tuning_state/wireplumber/default-nodes"
  fi
  : >"$tuning_calls"
  PATH="$tuning_bin:$PATH" \
    OMARCHY_PATH="$tuning_root" \
    XDG_CONFIG_HOME="$tuning_work/config" \
    TUNING_CALLS="$tuning_calls" \
    TUNING_STATE="$tuning_state" \
    WIREPLUMBER_STATE_DIR="$tuning_state/wireplumber" \
    OMARCHY_AUDIO_TUNING_WAIT_TRIES=2 \
    OMARCHY_AUDIO_TUNING_WAIT_DELAY=0 \
    OMARCHY_AUDIO_TUNING_PERSIST_DELAY=0 \
    "$@" "$ROOT/bin/omarchy-audio-tuning" on
}

# PipeWire is up, speaker sink is missing (dropped HiFi profile), and reappears
# after restarting WirePlumber.
run_tuning_on env AUDIO_SERVER=1 WP_ACTIVE=1 RECOVER_ON_WP_RESTART=1 >"$tuning_work/out" 2>"$tuning_work/err" ||
  fail 'audio-tuning recovers the speaker sink after restarting wireplumber' "$(cat "$tuning_work/err")"
grep -qx 'systemctl --user try-restart wireplumber.service' "$tuning_calls" ||
  fail 'audio-tuning restarts wireplumber to recover a missing speaker sink' "$(cat "$tuning_calls")"
grep -q 'target = "alsa_output.test.speaker"' "$tuning_work/config/pipewire/omarchy-speaker-tuning.conf.d/90-tuning.conf" ||
  fail 'audio-tuning renders the recovered speaker sink into the filter chain' "$(cat "$tuning_work/out")"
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

# WirePlumber flushes default-nodes on a 1 s debounce timer: omarchy-audio-tuning
# must wait until default.configured.audio.sink=omarchy_speaker_tuning lands on
# disk before exiting.
run_tuning_on env AUDIO_SERVER=1 WP_ACTIVE=1 RECOVER_ON_WP_RESTART=1 FLUSH_AFTER_TICKS=2 \
  >"$tuning_work/out" 2>"$tuning_work/err" ||
  fail 'audio-tuning on succeeds when default-nodes flushes asynchronously' "$(cat "$tuning_work/err")"
grep -qxF 'default.configured.audio.sink=omarchy_speaker_tuning' "$tuning_state/wireplumber/default-nodes" ||
  fail 'audio-tuning waits for WirePlumber to persist default-nodes' "$(cat "$tuning_calls")"
[[ $(cat "$tuning_state/get-ticks") == "2" ]] ||
  fail 'audio-tuning stops polling once default-nodes is saved' "$(cat "$tuning_state/get-ticks")"
pass 'audio-tuning waits for WirePlumber to persist default-nodes'

# If WirePlumber restarts before its 1 s timer flushes, the automatic fallback
# can be another output. Re-apply the tuning and wait for it to be saved.
run_tuning_on env AUDIO_SERVER=1 WP_ACTIVE=1 RECOVER_ON_WP_RESTART=1 RESTART_FALLBACK=alsa_output.test.hdmi FLUSH_AFTER_TICKS=2 \
  >"$tuning_work/out" 2>"$tuning_work/err" ||
  fail 'audio-tuning on recovers from a mid-flush WirePlumber restart' "$(cat "$tuning_work/err")"
set_calls=$(grep -cx 'pactl set-default-sink omarchy_speaker_tuning' "$tuning_calls")
(( set_calls >= 2 )) ||
  fail 'audio-tuning re-applies set-default-sink after WirePlumber drops it mid-flush' "$(cat "$tuning_calls")"
grep -qxF 'default.configured.audio.sink=omarchy_speaker_tuning' "$tuning_state/wireplumber/default-nodes" ||
  fail 'audio-tuning persists default-nodes after recovering from WirePlumber restart' "$(cat "$tuning_calls")"
[[ $(cat "$tuning_state/get-ticks") == "2" ]] ||
  fail 'audio-tuning stops polling once recovered default-nodes is saved' "$(cat "$tuning_state/get-ticks")"
pass 'audio-tuning re-applies and persists tuning after automatic HDMI fallback'

# Preserve an explicit output selection even after an invocation has changed.
run_tuning_on env AUDIO_SERVER=1 WP_ACTIVE=1 RECOVER_ON_WP_RESTART=1 RESTART_FALLBACK=alsa_output.test.hdmi SWITCH_DEFAULT_ON_TICK1=alsa_output.usb.mic \
  >"$tuning_work/out" 2>"$tuning_work/err" ||
  fail 'audio-tuning on exits cleanly when the user selects another output mid-wait' "$(cat "$tuning_work/err")"
set_calls=$(grep -cx 'pactl set-default-sink omarchy_speaker_tuning' "$tuning_calls")
(( set_calls == 1 )) ||
  fail 'audio-tuning does not overwrite a user output switch during the flush wait' "$(cat "$tuning_calls")"
! grep -qx 'pactl list sink-inputs' "$tuning_calls" ||
  fail 'audio-tuning does not move apps back after a user output switch' "$(cat "$tuning_calls")"
[[ $(cat "$tuning_state/get-ticks") == "1" ]] ||
  fail 'audio-tuning stops polling immediately on a user output switch' "$(cat "$tuning_state/get-ticks")"
pass 'audio-tuning respects a user output switch during the flush wait'

# After tuning off, default-nodes holds the raw speaker sink. If WirePlumber
# restarts mid-flush during tuning on and reloads that sink into metadata,
# retry set-default-sink so tuning still takes effect and persists.
INITIAL_DEFAULT_SINK=alsa_output.test.speaker run_tuning_on env AUDIO_SERVER=1 WP_ACTIVE=1 RECOVER_ON_WP_RESTART=1 \
  RESTART_FALLBACK=alsa_output.test.speaker SWITCH_DEFAULT_ON_TICK1=alsa_output.test.speaker FLUSH_AFTER_TICKS=2 \
  >"$tuning_work/out" 2>"$tuning_work/err" ||
  fail 'audio-tuning on recovers when WirePlumber reloads the raw speaker sink mid-flush' "$(cat "$tuning_work/err")"
set_calls=$(grep -cx 'pactl set-default-sink omarchy_speaker_tuning' "$tuning_calls")
(( set_calls >= 2 )) ||
  fail 'audio-tuning retries set-default-sink after WirePlumber reloads the raw speaker sink' "$(cat "$tuning_calls")"
grep -qxF 'default.configured.audio.sink=omarchy_speaker_tuning' "$tuning_state/wireplumber/default-nodes" ||
  fail 'audio-tuning overwrites stale raw speaker sink in default-nodes' "$(cat "$tuning_state/wireplumber/default-nodes")"
grep -qxF 'Speakers now play through the tuning.' "$tuning_work/out" ||
  fail 'audio-tuning reports active tuning after recovering from stale speaker sink' "$(cat "$tuning_work/out")"
[[ $(cat "$tuning_state/get-ticks") == "2" ]] ||
  fail 'audio-tuning stops polling once recovered tuning default is saved' "$(cat "$tuning_state/get-ticks")"
pass 'audio-tuning recovers when WirePlumber reloads the raw speaker sink from default-nodes'

# --- flower-sakura SKU matching and FRANMJCP07 migration ---

sku_work="$work/flower-sakura"
sku_bin="$sku_work/bin"
sku_dmi="$sku_work/dmi"
sku_calls="$sku_work/calls"
mkdir -p "$sku_bin" "$sku_dmi"

cat >"$sku_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$sku_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf 'omarchy-pkg-add %s\n' "$*" >>"$SKU_CALLS"
SH

cat >"$sku_bin/omarchy-audio-tuning" <<'SH'
#!/bin/bash
if [[ ${1:-} == "match" ]]; then
  exec "$ROOT/bin/omarchy-audio-tuning" "$@"
fi
printf 'omarchy-audio-tuning %s\n' "$*" >>"$SKU_CALLS"
SH

cat >"$sku_bin/pactl" <<'SH'
#!/bin/bash
case "$*" in
  "info")
    [[ ${MIG_AUDIO:-1} == "1" ]]
    ;;
  "list sinks short")
    if [[ ${MIG_EASYEFFECTS:-0} == "1" ]]; then
      printf '1\teasyeffects_sink\tPipeWire\tf32le 2ch 48000Hz\tRUNNING\n'
    else
      printf '1\talsa_output.pci-0000_00_1f.3.analog-stereo\tPipeWire\ts32le 2ch 48000Hz\tRUNNING\n'
    fi
    ;;
  *)
    exit 0
    ;;
esac
SH

cat >"$sku_bin/pgrep" <<'SH'
#!/bin/bash
exit 1
SH

cat >"$sku_bin/systemctl" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$sku_bin"/*

match_for_sku() {
  printf '%s\n' "$1" >"$sku_dmi/product_sku"
  PATH="$sku_bin:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_DMI_PATH="$sku_dmi" \
    "$ROOT/bin/omarchy-audio-tuning" match
}

matched=$(match_for_sku "FRANMJCP07") ||
  fail 'audio-tuning matches mass-production Framework Laptop 13 Pro (FRANMJCP07)'
[[ $matched == "$ROOT/default/audio/tunings/flower-sakura" ]] ||
  fail 'FRANMJCP07 resolves to flower-sakura' "$matched"
matched=$(match_for_sku "franmjcp07") ||
  fail 'audio-tuning matches FRANMJCP07 case-insensitively'
[[ $matched == "$ROOT/default/audio/tunings/flower-sakura" ]] ||
  fail 'lowercase franmjcp07 resolves to flower-sakura' "$matched"
matched=$(match_for_sku "FRANQE0006") ||
  fail 'audio-tuning still matches pre-production Flower Sakura (FRANQE0006)'
[[ $matched == "$ROOT/default/audio/tunings/flower-sakura" ]] ||
  fail 'FRANQE0006 resolves to flower-sakura' "$matched"
for unrelated in FRANOTHER01 FRANMJCP070 FRANQE000; do
  if matched=$(match_for_sku "$unrelated"); then
    fail "unrelated SKU $unrelated must not match flower-sakura" "$matched"
  fi
done
pass 'audio-tuning matches FRANMJCP07 and FRANQE0006 to flower-sakura and rejects unrelated SKUs'

run_flower_migration() {
  local sku="$1" omarchy_path="$2"
  shift 2
  printf '%s\n' "$sku" >"$sku_dmi/product_sku"
  : >"$sku_calls"
  PATH="$sku_bin:$PATH" \
    ROOT="$ROOT" \
    OMARCHY_PATH="$omarchy_path" \
    OMARCHY_DMI_PATH="$sku_dmi" \
    SKU_CALLS="$sku_calls" \
    "$@" bash -euo pipefail "$ROOT/migrations/1798330560.sh"
}

run_flower_migration "FRANQE0006" "$ROOT" >"$sku_work/out" 2>"$sku_work/err" ||
  fail 'FRANMJCP07 migration exits 0 on non-matching SKU' "$(cat "$sku_work/err")"
[[ ! -s $sku_calls ]] ||
  fail 'FRANMJCP07 migration does nothing on non-matching SKU' "$(cat "$sku_calls")"
pass 'FRANMJCP07 migration skips non-matching SKUs'

old_omarchy="$sku_work/old-omarchy"
mkdir -p "$old_omarchy/default/audio/tunings/flower-sakura"
cat >"$old_omarchy/default/audio/tunings/flower-sakura/tuning.conf" <<'CONF'
match_sku=("FRANQE0006")
sink_pattern='^alsa_output.pci-0000_00_1f.3.analog-stereo$'
CONF

status=0
run_flower_migration "FRANMJCP07" "$old_omarchy" >"$sku_work/out" 2>"$sku_work/err" || status=$?
(( status == 75 )) ||
  fail 'FRANMJCP07 migration defers with 75 when installed tuning.conf lacks FRANMJCP07' "exit=$status $(cat "$sku_work/out" "$sku_work/err")"
[[ ! -s $sku_calls ]] ||
  fail 'FRANMJCP07 migration waits before installing packages when tuning.conf lacks FRANMJCP07' "$(cat "$sku_calls")"
pass 'FRANMJCP07 migration defers with 75 on older flower-sakura tuning.conf'

status=0
run_flower_migration "FRANMJCP07" "$ROOT" env MIG_AUDIO=0 >"$sku_work/out" 2>"$sku_work/err" || status=$?
(( status == 75 )) ||
  fail 'FRANMJCP07 migration defers with 75 when no audio session is running' "exit=$status $(cat "$sku_work/out" "$sku_work/err")"
grep -qx 'omarchy-pkg-add lsp-plugins-lv2' "$sku_calls" ||
  fail 'FRANMJCP07 migration installs lsp-plugins-lv2 before deferring on missing audio' "$(cat "$sku_calls")"
! grep -q 'omarchy-audio-tuning on' "$sku_calls" ||
  fail 'FRANMJCP07 migration does not run tuning on without an audio session' "$(cat "$sku_calls")"
pass 'FRANMJCP07 migration defers with 75 without an audio session'

run_flower_migration "FRANMJCP07" "$ROOT" env MIG_AUDIO=1 MIG_EASYEFFECTS=1 >"$sku_work/out" 2>"$sku_work/err" ||
  fail 'FRANMJCP07 migration skips cleanly when EasyEffects is active' "$(cat "$sku_work/err")"
! grep -q 'omarchy-audio-tuning on' "$sku_calls" ||
  fail 'FRANMJCP07 migration does not activate tuning while EasyEffects is active' "$(cat "$sku_calls")"
pass 'FRANMJCP07 migration skips cleanly when EasyEffects is active'

run_flower_migration "FRANMJCP07" "$ROOT" env MIG_AUDIO=1 MIG_EASYEFFECTS=0 >"$sku_work/out" 2>"$sku_work/err" ||
  fail 'FRANMJCP07 migration activates tuning on matching hardware' "$(cat "$sku_work/err")"
grep -qx 'omarchy-pkg-add lsp-plugins-lv2' "$sku_calls" ||
  fail 'FRANMJCP07 migration installs lsp-plugins-lv2' "$(cat "$sku_calls")"
grep -qx 'omarchy-audio-tuning on' "$sku_calls" ||
  fail 'FRANMJCP07 migration activates speaker tuning' "$(cat "$sku_calls")"
pass 'FRANMJCP07 migration installs lsp-plugins-lv2 and activates speaker tuning'
