#!/bin/bash
set -euo pipefail

# shellcheck source=base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SCRIPT="$ROOT/bin/omarchy-upload-log"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir -p "$work/bin"

# Minimal PATH containing standard utilities + curl stub, deliberately omitting
# omarchy-cmd-present (matches omarchy-settings installed without omarchy).
for cmd in bash cat cmp cp date mktemp rm stat uname; do
  ln -s "$(command -v "$cmd")" "$work/bin/$cmd"
done
cat >"$work/bin/curl" <<'STUB'
#!/bin/bash
[[ -z ${CURL_CALLS:-} ]] || printf 'called\n' >>"$CURL_CALLS"
[[ -z ${CURL_ARGS:-} ]] || printf '%s\n' "$@" >"$CURL_ARGS"
[[ ${CURL_MODE:-success} != fail ]] || exit 1
echo "https://logs.omarchy.org/test-id"
STUB
cat >"$work/bin/journalctl" <<'STUB'
#!/bin/bash
echo "sample boot log line"
STUB
cat >"$work/bin/ping" <<'STUB'
#!/bin/bash
exit "${PING_RC:-1}"
STUB
cat >"$work/bin/gum" <<'STUB'
#!/bin/bash
printf '%s\n' "$@" >"$GUM_CAPTURE"
choice=${GUM_CHOICE:-$2}
for option in "${@:2}"; do
  if [[ $option == "$choice" ]]; then
    printf '%s\n' "$choice"
    exit 0
  fi
done
exit 1
STUB
cat >"$work/bin/less" <<'STUB'
#!/bin/bash
[[ -z ${LESS_CALLS:-} ]] || printf 'called\n' >>"$LESS_CALLS"
STUB
chmod +x "$work/bin/curl" "$work/bin/journalctl" "$work/bin/ping" "$work/bin/gum" "$work/bin/less"

# 1. Without fastfetch and without omarchy-cmd-present: must not emit command-not-found.
err="$work/stderr-nofastfetch"
out=$(PATH="$work/bin" "$SCRIPT" this-boot 2>"$err")
[[ ! -s $err ]] || fail "omarchy-upload-log runs without stderr when fastfetch is absent" "$(cat "$err")"
[[ $out == *"https://logs.omarchy.org/test-id"* ]] || fail "omarchy-upload-log uploads without fastfetch" "$out"
pass "omarchy-upload-log succeeds without omarchy-cmd-present or fastfetch"

# 2. With fastfetch present and omarchy-cmd-present absent: must invoke fastfetch.
cat >"$work/bin/fastfetch" <<'STUB'
#!/bin/bash
echo "FASTFETCH_CALLED" >"$WORK_DIR/fastfetch.ran"
echo "OS: Omarchy"
STUB
chmod +x "$work/bin/fastfetch"
err="$work/stderr-fastfetch"
out=$(WORK_DIR="$work" PATH="$work/bin" "$SCRIPT" this-boot 2>"$err")
[[ ! -s $err ]] || fail "omarchy-upload-log runs without stderr when fastfetch is present" "$(cat "$err")"
[[ -f $work/fastfetch.ran ]] || fail "fastfetch was invoked when present on PATH"
[[ $out == *"https://logs.omarchy.org/test-id"* ]] || fail "omarchy-upload-log uploads with fastfetch" "$out"
pass "omarchy-upload-log uses fastfetch when available without omarchy-cmd-present"

# omarchy-debug has a separate upload action. Execute its real menu block with
# synthetic commands; no host log collection or network is involved.
awk '/^OPTIONS=\(/ { copy=1 } copy { print } copy && /^esac$/ { exit }' \
  "$ROOT/bin/omarchy-debug" >"$work/debug-options.sh"
[[ -s $work/debug-options.sh ]] || fail "the omarchy-debug menu block is available to test"
printf 'synthetic debug payload\n' >"$work/debug.log"
run_debug_menu() {
  local name=$1 ping_rc=$2 choice=$3 curl_mode=$4
  mkdir -p "$work/$name.dir"
  : >"$work/$name.curl"
  : >"$work/$name.less"
  LOG_FILE="$work/debug.log" PING_RC="$ping_rc" GUM_CHOICE="$choice" CURL_MODE="$curl_mode" \
    CURL_CALLS="$work/$name.curl" CURL_ARGS="$work/$name.args" \
    GUM_CAPTURE="$work/$name.gum" LESS_CALLS="$work/$name.less" PATH="$work/bin" \
    bash -c 'cd "$1" && source "$2"' _ "$work/$name.dir" "$work/debug-options.sh"
}
assert_curl_option() {
  awk -v option="$2" -v value="$3" '
    previous == option && $0 == value { found = 1 }
    { previous = $0 }
    END { exit !found }
  ' "$1"
}

# A filtered ICMP echo must not hide an upload that the actual HTTPS operation
# can complete. PING_RC drives the old implementation and the default ordering;
# Upload must remain available in both cases. Gum selects only offered actions.
out=$(run_debug_menu filtered-success 1 'Upload log' success 2>"$work/filtered-success.err") ||
  fail "an ICMP-filtered but HTTPS-working upload succeeds" "$(cat "$work/filtered-success.err")"
grep -Fxq 'Upload log' "$work/filtered-success.gum" ||
  fail "ICMP filtering does not hide the upload action" "$(cat "$work/filtered-success.gum")"
grep -Fxq 'View log' "$work/filtered-success.gum" ||
  fail "the view action remains available"
grep -Fxq 'Save in current directory' "$work/filtered-success.gum" ||
  fail "the save action remains available"
calls=$(grep -c '^called$' "$work/filtered-success.curl" || true)
(( calls == 1 )) || fail "the offered upload reaches curl once"
assert_curl_option "$work/filtered-success.args" '--connect-timeout' 10 ||
  fail "the upload bounds connection establishment"
assert_curl_option "$work/filtered-success.args" '--max-time' 60 ||
  fail "the upload bounds its total wait"
[[ $out == *'Log uploaded successfully'* ]] || fail "the successful upload reports its URL" "$out"
pass "omarchy-debug offers a bounded, working upload when ICMP is filtered"

# If the real operation cannot connect, the user gets its error rather than an
# absent menu item that makes the failure invisible.
if out=$(run_debug_menu filtered-failure 1 'Upload log' fail 2>"$work/filtered-failure.err"); then
  fail "a failed upload is hidden instead of reported" "$out"
fi
grep -Fxq 'Upload log' "$work/filtered-failure.gum" ||
  fail "a failed upload remains an explicit user choice"
calls=$(grep -c '^called$' "$work/filtered-failure.curl" || true)
(( calls == 1 )) || fail "the failed upload reaches curl once"
[[ $out == *'Error: Failed to upload log file'* ]] || fail "the failed upload explains the error" "$out"
pass "omarchy-debug reports upload failure instead of hiding the action"

# The pre-existing online default remains Upload, selected by an empty choice.
out=$(run_debug_menu online-success 0 '' success 2>"$work/online-success.err") ||
  fail "the online upload control succeeds" "$(cat "$work/online-success.err")"
[[ $(awk 'NR == 2 { print; exit }' "$work/online-success.gum") == 'Upload log' ]] ||
  fail "the online default remains Upload" "$(cat "$work/online-success.gum")"
[[ $out == *'Log uploaded successfully'* ]] || fail "the online upload control reports success" "$out"
pass "omarchy-debug preserves the working-online upload default"

# Filtered ICMP must preserve the old safe View default, not upload on Enter.
out=$(run_debug_menu filtered-view 1 '' success 2>"$work/filtered-view.err") ||
  fail "the view action still runs" "$(cat "$work/filtered-view.err")"
[[ $(awk 'NR == 2 { print; exit }' "$work/filtered-view.gum") == 'View log' ]] ||
  fail "the filtered default remains View" "$(cat "$work/filtered-view.gum")"
calls=$(grep -c '^called$' "$work/filtered-view.less" || true)
(( calls == 1 )) || fail "the view action reaches less once"
calls=$(grep -c '^called$' "$work/filtered-view.curl" || true)
(( calls == 0 )) || fail "the view action does not upload"
pass "omarchy-debug preserves the filtered offline View default"

out=$(run_debug_menu filtered-save 1 'Save in current directory' success 2>"$work/filtered-save.err") ||
  fail "the save action still runs" "$(cat "$work/filtered-save.err")"
[[ -f $work/filtered-save.dir/omarchy-debug.log ]] || fail "the save action creates the log"
[[ $(cat "$work/filtered-save.dir/omarchy-debug.log") == 'synthetic debug payload' ]] ||
  fail "the save action preserves the payload"
calls=$(grep -c '^called$' "$work/filtered-save.curl" || true)
(( calls == 0 )) || fail "the save action does not upload"
pass "omarchy-debug preserves the save action"
