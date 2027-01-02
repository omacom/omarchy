#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

stub_dir=$(mktemp -d)
trap 'rm -rf "$stub_dir"' EXIT

cat >"$stub_dir/ufw" <<'STUB'
#!/bin/bash
printf 'ufw %s\n' "$*" >>"$TEST_LOG"
if [[ ${TEST_REQUIRE_OFFLINE:-1} == "1" ]] && ! grep -qx 'ENABLED=no' "$TEST_UFW_CONFIG"; then
  echo 'attempted ufw rule change while ENABLED!=no' >&2
  exit 90
fi
case ${1:-} in
  default|allow|limit) ;;
  *) echo "unexpected ufw command: $*" >&2; exit 91 ;;
esac
STUB

cat >"$stub_dir/ufw-docker" <<'STUB'
#!/bin/bash
set -euo pipefail
PATH="/bin:/usr/bin:/sbin:/usr/sbin:/snap/bin/"
printf 'ufw-docker %s\n' "$*" >>"$TEST_LOG"
if ! ufw status 2>/dev/null | grep -Fq 'Status: active'; then
  echo 'inactive' >&2
  exit 1
fi
STUB

cat >"$stub_dir/systemctl" <<'STUB'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$TEST_LOG"
case $* in
  "enable ufw") exit 0 ;;
  "is-enabled --quiet sshd.service") [[ ${TEST_SSHD_SERVICE_ENABLED:-no} == "yes" ]] ;;
  "is-enabled --quiet sshd.socket") [[ ${TEST_SSHD_SOCKET_ENABLED:-no} == "yes" ]] ;;
  "is-active sshd.service"|"is-active --quiet sshd.service")
    if [[ ${TEST_IN_CHROOT:-no} == "yes" ]]; then
      echo "Running in chroot, ignoring command 'is-active'" >&2
      exit 0
    fi
    if [[ ${TEST_SSHD_SERVICE_ACTIVE:-no} == "yes" ]]; then
      [[ $* == *--quiet* ]] || echo "active"
      exit 0
    fi
    [[ $* == *--quiet* ]] || echo "inactive"
    exit 3
    ;;
  "is-active sshd.socket"|"is-active --quiet sshd.socket")
    if [[ ${TEST_IN_CHROOT:-no} == "yes" ]]; then
      echo "Running in chroot, ignoring command 'is-active'" >&2
      exit 0
    fi
    if [[ ${TEST_SSHD_SOCKET_ACTIVE:-no} == "yes" ]]; then
      [[ $* == *--quiet* ]] || echo "active"
      exit 0
    fi
    [[ $* == *--quiet* ]] || echo "inactive"
    exit 3
    ;;
  *) echo "unexpected systemctl command: $*" >&2; exit 92 ;;
esac
STUB

chmod +x "$stub_dir/ufw" "$stub_dir/ufw-docker" "$stub_dir/systemctl"

export TEST_LOG="$stub_dir/firewall.log"
export TEST_UFW_DIR="$stub_dir/etc-ufw"
export TEST_UFW_CONFIG="$TEST_UFW_DIR/ufw.conf"
export OMARCHY_FIREWALL_STAMP="$stub_dir/firewall-rules-version"

mkdir -p "$TEST_UFW_DIR"
sed "s#/etc/ufw#$TEST_UFW_DIR#g" "$ROOT/install/config/firewall.sh" >"$stub_dir/firewall.sh"

reset_ufw_state() {
  local enabled="${1:-no}"
  rm -f "$OMARCHY_FIREWALL_STAMP" "$TEST_UFW_DIR/user.rules" "$TEST_UFW_DIR/user6.rules"
  printf '# preserved comment\nENABLED=%s\nLOGLEVEL=low\n' "$enabled" >"$TEST_UFW_CONFIG"
}

run_config() {
  : >"$TEST_LOG"
  env PATH="$stub_dir:$PATH" "$@" bash -euo pipefail -c 'source "$1"' bash "$stub_dir/firewall.sh"
}

# Fresh install without sshd enabled or active must not open SSH, including in
# arch-chroot where systemd exits 0 with empty stdout for online-only verbs.
for mode in "TEST_IN_CHROOT=no" "TEST_IN_CHROOT=yes"; do
  reset_ufw_state no
  run_config "$mode" || fail "fresh firewall setup without sshd succeeds ($mode)"
  grep -qx 'ufw default deny incoming' "$TEST_LOG" || fail "fresh firewall setup denies incoming by default ($mode)"
  grep -qx 'ufw-docker install' "$TEST_LOG" || fail "fresh firewall setup installs ufw-docker rules ($mode)"
  grep -qx 'systemctl enable ufw' "$TEST_LOG" || fail "fresh firewall setup enables ufw ($mode)"
  grep -qx 'ENABLED=yes' "$TEST_UFW_CONFIG" || fail "fresh firewall setup enables ufw in ufw.conf ($mode)"
  if grep -qE '^ufw (allow|limit) (ssh|22)' "$TEST_LOG"; then
    fail "firewall setup without sshd must not open SSH ($mode)" "$(cat "$TEST_LOG")"
  fi
  pass "firewall opens no SSH port when sshd is disabled and inactive ($mode)"
done

# Enabled sshd.service or sshd.socket (including in chroot), or an active sshd
# unit on an un-armed host, gets TCP-only rate-limited SSH before ENABLED=yes.
for scenario in \
  "TEST_IN_CHROOT=yes TEST_SSHD_SERVICE_ENABLED=yes" \
  "TEST_IN_CHROOT=yes TEST_SSHD_SOCKET_ENABLED=yes" \
  "TEST_SSHD_SERVICE_ACTIVE=yes" \
  "TEST_SSHD_SOCKET_ACTIVE=yes"; do
  reset_ufw_state no
  read -r -a env_args <<<"$scenario"
  run_config "${env_args[@]}" || fail "firewall setup succeeds with $scenario"
  grep -qx 'ufw limit 22/tcp comment allow-sshd' "$TEST_LOG" ||
    fail "firewall rate-limits 22/tcp when $scenario" "$(cat "$TEST_LOG")"
  if grep -qE '^ufw (allow|limit) ssh\b' "$TEST_LOG"; then
    fail "firewall must use 22/tcp rather than bare ssh (which opens 22/udp)" "$(cat "$TEST_LOG")"
  fi
  grep -qx 'ENABLED=yes' "$TEST_UFW_CONFIG" || fail "firewall enables ufw.conf after SSH rule ($scenario)"
  pass "firewall rate-limits 22/tcp offline when $scenario"
done

# Pre-baked image: rules baked in chroot with sshd disabled and ENABLED=no,
# then a later install step enables sshd and re-runs firewall.sh with the stamp
# already set.
reset_ufw_state no
run_config TEST_IN_CHROOT=yes OMARCHY_FIREWALL_RULES_ONLY=1 || fail "image-bake firewall setup succeeds"
grep -qx 'ufw default deny incoming' "$TEST_LOG" || fail "image bake writes base firewall rules"
grep -qx 'ENABLED=no' "$TEST_UFW_CONFIG" || fail "image bake leaves ENABLED=no"
if grep -q '^systemctl enable ufw$' "$TEST_LOG"; then
  fail "image bake must not enable ufw" "$(cat "$TEST_LOG")"
fi
if grep -qE '^ufw (allow|limit) (ssh|22)' "$TEST_LOG"; then
  fail "image bake without sshd must not open SSH" "$(cat "$TEST_LOG")"
fi

run_config TEST_IN_CHROOT=yes TEST_SSHD_SERVICE_ENABLED=yes || fail "post-bake install with sshd enabled succeeds offline"
if grep -qE '^(ufw default|ufw-docker )' "$TEST_LOG"; then
  fail "post-bake run must skip already-stamped base rules" "$(cat "$TEST_LOG")"
fi
grep -qx 'ufw limit 22/tcp comment allow-sshd' "$TEST_LOG" ||
  fail "post-bake run must still rate-limit 22/tcp when sshd was enabled after baking" "$(cat "$TEST_LOG")"
grep -qx 'ENABLED=yes' "$TEST_UFW_CONFIG" || fail "post-bake run enables ufw in ufw.conf"
grep -qx 'systemctl enable ufw' "$TEST_LOG" || fail "post-bake run enables ufw service"
pass "pre-baked image that later enables sshd still opens rate-limited 22/tcp offline"

# Live upgrade (e.g. omarchy-upgrade-to-quattro) on an already-enabled firewall
# must not add an Anywhere SSH rule, preserving subnet-restricted and VPN-only
# SSH policies.
reset_ufw_state yes
run_config TEST_REQUIRE_OFFLINE=0 TEST_SSHD_SERVICE_ENABLED=yes TEST_SSHD_SERVICE_ACTIVE=yes ||
  fail "live upgrade on an already-enabled firewall succeeds"
if grep -qE '^ufw (allow|limit) (ssh|22)' "$TEST_LOG"; then
  fail "live upgrade with ENABLED=yes must not broaden SSH access" "$(cat "$TEST_LOG")"
fi
pass "already-enabled firewall preserves existing SSH policy on live upgrade"

# A pre-existing inbound TCP port 22 rule (e.g. subnet-restricted IPv4/IPv6 or
# VPN-interface rule configured before UFW is enabled) must not be broadened.
while read -r rules_file rule; do
  reset_ufw_state no
  printf '### tuple ### %s\n' "$rule" >"$TEST_UFW_DIR/$rules_file"
  run_config TEST_IN_CHROOT=yes TEST_SSHD_SERVICE_ENABLED=yes ||
    fail "firewall setup with pre-existing $rules_file SSH rule succeeds"
  if grep -qE '^ufw (allow|limit) (ssh|22)' "$TEST_LOG"; then
    fail "pre-existing inbound SSH rule in $rules_file must not be broadened" "$(cat "$TEST_LOG")"
  fi
  pass "preserved $rules_file rule $rule"
done <<'RULES'
user.rules allow tcp 22 0.0.0.0/0 any 192.168.1.0/24 in
user6.rules allow tcp 22 ::/0 any fd00::/8 in_tailscale0
user.rules allow tcp 20:25,80 0.0.0.0/0 any 192.168.1.0/24 in
user.rules allow tcp 22 0.0.0.0/0 any 0.0.0.0/0 SSH - in_tailscale0 comment=76706e
user.rules allow any any 0.0.0.0/0 any 0.0.0.0/0 in_tailscale0
RULES

# Unrelated port 2222 or outbound port 22 rules must not suppress opening SSH.
reset_ufw_state no
cat >"$TEST_UFW_DIR/user.rules" <<'RULES'
### tuple ### allow tcp 2222 0.0.0.0/0 any 0.0.0.0/0 in
### tuple ### allow tcp 22 0.0.0.0/0 any 0.0.0.0/0 out
### tuple ### allow udp 22 0.0.0.0/0 any 0.0.0.0/0 in
### tuple ### route:allow tcp 22 0.0.0.0/0 any 0.0.0.0/0 in
### tuple ### allow tcp 23:25 0.0.0.0/0 any 0.0.0.0/0 in
RULES
run_config TEST_IN_CHROOT=yes TEST_SSHD_SERVICE_ENABLED=yes ||
  fail "firewall setup with unrelated rules succeeds"
grep -qx 'ufw limit 22/tcp comment allow-sshd' "$TEST_LOG" ||
  fail "outbound or non-TCP/non-22 rules must not suppress rate-limiting 22/tcp" "$(cat "$TEST_LOG")"
pass "outbound or non-22/tcp rules do not suppress opening inbound SSH"
