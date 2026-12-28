#!/bin/bash
# omarchy:exclusive
# A full shell on llvmpipe beside a busy pool can miss its IPC deadline or be the OOM killer's pick.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "clipboard settings for cloned plugins"

fail_with_log() {
  local description="$1"
  sed -n '1,240p' "$SCRATCH_LOG" >&2
  fail "$description"
}

setup_scratch_shell

# Two probes in the place of built-in overlays, each reporting what the real
# shell hands its scoped API: a clone of the clipboard plugin, and a clone of
# another plugin, which must not see the clipboard settings.
write_probe() {
  local id=$1 source=$2 target=$3
  local dir="$SCRATCH_HOME/.config/omarchy/plugins/$id"
  mkdir -p "$dir"
  cat >"$dir/manifest.json" <<JSON
{
  "schemaVersion": 1,
  "id": "$id",
  "name": "Probe $id",
  "version": "1.0.0",
  "kinds": ["overlay"],
  "keepLoaded": true,
  "entryPoints": {"overlay": "Overlay.qml"},
  "omarchy": {"clonedFrom": "$source"}
}
JSON
  cat >"$dir/Overlay.qml" <<QML
import QtQuick
import Quickshell.Io

Item {
  id: root
  property var shell: null

  function open(payloadJson) {}
  function close() {}

  IpcHandler {
    target: "$target"
    function config(): string {
      if (!root.shell) return ""
      return JSON.stringify({ clipboard: root.shell.clipboardConfig })
    }
  }
}
QML
}
write_probe acme.clipboard-probe omarchy.clipboard acme-clipboard-probe
write_probe acme.emojis-probe omarchy.emojis acme-emojis-probe

# The scratch shell's own runtime directory still reaches the session's audio
# server, which libpulse finds only through a real pulse/ directory.
if command -v pactl >/dev/null && timeout 5 pactl info >/dev/null 2>&1; then
  XDG_RUNTIME_DIR="$SCRATCH_RUNTIME" timeout 5 pactl info >/dev/null 2>&1 ||
    fail "a scratch shell reaches the audio server of the session it runs in"
  pass "a scratch shell reaches the audio server of the session it runs in"
fi

# A clipboard history kept in memory where the scratch shell was started. The
# scratch shell keeps its history on disk, and a shell on disk moves a history
# it finds in memory to disk, so sharing the runtime directory would take this
# one. Seeded only in test/headless's runtime directory, never a session's.
outer_history=""
if [[ ${OMARCHY_TEST_HEADLESS_ACTIVE:-0} == "1" && ${XDG_RUNTIME_DIR:-} == /* ]]; then
  outer_history="$XDG_RUNTIME_DIR/omarchy/clipboard/history.json"
  mkdir -p "${outer_history%/*}"
  printf '[{"type":"text","text":"outer"}]\n' >"$outer_history"
fi

start_scratch_shell
wait_scratch_shell

for _ in {1..80}; do
  jq -e 'length > 0' <<<"$(scratch_ipc shell listPlugins 2>/dev/null || true)" >/dev/null 2>&1 && break
  kill -0 "$SCRATCH_PID" 2>/dev/null || fail_with_log "test shell exited before plugins were listed"
  sleep 0.1
done

# Elsewhen writes the whole config back once on a first run; an edit made
# before that would be overwritten.
config="$SCRATCH_HOME/.config/omarchy/shell.json"
for _ in {1..300}; do
  jq -e 'any(.bar.layout[][]; .id? == "omarchy.elsewhen" and .cities? != null)' "$config" >/dev/null 2>&1 && break
  kill -0 "$SCRATCH_PID" 2>/dev/null || fail_with_log "test shell exited before Elsewhen saved its cities"
  sleep 0.1
done

if [[ -n $outer_history ]]; then
  for _ in {1..300}; do
    [[ -e $SCRATCH_HOME/.local/state/omarchy/clipboard-history.json ]] && break
    sleep 0.1
  done
  [[ -e $SCRATCH_HOME/.local/state/omarchy/clipboard-history.json ]] ||
    fail_with_log "the scratch shell's clipboard prepares its history"
  [[ $(jq -r '.[0].text' "$outer_history" 2>/dev/null) == "outer" ]] ||
    fail_with_log "a scratch shell leaves the clipboard history of the session it runs in alone"
  pass "a scratch shell leaves the clipboard history of the session it runs in alone"
fi

set_clipboard() {
  jq --argjson section "$1" '.clipboard = $section' "$config" >"$config.tmp"
  mv "$config.tmp" "$config"
}
set_clipboard '{"history":"disk","expireMinutes":7}'

for id in acme.clipboard-probe acme.emojis-probe; do
  [[ $(scratch_ipc shell setPluginEnabled "$id" true) == "ok" ]] || fail_with_log "$id could not be enabled"
done

# Waits until probe <target> reports what jq filter <expected> accepts.
probe_reports() {
  local target=$1 expected=$2 report=""
  for _ in {1..80}; do
    report=$(scratch_ipc "$target" config 2>/dev/null || true)
    jq -e "$expected" <<<"$report" >/dev/null 2>&1 && return 0
    kill -0 "$SCRATCH_PID" 2>/dev/null || break
    sleep 0.1
  done
  printf 'last report from %s: %s\n' "$target" "$report" >&2
  return 1
}

probe_reports acme-clipboard-probe '.clipboard == {"history":"disk","expireMinutes":7}' ||
  fail_with_log "a clone of the clipboard plugin receives the clipboard settings"
pass "a clone of the clipboard plugin receives the clipboard settings"
probe_reports acme-emojis-probe '.clipboard == {}' ||
  fail_with_log "a clone of another plugin does not receive the clipboard settings"
pass "a clone of another plugin does not receive the clipboard settings"

set_clipboard '{"history":"disk","expireMinutes":9}'
probe_reports acme-clipboard-probe '.clipboard.expireMinutes == 9' ||
  fail_with_log "a clone's clipboard settings follow shell.json"
pass "a clone's clipboard settings follow shell.json"

# An unreadable shell.json disables the clone (plugins are enabled there) and
# the built-in takes over; once it reads again, the clone is back with its section.
cp "$config" "$SCRATCH_DIR/good.json"
sed -i '$ d' "$config"
handed_back='any(.[]; .id == "acme.clipboard-probe" and .enabled == false) and any(.[]; .id == "omarchy.clipboard" and .enabled == true)'
for _ in {1..80}; do
  jq -e "$handed_back" <<<"$(scratch_ipc shell listPlugins 2>/dev/null || true)" >/dev/null 2>&1 && break
  kill -0 "$SCRATCH_PID" 2>/dev/null || break
  sleep 0.1
done
jq -e "$handed_back" <<<"$(scratch_ipc shell listPlugins 2>/dev/null || true)" >/dev/null 2>&1 ||
  fail_with_log "an unreadable shell.json disables the clone and enables the built-in clipboard"
pass "an unreadable shell.json disables the clone and enables the built-in clipboard"
cp "$SCRATCH_DIR/good.json" "$config"
probe_reports acme-clipboard-probe '.clipboard.expireMinutes == 9' ||
  fail_with_log "a clone gets its clipboard settings again once shell.json reads again"
pass "a clone gets its clipboard settings again once shell.json reads again"
