#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The queue fixture below requires a compositor; model checks live in battery-model-test.sh.

require_quickshell "battery warning queue test"

qml_fixture_scratch
sent="$QML_FIXTURE_TMP/sent"
# Records each warning and stays running long enough for the next one to queue.
cat >"$QML_FIXTURE_TMP/bin/omarchy-battery-low" <<SH
#!/bin/bash
echo "\$1" >>"$sent"
sleep 0.3
SH
printf '#!/bin/bash\nexit 1\n' >"$QML_FIXTURE_TMP/bin/busctl"
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-battery-low" "$QML_FIXTURE_TMP/bin/busctl"

# No system bus, so the real battery cannot send a warning of its own.
DBUS_SYSTEM_BUS_ADDRESS=unix:path=/nonexistent run_qml_fixture battery-warning-queue "a warning that comes due while the last one runs is queued" Commons

for _ in {1..50}; do
  [[ $(cat "$sent" 2>/dev/null) == $'20\n10' ]] && break
  sleep 0.1
done
[[ $(cat "$sent" 2>/dev/null) == $'20\n10' ]] || fail "the queued 10% warning is sent after the 20% one" "sent: $(tr '\n' ' ' <"$sent" 2>/dev/null)"

pass "the queued 10% warning is sent after the 20% one"
