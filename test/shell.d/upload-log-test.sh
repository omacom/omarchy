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
for cmd in bash cat cmp date mktemp rm stat uname; do
  ln -s "$(command -v "$cmd")" "$work/bin/$cmd"
done
cat >"$work/bin/curl" <<'STUB'
#!/bin/bash
echo "https://logs.omarchy.org/test-id"
STUB
cat >"$work/bin/journalctl" <<'STUB'
#!/bin/bash
echo "sample boot log line"
STUB
chmod +x "$work/bin/curl" "$work/bin/journalctl"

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

# Run the real menu without collecting diagnostics or sending a log.
sed -n '/^OPTIONS=(/,$p' "$ROOT/bin/omarchy-debug" >"$work/menu.sh"
echo "synthetic log" >"$work/debug.log"
debug_menu() (
  cd "$work" || exit 1
  local ping_status=$1 choice=${2:-} upload_status=${3:-0} LOG_FILE=debug.log
  : >calls
  ping() { return "$ping_status"; }
  gum() { printf '%s\n' "${@:2}" | grep -Fx -- "${choice:-$2}"; }
  less() { echo view >>calls; }
  curl() {
    echo upload >>calls
    printf '%q ' "$@" >args
    echo "https://logs.omarchy.org/test-id"
    return "$upload_status"
  }
  # shellcheck source=/dev/null
  source ./menu.sh
)

out=$(debug_menu 1 "Upload log") || fail "upload is available when ping fails"
[[ $(<"$work/calls") == "upload" && $out == *"Log uploaded successfully"*"https://logs.omarchy.org/test-id"* ]] ||
  fail "a filtered ping still allows an explicit upload" "$out"
args=" $(<"$work/args") "
[[ $args == *" --connect-timeout 10 "* && $args == *" --max-time 60 "* ]] ||
  fail "the upload bounds connection and total time" "$args"
pass "omarchy-debug offers a bounded upload when ICMP is filtered"

if out=$(debug_menu 1 "Upload log" 1); then
  fail "a failed upload returns an error" "$out"
fi
[[ $(<"$work/calls") == "upload" && $out == *"Error: Failed to upload log file"* ]] ||
  fail "the failed upload explains the error" "$out"
pass "omarchy-debug reports upload failure"

out=$(debug_menu 0)
[[ $(<"$work/calls") == "upload" && $out == *"Log uploaded successfully"* ]] || fail "Enter uploads when ping succeeds"
debug_menu 1
[[ $(<"$work/calls") == "view" ]] || fail "Enter only views the log when ping fails"
pass "omarchy-debug keeps both Enter defaults"

debug_menu 1 "Save in current directory" >/dev/null
[[ ! -s $work/calls ]] || fail "Save does not upload"
cmp "$work/debug.log" "$work/omarchy-debug.log" || fail "Save copies the log"
pass "omarchy-debug preserves the save action"
