#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Run the panel's real line handler: staging samples drive the write dial.
if command -v node >/dev/null 2>&1; then
  PANEL="$ROOT/shell/plugins/panels/disk-speedtest/Panel.qml" node <<'JS' || fail "disk speedtest panel feeds staging samples to the write dial"
const assert = require("assert")
const source = require("fs").readFileSync(process.env.PANEL, "utf8")
const fn = source.match(/^  function updateLine\(line\) \{\n[\s\S]*?^  \}$/m)[0]
const state = new Function(`let phase = "", diskName = "", writeMBps = "", readMBps = ""
  ${fn}
  return line => { updateLine(line); return { phase, writeMBps, readMBps } }`)()

assert.deepStrictEqual(state("stage 850"), { phase: "stage", writeMBps: "850", readMBps: "" })
assert.deepStrictEqual(state("read 0"), { phase: "read", writeMBps: "", readMBps: "0" })
assert.deepStrictEqual(state("write 900"), { phase: "write", writeMBps: "900", readMBps: "0" })
JS
  pass "disk speedtest panel treats staging samples as live write-dial input"
else
  skip "disk speedtest panel line handling needs node"
fi

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

stub="$tmpdir/bin"
stat_file="$tmpdir/stat"
mkdir -p "$stub" "$tmpdir/chunk" "$tmpdir/target"
# 11 kernel fields; write sectors are field 7 (0-based index 6).
printf '0 0 0 0 0 0 0 0 0 0 0\n' >"$stat_file"
printf '0\n' >"$tmpdir/sectors"

cat >"$stub/findmnt" <<'SH'
#!/bin/bash
printf '/dev/fakedisk\n'
SH
cat >"$stub/readlink" <<'SH'
#!/bin/bash
if [[ $1 == -f ]]; then
  printf '%s\n' "$2"
  exit 0
fi
exec /usr/bin/readlink "$@"
SH
cat >"$stub/df" <<'SH'
#!/bin/bash
printf 'Avail\n999999\n'
SH
cat >"$stub/lsblk" <<'SH'
#!/bin/bash
printf 'TestDisk\n'
SH
cat >"$stub/chattr" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$stub/mktemp" <<'SH'
#!/bin/bash
template=$1
n=0
[[ -f $MKTEMP_N ]] && n=$(<"$MKTEMP_N")
n=$((n + 1))
printf '%s\n' "$n" >"$MKTEMP_N"
file=${template//XXXXXX/$(printf '%06d' "$n")}
: >"$file"
printf '%s\n' "$file"
SH
cat >"$stub/dd" <<'SH'
#!/bin/bash
of=""
direct=0
urandom=0
for arg in "$@"; do
  case $arg in
    of=*) of=${arg#of=} ;;
    oflag=direct) direct=1 ;;
    if=/dev/urandom) urandom=1 ;;
  esac
done
if (( urandom )) && [[ -n $of ]]; then
  printf 'chunk' >"$of"
  exit 0
fi
if (( direct )) && [[ -n $of ]]; then
  printf 'staged' >"$of"
  sleep 2
  exit 0
fi
exit 0
SH
cat >"$stub/sleep" <<SH
#!/bin/bash
n=\$(<"$tmpdir/sectors")
n=\$((n + 2048))
printf '%s\n' "\$n" >"$tmpdir/sectors"
printf '0 0 0 0 0 0 %s 0 0 0 0\n' "\$n" >"$stat_file"
exec /bin/sleep "\$@"
SH
chmod +x "$stub"/*

output=$(
  PATH="$stub:/usr/bin:/bin" \
    MKTEMP_N="$tmpdir/mktemp-n" \
    OMARCHY_DISK_STAT="$stat_file" \
    OMARCHY_DISK_CHUNK_DIR="$tmpdir/chunk" \
    OMARCHY_DISK_STAGE_ONLY=1 \
    "$ROOT/bin/omarchy-disk-speedtest" "$tmpdir/target"
)

printf '%s\n' "$output" | grep -Eq '^(disk TestDisk|disk fakedisk)$' ||
  fail "disk speedtest still names the disk before staging" "$output"

mapfile -t stage_lines < <(printf '%s\n' "$output" | grep '^stage ')
(( ${#stage_lines[@]} >= 2 )) ||
  fail "disk speedtest emits more than one stage sample while writes are in flight" "$output"

for line in "${stage_lines[@]}"; do
  [[ $line =~ ^stage[[:space:]]+[0-9.]+$ ]] ||
    fail "disk speedtest stage lines are 'stage <rate>'" "$line"
done

printf '%s\n' "$output" | grep -q '^read ' &&
  fail "stage-only run does not start the read phase" "$output"
printf '%s\n' "$output" | grep -q '^write ' &&
  fail "stage-only run does not start the write phase" "$output"

# Staging subprocesses must have finished with the script (the poll loop
# cancelled), not been left behind as dd workers.
leftover=$(pgrep -f "$stub/dd" || true)
[[ -z $leftover ]] || fail "disk speedtest does not leave staging dd running" "$leftover"

pass "disk speedtest emits ordered stage rates and stops when staging finishes"

# Run the actual phase function with a synthetic worker and zero measurement
# duration. The worker must observe the transition before doing any I/O.
(
  eval "$(sed -n '/^run_phase() {$/,/^}$/p' "$ROOT/bin/omarchy-disk-speedtest")"
  test_fds=(synthetic)
  worker_pids=()
  phase_seconds=0
  parallel=0
  read_worker() {
    grep -qx 'read 0' "$tmpdir/phase-output" || return 1
    : >"$tmpdir/worker-started"
  }
  device_sectors() { echo 0; }
  alive_workers() { echo 0; }
  # Delay the announcement, so one printed after the launch loses the race
  # to the worker every time.
  echo() {
    [[ $1 != "read 0" ]] || /bin/sleep 0.5
    builtin echo "$@"
  }
  stop_workers() { wait "${worker_pids[@]}"; }
  run_phase read >"$tmpdir/phase-output"
)
[[ -f $tmpdir/worker-started ]] || fail "read phase is announced before its worker starts"
pass "disk speedtest switches the panel before starting read workers"
