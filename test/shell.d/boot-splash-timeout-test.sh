#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# default/splash/ui/IdlePoweroff.qml counts down idle time at the boot unlock
# prompt and emits expired() once the deadline elapses.

# /usr/bin/qmltestrunner is the Qt 5 binary, which exits 0 having run nothing.
qml_test_runner=/usr/lib/qt6/bin/qmltestrunner
if [[ ! -x $qml_test_runner ]]; then
  skip "qt6 qmltestrunner not found; skipping the splash's idle poweroff timer"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

cat >"$test_tmp/tst_idle_poweroff.qml" <<QML
import QtQuick
import QtTest
import "file://$ROOT/default/splash/ui"

TestCase {
  name: "IdlePoweroff"
  when: windowShown

  property int expiredCount: 0

  IdlePoweroff {
    id: idle
    tickIntervalMs: 30
    warningSeconds: 4
    onExpired: expiredCount += 1
  }

  function init() {
    idle.active = false
    idle.timeoutSeconds = 0
    idle.warningSeconds = 4
    idle.tickIntervalMs = 30
    expiredCount = 0
  }

  function test_disabled_by_default() {
    idle.active = true
    verify(!idle.enabled)
    verify(!idle.running)
    verify(!idle.warning)
    compare(idle.warningText, "")
    wait(100)
    compare(expiredCount, 0)
  }

  function test_counts_down_shows_warning_and_expires_once() {
    idle.timeoutSeconds = 6
    idle.active = true
    compare(idle.remainingSeconds, 6)
    verify(!idle.warning, "no warning above warningSeconds")
    compare(idle.warningText, "")

    tryCompare(idle, "warning", true, 400)
    verify(idle.remainingSeconds <= 4 && idle.remainingSeconds > 0)
    compare(idle.warningText, "Powering off in " + idle.remainingSeconds + "s")

    tryCompare(this, "expiredCount", 1, 500)
    compare(idle.remainingSeconds, 0)
    verify(idle.triggered)
    verify(!idle.running)
    verify(!idle.warning)

    wait(100)
    compare(expiredCount, 1, "expired emits only once")
  }

  function test_urgent_flag_sets_in_final_five_seconds() {
    idle.warningSeconds = 15
    idle.timeoutSeconds = 8
    idle.active = true
    verify(idle.warning)
    verify(!idle.urgent, "not urgent above 5s")

    tryCompare(idle, "urgent", true, 500)
    verify(idle.remainingSeconds <= 5 && idle.remainingSeconds > 0)
  }

  function test_touch_resets_deadline_and_hides_warning() {
    idle.warningSeconds = 3
    idle.timeoutSeconds = 5
    idle.active = true

    tryCompare(idle, "warning", true, 400)
    idle.touch()
    compare(idle.remainingSeconds, 5)
    verify(!idle.warning, "activity hides the countdown warning")
    compare(idle.warningText, "")
    compare(expiredCount, 0)
  }

  function test_auto_repeat_key_does_not_reset_deadline() {
    idle.warningSeconds = 3
    idle.timeoutSeconds = 4
    idle.active = true

    tryCompare(idle, "warning", true, 400)
    const before = idle.remainingSeconds
    for (let i = 0; i < 6; i++) {
      idle.touchKey(true)
      wait(15)
    }
    verify(idle.remainingSeconds <= before, "auto-repeat keys never extend remainingSeconds")
    tryCompare(this, "expiredCount", 1, 500)

    expiredCount = 0
    idle.active = false
    idle.active = true
    tryCompare(idle, "warning", true, 400)
    idle.touchKey(false)
    compare(idle.remainingSeconds, 4, "a non-repeat key press resets the deadline")
    verify(!idle.warning)
  }

  function test_deactivating_pauses_and_reactivating_resets() {
    idle.timeoutSeconds = 4
    idle.active = true
    tryVerify(() => idle.remainingSeconds < 4, 300)

    idle.active = false
    compare(idle.remainingSeconds, 0)
    verify(!idle.running)
    wait(150)
    compare(expiredCount, 0, "does not expire while inactive")

    idle.active = true
    compare(idle.remainingSeconds, 4, "reactivating starts a fresh full window")
  }
}
QML

output=$(QT_QPA_PLATFORM=offscreen "$qml_test_runner" -input "$test_tmp/tst_idle_poweroff.qml" -o -,txt 2>&1) ||
  fail "the idle poweroff timer warns, resets on activity, ignores auto-repeat keys, and expires once" "$output"
pass "the idle poweroff timer warns, resets on activity, ignores auto-repeat keys, and expires once"
