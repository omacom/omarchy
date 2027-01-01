#!/bin/bash
# omarchy:exclusive
# The login screen takes the keyboard from every other window.

# The login screen still takes a password once the display that had the keyboard
# is unplugged. This opens the real one, with its greeter.lua loaded into the
# test session's Hyprland until the reload at the end, and a sudo that only
# notes that it was asked to check a password.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "the login screen's keyboard"
require_command wtype

tmpdir=$(mktemp -d)
pid=""
# On a desktop, as in CI, its shell holds still meanwhile: its windows opening
# and closing would hand the keyboard over as well.
shell=$(hyprctl -j layers | jq '[.. | .pid? | numbers] | unique[]')
cleanup() {
  xargs -r kill -CONT <<<"$shell"
  [[ -z $pid ]] || { kill "$pid" && wait "$pid"; } 2>/dev/null || true
  hyprctl output remove SECOND >/dev/null 2>&1 || true
  hyprctl reload >/dev/null || true
  rm -rf "$tmpdir"
}
trap cleanup EXIT
xargs -r kill -STOP <<<"$shell"

printf '#!/bin/bash\ntouch %q\n' "$tmpdir/checked" >"$tmpdir/sudo"
chmod +x "$tmpdir/sudo"
touch "$tmpdir"/{opened,closed}

hyprctl eval "dofile('$ROOT/default/splash/greeter.lua')
  for _, change in ipairs({ 'opened', 'closed' }) do
    hl.on('layer.' .. change, function(layer)
      if layer.namespace == 'omarchy-splash' then
        io.open('$tmpdir/' .. change, 'a'):write('\n'):close()
      end
    end)
  end" >/dev/null

PATH="$tmpdir:$PATH" QT_QPA_PLATFORM=wayland quickshell --path "$ROOT/default/splash/ui/greeter.qml" >"$tmpdir/log" 2>&1 &
pid=$!

# Until the login screen's windows have opened, or closed, this many times. The
# one that opened last has the keyboard.
windows() {
  for _ in {1..100}; do
    (( $(wc -l <"$tmpdir/$1") < $2 )) || return 0
    sleep 0.1
  done
  fail "the login screen's windows have $1 $2 times" "$(<"$tmpdir/log")"
}

windows opened 1
hyprctl output create headless SECOND >/dev/null
windows opened 2
hyprctl output remove SECOND >/dev/null
windows closed 1

for _ in {1..30}; do
  wtype password -k Return
  [[ ! -e $tmpdir/checked ]] || break
  sleep 0.1
done
[[ -e $tmpdir/checked ]] || fail "the login screen takes a password after a display is unplugged" "$(<"$tmpdir/log")"
pass "the login screen takes a password after a display is unplugged"
