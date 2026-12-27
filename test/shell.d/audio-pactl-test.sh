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

# Framework gain initialization must leave UCM's headphone routes alone and
# must not raise hardware gain before software volume and all controls exist.
(
  framework_tmp="$work/framework16"
  stub_bin="$framework_tmp/bin"
  calls="$framework_tmp/calls"
  mkdir -p "$stub_bin" "$framework_tmp/dmi"
  export PATH="$stub_bin:$ROOT/bin:$PATH" CALLS="$calls" FRAMEWORK_DMI="$framework_tmp/dmi"
  export XDG_CONFIG_HOME="$framework_tmp/config"
  export FRAMEWORK_AUDIO="$framework_tmp/audio.json" FRAMEWORK_MIXER="$framework_tmp/mixer"
  export FRAMEWORK_PACKAGE_ROOT="$framework_tmp/package"
  # Run the real predicates against temporary DMI attributes, never host sysfs.
  for predicate in omarchy-hw-framework16 omarchy-hw-match; do
    sed 's|/sys/class/dmi/id|"$FRAMEWORK_DMI"|g' "$ROOT/bin/$predicate" >"$stub_bin/$predicate"
    chmod +x "$stub_bin/$predicate"
  done
  framework_machine() {
    local vendor=Framework model="Laptop 16 (AMD Ryzen AI 300 Series)"
    case $1 in
      plain) vendor=Other model="Other laptop" ;;
      framework16-7040) model="Laptop 16 (AMD Ryzen 7040 Series)" ;;
      framework16-other-vendor) vendor=Other ;;
    esac
    printf '%s\n' "$vendor" >"$FRAMEWORK_DMI/sys_vendor"
    printf '%s\n' "$model" >"$FRAMEWORK_DMI/product_name"
    : >"$FRAMEWORK_DMI/product_family"
  }
  # Redirect only installed package paths; run the real sourced setup logic.
  sed -e 's|/usr/lib/systemd/user/|$FRAMEWORK_PACKAGE_ROOT/usr/lib/systemd/user/|g' \
    -e 's|/usr/bin/omarchy-apply-framework16-speaker-levels|$FRAMEWORK_PACKAGE_ROOT/usr/bin/omarchy-apply-framework16-speaker-levels|g' \
    "$ROOT/install/user/hardware/framework/fix-f16-ai300-speaker-volume.sh" >"$framework_tmp/setup.sh"
  setup_framework() {
    bash -euo pipefail -c 'source "$1"' bash "$framework_tmp/setup.sh" >/dev/null
  }
  mixer="$XDG_CONFIG_HOME/wireplumber/wireplumber.conf.d/framework16-ai300-soft-mixer.conf"
  unit="$XDG_CONFIG_HOME/systemd/user/omarchy-framework16-speaker-levels.service"
  link="$XDG_CONFIG_HOME/systemd/user/wireplumber.service.wants/${unit##*/}"
  source_mixer="$ROOT/default/wireplumber/wireplumber.conf.d/framework16-ai300-soft-mixer.conf"
  package_unit="$FRAMEWORK_PACKAGE_ROOT/usr/lib/systemd/user/${unit##*/}"
  package_initializer="$FRAMEWORK_PACKAGE_ROOT/usr/bin/omarchy-apply-framework16-speaker-levels"
  for machine_name in plain framework16-7040 framework16-other-vendor; do
    framework_machine "$machine_name"
    setup_framework
    [[ ! -e $XDG_CONFIG_HOME ]] || fail "Framework setup leaves unsupported hardware alone"
  done
  framework_machine framework16-ai300
  for unavailable in service initializer non-executable; do
    install -Dm644 "$ROOT/default/systemd/user/${unit##*/}" "$package_unit"
    install -Dm755 "$ROOT/bin/omarchy-apply-framework16-speaker-levels" "$package_initializer"
    case $unavailable in
      service) rm "$package_unit" ;;
      initializer) rm "$package_initializer" ;;
      non-executable) chmod 644 "$package_initializer" ;;
    esac
    status=0
    setup_framework 2>"$framework_tmp/setup.err" || status=$?
    (( status == 75 )) || fail "Framework setup defers an unavailable packaged $unavailable"
    [[ ! -e $XDG_CONFIG_HOME && ! -L $XDG_CONFIG_HOME ]] ||
      fail "Framework setup writes no configuration before its packages are ready"
  done
  chmod 755 "$package_initializer"
  setup_framework
  cmp -s "$source_mixer" "$mixer" && [[ $(readlink "$link") == "$package_unit" ]] ||
    fail "Framework setup recovers after its packages become available"
  pass "Framework setup defers unavailable package files without writes and recovers on retry"

  for command in cp ln; do
    cat >"$stub_bin/$command" <<'SH'
#!/bin/bash
if [[ ${FRAMEWORK_INTERRUPT:-} == "${0##*/}" ]]; then
  [[ ${0##*/} != "cp" ]] || printf '# partial copy\n' >"${@: -1}"
  exit 99
else
  "/usr/bin/${0##*/}" "$@"
fi
SH
    chmod +x "$stub_bin/$command"
  done
  for interrupted in cp ln; do
    rm -f "$mixer" "$link"
    if FRAMEWORK_INTERRUPT=$interrupted setup_framework; then
      fail "interrupted Framework setup reports failure"
    fi
    setup_framework
    cmp -s "$source_mixer" "$mixer" || fail "Framework setup recovers the complete mixer rule"
    [[ ! -e $unit && ! -L $unit && $(readlink "$link") == "$package_unit" ]] ||
      fail "Framework setup recovers offline enablement without shadowing the packaged unit"
  done
  pass "Framework setup recovers interrupted copying and enablement"

  for override in mask custom; do
    rm -f "$unit"
    if [[ $override == "mask" ]]; then
      ln -s /dev/null "$unit"
    else
      printf '# custom unit\n' >"$unit"
    fi
    setup_framework
    if [[ $override == "mask" ]]; then
      [[ $(readlink "$unit") == "/dev/null" ]] || fail "Framework setup preserves a service mask"
    else
      [[ $(<"$unit") == "# custom unit" ]] || fail "Framework setup preserves a service override"
    fi
  done
  rm -f "$mixer" "$link"
  cp "$source_mixer" "$framework_tmp/external-mixer"
  ln -s "$framework_tmp/external-mixer" "$mixer"
  setup_framework
  [[ $(readlink "$mixer") == "$framework_tmp/external-mixer" && -L $link ]] ||
    fail "Framework setup uses a compatible mixer symlink without replacing it"
  rm "$package_unit"
  for custom in regular symlink dangling; do
    rm -f "$mixer" "$link"
    if [[ $custom == "regular" ]]; then
      printf '# custom mixer\n' >"$mixer"
    else
      printf '# custom mixer\n' >"$framework_tmp/external-mixer"
      ln -s "$framework_tmp/external-mixer" "$mixer"
      [[ $custom != "dangling" ]] || rm "$framework_tmp/external-mixer"
    fi
    setup_framework
    [[ ! -L $link ]] || fail "Framework setup does not enable initialization for a custom mixer"
    if [[ $custom == "dangling" ]]; then
      [[ ! -e $mixer ]] || fail "Framework setup preserves a dangling mixer symlink"
    else
      [[ $(<"$mixer") == "# custom mixer" ]] || fail "Framework setup preserves custom mixer contents"
    fi
    [[ $custom == "regular" || $(readlink "$mixer") == "$framework_tmp/external-mixer" ]] ||
      fail "Framework setup preserves mixer symlinks"
  done
  install -Dm644 "$ROOT/default/systemd/user/${unit##*/}" "$package_unit"
  pass "Framework setup preserves custom mixer configuration, overrides and masks"

  cat >"$stub_bin/pw-dump" <<'SH'
#!/bin/bash
if [[ ${FRAMEWORK_DELAY:-0} == "1" && ! -e $FRAMEWORK_AUDIO.ready ]]; then
  touch "$FRAMEWORK_AUDIO.ready"
  printf '[]\n'
else
  cat "$FRAMEWORK_AUDIO"
fi
SH
  cat >"$stub_bin/amixer" <<'SH'
#!/bin/bash
set -euo pipefail
control="$FRAMEWORK_MIXER/$2/$4"
if [[ $3 == "sget" ]]; then
  [[ -f $control ]]
else
  [[ $3 == "sset" ]]
  read -r gain switch <"$control"
  for value in "${@:5}"; do
    case $value in
      *dB) gain=$value ;;
      unmute|on) switch=on ;;
      mute|off) switch=off ;;
      *) exit 1 ;;
    esac
  done
  printf '%s %s\n' "$gain" "$switch" >"$control"
  printf '%s\n' "$*" >>"$CALLS"
fi
SH
  printf '#!/bin/bash\ntrue\n' >"$stub_bin/sleep"
  chmod +x "$stub_bin/pw-dump" "$stub_bin/amixer" "$stub_bin/sleep"
  framework_audio() {
    printf '[{"type":"PipeWire:Interface:Device","info":{"props":{"alsa.components":"HDA:1002aa01,00aa0100,00100900","api.alsa.card":2,"api.alsa.soft-mixer":true}}},
      {"type":"PipeWire:Interface:Device","info":{"props":{"alsa.components":"%s","api.alsa.card":9,"api.alsa.soft-mixer":%s}}}]\n' "$1" "$2" >"$FRAMEWORK_AUDIO"
  }
  initialize_framework() {
    : >"$calls"
    bash "$ROOT/bin/omarchy-apply-framework16-speaker-levels"
  }
  framework_audio 'HDA:10ec0285,f111000d,00100002' true
  mkdir -p "$FRAMEWORK_MIXER/2" "$FRAMEWORK_MIXER/9"
  for route in off on; do
    for card in 2 9; do
      for control in Master Speaker 'Bass Speaker'; do
        printf -- '-20dB %s\n' "$route" >"$FRAMEWORK_MIXER/$card/$control"
      done
    done
    rm -f "$FRAMEWORK_AUDIO.ready"
    FRAMEWORK_DELAY=1 initialize_framework
    [[ $(<"$FRAMEWORK_MIXER/9/Master") == "0dB on" ]] || fail "Framework initialization sets and unmutes Master"
    for control in Speaker 'Bass Speaker'; do
      [[ $(<"$FRAMEWORK_MIXER/9/$control") == "0dB $route" ]] || fail "Framework initialization preserves $route speaker routes"
    done
    for control in Master Speaker 'Bass Speaker'; do
      [[ $(<"$FRAMEWORK_MIXER/2/$control") == "-20dB $route" ]] || fail "Framework initialization leaves other cards alone"
    done
  done
  pass "Framework initialization waits for discovery, sets gains and preserves speaker routes"
  for machine_name in plain framework16-7040 framework16-other-vendor; do
    framework_machine "$machine_name"
    initialize_framework
    [[ ! -s $calls ]] || fail "Framework initialization leaves unsupported hardware alone"
  done
  framework_machine framework16-ai300
  for gate in software-volume codec controls; do
    framework_audio 'HDA:10ec0285,f111000d,00100002' true
    case $gate in
      software-volume) framework_audio 'HDA:10ec0285,f111000d,00100002' false ;;
      codec) framework_audio 'HDA:10ec0285,12345678,00100002' true ;;
      controls) rm "$FRAMEWORK_MIXER/9/Bass Speaker" ;;
    esac
    status=0
    initialize_framework 2>/dev/null || status=$?
    if [[ $gate == "controls" ]]; then
      (( status != 0 && status != 75 )) || fail "missing Framework controls fail without discovery retry"
    else
      (( status == 75 )) || fail "undiscovered Framework software mixer requests a retry"
    fi
    [[ ! -s $calls ]] || fail "Framework $gate gate prevents partial mixer changes"
  done
  pass "Framework initialization requires matching hardware, software volume and every control"
)
