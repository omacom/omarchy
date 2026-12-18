#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
ufw_log="$test_tmp/ufw.log"
ufw_docker_log="$test_tmp/ufw-docker.log"
stamp="$test_tmp/firewall-rules-version"
mkdir -p "$mock_bin"

cat >"$mock_bin/ufw" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$MOCK_UFW_LOG"
SH

cat >"$mock_bin/ufw-docker" <<'SH'
#!/bin/bash
PATH="/usr/bin:/bin"
printf '%s\n' "$*" >>"$MOCK_UFW_DOCKER_LOG"
SH
chmod +x "$mock_bin/ufw" "$mock_bin/ufw-docker"

run_firewall() {
  : >"$ufw_log"
  : >"$ufw_docker_log"
  PATH="$mock_bin:$PATH" \
    MOCK_UFW_LOG="$ufw_log" \
    MOCK_UFW_DOCKER_LOG="$ufw_docker_log" \
    OMARCHY_FIREWALL_STAMP="$stamp" \
    OMARCHY_FIREWALL_RULES_ONLY=1 \
    bash -euo pipefail -c 'source "$1"' bash "$ROOT/install/config/firewall.sh"
}

# 1. Fresh install writes default policies, LocalSend, scoped Docker DNS rules, and stamp 2.
rm -f "$stamp"
run_firewall

grep -Fqx "default deny incoming" "$ufw_log" || fail "fresh install denies incoming by default"
grep -Fqx "default allow outgoing" "$ufw_log" || fail "fresh install allows outgoing by default"
grep -Fqx "allow 53317/udp" "$ufw_log" || fail "fresh install allows LocalSend UDP"
grep -Fqx "allow 53317/tcp" "$ufw_log" || fail "fresh install allows LocalSend TCP"
grep -Fqx "allow in on docker0 proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment allow-docker-dns" "$ufw_log" ||
  fail "fresh install scopes docker0 DNS rule"
grep -Fqx "allow in on br-+ proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment allow-docker-dns" "$ufw_log" ||
  fail "fresh install scopes br-+ 172.16.0.0/12 DNS rule"
grep -Fqx "allow in on br-+ proto udp from 192.168.0.0/16 to 172.17.0.1 port 53 comment allow-docker-dns" "$ufw_log" ||
  fail "fresh install scopes br-+ 192.168.0.0/16 DNS rule"
if grep -Fq "allow in proto udp" "$ufw_log"; then
  fail "fresh install does not add unscoped Docker DNS rules"
fi
grep -Fqx "install" "$ufw_docker_log" || fail "fresh install runs ufw-docker install"
[[ $(<"$stamp") == "2" ]] || fail "fresh install writes firewall stamp 2"
pass "fresh firewall install applies interface-scoped Docker DNS rules and writes stamp 2"

# 2. Upgrading from v1 deletes both legacy broad rules and adds scoped rules without re-adding 53317 or resetting policies.
printf '1\n' >"$stamp"
run_firewall

grep -Fqx -- "--force delete allow in proto udp from 172.16.0.0/12 to 172.17.0.1 port 53" "$ufw_log" ||
  fail "v1 upgrade deletes legacy 172.16.0.0/12 Docker DNS rule"
grep -Fqx -- "--force delete allow in proto udp from 192.168.0.0/16 to 172.17.0.1 port 53" "$ufw_log" ||
  fail "v1 upgrade deletes legacy 192.168.0.0/16 Docker DNS rule"
grep -Fqx "allow in on docker0 proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment allow-docker-dns" "$ufw_log" ||
  fail "v1 upgrade adds scoped docker0 DNS rule"
grep -Fqx "allow in on br-+ proto udp from 172.16.0.0/12 to 172.17.0.1 port 53 comment allow-docker-dns" "$ufw_log" ||
  fail "v1 upgrade adds scoped br-+ 172.16.0.0/12 DNS rule"
grep -Fqx "allow in on br-+ proto udp from 192.168.0.0/16 to 172.17.0.1 port 53 comment allow-docker-dns" "$ufw_log" ||
  fail "v1 upgrade adds scoped br-+ 192.168.0.0/16 DNS rule"
if grep -Eq '^(default |allow 53317/)' "$ufw_log"; then
  fail "v1 upgrade does not reset default policies or re-open LocalSend 53317"
fi
[[ ! -s $ufw_docker_log ]] || fail "v1 upgrade does not rerun ufw-docker install"
[[ $(<"$stamp") == "2" ]] || fail "v1 upgrade advances firewall stamp to 2"
pass "v1 to v2 upgrade replaces legacy Docker DNS rules without touching LocalSend or policies"

# 3. Rerunning at v2 is a complete no-op.
run_firewall
[[ ! -s $ufw_log && ! -s $ufw_docker_log ]] || fail "v2 rerun executes no firewall commands"
pass "v2 firewall stamp is idempotent"
