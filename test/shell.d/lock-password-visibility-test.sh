#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The copy and cut guard lives in a Keys.onPressed handler, and this repo has no
# key-injection harness and no qmltestrunner, so the QML fixture cannot
# drive a shortcut into it. This is a structural tripwire over the source, not
# behavioural proof: it catches the guard being deleted or disconnected, not the
# guard failing to swallow the key. Each condition is checked together with an
# accept that has no closing brace between it and the condition, because a
# plain substring search would also be satisfied by a comment naming it.
# selectByMouse needs no check here: the fixture reads the live property.
lock_view="$ROOT/shell/plugins/lock/LockView.qml"
missing=""

for guard in Copy Cut; do
  rg -Uq "event\\.matches\\(StandardKey\\.$guard\\)[^}]*?event\\.accepted = true" "$lock_view" ||
    missing+=" StandardKey.$guard with an accept"
done

[[ -z $missing ]] ||
  fail "lock password visibility keeps a copy and cut guard on the field" "LockView.qml no longer has:$missing"
pass "lock password visibility keeps a copy and cut guard on the field"

# The fixture stands in for the lock surface's wiring, so a dropped binding or
# handler on the session LockView in Service.qml would leave the eye dead in
# production with the fixture still green. Same tripwire caveat as above.
lock_service="$ROOT/shell/plugins/lock/Service.qml"
missing=""
rg -q '^\s*passwordVisible: root\.passwordVisible$' "$lock_service" || missing+=" the passwordVisible binding"
rg -q '^\s*onPasswordVisibleEdited: function\(visible\) \{ root\.passwordVisible = visible \}$' "$lock_service" ||
  missing+=" the onPasswordVisibleEdited handler"

[[ -z $missing ]] ||
  fail "lock service wires the password reveal into the lock view" "Service.qml no longer has:$missing"
pass "lock service wires the password reveal into the lock view"

require_quickshell "lock password visibility test"

# The fixture blanks through the real lock service, which would turn the
# displays off.
qml_fixture_scratch
for stub in omarchy-brightness-keyboard omarchy-brightness-display; do
  printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/$stub"
  chmod +x "$QML_FIXTURE_TMP/bin/$stub"
done

run_qml_fixture lock-password-visibility "lock password visibility keeps the password out of reach" Ui Commons
