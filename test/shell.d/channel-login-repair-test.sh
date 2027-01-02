#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin" "$test_tmp/splash"
calls="$test_tmp/calls"
pam="$test_tmp/omarchy-login"

cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"${CALLS:?}"
if [[ $1 == "is-enabled" ]]; then
  [[ ${GREETD_ENABLED:-} == "1" ]]
  exit
fi
exit 0
SH
cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
[[ ${SDDM_INSTALLED:-} == "1" ]]
SH
cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash
exec "$@"
SH
chmod +x "$stub_bin"/* "$ROOT/bin/omarchy-channel-login-repair"

run_repair() {
  : >"$calls"
  PATH="$stub_bin:$PATH" CALLS="$calls" \
    OMARCHY_LOGIN_PAM="$pam" OMARCHY_LOGIN_SPLASH="$test_tmp/splash" \
    GREETD_ENABLED="${GREETD_ENABLED:-}" SDDM_INSTALLED="${SDDM_INSTALLED:-}" \
    "$ROOT/bin/omarchy-channel-login-repair"
}

GREETD_ENABLED=0 SDDM_INSTALLED=1 run_repair
grep -q 'disable greetd' "$calls" && fail "the repair switched login when greetd was not enabled" "$(cat "$calls")"
pass "the repair leaves login alone when greetd is not enabled"

: >"$pam"
GREETD_ENABLED=1 SDDM_INSTALLED=1 run_repair
grep -q 'disable greetd' "$calls" && fail "the repair switched login while greetd's files were present" "$(cat "$calls")"
pass "the repair leaves login alone when greetd's files are present"

rm -f "$pam"
GREETD_ENABLED=1 SDDM_INSTALLED=0 run_repair
grep -q 'enable sddm' "$calls" && fail "the repair enabled SDDM when it was not installed" "$(cat "$calls")"
pass "the repair leaves login alone when SDDM is not installed"

GREETD_ENABLED=1 SDDM_INSTALLED=1 run_repair
grep -q 'systemctl disable greetd.service' "$calls" || fail "the repair did not disable greetd" "$(cat "$calls")"
grep -q 'systemctl enable sddm.service' "$calls" || fail "the repair did not restore SDDM" "$(cat "$calls")"
pass "the repair restores SDDM when greetd is enabled without its login files"
