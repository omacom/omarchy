#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)

cleanup() {
  rm -rf "$TMPDIR"
}
trap cleanup EXIT

mkdir -p "$TMPDIR/bin"

# Stub wl-paste: records its arguments, and with --watch runs the watch command
# with its stdin, like the real one does for a single clipboard event.
cat >"$TMPDIR/bin/wl-paste" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$WL_PASTE_LOG"
if [[ $1 == "--watch" ]]; then
  shift
  "$@"
fi
SH

# Stub wl-copy: records its arguments and whatever content reaches it.
cat >"$TMPDIR/bin/wl-copy" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$WL_COPY_LOG"
cat >>"$WL_COPY_OUT"
SH

chmod +x "$TMPDIR/bin/wl-paste" "$TMPDIR/bin/wl-copy"

run_mirror() {
  env XDG_RUNTIME_DIR="$TMPDIR" PATH="$TMPDIR/bin:$PATH" \
    WL_PASTE_LOG="$TMPDIR/wl-paste.log" \
    WL_COPY_LOG="$TMPDIR/wl-copy.log" \
    WL_COPY_OUT="$TMPDIR/wl-copy.out" \
    "$ROOT/bin/omarchy-clipboard-mirror"
}

# The mirror pipes clipboard content into `wl-copy --primary`.
printf 'pi copied this' | run_mirror

[[ $(<"$TMPDIR/wl-copy.log") == "--primary" ]] || fail "clipboard mirror copies into the primary buffer" "actual: $(<"$TMPDIR/wl-copy.log")"
pass "clipboard mirror copies into the primary buffer"

[[ $(<"$TMPDIR/wl-copy.out") == "pi copied this" ]] || fail "clipboard mirror forwards clipboard content to the primary buffer" "actual: $(<"$TMPDIR/wl-copy.out")"
pass "clipboard mirror forwards clipboard content to the primary buffer"

[[ $(<"$TMPDIR/wl-paste.log") == "--watch wl-copy --primary" ]] || fail "clipboard mirror watches the clipboard with wl-paste" "actual: $(<"$TMPDIR/wl-paste.log")"
pass "clipboard mirror watches the clipboard with wl-paste"

# A second instance exits quietly while the lock is held, and starts no second
# watcher. The test holds the lock the way a running mirror does.
: >"$TMPDIR/wl-paste.log"
exec 9>"$TMPDIR/omarchy-clipboard-mirror.lock"
flock -n 9 || fail "test can hold the mirror lock"

if run_mirror; then
  second_status=0
else
  second_status=$?
fi
[[ $second_status -eq 0 ]] || fail "clipboard mirror second instance exits quietly" "status $second_status"
pass "clipboard mirror second instance exits quietly"

[[ ! -s $TMPDIR/wl-paste.log ]] || fail "clipboard mirror second instance starts no second watcher" "log: $(<"$TMPDIR/wl-paste.log")"
pass "clipboard mirror second instance starts no second watcher"

exec 9>&-
