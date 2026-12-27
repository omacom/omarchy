#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
TMP_BIN="$TMPDIR/bin"
CALL_LOG="$TMPDIR/calls.txt"
trap 'rm -rf "$TMPDIR"' EXIT

mkdir -p "$TMP_BIN"

# Nobody picks up unless a case says so, so the policy cases never refresh a
# real browser on the host.
cat > "$TMP_BIN/omarchy-cmd-browser-handoff" <<'FAKE'
#!/bin/bash
exit 1
FAKE
chmod +x "$TMP_BIN/omarchy-cmd-browser-handoff"

# Stub the privileged writer so we can observe whether the setter calls it.
cat > "$TMP_BIN/omarchy-theme-set-browser-policy" <<'FAKE'
#!/bin/bash
printf '%s\n' "$*" >> "${CALL_LOG:?}"
exit 0
FAKE
chmod +x "$TMP_BIN/omarchy-theme-set-browser-policy"

# A policy directory that already carries the target color, so the setter can
# skip everything.
policy_tmp="$TMPDIR/policies"
mkdir -p "$policy_tmp"
printf '{"BrowserThemeColor": "#1c2027", "BrowserColorScheme": "device"}\n' > "$policy_tmp/color.json"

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
printf '{"BrowserThemeColor": "#ff0000"}\n' > "$policy_tmp/color.json"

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

# A launched refresh becomes the browser when none is there to take it, so it is
# only ever handed off. A stub that gets launched anyway logs it and stays.
browser_bin="$TMPDIR/browser-bin"
mkdir -p "$browser_bin"
for command in chromium google-chrome google-chrome-stable microsoft-edge-stable brave brave-origin; do
  printf '#!/bin/bash\necho "launched %s" >>"$REFRESH_LOG"\nexec sleep 60\n' "$command" >"$browser_bin/$command"
done
cat >"$browser_bin/omarchy-theme-set-browser-policy" <<'FAKE'
#!/bin/bash
sleep 0.2
echo "policy" >>"$REFRESH_LOG"
FAKE
# Chromium never answers, Edge isn't running and the rest take the refresh.
cat >"$browser_bin/omarchy-cmd-browser-handoff" <<'FAKE'
#!/bin/bash
echo "$*" >>"$REFRESH_LOG"
[[ $1 != "chromium" ]] || exec sleep 60
[[ $1 != "microsoft-edge-stable" ]]
FAKE
chmod +x "$browser_bin"/*

printf '{"BrowserThemeColor": "#ff0000"}\n' >"$policy_tmp/color.json"
refresh_log="$TMPDIR/refreshes"
HOME="$TMPDIR" PATH="$browser_bin:$TMP_BIN:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_BROWSER_POLICY_DIRS="$policy_tmp" REFRESH_LOG="$refresh_log" \
  timeout -k 1s 20s bash "$ROOT/bin/omarchy-theme-set-browser" >/dev/null ||
  fail "setter gives up on a browser that never answers"
pass "setter gives up on a browser that never answers"

[[ $(head -1 "$refresh_log") == "policy" ]] ||
  fail "setter writes the policy before asking for a refresh" "$(<"$refresh_log")"
[[ $(tail -n +2 "$refresh_log" | sort) == "$(printf '%s --refresh-platform-policy --no-startup-window\n' \
  brave brave-origin chromium google-chrome-stable microsoft-edge-stable | sort)" ]] ||
  fail "setter asks every browser for a refresh and launches none" "$(<"$refresh_log")"
pass "setter asks every browser for a refresh and launches none"
