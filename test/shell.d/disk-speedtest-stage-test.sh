#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Drive the panel's real line handler and evaluate its real dial-liveness
# bindings against the resulting state, so a staging sample must reach the
# write dial as live input. Fails if updateLine stops feeding staging rates
# to the write dial or the rightLive binding stops covering the stage phase.
if command -v node >/dev/null 2>&1; then
  PANEL="$ROOT/shell/plugins/panels/disk-speedtest/Panel.qml" node <<'JS' || fail "disk speedtest panel keeps the write dial live while staging"
const assert = require("assert")
const source = require("fs").readFileSync(process.env.PANEL, "utf8")
const fn = source.match(/^  function updateLine\(line\) \{\n[\s\S]*?^  \}$/m)[0]
const overlay = source.match(/^  SpeedTestOverlay \{[\s\S]*?^  \}$/m)[0]
const leftLive = overlay.match(/^    leftLive: (.+)$/m)[1]
const rightLive = overlay.match(/^    rightLive: (.+)$/m)[1]

const panel = new Function(`
  let phase = "", diskName = "", writeMBps = "", readMBps = ""
  ${fn}
  const root = {
    running: true,
    get phase() { return phase },
    get writeMBps() { return writeMBps },
    get readMBps() { return readMBps },
  }
  return line => {
    updateLine(line)
    return { phase, writeMBps, readMBps, leftLive: (${leftLive}), rightLive: (${rightLive}) }
  }`)()

assert.deepStrictEqual(panel("stage 850"), { phase: "stage", writeMBps: "850", readMBps: "", leftLive: false, rightLive: true })
assert.deepStrictEqual(panel("read 0"), { phase: "read", writeMBps: "", readMBps: "0", leftLive: true, rightLive: false })
assert.deepStrictEqual(panel("write 900"), { phase: "write", writeMBps: "900", readMBps: "0", leftLive: false, rightLive: true })
JS
  pass "disk speedtest panel keeps the write dial live while staging"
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
  exec sleep "${DD_STAGE_SLEEP:-2}"
fi
exit 0
SH
cat >"$stub/sleep" <<SH
#!/bin/bash
while ! mkdir "$tmpdir/stat.lock" 2>/dev/null; do
  /bin/sleep 0.01
done
n=\$(<"$tmpdir/sectors")
n=\$((n + 2048))
printf '%s\n' "\$n" >"$tmpdir/sectors.tmp.\$\$"
mv "$tmpdir/sectors.tmp.\$\$" "$tmpdir/sectors"
printf '0 0 0 0 0 0 %s 0 0 0 0\n' "\$n" >"$stat_file.tmp.\$\$"
mv "$stat_file.tmp.\$\$" "$stat_file"
rmdir "$tmpdir/stat.lock" 2>/dev/null || true
exec /bin/sleep "\$@"
SH
chmod +x "$stub"/*

# The script needs bash 4+ FD syntax; run it with the same bash that runs the
# test so the suite works wherever a suitable bash is first in PATH.
speedtest_env() {
  env \
    PATH="$stub:$(dirname -- "$BASH"):/usr/bin:/bin" \
    MKTEMP_N="$tmpdir/mktemp-n" \
    OMARCHY_DISK_STAT="$stat_file" \
    OMARCHY_DISK_CHUNK_DIR="$tmpdir/chunk" \
    "$@"
}

output=$(
  speedtest_env DD_STAGE_SLEEP=3 OMARCHY_DISK_STAGE_ONLY=1 \
    "$BASH" "$ROOT/bin/omarchy-disk-speedtest" "$tmpdir/target"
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

# Dismissal (SIGTERM, like the panel tearing down its Process) must kill the
# in-flight stager. This only works while the stager is tracked in
# worker_pids, so removing that tracking fails here with an orphaned dd.
term_out="$tmpdir/term-output"
env \
  PATH="$stub:$(dirname -- "$BASH"):/usr/bin:/bin" \
  MKTEMP_N="$tmpdir/mktemp-n" \
  OMARCHY_DISK_STAT="$stat_file" \
  OMARCHY_DISK_CHUNK_DIR="$tmpdir/chunk" \
  DD_STAGE_SLEEP=30 \
  OMARCHY_DISK_STAGE_ONLY=1 \
  "$BASH" "$ROOT/bin/omarchy-disk-speedtest" "$tmpdir/target" >"$term_out" 2>&1 &
speedtest_pid=$!
staging_started=0
for _ in $(seq 1 100); do
  if grep -q '^stage ' "$term_out"; then staging_started=1; break; fi
  /bin/sleep 0.1
done
(( staging_started )) || fail "disk speedtest never reports staging throughput" "$(cat "$term_out")"

kill -TERM "$speedtest_pid"
wait "$speedtest_pid" 2>/dev/null || true

leftover=""
for _ in $(seq 1 50); do
  leftover=$(pgrep -f "$stub/dd" || true)
  [[ -z $leftover ]] && break
  /bin/sleep 0.1
done
[[ -z $leftover ]] || fail "disk speedtest does not kill the tracked stager on dismissal" "$leftover"
pass "disk speedtest kills the in-flight stager when dismissed"

# Run the actual phase function with a synthetic worker and zero measurement
# duration. The worker waits until the parent has moved on to measuring, then
# records whether the phase line was already announced: an announcement that
# comes after the worker launch (the parent is blocked in device_sectors, so
# no scheduling race can hide it) fails the test.
(
  eval "$(sed -n '/^run_phase() {$/,/^}$/p' "$ROOT/bin/omarchy-disk-speedtest")"
  test_fds=(synthetic)
  worker_pids=()
  phase_seconds=0
  parallel=0
  read_worker() {
    for _ in $(seq 1 100); do
      [[ -e $tmpdir/parent-measuring ]] && break
      /bin/sleep 0.05
    done
    local waited=1
    for _ in $(seq 1 100); do
      if grep -qx 'read 0' "$tmpdir/phase-output"; then waited=0; break; fi
      /bin/sleep 0.05
    done
    printf '%s\n' "$waited" >"$tmpdir/worker-waited"
    : >"$tmpdir/worker-started"
  }
  device_sectors() {
    : >"$tmpdir/parent-measuring"
    # Wait far longer than the worker's check window, so a late announcement
    # cannot slip in after the worker has already given up.
    for _ in $(seq 1 600); do
      [[ -e $tmpdir/worker-started ]] && break
      /bin/sleep 0.05
    done
    echo 0
  }
  alive_workers() { echo 0; }
  stop_workers() { wait "${worker_pids[@]}"; }
  run_phase read >"$tmpdir/phase-output"
)
[[ -f $tmpdir/worker-started ]] || fail "read phase worker never ran"
[[ $(<"$tmpdir/worker-waited") == 0 ]] ||
  fail "read phase is announced only after its worker starts"
pass "disk speedtest switches the panel before starting read workers"
