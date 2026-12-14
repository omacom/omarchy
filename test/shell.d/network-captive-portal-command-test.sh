#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

stage=$(mktemp -d)
trap 'rm -rf "$stage"' EXIT
mkdir -p "$stage/bin"

stub() {
  printf '#!/bin/bash\n%s\n' "$2" > "$stage/bin/$1"
  chmod +x "$stage/bin/$1"
}
stub tailscale 'printf "%s\n" "$TEST_TAILSCALE_STATUS"'
stub curl 'if [[ $* == *"/localapi/v0/profiles/current"* ]]; then
  if [[ -n ${TEST_PROFILE_ID_FILE:-} && -f $TEST_PROFILE_ID_FILE ]]; then
    id=$(cat "$TEST_PROFILE_ID_FILE")
  else
    id=${TEST_PROFILE_ID:-prof-1}
  fi
  printf "{\"ID\":\"%s\"}\n" "$id"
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
printf "curl %s%s\n" "${@: -1}" "$data" >> "$TEST_LOG"
if [[ -n ${TEST_CURL_FAIL_ON:-} && "$* $data" == *"$TEST_CURL_FAIL_ON"* ]]; then
  exit 1
fi
exit "${TEST_CURL_STATUS:-0}"'
stub omarchy-launch-webapp 'printf "webapp %s\n" "$*" >> "$TEST_WEBAPP_LOG"
if [[ -n ${TEST_WEBAPP_CLOSE_AFTER:-} ]]; then
  /usr/bin/sleep "$TEST_WEBAPP_CLOSE_AFTER"
  exit 0
fi
if [[ -n ${TEST_WEBAPP_BLOCKS:-} ]]; then exec -a captive-portal-test-browser /usr/bin/sleep 30; fi
if [[ -n ${TEST_WEBAPP_FALLBACK_STATUS:-} ]]; then exec setsid /bin/sh -c "exit $TEST_WEBAPP_FALLBACK_STATUS"; fi
exit "${TEST_WEBAPP_STATUS:-0}"'
stub omarchy-notification-send 'printf "notify %s\n" "$*" >> "$TEST_LOG"'
stub sleep ':'
stub hyprctl 'if [[ $1 == "clients" ]]; then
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
if [[ ${LC_ALL:-} != "C" ]]; then echo vollständig; elif (( count > ${TEST_NMCLI_PORTAL_CHECKS:-2} )); then echo full; else echo portal; fi'

run_portal() {
  rm -f "$stage/log" "$stage/webapp" "$stage/count" "$stage/closed" "$stage/looks"
  TEST_LOG="$stage/log" TEST_WEBAPP_LOG="$stage/webapp" TEST_NMCLI_COUNT="$stage/count" TEST_CLOSED="$stage/closed" TEST_LOOKS="$stage/looks" XDG_RUNTIME_DIR="$stage" \
    TEST_TAILSCALE_STATUS="$1" TEST_CURL_STATUS="${2:-0}" LC_ALL=C.UTF-8 \
    OMARCHY_PATH="$ROOT" PATH="$stage/bin:$ROOT/bin:$PATH" timeout 20 "$ROOT/bin/omarchy-network-captive-portal" "http://ping.omacom.io/nm-check.txt"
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
     $line == *"--user-data-dir=$stage/omarchy-captive-portal-profile."* && \
     $line == *"--no-proxy-server"* && \
     $line == *"--disable-extensions"* && \
     $line == *"--password-store=basic"* && \
     $line == *"--disable-features=HttpsUpgrades,"* && \
     $line != *"--incognito"* ]]
}
close='hyprctl dispatch hl.dsp.window.close({ window = "class:^chrome-ping[.]omacom[.]io__.*$" })'

run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}'
expected="curl $toggle?enabled=false
notify -g  Tailscale exit node paused It comes back once you're signed in
$close
curl $toggle?enabled=true
notify -g  Tailscale exit node restored"
portal_opened && [[ $(<"$stage/log") == "$expected" ]] || fail "pauses the exit node, opens an isolated portal window, then closes it and restores the node once online" "$(cat "$stage/webapp" 2>/dev/null; echo ---; cat "$stage/log" 2>/dev/null)"
pass "pauses the exit node, opens an isolated portal window, then closes it and restores the node once online"
! compgen -G "$stage/omarchy-captive-portal-profile.*" >/dev/null || fail "cleans up the ephemeral portal profile on exit"
pass "cleans up the ephemeral portal profile on exit"
[[ $(<"$stage/count") == 3 ]] || fail "re-checks until connectivity is full, then stops" "$(<"$stage/count")"
pass "re-checks until connectivity is full, then stops"

run_portal '{"ExitNodeStatus":null}'
portal_opened && [[ $(<"$stage/log") == "$close" ]] || fail "leaves Tailscale alone without an exit node" "$(<"$stage/log")"
pass "leaves Tailscale alone without an exit node"

run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}' 1
portal_opened && [[ $(<"$stage/log") == "curl $toggle?enabled=false
$close" ]] || fail "does not restore an exit node it failed to pause" "$(<"$stage/log")"
pass "does not restore an exit node it failed to pause"

# MagicDNS (CorpDNS) without an exit node: pauses CorpDNS during sign-in and
# restores it on exit (#18262).
TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
expected_dns="curl $prefs {\"CorpDNS\":false,\"CorpDNSSet\":true}
$close
curl $prefs {\"CorpDNS\":true,\"CorpDNSSet\":true}"
portal_opened && [[ $(<"$stage/log") == "$expected_dns" ]] || fail "pauses and restores Tailscale MagicDNS (CorpDNS) during sign-in" "$(<"$stage/log")"
pass "pauses and restores Tailscale MagicDNS (CorpDNS) during sign-in"

# Restore failure on CorpDNS notifies critically instead of succeeding silently.
TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  TEST_CURL_FAIL_ON='"CorpDNS":true' \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
[[ $(<"$stage/log") == *"notify -g  -u critical"* ]] || fail "notifies when restoring CorpDNS fails" "$(<"$stage/log")"
pass "notifies when restoring CorpDNS fails"

# Switching Tailscale profiles mid-sign-in skips overwriting the new profile.
echo "prof-1" > "$stage/prof_id"
cat > "$stage/bin/nmcli-switch" <<SH
#!/bin/bash
echo "prof-2" > "$stage/prof_id"
exec "$stage/bin/nmcli" "\$@"
SH
chmod +x "$stage/bin/nmcli-switch"
TEST_PROFILE_ID_FILE="$stage/prof_id" TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
# Verify with profile changed before cleanup (simulate via pre-changed ID on second read)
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
[[ $(<"$stage/log") != *'"CorpDNS":true'* ]] || fail "does not overwrite a different Tailscale profile on cleanup" "$(<"$stage/log")"
pass "does not overwrite a different Tailscale profile on cleanup"

# CGNAT negative checks: tailscale0, wg0, and unrelated DHCP options (e.g. NTP)
# must NOT trigger WantRunning=false.
devdir="$stage/devs"
mkdir -p "$devdir"
cat > "$devdir/tailscale0" <<'DEV'
IP4.ADDRESS[1]:100.64.0.10/32
DEV
cat > "$devdir/wg0" <<'DEV'
IP4.ADDRESS[1]:100.64.99.2/32
DEV
cat > "$devdir/wlan0" <<'DEV'
IP4.ADDRESS[1]:192.168.77.42/24
IP4.GATEWAY:192.168.77.1
DHCP4.OPTION[5]:domain_name_servers = 192.168.77.1
DHCP4.OPTION[9]:ntp_servers = 100.68.0.31
DEV
TEST_TAILSCALE_PREFS='{"CorpDNS":false,"WantRunning":true}' \
  TEST_NMCLI_DEVICES="tailscale0:tun:connected
wg0:wireguard:connected
wlan0:wifi:connected" \
  TEST_NMCLI_DEV_SHOW_DIR="$devdir" \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
portal_opened && [[ $(<"$stage/log") == "$close" ]] || fail "ignores tailscale0, wg0, and non-DNS DHCP options in 100.64.0.0/10" "$(<"$stage/log")"
pass "ignores tailscale0, wg0, and non-DNS DHCP options in 100.64.0.0/10"

# CGNAT positive check: Boingo 100.68.x.x lease on connected Wi-Fi pauses and
# restores Tailscale (WantRunning).
cat > "$devdir/wlan0" <<'DEV'
IP4.ADDRESS[1]:100.68.96.145/16
IP4.GATEWAY:100.68.0.1
DHCP4.OPTION[5]:domain_name_servers = 100.68.0.31
DEV
TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  TEST_NMCLI_DEVICES="wlan0:wifi:connected" \
  TEST_NMCLI_DEV_SHOW_DIR="$devdir" \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
expected_cgnat="curl $prefs {\"WantRunning\":false,\"WantRunningSet\":true}
$close
curl $prefs {\"WantRunning\":true,\"WantRunningSet\":true}"
portal_opened && [[ $(<"$stage/log") == "$expected_cgnat" ]] || fail "pauses and restores Tailscale on a CGNAT 100.64.0.0/10 portal lease" "$(<"$stage/log")"
pass "pauses and restores Tailscale on a CGNAT 100.64.0.0/10 portal lease"

# Manual window close: user aborts sign-in and closes the isolated browser
# before connectivity turns full. Must exit and restore Tailscale immediately.
TEST_WEBAPP_CLOSE_AFTER=0.3 TEST_NMCLI_PORTAL_CHECKS=100000 \
  TEST_TAILSCALE_PREFS='{"CorpDNS":true,"WantRunning":true}' \
  run_portal '{"BackendState":"Running","ExitNodeStatus":null}'
[[ $(<"$stage/log") == *"curl $prefs {\"CorpDNS\":true,\"CorpDNSSet\":true}"* ]] || fail "restores Tailscale when the user closes the portal window manually" "$(<"$stage/log")"
! compgen -G "$stage/omarchy-captive-portal-profile.*" >/dev/null || fail "cleans up profile after manual window close"
pass "restores Tailscale and cleans up when the user closes the portal window manually"

# Well past the old ten-minute cap: the exit node stays paused until online.
TEST_NMCLI_PORTAL_CHECKS=400 run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}'
[[ $(<"$stage/count") == 401 ]] || fail "keeps checking through a slow sign-in" "$(<"$stage/count")"
[[ $(tail -1 "$stage/log") == "notify -g  Tailscale exit node restored" ]] || fail "restores the exit node only once a slow sign-in completes" "$(<"$stage/log")"
pass "keeps the exit node paused until a slow sign-in completes"

# A second click while the first is still watching only reopens the portal.
exec 8>"$stage/omarchy-network-captive-portal.lock"
flock -n 8
run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}'
exec 8>&-
portal_opened && [[ ! -e $stage/log ]] || fail "a second click only reopens the portal" "$(<"$stage/log")"
pass "a second click only reopens the portal"

# Online before the browser maps its window: the window still closes.
TEST_WINDOW_AFTER=4 TEST_NMCLI_PORTAL_CHECKS=0 run_portal '{"ExitNodeStatus":null}'
portal_opened && [[ $(<"$stage/log") == "$close" ]] || fail "closes a portal window that maps after the sign-in completed" "$(<"$stage/log")"
pass "closes a portal window that maps after the sign-in completed"

# No browser running to take the handoff: the launcher stays in the foreground.
TEST_WEBAPP_BLOCKS=1 run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}' || fail "does not wait on a launcher that stays in the foreground"
pkill -f '^captive-portal-test-browser' || true
portal_opened && [[ $(tail -1 "$stage/log") == "notify -g  Tailscale exit node restored" ]] || fail "re-checks and restores the exit node while the browser is still open" "$(<"$stage/log")"
pass "does not wait on a launcher that stays in the foreground"

# A browser that fails to start gives up and restores Tailscale.
status=0
TEST_WEBAPP_STATUS=1 TEST_NMCLI_PORTAL_CHECKS=100000 run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}' || status=$?
(( status == 1 )) || fail "gives up when the portal window fails to open" "exit status $status"
[[ $(tail -1 "$stage/log") == "notify -g  Tailscale exit node restored" ]] || fail "restores the exit node when the portal window fails to open" "$(<"$stage/log")"
pass "gives up and restores the exit node when the portal window fails to open"

status=0
TEST_WEBAPP_FALLBACK_STATUS=1 TEST_NMCLI_PORTAL_CHECKS=100000 run_portal '{"ExitNodeStatus":{"ID":"node","Online":true}}' || status=$?
(( status == 1 )) || fail "gives up when a freshly started browser fails" "exit status $status"
[[ $(tail -1 "$stage/log") == "notify -g  Tailscale exit node restored" ]] || fail "restores the exit node when a freshly started browser fails" "$(<"$stage/log")"
pass "gives up and restores the exit node when a freshly started browser fails"
