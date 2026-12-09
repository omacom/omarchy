#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# sudo's PAM stack has to read, top to bottom:
#
#   the sudo dialog's three lines, which only act when sudo has no terminal
#   the clamshell gate, whose success=1 skips exactly the line after it
#   pam_fprintd.so, or the FIDO2 key's line
#
# A fingerprint wait or a key's touch cue above the dialog's lines takes over a
# sudo with no terminal, where neither can be seen. So whichever setup runs
# last leaves that order, running either twice changes nothing, and a stack that
# already has the hardware lines above the dialog's is put right.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin" "$test_tmp/pam"

pam_sudo="$test_tmp/pam/sudo"
pam_polkit="$test_tmp/pam/polkit-1"

# Everything the setups ask root for, run as this user against the fixtures.
cat >"$test_tmp/bin/sudo" <<'SH'
#!/bin/bash
exec "$@"
SH
chmod +x "$test_tmp/bin/sudo"

dialog_lines=(
  'auth      sufficient                    pam_exec.so quiet stdout seteuid /usr/bin/omarchy-sudo-dialog-auth'
  'auth      [success=1 default=ignore]    pam_exec.so quiet /usr/bin/test ! -x /usr/bin/omarchy-sudo-dialog-auth'
  'auth      [success=ignore default=die]  pam_exec.so quiet seteuid /usr/bin/omarchy-sudo-dialog-auth refused'
)
gate_line='auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed'
fprintd_line='auth      sufficient pam_fprintd.so'
u2f_line='auth    sufficient pam_u2f.so cue authfile=/etc/fido2/fido2'
stock_line=$'auth\t\tinclude\t\tsystem-auth'

# A copy of a script with /etc/pam.d pointed at the fixtures.
fixture_copy() {
  sed -e "s|/etc/pam.d/|$test_tmp/pam/|g" "$1" >"$2"
}

fixture_copy "$ROOT/bin/omarchy-apply-fingerprint-pam" "$test_tmp/fingerprint-pam.sh"

# The FIDO2 setup is a whole enrollment, so take just its PAM step.
fixture_copy "$ROOT/bin/omarchy-security-fido2" "$test_tmp/fido2.sh"
sed -n '/^setup_pam_config() {/,/^}$/p' "$test_tmp/fido2.sh" >"$test_tmp/fido2-pam.sh"
printf 'setup_pam_config\n' >>"$test_tmp/fido2-pam.sh"

# The stock sudo stack, plus whatever auth lines the case starts with.
reset_pam() {
  printf '%s\n' '#%PAM-1.0' "$@" "$stock_line" \
    $'account\t\tinclude\t\tsystem-auth' \
    $'password\tinclude\t\tsystem-auth' \
    $'session\t\tinclude\t\tsystem-auth' >"$pam_sudo"
  printf '%s\n' 'auth      include system-auth' >"$pam_polkit"
}

run_setup() {
  PATH="$test_tmp/bin:$PATH" bash "$1" >"$test_tmp/output" 2>&1 || {
    cat "$test_tmp/output" >&2
    fail "$2 ran" "$(cat "$test_tmp/output")"
  }
}

# Every auth line in the fixture, compared as a whole: a duplicated line would
# not match, and neither would one in the wrong place.
expect_pam() {
  local description=$1 actual expected
  shift
  expected=$(printf '%s\n' "$@")
  actual=$(grep -E '^auth[[:space:]]' "$pam_sudo")
  [[ $actual == "$expected" ]] || fail "$description" "expected:
$expected
got:
$actual"
}

# On a stock stack the fingerprint lines go first, as before.
reset_pam
run_setup "$test_tmp/fingerprint-pam.sh" "the fingerprint setup"
expect_pam "the fingerprint setup puts its lines first on a stock stack" "$gate_line" "$fprintd_line" "$stock_line"
pass "the fingerprint setup puts its lines first on a stock stack"

reset_pam
run_setup "$test_tmp/fingerprint-pam.sh" "the fingerprint setup"
run_setup "$test_tmp/fingerprint-pam.sh" "the fingerprint setup again"
expect_pam "the fingerprint setup keeps one gate and one fingerprint line" "$gate_line" "$fprintd_line" "$stock_line"
pass "the fingerprint setup leaves a stack it already set up alone"

# Set up after the dialog, the fingerprint lines go below the dialog's.
reset_pam "${dialog_lines[@]}"
run_setup "$test_tmp/fingerprint-pam.sh" "the fingerprint setup"
expect_pam "the fingerprint setup goes below the sudo dialog's lines" \
  "${dialog_lines[@]}" "$gate_line" "$fprintd_line" "$stock_line"

run_setup "$test_tmp/fingerprint-pam.sh" "the fingerprint setup again"
expect_pam "the fingerprint setup keeps the gate directly above pam_fprintd" \
  "${dialog_lines[@]}" "$gate_line" "$fprintd_line" "$stock_line"
pass "the fingerprint setup goes below the sudo dialog's lines, once"

# A stack an earlier version left the wrong way round is moved back below.
reset_pam "$gate_line" "$fprintd_line" "${dialog_lines[@]}"
run_setup "$test_tmp/fingerprint-pam.sh" "the fingerprint setup"
expect_pam "the fingerprint setup moves its lines below the dialog's" \
  "${dialog_lines[@]}" "$gate_line" "$fprintd_line" "$stock_line"
pass "the fingerprint setup moves fingerprint authentication below the sudo dialog"

# Likewise for the key's line.
reset_pam
run_setup "$test_tmp/fido2-pam.sh" "the FIDO2 PAM step"
expect_pam "the FIDO2 setup puts its line first on a stock stack" "$u2f_line" "$stock_line"
pass "the FIDO2 setup puts its line first on a stock stack"

reset_pam "${dialog_lines[@]}"
run_setup "$test_tmp/fido2-pam.sh" "the FIDO2 PAM step"
expect_pam "the FIDO2 setup goes below the sudo dialog's lines" "${dialog_lines[@]}" "$u2f_line" "$stock_line"
run_setup "$test_tmp/fido2-pam.sh" "the FIDO2 PAM step"
expect_pam "the FIDO2 setup keeps one line" "${dialog_lines[@]}" "$u2f_line" "$stock_line"
pass "the FIDO2 setup goes below the sudo dialog's lines, once"

reset_pam "$u2f_line" "${dialog_lines[@]}"
run_setup "$test_tmp/fido2-pam.sh" "the FIDO2 PAM step"
expect_pam "the FIDO2 setup moves its line below the dialog's" "${dialog_lines[@]}" "$u2f_line" "$stock_line"
pass "the FIDO2 setup moves the key's line below the sudo dialog"

# Both kinds of hardware authentication, whichever ran last: the gate stays
# directly above pam_fprintd, since success=1 skips exactly one line.
reset_pam "${dialog_lines[@]}"
run_setup "$test_tmp/fido2-pam.sh" "the FIDO2 PAM step"
run_setup "$test_tmp/fingerprint-pam.sh" "the fingerprint setup"
expect_pam "the fingerprint setup keeps its gate above pam_fprintd with a key set up too" \
  "${dialog_lines[@]}" "$gate_line" "$fprintd_line" "$u2f_line" "$stock_line"
pass "both setups leave one gate directly above pam_fprintd"
