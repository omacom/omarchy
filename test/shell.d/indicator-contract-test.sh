#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "QML contract test"

# Hold the second probe until the fixture has requested another refresh.
qml_fixture_scratch
echo startup >"$QML_FIXTURE_TMP/home/phase"
: >"$QML_FIXTURE_TMP/home/probes"
cat >"$QML_FIXTURE_TMP/bin/omarchy-reminder" <<'EOF'
#!/bin/bash
phase=$(<"$HOME/phase")
echo "$phase" >>"$HOME/probes"
if [[ $phase == "held" ]]; then
  for ((i = 0; i < 750; i++)); do
    [[ $(<"$HOME/phase") != "held" ]] && break
    sleep 0.02
  done
fi
printf '{"count":1,"tooltip":"%s-%s"}\n' "$phase" "$$"
EOF
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-reminder"

run_qml_fixture indicator-contract "QML indicator contract checks pass" Ui Commons

probes=$(<"$QML_FIXTURE_TMP/home/probes")
[[ $probes == $'startup\nheld\nreplay' ]] || fail "one reminder check at startup, on refresh and on replay" "$probes"
pass "one reminder check at startup, on refresh and on replay"

if rg -q 'Indicators.qml.*Binding loop detected for property "implicitWidth"' "$QML_FIXTURE_LOG"; then
  sed -n '1,200p' "$QML_FIXTURE_LOG" >&2
  fail "indicator tray avoids implicit-width binding loops"
fi
pass "indicator tray avoids implicit-width binding loops"
