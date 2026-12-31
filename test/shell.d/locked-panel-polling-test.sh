#!/bin/bash
# omarchy:exclusive
# Opens real KeyboardPanel popups (WlrKeyboardFocus.Exclusive overlay),
# which steal compositor focus from parallel tests such as computer-test.sh.

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "locked panel polling and discovery pause test"
require_command flock

qml_fixture_scratch

# Give the real peak monitor a typed source without using the session's microphone.
export PIPEWIRE_RUNTIME_DIR="$QML_FIXTURE_TMP" PIPEWIRE_REMOTE=pipewire-0
mkdir -p "$QML_FIXTURE_TMP/pipewire/pipewire.conf.d"
cat >"$QML_FIXTURE_TMP/pipewire/pipewire.conf.d/mic.conf" <<'CONF'
context.objects = [
  { factory = adapter args = {
    factory.name = support.null-audio-sink node.name = test-mic
    media.class = Audio/Source audio.position = [ FL FR ]
  } }
  { factory = metadata args = {
    metadata.name = default
    metadata.values = [ { key = default.audio.source type = "Spa:String:JSON" value = { "name": "test-mic" } } ]
  } }
]
CONF
XDG_CONFIG_HOME="$QML_FIXTURE_TMP" pipewire >"$QML_FIXTURE_TMP/pipewire.log" 2>&1 &
server=$!
trap 'kill "$server" 2>/dev/null || true; wait "$server" 2>/dev/null || true; qml_fixture_cleanup' EXIT
for _ in {1..100}; do
  [[ -S $PIPEWIRE_RUNTIME_DIR/pipewire-0 ]] && break
  sleep 0.05
done
[[ -S $PIPEWIRE_RUNTIME_DIR/pipewire-0 ]] || fail "fixture PipeWire server starts" "$(cat "$QML_FIXTURE_TMP/pipewire.log")"

monitor_calls="$QML_FIXTURE_TMP/monitor-state-calls.log"
audio_calls="$QML_FIXTURE_TMP/audio-avail-calls.log"
airpods_starts="$QML_FIXTURE_TMP/airpods-starts.log"
: >"$monitor_calls"
: >"$audio_calls"
: >"$airpods_starts"

cat >"$QML_FIXTURE_TMP/bin/omarchy-monitor-state" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_MONITOR_CALLS"
flock 9
printf 'call\n' >&9
flock -u 9
printf '50\neDP-1\n\neDP-1\n1\n1\n[{"name":"eDP-1","enabled":true,"focused":true,"width":1920,"height":1080,"scale":1,"refreshRate":60,"availableModes":["1920x1080@60.00Hz"]}]\n{"eDP-1":50}\noff\n'
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-audio-sink-availability" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_AUDIO_CALLS"
flock 9
printf '%s\n' "${1:-sinks}" >&9
flock -u 9
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-audio-airpods" <<'STUB'
#!/bin/bash
set -euo pipefail
exec 9>>"$OMARCHY_QML_TEST_AIRPODS_STARTS"
flock 9
printf '%s\n' "${1:-}" >&9
printf '{"mode":"anc","battery":{"left":80,"right":80}}\n'
exec sleep 30
STUB

cat >"$QML_FIXTURE_TMP/bin/omarchy-audio-output-sink" <<'STUB'
#!/bin/bash
printf '%s\n' "${1:-}"
STUB

cat >"$QML_FIXTURE_TMP/bin/pactl" <<'STUB'
#!/bin/bash
exit 0
STUB

cat >"$QML_FIXTURE_TMP/bin/curl" <<'STUB'
#!/bin/bash
exit 1
STUB

cat >"$QML_FIXTURE_TMP/bin/timedatectl" <<'STUB'
#!/bin/bash
printf 'UTC\nAmerica/New_York\n'
STUB

chmod +x \
  "$QML_FIXTURE_TMP/bin/omarchy-monitor-state" \
  "$QML_FIXTURE_TMP/bin/omarchy-audio-sink-availability" \
  "$QML_FIXTURE_TMP/bin/omarchy-audio-airpods" \
  "$QML_FIXTURE_TMP/bin/omarchy-audio-output-sink" \
  "$QML_FIXTURE_TMP/bin/pactl" \
  "$QML_FIXTURE_TMP/bin/curl" \
  "$QML_FIXTURE_TMP/bin/timedatectl"

OMARCHY_QML_TEST_MONITOR_CALLS="$monitor_calls" \
  OMARCHY_QML_TEST_AUDIO_CALLS="$audio_calls" \
  OMARCHY_QML_TEST_AIRPODS_STARTS="$airpods_starts" \
  run_qml_fixture locked-panel-polling \
  "bluetooth, monitor, audio, and elsewhen panels pause discovery and polling while locked" \
  Ui Commons
