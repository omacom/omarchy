#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
TMP_BIN="$TMPDIR/bin"
CALL_LOG="$TMPDIR/calls.txt"
# The hanging browser stub below ignores TERM, so if an assertion fails
# before its refresh is bounded it would outlive this file.
cleanup() {
  local pid
  if [[ -f $TMPDIR/hang-markers/chromium.pids ]]; then
    while read -r pid; do kill -9 "$pid" 2>/dev/null || true; done <"$TMPDIR/hang-markers/chromium.pids"
  fi
  rm -rf "$TMPDIR"
}
trap cleanup EXIT

mkdir -p "$TMP_BIN"

# No browser is running unless a case says so, so the policy cases never
# refresh a real browser on the host.
cat >"$TMP_BIN/ps" <<'FAKE'
#!/bin/bash
exit 0
FAKE
chmod +x "$TMP_BIN/ps"

# Stub the privileged writer so we can observe whether the setter calls it.
cat >"$TMP_BIN/omarchy-theme-set-browser-policy" <<'FAKE'
#!/bin/bash
printf '%s\n' "$*" >> "${CALL_LOG:?}"
exit "${POLICY_STATUS:-0}"
FAKE
chmod +x "$TMP_BIN/omarchy-theme-set-browser-policy"

# A policy directory that already carries the target color, so the setter can
# skip everything.
policy_tmp="$TMPDIR/policies"
mkdir -p "$policy_tmp"
printf '{"BrowserThemeColor": "#1c2027", "BrowserColorScheme": "device"}\n' >"$policy_tmp/color.json"

# A test cannot make a root-owned file, so stat reports the owner the writer
# leaves behind, or a user-owned one.
stat_bin="$TMPDIR/stat-bin"
mkdir -p "$stat_bin"
cat >"$stat_bin/stat" <<'FAKE'
#!/bin/bash
printf '%s\n' "${STAT_OWNER:?}"
FAKE
chmod +x "$stat_bin/stat"

# No theme file -> fallback color #1c2027, which matches the fixture.
HOME="$TMPDIR" PATH="$stat_bin:$TMP_BIN:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" STAT_OWNER="root:root 644" \
  OMARCHY_BROWSER_POLICY_DIRS="$policy_tmp" CALL_LOG="$CALL_LOG" \
  bash "$ROOT/bin/omarchy-theme-set-browser" >/dev/null

if [[ -e $CALL_LOG ]]; then
  fail "setter skipped the privileged write when color.json already matches"
fi
pass "setter skips the privileged write when color.json already matches"

# The same color in a file the writer did not leave behind is not trusted.
HOME="$TMPDIR" PATH="$stat_bin:$TMP_BIN:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" STAT_OWNER="user:user 666" \
  OMARCHY_BROWSER_POLICY_DIRS="$policy_tmp" CALL_LOG="$CALL_LOG" \
  bash "$ROOT/bin/omarchy-theme-set-browser" >/dev/null

if [[ ! -e $CALL_LOG ]]; then
  fail "setter rewrites a matching color.json that is not root-owned 0644"
fi
pass "setter rewrites a matching color.json that is not root-owned 0644"

# Now point it at a policy dir whose color.json does not match.
rm -f "$CALL_LOG"
printf '{"BrowserThemeColor": "#ff0000"}\n' >"$policy_tmp/color.json"

HOME="$TMPDIR" PATH="$TMP_BIN:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_BROWSER_POLICY_DIRS="$policy_tmp" CALL_LOG="$CALL_LOG" \
  bash "$ROOT/bin/omarchy-theme-set-browser" >/dev/null

if [[ ! -e $CALL_LOG ]]; then
  fail "setter invoked the privileged writer when color.json mismatched"
fi
pass "setter invokes the privileged writer when color.json mismatches"

# etc/sudoers.d/omarchy-theme-browser admits six bare hex digits and nothing
# else, so a leading # would send every write to a password prompt.
[[ $(<"$CALL_LOG") == "1c2027" ]] ||
  fail "setter hands the writer the bare hex its sudoers rule admits" "got: $(<"$CALL_LOG")"
pass "setter hands the writer the bare hex its sudoers rule admits"

# No managed policy dirs at all must not vacuously skip the writer.
rm -f "$CALL_LOG"

HOME="$TMPDIR" PATH="$TMP_BIN:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_BROWSER_POLICY_DIRS="$TMPDIR/nonexistent" CALL_LOG="$CALL_LOG" \
  bash "$ROOT/bin/omarchy-theme-set-browser" >/dev/null

if [[ ! -e $CALL_LOG ]]; then
  fail "setter invoked the privileged writer when no managed dirs exist"
fi
pass "setter invokes the privileged writer when no managed dirs exist"

# Refreshes go to exactly the running browsers. ps is stubbed with a process
# table; each browser command logs its refresh.
browser_bin="$TMPDIR/browser-bin"
mkdir -p "$browser_bin"
cat >"$browser_bin/ps" <<'FAKE'
#!/bin/bash
printf '%s\n' \
  'chromium /usr/lib/chromium/chromium --type=renderer' \
  'chrome /opt/google/chrome/chrome' \
  'brave /opt/brave-origin-bin/brave --profile' \
  'bash bash -c pgrep -f brave'
FAKE
for command in chromium google-chrome microsoft-edge-stable brave brave-origin; do
  printf '#!/bin/bash\nprintf "%%s\\n" "%s" >>"$REFRESH_LOG"\n' "$command" >"$browser_bin/$command"
done
# Only the stubs count as installed, so a real browser on the host, such as
# google-chrome-stable, is neither preferred nor launched.
cat >"$browser_bin/omarchy-cmd-present" <<'FAKE'
#!/bin/bash
[[ -x ${BROWSER_BIN:?}/$1 ]]
FAKE
chmod +x "$browser_bin"/*

printf '{"BrowserThemeColor": "#ff0000"}\n' >"$policy_tmp/color.json"
refresh_log="$TMPDIR/refreshes"
HOME="$TMPDIR" PATH="$browser_bin:$TMP_BIN:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_BROWSER_POLICY_DIRS="$policy_tmp" CALL_LOG="$CALL_LOG" REFRESH_LOG="$refresh_log" BROWSER_BIN="$browser_bin" \
  bash "$ROOT/bin/omarchy-theme-set-browser" >/dev/null

refreshed=$(sort "$refresh_log" | tr '\n' ' ')
# Chrome running as plain google-chrome is refreshed through that name; Edge is
# installed but not running; brave-origin matches on its binary path, and the
# running "brave" process refreshes plain brave too.
[[ $refreshed == "brave brave-origin chromium google-chrome " ]] ||
  fail "setter refreshes exactly the running browsers (got: $refreshed)"
pass "setter refreshes exactly the running browsers"

# A refresh launch that does not hand off becomes the long-lived browser
# itself and never returns (#23512). The policy is already written by then,
# so the setter must finish anyway: chromium below ignores TERM and waits
# forever, with only the kill fallback to stop it. The setter runs under its
# own bound so a missing bound fails here within 30s instead of hanging.
hang_bin="$TMPDIR/hang-bin"
markers="$TMPDIR/hang-markers"
mkdir -p "$hang_bin" "$markers"
cat >"$hang_bin/ps" <<'FAKE'
#!/bin/bash
while read -r name; do
  printf '%s /usr/lib/%s/%s\n' "$name" "$name" "$name"
done <"${RUNNING_BROWSERS:?}"
FAKE
cat >"$hang_bin/brave" <<'FAKE'
#!/bin/bash
printf '%s\n' "$*" >"$REFRESH_MARKER_DIR/brave"
FAKE
cat >"$hang_bin/chromium" <<'FAKE'
#!/bin/bash
trap '' TERM
sleep 120 &
printf '%s\n%s\n' "$$" "$!" >"$REFRESH_MARKER_DIR/chromium.pids"
wait
FAKE
cp "$browser_bin/omarchy-cmd-present" "$hang_bin/"
chmod +x "$hang_bin"/*

running="$TMPDIR/running-browsers"

run_setter() {
  local rc=0
  HOME="$TMPDIR" PATH="$hang_bin:$TMP_BIN:$ROOT/bin:/usr/bin:/bin" OMARCHY_PATH="$ROOT" \
    OMARCHY_BROWSER_POLICY_DIRS="$policy_tmp" \
    CALL_LOG="$CALL_LOG" POLICY_STATUS="${POLICY_STATUS:-0}" \
    RUNNING_BROWSERS="$running" BROWSER_BIN="$hang_bin" REFRESH_MARKER_DIR="$markers" \
    timeout -k 5s 30s bash "$ROOT/bin/omarchy-theme-set-browser" >/dev/null 2>&1 || rc=$?
  return "$rc"
}

printf 'brave\n' >"$running"
rc=0
run_setter || rc=$?
(( rc == 0 )) || fail "setter succeeds when a running browser refreshes cleanly" "exit $rc"
grep -q -- '--refresh-platform-policy' "$markers/brave" ||
  fail "setter passes --refresh-platform-policy to a running browser"
pass "setter refreshes a running browser that returns promptly"

printf 'chromium\nbrave\n' >"$running"
rm -f "$markers/brave"
rc=0
run_setter || rc=$?
(( rc != 124 && rc != 137 )) ||
  fail "setter converges when a browser refresh never returns" "exit $rc"
pass "setter converges when a browser refresh never returns"

[[ -f $markers/brave ]] ||
  fail "setter still refreshes later browsers after one hangs"
pass "setter still refreshes later browsers after one hangs"

(( rc == 0 )) ||
  fail "a timed-out browser refresh does not fail the setter" "exit $rc"
pass "a timed-out browser refresh does not fail the setter"

# The timed-out refresh leaves neither the browser nor its child behind.
alive=false
for _ in {1..10}; do
  alive=false
  while read -r hung_pid; do
    [[ -n $hung_pid && -r /proc/$hung_pid/stat ]] || continue
    [[ $(awk '{print $3}' "/proc/$hung_pid/stat") != "Z" ]] && alive=true
  done <"$markers/chromium.pids"
  $alive || break
  sleep 0.2
done
$alive && fail "a timed-out browser refresh leaves no process behind"
pass "a timed-out browser refresh leaves no process behind"

# The policy write owns the exit status; a refresh never did.
printf 'brave\n' >"$running"
rm -f "$markers/brave"
rc=0
POLICY_STATUS=1 run_setter || rc=$?
unset POLICY_STATUS
(( rc == 1 )) || fail "a failed policy write still fails the setter" "exit $rc"
[[ -f $markers/brave ]] || fail "a failed policy write still refreshes running browsers"
pass "a failed policy write still fails the setter"
