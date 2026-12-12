#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/reminders/ReminderFlowModel.js')

// Bare digits stay minutes; anything with a colon or am/pm is a clock time.
assertEqual(model.validMinutes('15'), '15', 'validMinutes accepts a positive count')
assertEqual(model.validMinutes('0'), '', 'validMinutes rejects zero')
assertEqual(model.validMinutes('14:30'), '', 'validMinutes rejects a clock time')
assertEqual(model.validMinutes(''), '', 'validMinutes rejects an empty value')

assertDeepEqual(model.parseClockTime('14:30'), { hours: 14, minutes: 30, label: '14:30' }, 'parseClockTime reads 24h times')
assertDeepEqual(model.parseClockTime('2:30pm'), { hours: 14, minutes: 30, label: '14:30' }, 'parseClockTime reads pm times')
assertDeepEqual(model.parseClockTime('2pm'), { hours: 14, minutes: 0, label: '14:00' }, 'parseClockTime reads bare pm hours')
assertDeepEqual(model.parseClockTime('12am'), { hours: 0, minutes: 0, label: '00:00' }, 'parseClockTime reads midnight')
assertDeepEqual(model.parseClockTime('12pm'), { hours: 12, minutes: 0, label: '12:00' }, 'parseClockTime reads noon')
assertDeepEqual(model.parseClockTime('at 9'), { hours: 9, minutes: 0, label: '09:00' }, 'parseClockTime reads an explicit at-hour')
assertEqual(model.parseClockTime('25:00'), null, 'parseClockTime rejects an hour past 23')
assertEqual(model.parseClockTime('14:61'), null, 'parseClockTime rejects minutes past 59')
assertEqual(model.parseClockTime('13pm'), null, 'parseClockTime rejects a 12h hour past 12')
assertEqual(model.parseClockTime('15'), null, 'parseClockTime leaves bare digits to minutes')

assertDeepEqual(model.parseFirstStep('15'), { kind: 'minutes', arg: '15' }, 'parseFirstStep keeps bare digits as minutes')
assertDeepEqual(model.parseFirstStep('14:30'), { kind: 'at', arg: '14:30' }, 'parseFirstStep reads a clock time')
assertDeepEqual(model.parseFirstStep('2:30pm'), { kind: 'at', arg: '14:30' }, 'parseFirstStep reads a pm time')
assertEqual(model.parseFirstStep('abc'), null, 'parseFirstStep rejects nonsense')
assertEqual(model.parseFirstStep(''), null, 'parseFirstStep rejects an empty value')

assertDeepEqual(model.reminderArgs('15', 'Tea'), ['15', 'Tea'], 'reminderArgs passes minutes and message through')
assertDeepEqual(model.reminderArgs('14:30', ''), ['14:30'], 'reminderArgs omits an empty message')
assertDeepEqual(model.reminderArgs('bogus', 'Tea'), [], 'reminderArgs rejects an unparseable first step')
JS
pass "reminder flow model parses minutes and clock times"

# A clock time that falls in a spring-forward gap does not exist today, so it
# has to roll over to tomorrow instead of failing the date call. GNU date
# decides the gap; the stub only pins which day "today" and "tomorrow" mean.
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin" "$test_tmp/runtime"

cat >"$fake_bin/date" <<'SH'
#!/bin/bash

# 2026-03-08 03:40 in America/New_York, past the skipped 02:00-03:00 hour.
now=1772955600
export TZ=America/New_York

[[ $1 == "+%s" ]] && { printf '%s\n' "$now"; exit 0; }

if [[ $1 == "-d" ]]; then
  case $2 in
    "today "*) exec /usr/bin/date -d "2026-03-08 ${2#today }" "${@:3}" ;;
    "tomorrow "*) exec /usr/bin/date -d "2026-03-09 ${2#tomorrow }" "${@:3}" ;;
  esac
fi

exec /usr/bin/date "$@"
SH

cat >"$fake_bin/systemd-run" <<'SH'
#!/bin/bash

printf '%s\n' "$*" >"$OMARCHY_TEST_ARGS"
SH

cat >"$fake_bin/omarchy-notification-send" <<'SH'
#!/bin/bash

exit 0
SH

cat >"$fake_bin/omarchy-shell" <<'SH'
#!/bin/bash

exit 0
SH

chmod +x "$fake_bin"/*

export OMARCHY_TEST_ARGS="$test_tmp/systemd-run-args"

status=0
PATH="$fake_bin:$ROOT/bin:$PATH" XDG_RUNTIME_DIR="$test_tmp/runtime" \
  "$ROOT/bin/omarchy-reminder" 02:30 >/dev/null 2>&1 || status=$?

(( status == 0 )) || fail "a clock time in the skipped hour still schedules" "exited $status"
[[ -f $OMARCHY_TEST_ARGS ]] || fail "a clock time in the skipped hour still schedules" "systemd-run never ran"

run_args=$(<"$OMARCHY_TEST_ARGS")
[[ $run_args == *"--on-calendar=2026-03-09 02:30:00"* ]] || fail "a skipped clock time rolls over to tomorrow" "$run_args"
[[ $run_args != *"--on-active"* ]] || fail "a clock time schedules on the calendar, not a countdown" "$run_args"

# The timer carries the text in its own arguments, so scheduling without a
# custom message must not leave an .at file behind in the shared fallback dir.
if compgen -G "$test_tmp/runtime/omarchy-reminders/*.at" >/dev/null; then
  fail "clock-time reminders leave no .at files" "$(compgen -G "$test_tmp/runtime/omarchy-reminders/*.at")"
fi

pass "a clock time in the skipped hour rolls over to tomorrow"
