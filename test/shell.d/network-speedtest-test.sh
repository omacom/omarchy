#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The measurement is tested with the client, which is packaged on its own. This
# covers the launcher: the client must replace it, so closing the panel ends
# the test, and must be told which process launched it.
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf '#!/bin/bash\necho "args=$* ppid=$PPID parent=$OMARCHY_SPEEDTEST_PARENT_PID"\n' > "$tmp/speedtest"
chmod +x "$tmp/speedtest"
mkdir -p "$tmp/empty-net"
export OMARCHY_SPEEDTEST_BINARY=$tmp/speedtest
export OMARCHY_NET_PATH=$tmp/empty-net
launcher=$ROOT/bin/omarchy-network-speedtest

for args in sideways "down extra"; do
  status=0
  # shellcheck disable=SC2086
  out=$("$launcher" $args 2>&1) || status=$?
  (( status == 2 )) && [[ $out == Usage:* ]] || fail "rejects '$args' without starting a test" "status $status: $out"
  pass "rejects '$args' without starting a test"
done

status=0
out=$(OMARCHY_SPEEDTEST_BINARY=$tmp/missing "$launcher" down 2>&1) || status=$?
(( status == 1 )) && [[ $out == *omarchy-speedtest* ]] || fail "names the package when the client is missing" "status $status: $out"
pass "names the package when the client is missing"

if (( EUID == 0 )); then
  skip "running as root; skipping launcher and mocked sysfs checks because root ignores caller overrides"
  exit 0
fi

out=$(bash -c '"$1" up; echo "caller=$$"' bash "$launcher")
caller=${out##*caller=}
[[ $out == "args=up ppid=$caller parent=$caller"$'\n'* ]] ||
  fail "the client replaces the launcher and knows the panel launched it" "$out"
pass "the client replaces the launcher and knows the panel launched it"

# In-flight Wi-Fi scan abort: only active wireless interfaces with valid names
# are aborted before execing the client, and failures never block or pollute
# stdout/stderr.
net_dir="$tmp/net"
mkdir -p \
  "$net_dir/wlP4p1s0/wireless" \
  "$net_dir/wlan1/wireless" \
  "$net_dir/eth0" \
  "$net_dir/-bad/wireless" \
  "$net_dir/too_long_iface_16/wireless"
printf 'up\n' > "$net_dir/wlP4p1s0/operstate"
printf 'down\n' > "$net_dir/wlan1/operstate"
printf 'up\n' > "$net_dir/eth0/operstate"
printf 'up\n' > "$net_dir/-bad/operstate"
printf 'up\n' > "$net_dir/too_long_iface_16/operstate"

stub_bin="$tmp/bin"
mkdir -p "$stub_bin"
printf '#!/bin/bash\nexit 0\n' > "$stub_bin/iw"
chmod +x "$stub_bin/iw"
cat > "$stub_bin/sudo" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >> "$ABORT_LOG"
exit "${ABORT_RC:-0}"
SH
chmod +x "$stub_bin/sudo"

abort_log="$tmp/abort.log"
: > "$abort_log"
out=$(PATH="$stub_bin:$PATH" OMARCHY_NET_PATH="$net_dir" OMARCHY_IW_BINARY="$stub_bin/iw" \
  ABORT_LOG="$abort_log" bash -c '"$1" down; echo "caller=$$"' bash "$launcher" 2>&1)
caller=${out##*caller=}
[[ $out == "args=down ppid=$caller parent=$caller"$'\n'* ]] ||
  fail "keeps launcher exec semantics when aborting scans" "$out"
got_abort=$(<"$abort_log")
[[ $got_abort == "-n $stub_bin/iw dev wlP4p1s0 scan abort" ]] ||
  fail "aborts scans only on active valid wireless interfaces" "got: $got_abort"
pass "aborts in-flight scans on active wireless interfaces before measuring"

: > "$abort_log"
out=$(PATH="$stub_bin:$PATH" OMARCHY_NET_PATH="$net_dir" OMARCHY_IW_BINARY="$stub_bin/iw" \
  ABORT_LOG="$abort_log" ABORT_RC=254 bash -c '"$1" up; echo "caller=$$"' bash "$launcher" 2>&1)
caller=${out##*caller=}
[[ $out == "args=up ppid=$caller parent=$caller"$'\n'* ]] ||
  fail "continues measuring cleanly when scan abort fails" "$out"
pass "ignores scan abort failures without polluting output"

speed_tr_locale=""
if found_tr=$(locale -a 2>/dev/null | grep -iE '^tr_TR\.utf-?8$' | head -n 1) && [[ -n $found_tr ]]; then
  speed_tr_locale=$found_tr
fi

mkdir -p "$net_dir/wifi0/wireless"
printf 'up\n' > "$net_dir/wifi0/operstate"

check_speed_abort() {
  local loc=$1
  : > "$abort_log"
  LC_ALL="$loc" PATH="$stub_bin:$PATH" OMARCHY_NET_PATH="$net_dir" OMARCHY_IW_BINARY="$stub_bin/iw" \
    ABORT_LOG="$abort_log" bash -c '"$1" down; echo "caller=$$"' bash "$launcher" >/dev/null 2>&1
  got_abort=$(<"$abort_log")
  grep -q "dev wifi0 scan abort" <<<"$got_abort" ||
    fail "aborts scans on wifi0 under LC_ALL=$loc" "got: $got_abort"
  grep -q "dev wlP4p1s0 scan abort" <<<"$got_abort" ||
    fail "aborts scans on wlP4p1s0 under LC_ALL=$loc" "got: $got_abort"
}

check_speed_abort C
pass "aborts scans on wifi interfaces containing 'i' in C locale"

if [[ -n $speed_tr_locale ]]; then
  check_speed_abort "$speed_tr_locale"
  pass "aborts scans on wifi interfaces containing 'i' in Turkish locale"
else
  skip "tr_TR.UTF-8 unavailable; skipping Turkish wifi interface scan-abort test"
fi
