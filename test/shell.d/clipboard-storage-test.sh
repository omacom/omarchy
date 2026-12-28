#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "clipboard history storage"
qml_fixture_scratch

# The plugin's own runtime directory and clipboard tools are stand-ins, so the
# fixture neither reads the session's clipboard nor touches its history, and
# pkill cannot reach the session's watchers.
stub="$QML_FIXTURE_TMP/stub"
runtime="$QML_FIXTURE_TMP/run"
state="$QML_FIXTURE_TMP/home/.local/state/omarchy"
mkdir -p "$stub"
mkdir -m 700 "$runtime"

# With $CLIPBOARD_STUB/reports, wl-paste offers the live text as text/plain,
# and a text watcher reports it once when it starts, as the real one does.
cat >"$QML_FIXTURE_TMP/bin/wl-paste" <<'SH'
#!/bin/bash
reports=$CLIPBOARD_STUB/reports
case " $* " in
  *" --watch "*)
    echo watch >>"$CLIPBOARD_STUB/watch.log"
    if [[ -e $reports && " $* " == *" --type text "* ]]; then
      while [[ $1 != --watch ]]; do shift; done
      shift
      "$@" <"$CLIPBOARD_STUB/live"
    fi
    exec sleep 600
    ;;
  *" --list-types "*) [[ -e $reports ]] && echo text/plain || exit 1 ;;
  *) cat -- "$CLIPBOARD_STUB/live" 2>/dev/null ;;
esac
SH
cat >"$QML_FIXTURE_TMP/bin/wl-copy" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$CLIPBOARD_STUB/wl-copy.log"
SH
printf '#!/bin/bash\nexit 1\n' >"$QML_FIXTURE_TMP/bin/pkill"
cat >"$stub/init-logged" <<SH
#!/bin/bash
printf '%s\n' "\$1" >>"$stub/init.log"
[[ -s "$stub/slow-init" ]] && sleep 1.5
[[ -s "$stub/fail-init" ]] && exit 3
exec "$ROOT/shell/plugins/clipboard/init.sh" "\$@"
SH
chmod +x "$QML_FIXTURE_TMP/bin/wl-paste" "$QML_FIXTURE_TMP/bin/wl-copy" "$QML_FIXTURE_TMP/bin/pkill" "$stub/init-logged"

display=${WAYLAND_DISPLAY:-}
[[ $display == /* ]] || display="${XDG_RUNTIME_DIR:-/run/user/$UID}/$display"

# Each scenario starts from a history in memory and an empty disk. The fixture's
# config directory goes too: linking Ui and Commons into it again would follow
# the old links and put new ones inside the repository.
reset_clipboard_state() {
  rm -rf -- "$state" "$runtime/omarchy" "$QML_FIXTURE_TMP/clipboard-storage"
  rm -f -- "$stub/live" "$stub/wl-copy.log" "$stub/init.log" "$stub/slow-init" "$stub/fail-init" "$stub/reports" "$stub/watch.log"
  mkdir -p "$state" "$runtime/omarchy/clipboard/images"
  printf 'png' >"$runtime/omarchy/clipboard/images/pic.png"
}

reset_clipboard_state
CLIPBOARD_SCENARIO=switch CLIPBOARD_STUB="$stub" XDG_RUNTIME_DIR="$runtime" WAYLAND_DISPLAY="$display" \
  run_qml_fixture clipboard-storage "clipboard history in memory expires and moves to disk and back" Ui Commons

reset_clipboard_state
CLIPBOARD_SCENARIO=hold CLIPBOARD_STUB="$stub" XDG_RUNTIME_DIR="$runtime" WAYLAND_DISPLAY="$display" \
  run_qml_fixture clipboard-storage "clipboard history in memory stays there while shell.json is unreadable or rewritten" Ui Commons

# init.sh exits 3 when a move cannot finish (its own test covers why).
reset_clipboard_state
printf '1' >"$stub/fail-init"
CLIPBOARD_SCENARIO=failed-move CLIPBOARD_STUB="$stub" XDG_RUNTIME_DIR="$runtime" WAYLAND_DISPLAY="$display" \
  run_qml_fixture clipboard-storage "clipboard history records nothing after a move it could not finish" Ui Commons

reset_clipboard_state
CLIPBOARD_SCENARIO=clone CLIPBOARD_STUB="$stub" XDG_RUNTIME_DIR="$runtime" WAYLAND_DISPLAY="$display" \
  run_qml_fixture clipboard-storage "a clone of the clipboard plugin keeps a history set to memory there" Ui Commons

reset_clipboard_state
printf '[{"type":"text","text":"on disk"}]\n' >"$state/clipboard-history.json"
CLIPBOARD_SCENARIO=unreadable-start CLIPBOARD_STUB="$stub" XDG_RUNTIME_DIR="$runtime" WAYLAND_DISPLAY="$display" \
  run_qml_fixture clipboard-storage "a shell started with an unreadable shell.json keeps a history in memory there" Ui Commons

# The disk scenario seeds its own history on disk: none is left in memory.
reset_clipboard_state
rm -rf -- "$runtime/omarchy"
CLIPBOARD_SCENARIO=unreadable-start-disk CLIPBOARD_STUB="$stub" XDG_RUNTIME_DIR="$runtime" WAYLAND_DISPLAY="$display" \
  run_qml_fixture clipboard-storage "a shell started with an unreadable shell.json keeps a history on disk there" Ui Commons

# The selection a start reports (snapshot and watchers) is the entry already in
# the history, not a new copy.
reset_clipboard_state
printf 'kept' >"$stub/live"
printf '1' >"$stub/reports"
CLIPBOARD_SCENARIO=re-report CLIPBOARD_STUB="$stub" XDG_RUNTIME_DIR="$runtime" WAYLAND_DISPLAY="$display" \
  run_qml_fixture clipboard-storage "the selection reported at start keeps its entry's age" Ui Commons

# A switch whose move fails while the history is running: the watchers it
# stopped stay stopped.
reset_clipboard_state
CLIPBOARD_SCENARIO=failed-switch CLIPBOARD_STUB="$stub" XDG_RUNTIME_DIR="$runtime" WAYLAND_DISPLAY="$display" \
  run_qml_fixture clipboard-storage "clipboard history records nothing after a switch it could not finish" Ui Commons
