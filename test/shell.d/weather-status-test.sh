#!/bin/bash

set -euo pipefail

test_file=$(realpath -e -- "${BASH_SOURCE[0]}")
source "${test_file%/*}/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
HOME="$test_tmp" "$ROOT/bin/omarchy-weather-location" --set Amsterdam

# A failed transfer can still leave a plausible-looking partial forecast.
cat >"$test_tmp/curl" <<'STUB'
#!/bin/bash
printf '%s' "$REPORT"
exit "${CURL_STATUS:-0}"
STUB
chmod +x "$test_tmp/curl"
weather_status() {
  HOME="$test_tmp" PATH="$test_tmp:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-weather-status"
}
if REPORT='+12°C|3' CURL_STATUS=18 weather_status >/dev/null; then fail "weather ignores incomplete transfers"; fi
for report in 'Unknown location' '+12°C|' '|3km/h' '1|2|3' '+12°C|3km/h|'; do
  if REPORT=$report weather_status >/dev/null; then fail "weather rejects malformed reports" "$report"; fi
done
actual=$(REPORT=$'+12°C|3km/h\r\n' weather_status)
[[ $actual == *Amsterdam*12°C*3km/h* && $actual != *$'\r'* ]] || fail "weather strips the CRLF line ending" "$actual"
pass "weather status requires a complete temperature and wind response"
