#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
for cmd in ufw ufw-docker systemctl; do
  printf '#!/bin/bash\necho "unexpected call to %s: $*" >&2\nexit 99\n' "$cmd" >"$stub_bin/$cmd"
  chmod 755 "$stub_bin/$cmd"
done

rules_version=$(sed -n 's/^FIREWALL_RULES_VERSION="\(.*\)"$/\1/p' "$ROOT/install/config/firewall.sh")
stamp="$test_tmp/firewall-rules-version"
printf '%s\n' "$rules_version" >"$stamp"

run_firewall() {
  PATH="$stub_bin:$PATH" \
  OMARCHY_FIREWALL_STAMP="$stamp" \
  OMARCHY_UFW_SYSCTL="$1" \
  OMARCHY_FIREWALL_RULES_ONLY=1 \
    bash -euo pipefail "$ROOT/install/config/firewall.sh"
}

ufw_sysctl="$test_tmp/sysctl.conf"
cat >"$ufw_sysctl" <<'CONF'
net/ipv4/conf/default/rp_filter=1
net/ipv4/conf/all/rp_filter=1
net/ipv4/conf/default/accept_redirects=0
CONF

run_firewall "$ufw_sysctl"
grep -qxF "#net/ipv4/conf/default/rp_filter=1" "$ufw_sysctl" || fail "comments out default rp_filter=1"
grep -qxF "#net/ipv4/conf/all/rp_filter=1" "$ufw_sysctl" || fail "comments out all rp_filter=1"
grep -qxF "net/ipv4/conf/default/accept_redirects=0" "$ufw_sysctl" || fail "preserves other sysctls"
pass "firewall setup disables UFW stock strict rp_filter overrides while keeping other sysctls"

before=$(cat "$ufw_sysctl")
run_firewall "$ufw_sysctl"
[[ $(cat "$ufw_sysctl") == "$before" ]] || fail "idempotent on already-commented config"
pass "firewall setup is idempotent on /etc/ufw/sysctl.conf"

mixed="$test_tmp/mixed.conf"
printf 'net/ipv4/conf/default/rp_filter=1\nnet/ipv4/conf/all/rp_filter=2\nnet/ipv4/conf/all/rp_filter = 1\n' >"$mixed"
run_firewall "$mixed"
grep -qxF "#net/ipv4/conf/default/rp_filter=1" "$mixed" || fail "comments out exact stock line"
grep -qxF "net/ipv4/conf/all/rp_filter=2" "$mixed" || fail "preserves custom value"
grep -qxF "net/ipv4/conf/all/rp_filter = 1" "$mixed" || fail "preserves custom spacing"
pass "firewall setup touches only exact stock rp_filter=1 lines"

target="$test_tmp/target.conf"
printf 'net/ipv4/conf/all/rp_filter=1\n' >"$target"
ln -s "$target" "$test_tmp/link.conf"
run_firewall "$test_tmp/link.conf"
[[ -L $test_tmp/link.conf ]] || fail "preserves symlink"
grep -qxF "net/ipv4/conf/all/rp_filter=1" "$target" || fail "does not mutate symlink target"
pass "firewall setup leaves symlinked /etc/ufw/sysctl.conf untouched"
