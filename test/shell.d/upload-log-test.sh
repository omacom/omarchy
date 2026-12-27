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

# 3. Empty journalctl output must fail instead of uploading an empty LOG CONTENT section.
cat >"$work/bin/curl" <<'STUB'
#!/bin/bash
for arg in "$@"; do
  if [[ $arg == file=@* ]]; then
    cat "${arg#file=@}" >"$WORK_DIR/uploaded.txt"
  fi
done
echo "https://logs.omarchy.org/test-id"
STUB
cat >"$work/bin/journalctl" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$work/bin/curl" "$work/bin/journalctl"

rm -f "$work/uploaded.txt"
if WORK_DIR="$work" PATH="$work/bin" "$SCRIPT" last-boot >"$work/empty-boot.out" 2>&1; then
  fail "omarchy-upload-log last-boot exits non-zero when journalctl returns no logs"
fi
[[ ! -e $work/uploaded.txt ]] || fail "empty last-boot does not upload anything"
grep -Fq "No logs found for previous boot" "$work/empty-boot.out" ||
  fail "empty last-boot reports missing logs" "$(<"$work/empty-boot.out")"
pass "omarchy-upload-log rejects empty boot logs instead of uploading an empty section"

# 4. Install mode fails when all install logs are missing, and prefers the longer
#    target log when the live log is a shorter prefix of it.
rm -f "$work/uploaded.txt"
if WORK_DIR="$work" PATH="$work/bin" \
  ARCHINSTALL_LOG="$work/no-archinstall.log" \
  LIVE_OMARCHY_LOG="$work/no-live.log" \
  TARGET_OMARCHY_LOG="$work/no-target.log" \
  "$SCRIPT" install >"$work/empty-install.out" 2>&1; then
  fail "omarchy-upload-log install exits non-zero when no install logs exist"
fi
[[ ! -e $work/uploaded.txt ]] || fail "missing install logs upload nothing"

printf 'step 1\nstep 2\n' >"$work/live.log"
printf 'step 1\nstep 2\nstep 3 final target line\n' >"$work/target.log"
WORK_DIR="$work" PATH="$work/bin" \
  ARCHINSTALL_LOG="$work/no-archinstall.log" \
  LIVE_OMARCHY_LOG="$work/live.log" \
  TARGET_OMARCHY_LOG="$work/target.log" \
  "$SCRIPT" install >/dev/null
grep -Fq "step 3 final target line" "$work/uploaded.txt" ||
  fail "install upload keeps the longer target log when live log is a prefix" "$(<"$work/uploaded.txt")"
pass "omarchy-upload-log install rejects missing logs and keeps the longer superset log"
