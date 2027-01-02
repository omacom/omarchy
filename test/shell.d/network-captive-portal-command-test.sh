#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

stage=$(mktemp -d)
trap 'pkill -f "^captive-portal-test-browser" 2>/dev/null || true; rm -rf "$stage"' EXIT
mkdir -p "$stage/bin"

stub() {
  printf '#!/bin/bash\n%s\n' "$2" > "$stage/bin/$1"
  chmod +x "$stage/bin/$1"
}
stub tailscale 'printf "%s\n" "$TEST_TAILSCALE_STATUS"'
stub curl 'if [[ $* == *"/localapi/v0/profiles/current"* ]]; then
  if [[ -n ${TEST_PROFILE_FAIL_AFTER:-} ]]; then
    pcount=$(( $(cat "$TEST_PROFILE_COUNT" 2>/dev/null || echo 0) + 1 ))
    echo "$pcount" > "$TEST_PROFILE_COUNT"
    if (( pcount > TEST_PROFILE_FAIL_AFTER )); then exit 1; fi
  fi
  if [[ -n ${TEST_PROFILE_STATUS:-} ]]; then exit "$TEST_PROFILE_STATUS"; fi
  printf "{\"ID\":\"%s\"}\n" "${TEST_PROFILE_ID:-prof-1}"
  exit 0
fi
if [[ $* == *"/localapi/v0/prefs"* && $* != *"PATCH"* ]]; then
  default_prefs="{\"CorpDNS\":false,\"WantRunning\":true}"
  printf "%s\n" "${TEST_TAILSCALE_PREFS:-$default_prefs}"
  exit "${TEST_PREFS_STATUS:-0}"
fi
data=""
prev=""
for arg in "$@"; do
  if [[ $prev == "-d" || $prev == "--data" ]]; then data=" $arg"; fi
  prev=$arg
done
if [[ -n ${TEST_CURL_HOLD_FILE:-} && "$* $data" == *"${TEST_CURL_HOLD_ON:-}"* ]]; then
  [[ -n ${TEST_CURL_READY_FILE:-} ]] && : > "$TEST_CURL_READY_FILE"
  while [[ -e $TEST_CURL_HOLD_FILE ]]; do /usr/bin/sleep 0.02; done
fi
printf "curl %s%s\n" "${@: -1}" "$data" >> "$TEST_LOG"
if [[ -n ${TEST_CURL_FAIL_ON:-} && "$* $data" == *"$TEST_CURL_FAIL_ON"* ]]; then
  exit 1
fi
exit "${TEST_CURL_STATUS:-0}"'
stub omarchy-launch-webapp 'printf "webapp %s\n" "$*" >> "$TEST_WEBAPP_LOG"
if [[ -n ${TEST_LATE_OPEN:-} ]]; then
  echo "late window opened" >> "$TEST_LOG"
  : > "$TEST_LATE_OPEN"
fi
if [[ -n ${TEST_WEBAPP_FALLBACK_STATUS:-} ]]; then exec setsid /bin/sh -c "exit $TEST_WEBAPP_FALLBACK_STATUS"; fi
if [[ -n ${TEST_WEBAPP_STATUS:-} ]]; then exit "$TEST_WEBAPP_STATUS"; fi
if [[ -n ${TEST_WEBAPP_HOLD_FILE:-} ]]; then
  [[ -n ${TEST_WEBAPP_READY_FILE:-} ]] && : > "$TEST_WEBAPP_READY_FILE"
  while [[ -e $TEST_WEBAPP_HOLD_FILE ]]; do /usr/bin/sleep 0.02; done
  exit 0
fi
if [[ -n ${TEST_WEBAPP_CLOSE_AFTER:-} ]]; then
  /usr/bin/sleep "$TEST_WEBAPP_CLOSE_AFTER"
  exit 0
fi
if [[ -n ${TEST_WEBAPP_NO_WAIT:-} ]]; then exit 0; fi
if [[ -n ${TEST_WEBAPP_BLOCKS:-} ]]; then exec -a captive-portal-test-browser /usr/bin/sleep 30; fi
while [[ ! -e $TEST_CLOSED ]]; do /usr/bin/sleep 0.02; done
exit 0'
stub omarchy-notification-send 'printf "notify %s\n" "$*" >> "$TEST_LOG"'
stub sleep ':'
stub flock 'if [[ $* == "8" && -n ${TEST_LATE_LOCK:-} && ! -e $TEST_LATE_LOCK ]]; then
  if /usr/bin/flock -n "$@"; then
    echo acquired > "$TEST_LATE_LOCK"
    exit 0
  fi
  echo blocked > "$TEST_LATE_LOCK"
fi
exec /usr/bin/flock "$@"'
stub hyprctl 'if [[ $1 == "clients" ]]; then
  if [[ -e ${TEST_CLOSE_HOLD:-} ]]; then
    : > "$TEST_CLOSE_READY"
    while [[ -e $TEST_CLOSE_HOLD ]]; do /usr/bin/sleep 0.02; done
  fi
  looks=$(( $(cat "$TEST_LOOKS" 2>/dev/null || echo 0) + 1 )); echo "$looks" > "$TEST_LOOKS"
  if [[ -e $TEST_CLOSED ]] || (( looks < ${TEST_WINDOW_AFTER:-1} )); then echo "[]"; else echo "[{\"class\":\"chrome-ping.omacom.io__nm-check.txt-Default\",\"pid\":0}]"; fi
else
  printf "hyprctl %s\n" "$*" >> "$TEST_LOG"
  touch "$TEST_CLOSED"
fi'
stub nmcli 'if [[ $1 == "-t" && $2 == "-f" ]]; then
  if [[ $3 == "DEVICE,TYPE,STATE" ]]; then
    printf "%s\n" "${TEST_NMCLI_DEVICES:-}"
  elif [[ $3 == *"IP4.ADDRESS"* ]]; then
    dev=${*: -1}
    if [[ -n ${TEST_NMCLI_DEV_SHOW_DIR:-} && -f "$TEST_NMCLI_DEV_SHOW_DIR/$dev" ]]; then
      cat "$TEST_NMCLI_DEV_SHOW_DIR/$dev"
    fi
  fi
  exit 0
fi
count=$(( $(cat "$TEST_NMCLI_COUNT" 2>/dev/null || echo 0) + 1 )); echo "$count" > "$TEST_NMCLI_COUNT"
if [[ -n ${TEST_NMCLI_DELAY:-} ]]; then /usr/bin/sleep "$TEST_NMCLI_DELAY"; fi
if [[ ${LC_ALL:-} != "C" ]]; then echo vollständig; elif (( count > ${TEST_NMCLI_PORTAL_CHECKS:-2} )); then echo full; else echo portal; fi'

run_portal() {
  rm -f "$stage/log" "$stage/webapp" "$stage/count" "$stage/closed" "$stage/looks" "$stage/pcount"
  TEST_LOG="$stage/log" TEST_WEBAPP_LOG="$stage/webapp" TEST_NMCLI_COUNT="$stage/count" TEST_CLOSED="$stage/closed" TEST_LOOKS="$stage/looks" TEST_PROFILE_COUNT="$stage/pcount" XDG_RUNTIME_DIR="$stage" \
    TEST_TAILSCALE_STATUS="$1" TEST_CURL_STATUS="${2:-0}" LC_ALL=C.UTF-8 \
    OMARCHY_PATH="$ROOT" PATH="$stage/bin:$ROOT/bin:$PATH" timeout 20 "$ROOT/bin/omarchy-network-captive-portal" "http://ping.omacom.io/nm-check.txt"
}

assert_log_order() {
  local file=$1 first=$2 second=$3 msg=$4
  local l1 l2
  l1=$(grep -nF -m1 "$first" "$file" | cut -d: -f1 || true)
  l2=$(grep -nF -m1 "$second" "$file" | cut -d: -f1 || true)
  [[ -n $l1 && -n $l2 ]] && (( l1 < l2 )) || fail "$msg" "$(cat "$file" 2>/dev/null)"
}

toggle="http://local-tailscaled.sock/localapi/v0/set-use-exit-node-enabled"
prefs="http://local-tailscaled.sock/localapi/v0/prefs"

portal_opened() {
  for (( i = 0; i < 50; i++ )); do
    [[ -s $stage/webapp ]] && break
    /usr/bin/sleep 0.1
  done
  local line
  line=$(cat "$stage/webapp" 2>/dev/null)
  [[ $line == *"webapp http://ping.omacom.io/nm-check.txt "* && \
     $line == *"--user-data-dir=$stage/omarchy-captive-portal."* && \
     $line == *"--no-proxy-server"* && \
     $line == *"--disable-extensions"* && \
     $line == *"--password-store=basic"* && \
     $line == *"--disable-features=HttpsUpgrades,"* && \
     $line != *"--incognito"* ]]
}
close='hyprctl dispatch hl.dsp.window.close({ window = "class:^chrome-ping[.]omacom[.]io__.*$" })'

run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}'
portal_opened || fail "opens an isolated portal window" "$(cat "$stage/webapp" 2>/dev/null)"
assert_log_order "$stage/log" "curl $toggle?enabled=false" "$close" "pauses exit node before closing portal"
assert_log_order "$stage/log" "$close" "curl $toggle?enabled=true" "restores exit node after closing portal"
grep -qF "notify -g  Tailscale exit node restored" "$stage/log" || fail "notifies when exit node is restored" "$(<"$stage/log")"
pass "pauses the exit node, opens an isolated portal window, then closes it and restores the node once online"
! compgen -G "$stage/omarchy-captive-portal.*" >/dev/null || fail "cleans up the ephemeral portal profile on exit"
pass "cleans up the ephemeral portal profile on exit"
[[ $(<"$stage/count") == 3 ]] || fail "re-checks until connectivity is full, then stops" "$(<"$stage/count")"
pass "re-checks until connectivity is full, then stops"

run_portal '{"ExitNodeStatus":null}'
portal_opened && grep -qF "$close" "$stage/log" && ! grep -q "^curl " "$stage/log" || fail "leaves Tailscale alone without an exit node" "$(<"$stage/log")"
pass "leaves Tailscale alone without an exit node"

run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}' 1
portal_opened && grep -qF "curl $toggle?enabled=false" "$stage/log" && ! grep -qF "curl $toggle?enabled=true" "$stage/log" || fail "does not restore an exit node it failed to pause" "$(<"$stage/log")"
pass "does not restore an exit node it failed to pause"

TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
portal_opened || fail "opens portal with MagicDNS active"
assert_log_order "$stage/log" "curl $prefs {\"CorpDNS\":false,\"CorpDNSSet\":true}" "$close" "pauses CorpDNS before closing portal"
assert_log_order "$stage/log" "$close" "curl $prefs {\"CorpDNS\":true,\"CorpDNSSet\":true}" "restores CorpDNS after closing portal"
pass "pauses and restores Tailscale MagicDNS (CorpDNS) during sign-in"

TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  TEST_CURL_FAIL_ON='"CorpDNS":true' \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
grep -qF "notify -g  -u critical Couldn't restore Tailscale DNS Re-enable MagicDNS in Tailscale" "$stage/log" ||
  fail "notifies with DNS-specific advice when restoring CorpDNS fails" "$(<"$stage/log")"
pass "notifies with DNS-specific advice when restoring CorpDNS fails"

cat > "$stage/bin/curl-prof" <<'SH'
#!/bin/bash
if [[ $* == *"/localapi/v0/profiles/current"* ]]; then
  n=$(( $(cat "$TEST_PROF_CALLS" 2>/dev/null || echo 0) + 1 )); echo "$n" > "$TEST_PROF_CALLS"
  if (( n == 1 )); then printf "{\"ID\":\"prof-1\"}\n"; else printf "{\"ID\":\"prof-2\"}\n"; fi
  exit 0
fi
exec "$ORIG_CURL" "$@"
SH
chmod +x "$stage/bin/curl-prof"
mkdir -p "$stage/bin2"
ln -sf "$stage/bin/curl-prof" "$stage/bin2/curl"
rm -f "$stage/log" "$stage/webapp" "$stage/count" "$stage/closed" "$stage/looks" "$stage/prof_calls"
TEST_PROF_CALLS="$stage/prof_calls" ORIG_CURL="$stage/bin/curl" \
  TEST_LOG="$stage/log" TEST_WEBAPP_LOG="$stage/webapp" TEST_NMCLI_COUNT="$stage/count" TEST_CLOSED="$stage/closed" TEST_LOOKS="$stage/looks" XDG_RUNTIME_DIR="$stage" \
  TEST_TAILSCALE_STATUS='{"BackendState":"Running","ExitNodeStatus":null}' TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' LC_ALL=C.UTF-8 \
  OMARCHY_PATH="$ROOT" PATH="$stage/bin2:$stage/bin:$ROOT/bin:$PATH" timeout 20 "$ROOT/bin/omarchy-network-captive-portal" "http://ping.omacom.io/nm-check.txt"
! grep -qF '"CorpDNS":true' "$stage/log" || fail "does not overwrite a different Tailscale profile on cleanup" "$(<"$stage/log")"
pass "does not overwrite a different Tailscale profile on cleanup"

# Profile lookup failure before pause: do not modify CorpDNS without a known profile ID.
TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' TEST_PROFILE_STATUS=1 \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
! grep -q "^curl " "$stage/log" || fail "does not pause CorpDNS when profile lookup fails" "$(<"$stage/log")"
pass "does not pause CorpDNS when profile lookup fails"

# Profile lookup failure on cleanup: notify the user instead of silently skipping restore.
TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' TEST_PROFILE_FAIL_AFTER=1 \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
grep -qF "notify -g  -u critical Couldn't restore Tailscale DNS Re-enable MagicDNS in Tailscale" "$stage/log" ||
  fail "notifies when cleanup cannot confirm the Tailscale profile" "$(<"$stage/log")"
! grep -qF "curl $prefs {\"CorpDNS\":true,\"CorpDNSSet\":true}" "$stage/log" ||
  fail "does not patch CorpDNS when cleanup cannot confirm the Tailscale profile" "$(<"$stage/log")"
pass "notifies when cleanup cannot confirm the Tailscale profile"

TEST_WEBAPP_NO_WAIT=1 TEST_NMCLI_DELAY=0.1 TEST_NMCLI_PORTAL_CHECKS=100000 \
  TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
grep -qF "curl $prefs {\"CorpDNS\":true,\"CorpDNSSet\":true}" "$stage/log" || fail "restores Tailscale when browser closes during the first check" "$(<"$stage/log")"
! compgen -G "$stage/omarchy-captive-portal.*" >/dev/null || fail "cleans up profile after early browser close"
pass "restores Tailscale when browser closes during the first connectivity check"

TEST_WEBAPP_CLOSE_AFTER=0.15 TEST_NMCLI_PORTAL_CHECKS=100000 \
  TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
grep -qF "curl $prefs {\"CorpDNS\":true,\"CorpDNSSet\":true}" "$stage/log" || fail "restores Tailscale when the user closes the portal window manually" "$(<"$stage/log")"
! compgen -G "$stage/omarchy-captive-portal.*" >/dev/null || fail "cleans up profile after manual window close"
pass "restores Tailscale and cleans up when the user closes the portal window manually"

TEST_NMCLI_PORTAL_CHECKS=400 run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}'
[[ $(<"$stage/count") == 401 ]] || fail "keeps checking through a slow sign-in" "$(<"$stage/count")"
grep -qF "notify -g  Tailscale exit node restored" "$stage/log" || fail "restores the exit node only once a slow sign-in completes" "$(<"$stage/log")"
pass "keeps the exit node paused until a slow sign-in completes"

wait_for_file() {
  local target=$1
  for (( i = 0; i < 200; i++ )); do
    [[ -e $target ]] && return 0
    /usr/bin/sleep 0.02
  done
  fail "timed out waiting for $target"
}

wait_for_nmcli_advance() {
  local base=$1
  local target=$(( base + 3 ))
  for (( i = 0; i < 200; i++ )); do
    local cur
    cur=$(cat "$stage/count" 2>/dev/null || echo 0)
    (( cur >= target )) && return 0
    /usr/bin/sleep 0.02
  done
  fail "timed out waiting for nmcli count to reach $target" "$(cat "$stage/count" 2>/dev/null || echo 0)"
}

# Concurrent clicks synchronized by explicit gate files (no timing sleeps):
# 1. Click 2 starts while Click 1 is still pausing Tailscale.
# 2. Window 2 closes while Window 1 stays open (session tracking must stay intact).
# 3. Click 3 opens Window 3, then Window 1 closes while Window 3 stays open.
# Tailscale must stay paused (once) until Window 3 closes too.
rm -f "$stage/log" "$stage/webapp" "$stage/count" "$stage/closed" "$stage/looks"   "$stage/curl-hold" "$stage/curl-ready" "$stage/win1-hold" "$stage/win1-ready"   "$stage/win2-hold" "$stage/win2-ready" "$stage/win3-hold" "$stage/win3-ready"
: > "$stage/curl-hold"
: > "$stage/win1-hold"
: > "$stage/win2-hold"
: > "$stage/win3-hold"

TEST_LOG="$stage/log" TEST_WEBAPP_LOG="$stage/webapp" TEST_NMCLI_COUNT="$stage/count" TEST_CLOSED="$stage/closed" TEST_LOOKS="$stage/looks" XDG_RUNTIME_DIR="$stage" \
  TEST_TAILSCALE_STATUS='{"BackendState":"Running","ExitNodeStatus":null}' TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  TEST_CURL_HOLD_FILE="$stage/curl-hold" TEST_CURL_HOLD_ON='"CorpDNS":false' TEST_CURL_READY_FILE="$stage/curl-ready" \
  TEST_NMCLI_DELAY=0.02 TEST_NMCLI_PORTAL_CHECKS=100000 TEST_WEBAPP_HOLD_FILE="$stage/win1-hold" TEST_WEBAPP_READY_FILE="$stage/win1-ready" \
  LC_ALL=C.UTF-8 OMARCHY_PATH="$ROOT" PATH="$stage/bin:$ROOT/bin:$PATH" timeout 20 "$ROOT/bin/omarchy-network-captive-portal" "http://ping.omacom.io/nm-check.txt" &
p1=$!
wait_for_file "$stage/curl-ready"

TEST_LOG="$stage/log" TEST_WEBAPP_LOG="$stage/webapp" TEST_NMCLI_COUNT="$stage/count" TEST_CLOSED="$stage/closed" TEST_LOOKS="$stage/looks" XDG_RUNTIME_DIR="$stage" \
  TEST_TAILSCALE_STATUS='{"BackendState":"Running","ExitNodeStatus":null}' TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  TEST_WEBAPP_HOLD_FILE="$stage/win2-hold" TEST_WEBAPP_READY_FILE="$stage/win2-ready" \
  LC_ALL=C.UTF-8 OMARCHY_PATH="$ROOT" PATH="$stage/bin:$ROOT/bin:$PATH" timeout 20 "$ROOT/bin/omarchy-network-captive-portal" "http://ping.omacom.io/nm-check.txt" &
p2=$!
rm -f "$stage/curl-hold"
wait_for_file "$stage/win1-ready"
wait_for_file "$stage/win2-ready"

rm -f "$stage/win2-hold"
wait "$p2"

TEST_LOG="$stage/log" TEST_WEBAPP_LOG="$stage/webapp" TEST_NMCLI_COUNT="$stage/count" TEST_CLOSED="$stage/closed" TEST_LOOKS="$stage/looks" XDG_RUNTIME_DIR="$stage" \
  TEST_TAILSCALE_STATUS='{"BackendState":"Running","ExitNodeStatus":null}' TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  TEST_WEBAPP_HOLD_FILE="$stage/win3-hold" TEST_WEBAPP_READY_FILE="$stage/win3-ready" \
  LC_ALL=C.UTF-8 OMARCHY_PATH="$ROOT" PATH="$stage/bin:$ROOT/bin:$PATH" timeout 20 "$ROOT/bin/omarchy-network-captive-portal" "http://ping.omacom.io/nm-check.txt" &
p3=$!
wait_for_file "$stage/win3-ready"

before_close=$(cat "$stage/count" 2>/dev/null || echo 0)
rm -f "$stage/win1-hold"
wait_for_nmcli_advance "$before_close"
! grep -qF "curl $prefs {\"CorpDNS\":true,\"CorpDNSSet\":true}" "$stage/log" 2>/dev/null ||
  fail "keeps Tailscale paused after earlier windows close while a later window is still open" "$(cat "$stage/log" 2>/dev/null)"

rm -f "$stage/win3-hold"
wait "$p1" "$p3"
(( $(grep -cF "curl $prefs {\"CorpDNS\":false,\"CorpDNSSet\":true}" "$stage/log") == 1 )) ||
  fail "concurrent clicks do not duplicate Tailscale pause" "$(<"$stage/log")"
grep -qF "curl $prefs {\"CorpDNS\":true,\"CorpDNSSet\":true}" "$stage/log" ||
  fail "restores Tailscale once the last portal window closes" "$(<"$stage/log")"
(( $(wc -l <"$stage/webapp") == 3 )) || fail "all three clicks opened a portal window" "$(<"$stage/webapp")"
! compgen -G "$stage/omarchy-captive-portal.*" >/dev/null || fail "cleans up session directory after all portal windows close"
pass "keeps Tailscale paused across concurrent and repeated clicks until every portal window closes"

(
  rm -f "$stage/log" "$stage/webapp" "$stage/count" "$stage/closed" "$stage/looks"
  : > "$stage/close-hold"
  export TEST_LOG="$stage/log" TEST_WEBAPP_LOG="$stage/webapp" TEST_NMCLI_COUNT="$stage/count"
  export TEST_CLOSED="$stage/closed" TEST_LOOKS="$stage/looks" XDG_RUNTIME_DIR="$stage"
  export TEST_TAILSCALE_STATUS='{"ExitNodeStatus":{"ID":"node","Online":true}}' TEST_NMCLI_PORTAL_CHECKS=0
  export OMARCHY_CAPTIVE_PORTAL_MIN_AUTO_CLOSE=0
  export OMARCHY_PATH="$ROOT" PATH="$stage/bin:$ROOT/bin:$PATH"

  TEST_CLOSE_HOLD="$stage/close-hold" TEST_CLOSE_READY="$stage/close-ready" \
    timeout 20 "$ROOT/bin/omarchy-network-captive-portal" "http://ping.omacom.io/nm-check.txt" &
  first=$!
  wait_for_file "$stage/close-ready"

  TEST_LATE_LOCK="$stage/late-lock" TEST_LATE_OPEN="$stage/late-open" \
    timeout 20 "$ROOT/bin/omarchy-network-captive-portal" "http://ping.omacom.io/nm-check.txt" &
  second=$!
  wait_for_file "$stage/late-lock"
  if [[ $(<"$stage/late-lock") == "acquired" ]]; then
    wait_for_file "$stage/late-open"
  fi

  rm -f "$stage/close-hold"
  wait "$first" "$second"
  assert_log_order "$stage/log" "curl $toggle?enabled=true" "late window opened" "finishes the old session before reopening a portal during shutdown"
)
pass "finishes the old session before reopening a portal during shutdown"

TEST_WINDOW_AFTER=4 TEST_NMCLI_PORTAL_CHECKS=0 OMARCHY_CAPTIVE_PORTAL_MIN_AUTO_CLOSE=0 run_portal '{"ExitNodeStatus":null}'
portal_opened && grep -qF "$close" "$stage/log" || fail "closes a portal window that maps after the sign-in completed" "$(<"$stage/log")"
pass "closes a portal window that maps after the sign-in completed"

TEST_WEBAPP_BLOCKS=1 run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}' || fail "does not wait on a launcher that stays in the foreground"
pkill -f '^captive-portal-test-browser' || true
portal_opened && grep -qF "notify -g  Tailscale exit node restored" "$stage/log" || fail "re-checks and restores the exit node while the browser is still open" "$(<"$stage/log")"
pass "does not wait on a launcher that stays in the foreground"

status=0
TEST_WEBAPP_STATUS=1 TEST_NMCLI_PORTAL_CHECKS=100000 run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}' || status=$?
(( status == 1 )) || fail "gives up when the portal window fails to open" "exit status $status"
grep -qF "notify -g  Tailscale exit node restored" "$stage/log" || fail "restores the exit node when the portal window fails to open" "$(<"$stage/log")"
pass "gives up and restores the exit node when the portal window fails to open"

status=0
TEST_WEBAPP_FALLBACK_STATUS=1 TEST_NMCLI_PORTAL_CHECKS=100000 run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}' || status=$?
(( status == 1 )) || fail "gives up when a freshly started browser fails" "exit status $status"
grep -qF "notify -g  Tailscale exit node restored" "$stage/log" || fail "restores the exit node when a freshly started browser fails" "$(<"$stage/log")"
pass "gives up and restores the exit node when a freshly started browser fails"

(
  # Advance the helper's clock at its first polling sleep so a slow runner
  # can't make the grace period expire during the first connectivity check.
  sleep() {
    if [[ $1 == "2" ]]; then
      SECONDS=$(( SECONDS + 60 ))
    fi
  }
  export -f sleep

  TEST_NMCLI_PORTAL_CHECKS=0 OMARCHY_CAPTIVE_PORTAL_MIN_AUTO_CLOSE=60 run_portal '{"ExitNodeStatus":null}'
  portal_opened && grep -qF "$close" "$stage/log" || fail "closes after grace period when connectivity starts as full" "$(<"$stage/log")"
  [[ $(<"$stage/count") == 2 ]] || fail "re-checks during grace period instead of closing on the first full result" "$(<"$stage/count")"
)
pass "holds the portal window open during the grace period when connectivity starts as full"

# Closing the window manually during the grace period restores Tailscale
# cleanly without waiting for the timer or issuing a close dispatch.
TEST_NMCLI_PORTAL_CHECKS=0 OMARCHY_CAPTIVE_PORTAL_MIN_AUTO_CLOSE=10 \
  TEST_WEBAPP_CLOSE_AFTER=0.1 \
  TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
grep -qF "curl $prefs {\"CorpDNS\":true,\"CorpDNSSet\":true}" "$stage/log" || fail "restores Tailscale when closed during grace period" "$(<"$stage/log")"
! grep -qF "$close" "$stage/log" || fail "does not dispatch window close when user closes during grace period" "$(<"$stage/log")"
pass "restores Tailscale without auto-closing when the user closes during the grace period"

# Once a non-full state has been observed, transitioning to full closes
# immediately without waiting for the grace period.
TEST_NMCLI_PORTAL_CHECKS=1 OMARCHY_CAPTIVE_PORTAL_MIN_AUTO_CLOSE=60 run_portal '{"ExitNodeStatus":null}'
portal_opened && grep -qF "$close" "$stage/log" || fail "closes immediately after portal transitions to full" "$(<"$stage/log")"
[[ $(<"$stage/count") == 2 ]] || fail "stops on the first full check after seeing portal" "$(<"$stage/count")"
pass "closes immediately once connectivity transitions from portal to full"
