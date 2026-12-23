#!/bin/bash

set -euo pipefail

repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin"
sudo_log="$test_tmp/sudo.log"

cat >"$fake_bin/sudo" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$SUDO_LOG"
exit 1
EOF
chmod +x "$fake_bin/sudo"

fail() {
  echo "FAIL: $1" >&2
  exit 1
}

# When the machine-wide marker already exists, sudo must not be called.
marker="$test_tmp/migrations/1796310905-done"
mkdir -p "$(dirname "$marker")"
: >"$marker"

PATH="$fake_bin:$PATH" \
  OMARCHY_PATH="$repo_root" \
  OMARCHY_WIFI_POWERSAVE_MARKER="$marker" \
  SUDO_LOG="$sudo_log" \
  bash "$repo_root/migrations/1796310905.sh" >/dev/null

[[ ! -e $sudo_log ]] || fail "migration called sudo even though marker already existed"

# When the marker is missing, sudo is called with DONE_MARKER pointing to it.
missing_marker="$test_tmp/new/dir/1796310905-done"
if PATH="$fake_bin:$PATH" \
  OMARCHY_PATH="$repo_root" \
  OMARCHY_WIFI_POWERSAVE_MARKER="$missing_marker" \
  SUDO_LOG="$sudo_log" \
  bash "$repo_root/migrations/1796310905.sh" >/dev/null 2>&1; then
  fail "expected stub sudo failure when marker is missing"
fi
[[ -s $sudo_log ]] || fail "migration did not invoke sudo when marker was missing"
grep -q "DONE_MARKER=$missing_marker" "$sudo_log" || fail "sudo call did not pass DONE_MARKER=$missing_marker"

echo "PASS: migration-1796310905-test.sh"
