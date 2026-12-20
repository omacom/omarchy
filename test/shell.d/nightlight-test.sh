#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const nightlight = requireFromRoot('shell/plugins/services/nightlight/NightlightModel.js')

assertEqual(nightlight.temperatureFromOutput('4000\n'), 4000, 'nightlight parses probe temperature')
assertEqual(nightlight.temperatureFromOutput("Couldn't connect to hyprsunset"), null, 'nightlight treats unreachable hyprsunset as unknown')
assertEqual(nightlight.isNightlight(4000), true, 'nightlight reports warm temperatures as enabled')
assertEqual(nightlight.isNightlight(5999), true, 'nightlight reports warmer-than-identity values as enabled')
assertEqual(nightlight.isNightlight(6000), false, 'nightlight reports identity temperature as disabled')
assertEqual(nightlight.isNightlight(null), false, 'nightlight reports unknown temperature as disabled')
assertEqual(nightlight.nightTemperatureFromConfig(4500), 4500, 'nightlight uses the configured night temperature')
assertEqual(nightlight.nightTemperatureFromConfig(1000), 1000, 'nightlight accepts hyprsunset\'s floor')
assertEqual(nightlight.nightTemperatureFromConfig(5999), 5999, 'nightlight accepts the warmest temperature below identity')
assertEqual(nightlight.nightTemperatureFromConfig(undefined), 4000, 'nightlight defaults to 4000K without a configured temperature')
assertEqual(nightlight.nightTemperatureFromConfig(6000), 4000, 'nightlight ignores a night temperature the toggle would read back as off')
assertEqual(nightlight.nightTemperatureFromConfig(999), 4000, 'nightlight ignores a night temperature below hyprsunset\'s floor')
assertEqual(nightlight.nightTemperatureFromConfig(4500.5), 4000, 'nightlight ignores a fractional night temperature')
assertEqual(nightlight.nightTemperatureFromConfig('4500'), 4000, 'nightlight ignores a night temperature that is not a number')
JS

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

mkdir -p "$TMPDIR/bin"
STATE="$TMPDIR/hyprsunset-temp"
SHELL_LOG="$TMPDIR/omarchy-shell-log"

cat >"$TMPDIR/bin/hyprctl" <<'SH'
#!/bin/bash

if [[ ${1:-} == "hyprsunset" && ${2:-} == "temperature" ]]; then
  if [[ -n ${3:-} ]]; then
    printf '%s\n' "$3" >"$HYPRSUNSET_STATE"
    printf 'false\n' >"$HYPRSUNSET_STATE.identity"
  else
    cat "$HYPRSUNSET_STATE" 2>/dev/null || exit 1
  fi
  exit 0
fi

if [[ ${1:-} == "hyprsunset" && ${2:-} == "identity" ]]; then
  printf 'true\n' >"$HYPRSUNSET_STATE.identity"
  exit 0
fi

exit 1
SH

cat >"$TMPDIR/bin/pgrep" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$TMPDIR/bin/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_SHELL_LOG"
SH

chmod +x "$TMPDIR/bin/hyprctl" "$TMPDIR/bin/pgrep" "$TMPDIR/bin/omarchy-shell"

nightlight_cli() {
  HOME="$TMPDIR/home" \
  PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
  HYPRSUNSET_STATE="$STATE" \
  OMARCHY_SHELL_LOG="$SHELL_LOG" \
    "$ROOT/bin/omarchy-toggle-nightlight" "$@"
}

nightlight_status() {
  printf '%s\n' "$1" >"$STATE"
  nightlight_cli --status
}

[[ $(nightlight_status 4000 | jq -r .enabled) == "true" ]] || fail "nightlight status reports 4000K as enabled"
pass "nightlight status reports 4000K as enabled"

[[ $(nightlight_status 5999 | jq -r .enabled) == "true" ]] || fail "nightlight status reports warmer-than-identity values as enabled"
pass "nightlight status reports warmer-than-identity values as enabled"

[[ $(nightlight_status 6000 | jq -r .enabled) == "false" ]] || fail "nightlight status reports identity temperature as disabled"
pass "nightlight status reports identity temperature as disabled"

[[ $(nightlight_status 6500 | jq -r .enabled) == "false" ]] || fail "nightlight status reports daylight temperature as disabled"
pass "nightlight status reports daylight temperature as disabled"

printf '6500\n' >"$STATE"
: >"$SHELL_LOG"
nightlight_cli >/dev/null
[[ $(<"$STATE") == 4000 ]] || fail "nightlight toggle warms the screen from daylight"
pass "nightlight toggle warms the screen from daylight"

grep -Fqx -- '-q nightlight refresh' "$SHELL_LOG" || fail "nightlight toggle nudges the shell nightlight service"
pass "nightlight toggle nudges the shell nightlight service"

[[ $(<"$STATE.identity") == "false" ]] || fail "nightlight toggle leaves identity when warming the screen"
pass "nightlight toggle leaves identity when warming the screen"

nightlight_cli >/dev/null
[[ $(<"$STATE") == 6500 ]] || fail "nightlight toggle restores daylight from night light"
pass "nightlight toggle restores daylight from night light"

[[ $(<"$STATE.identity") == "true" ]] || fail "nightlight toggle resets to the identity matrix when turning off"
pass "nightlight toggle resets to the identity matrix when turning off"

# hyprsunset's own default, as the shipped identity profile starts it
printf '6000\n' >"$STATE"
nightlight_cli >/dev/null
[[ $(<"$STATE") == 4000 ]] || fail "nightlight toggle warms the screen from hyprsunset's default"
pass "nightlight toggle warms the screen from hyprsunset's default"

mkdir -p "$TMPDIR/home/.config/omarchy"
printf '{"version": 1, "nightlight": {"temperature": 4500}}\n' >"$TMPDIR/home/.config/omarchy/shell.json"
printf '6500\n' >"$STATE"
nightlight_cli >/dev/null
[[ $(<"$STATE") == 4500 ]] || fail "nightlight toggle warms the screen to the configured temperature"
pass "nightlight toggle warms the screen to the configured temperature"

nightlight_cli >/dev/null
[[ $(<"$STATE") == 6500 && $(<"$STATE.identity") == "true" ]] ||
  fail "nightlight toggle still turns off from the configured temperature" "$(<"$STATE") $(<"$STATE.identity")"
pass "nightlight toggle still turns off from the configured temperature"

for valid in 1000 5999; do
  printf '{"version": 1, "nightlight": {"temperature": %s}}\n' "$valid" >"$TMPDIR/home/.config/omarchy/shell.json"
  printf '6500\n' >"$STATE"
  nightlight_cli >/dev/null
  [[ $(<"$STATE") == "$valid" ]] || fail "nightlight toggle accepts the configured boundary $valid" "$(<"$STATE")"
done
pass "nightlight toggle accepts the configured temperature boundaries"

printf '{"version": 1}\n' >"$TMPDIR/home/.config/omarchy/shell.json"
printf '6500\n' >"$STATE"
nightlight_cli >/dev/null
[[ $(<"$STATE") == 4000 ]] || fail "nightlight toggle falls back to 4000K when the user shell.json has no nightlight block" "$(<"$STATE")"
pass "nightlight toggle falls back to 4000K when the user shell.json has no nightlight block"

for invalid in 6500 6000 999 4500.5 '"4500"' 5999.99999999999999; do
  printf '{"version": 1, "nightlight": {"temperature": %s}}\n' "$invalid" >"$TMPDIR/home/.config/omarchy/shell.json"
  printf '6500\n' >"$STATE"
  nightlight_cli >/dev/null
  [[ $(<"$STATE") == 4000 ]] || fail "nightlight toggle falls back to 4000K for temperature $invalid" "$(<"$STATE")"
done
pass "nightlight toggle ignores an invalid configured temperature"

for unversioned in '{"nightlight": {"temperature": 4500}}' '{"version": "1", "nightlight": {"temperature": 4500}}' '{"version": 1, "nightlight": 4500}'; do
  printf '%s\n' "$unversioned" >"$TMPDIR/home/.config/omarchy/shell.json"
  printf '6500\n' >"$STATE"
  nightlight_cli >/dev/null
  [[ $(<"$STATE") == 4000 ]] || fail "nightlight toggle ignores a shell.json the shell rejects: $unversioned" "$(<"$STATE")"
done
pass "nightlight toggle ignores a shell.json without version 1, as the shell does"

for broken in '' '  \n' '{"version": 1, "nightlight": {"temperature": 4500}}\n{oops'; do
  printf "$broken" >"$TMPDIR/home/.config/omarchy/shell.json"
  printf '6500\n' >"$STATE"
  nightlight_cli >/dev/null
  [[ $(<"$STATE") == 4000 ]] || fail "nightlight toggle warms to 4000K from an unreadable shell.json: $(printf '%q' "$broken")" "$(<"$STATE")"
done
pass "nightlight toggle warms to 4000K when shell.json is empty, blank or has trailing junk"
rm "$TMPDIR/home/.config/omarchy/shell.json"

rg -F '(temp === dayTemperature ? " && hyprctl hyprsunset identity" : "")' "$ROOT/shell/plugins/services/nightlight/Service.qml" >/dev/null ||
  fail "nightlight service resets to the identity matrix when turning off"
pass "nightlight service resets to the identity matrix when turning off"

# hyprsunset reports its age through ps. A boot still in progress applies its
# default temperature on the first wait, overriding whatever was set before.
BOOT_PENDING="$TMPDIR/boot-pending"
printf '#!/bin/bash\n[[ $* == *etimes* ]] && echo "${HYPRSUNSET_AGE:-100}"\n' >"$TMPDIR/bin/ps"
cat >"$TMPDIR/bin/sleep" <<'SH'
#!/bin/bash
printf 'sleep %s\n' "$*" >>"$OMARCHY_SHELL_LOG"
if [[ -e $BOOT_PENDING ]]; then
  rm -f "$BOOT_PENDING"
  printf '6000\n' >"$HYPRSUNSET_STATE"
fi
SH
printf '#!/bin/bash\necho 4242\n' >"$TMPDIR/bin/pgrep"
chmod +x "$TMPDIR/bin/sleep" "$TMPDIR/bin/ps" "$TMPDIR/bin/pgrep"
toggle_from_daylight() {
  printf '6500\n' >"$STATE"
  : >"$SHELL_LOG"
  BOOT_PENDING="$BOOT_PENDING" HYPRSUNSET_AGE="$1" nightlight_cli >/dev/null
}

toggle_from_daylight 100
[[ $(<"$STATE") == 4000 ]] && ! grep -q '^sleep' "$SHELL_LOG" || fail "a hyprsunset that has finished starting applies the toggle without waiting"
pass "a hyprsunset that has finished starting applies the toggle without waiting"

: >"$BOOT_PENDING"
toggle_from_daylight 1
[[ $(<"$STATE") == 4000 && ! -e $BOOT_PENDING ]] || fail "a hyprsunset still booting can't undo the toggle with its default"
pass "a hyprsunset still booting can't undo the toggle with its default"

printf '#!/bin/bash\nexit 1\n' >"$TMPDIR/bin/pgrep"
printf '#!/bin/bash\nexit 0\n' >"$TMPDIR/bin/setsid"
chmod +x "$TMPDIR/bin/setsid"
: >"$BOOT_PENDING"
toggle_from_daylight 100
[[ $(<"$STATE") == 4000 && ! -e $BOOT_PENDING ]] || fail "a freshly started hyprsunset can't undo the toggle with its default"
pass "a freshly started hyprsunset can't undo the toggle with its default"

printf '6500\n' >"$STATE"
: >"$SHELL_LOG"
for help_arg in -h --help; do
  status=0
  nightlight_cli "$help_arg" >"$TMPDIR/out" 2>"$TMPDIR/err" || status=$?
  (( status == 0 )) || fail "nightlight $help_arg exits 0" "exit $status"
  [[ $(<"$TMPDIR/out") == "Usage: omarchy-toggle-nightlight [--status]" ]] ||
    fail "nightlight $help_arg prints usage to stdout" "$(<"$TMPDIR/out")"
  [[ ! -s $TMPDIR/err ]] || fail "nightlight $help_arg writes nothing to stderr" "$(<"$TMPDIR/err")"
  [[ $(<"$STATE") == "6500" && ! -s $SHELL_LOG ]] ||
    fail "nightlight $help_arg leaves state unchanged"
done
pass "nightlight -h and --help print usage without changing state"

for bad_args in "bogus" "--status bogus" "--help bogus"; do
  read -r -a args <<<"$bad_args"
  status=0
  nightlight_cli "${args[@]}" >"$TMPDIR/out" 2>"$TMPDIR/err" || status=$?
  (( status == 1 )) || fail "nightlight $bad_args exits 1" "exit $status"
  [[ ! -s $TMPDIR/out ]] || fail "nightlight $bad_args writes nothing to stdout" "$(<"$TMPDIR/out")"
  [[ $(<"$TMPDIR/err") == "Usage: omarchy-toggle-nightlight [--status]" ]] ||
    fail "nightlight $bad_args prints usage to stderr" "$(<"$TMPDIR/err")"
  [[ $(<"$STATE") == "6500" && ! -s $SHELL_LOG ]] ||
    fail "nightlight $bad_args leaves state unchanged"
done
pass "nightlight rejects unsupported and trailing arguments without changing state"

require_quickshell "nightlight service test"

qml_fixture_scratch
trap 'rm -rf "$TMPDIR"; qml_fixture_cleanup' EXIT
stub_login_shell "$QML_FIXTURE_TMP/bin"

calls_file="$QML_FIXTURE_TMP/calls.log"
state_file="$QML_FIXTURE_TMP/hyprsunset-temp"
printf '6500\n' >"$state_file"
: >"$calls_file"

cat >"$QML_FIXTURE_TMP/bin/hyprctl" <<'STUB'
#!/bin/bash

if [[ ${1:-} == "hyprsunset" && ${2:-} == "temperature" ]]; then
  if [[ -n ${3:-} ]]; then
    printf '%s\n' "$3" >>"$OMARCHY_QML_TEST_CALLS"
    printf '%s\n' "$3" >"$HYPRSUNSET_STATE"
  else
    cat "$HYPRSUNSET_STATE" 2>/dev/null || exit 1
  fi
  exit 0
fi

if [[ ${1:-} == "hyprsunset" && ${2:-} == "identity" ]]; then
  printf 'identity\n' >>"$OMARCHY_QML_TEST_CALLS"
  exit 0
fi

exit 1
STUB
chmod +x "$QML_FIXTURE_TMP/bin/hyprctl"

printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/omarchy-runs-hyprsunset"
chmod +x "$QML_FIXTURE_TMP/bin/omarchy-runs-hyprsunset"

OMARCHY_QML_TEST_CALLS="$calls_file" \
HYPRSUNSET_STATE="$state_file" \
  run_qml_fixture nightlight-service "nightlight service applies the configured temperature" Commons
