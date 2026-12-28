#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The fingerprint setup's PAM step and the FIDO2 setup command each create
# /etc/pam.d/polkit-1 from scratch when the file does not already exist -- which is the normal case on
# Arch, where the polkit package ships its PAM stack in /usr/lib/pam.d/polkit-1
# and /etc/pam.d/polkit-1 is absent. A hand-rolled stack that lists pam_unix
# directly instead of `include system-auth` silently drops pam_faillock, so
# polkit prompts would have no brute-force lockout and their failures would not
# count toward the shared tally. Assert the created stack defers to system-auth.

for setup in omarchy-apply-fingerprint-pam omarchy-security-fido2; do
  script="$ROOT/bin/$setup"

  # Pull the here-doc body the setup writes to /etc/pam.d/polkit-1.
  body=$(sed -n "/tee \/etc\/pam.d\/polkit-1/,/^EOF\$/p" "$script")

  [[ -n $body ]] || fail "$setup writes a polkit-1 stack"

  for phase in auth account password session; do
    grep -qE "^${phase}[[:space:]]+include[[:space:]]+system-auth" <<<"$body" ||
      fail "$setup polkit-1 $phase defers to system-auth (keeps faillock)" "$body"
  done

  ! grep -qE "^(account|password|session)[[:space:]]+required[[:space:]]+pam_unix" <<<"$body" ||
    fail "$setup polkit-1 does not hand-roll a bare pam_unix stack" "$body"

  pass "$setup creates a polkit-1 stack that includes system-auth"
done

# omarchy-apply-fingerprint-pam must match active auth rules (including -auth),
# never comments, so the clamshell gate always lands immediately above the real
# pam_fprintd rule.
pam_tmp=$(mktemp -d)
trap 'rm -rf "$pam_tmp"' EXIT
mkdir -p "$pam_tmp/bin" "$pam_tmp/etc/pam.d"
sed "s|/etc/pam.d/|$pam_tmp/etc/pam.d/|g" "$ROOT/bin/omarchy-apply-fingerprint-pam" >"$pam_tmp/apply.sh"
cat >"$pam_tmp/bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
chmod +x "$pam_tmp/apply.sh" "$pam_tmp/bin/sudo"

cat >"$pam_tmp/etc/pam.d/sudo" <<'EOF'
#%PAM-1.0
# auth sufficient pam_fprintd.so
auth include system-auth
EOF
cat >"$pam_tmp/etc/pam.d/polkit-1" <<'EOF'
#%PAM-1.0
# Touch ID uses pam_fprintd.so when enrolled.
-auth      sufficient   pam_fprintd.so
auth       include      system-auth
EOF

PATH="$pam_tmp/bin:$PATH" bash "$pam_tmp/apply.sh" >/dev/null

# Commented-out sudo line: real pam_fprintd.so is added and gated immediately above it.
[[ $(sed -n '1,2p' "$pam_tmp/etc/pam.d/sudo") == $'auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed\nauth      sufficient pam_fprintd.so' ]] ||
  fail "apply-fingerprint-pam gates the active rule rather than a commented pam_fprintd.so line" "$(cat "$pam_tmp/etc/pam.d/sudo")"
(( $(grep -c 'omarchy-hw-laptop-closed' "$pam_tmp/etc/pam.d/sudo") == 1 )) ||
  fail "apply-fingerprint-pam inserts exactly one clamshell gate in sudo" "$(cat "$pam_tmp/etc/pam.d/sudo")"

# Existing -auth polkit rule: not duplicated, and gate lands immediately before -auth (after the comment).
expected_polkit=$'#%PAM-1.0\n# Touch ID uses pam_fprintd.so when enrolled.\nauth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed\n-auth      sufficient   pam_fprintd.so\nauth       include      system-auth'
[[ $(cat "$pam_tmp/etc/pam.d/polkit-1") == "$expected_polkit" ]] ||
  fail "apply-fingerprint-pam recognizes -auth and places the gate immediately before it" "$(cat "$pam_tmp/etc/pam.d/polkit-1")"

# Re-running is idempotent: neither stack gains a duplicate rule or clamshell gate.
expected_sudo=$(cat "$pam_tmp/etc/pam.d/sudo")
PATH="$pam_tmp/bin:$PATH" bash "$pam_tmp/apply.sh" >/dev/null
[[ $(cat "$pam_tmp/etc/pam.d/sudo") == "$expected_sudo" && $(cat "$pam_tmp/etc/pam.d/polkit-1") == "$expected_polkit" ]] ||
  fail "apply-fingerprint-pam is idempotent on re-run" "$(cat "$pam_tmp/etc/pam.d/polkit-1")"
pass "omarchy-apply-fingerprint-pam recognizes -auth rules, never gates comments, and is idempotent"

# Continued PAM rules (backslash line continuations): an already-gated continued
# rule is left untouched (no ungated duplicate at line 1), an ungated continued
# rule gets the clamshell gate immediately before its first line, and a comment
# ending in backslash never joins with the next line.
printf '%s\n' \
  '#%PAM-1.0' \
  'auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed' \
  '-AUTH     sufficient \ ' \
  '          pam_fprintd.so' \
  'auth      include      system-auth' >"$pam_tmp/etc/pam.d/sudo"
cat >"$pam_tmp/etc/pam.d/polkit-1" <<'EOF'
#%PAM-1.0
# Touch ID note \
-auth     sufficient \
          pam_fprintd.so
auth      include      system-auth
EOF

expected_gated_sudo=$(cat "$pam_tmp/etc/pam.d/sudo")
PATH="$pam_tmp/bin:$PATH" bash "$pam_tmp/apply.sh" >/dev/null

[[ $(cat "$pam_tmp/etc/pam.d/sudo") == "$expected_gated_sudo" ]] ||
  fail "apply-fingerprint-pam does not duplicate an already-gated continued -auth rule" "$(cat "$pam_tmp/etc/pam.d/sudo")"

expected_cont_polkit=$'#%PAM-1.0\n# Touch ID note \\\nauth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed\n-auth     sufficient \\\n          pam_fprintd.so\nauth      include      system-auth'
[[ $(cat "$pam_tmp/etc/pam.d/polkit-1") == "$expected_cont_polkit" ]] ||
  fail "apply-fingerprint-pam gates a continued -auth rule before its first line and ignores comment backslashes" "$(cat "$pam_tmp/etc/pam.d/polkit-1")"
pass "omarchy-apply-fingerprint-pam handles continued PAM rules without duplicating or misplacing the gate"

# Match the logical rule without rewriting the original CRLF lines.
gate='auth      [success=1 default=ignore] pam_exec.so quiet /usr/bin/omarchy-hw-laptop-closed'
printf '%s\r\n' '# auth sufficient pam_fprintd.so' 'auth sufficient pam_fprintd.so' 'auth include system-auth' >"$pam_tmp/etc/pam.d/sudo"
printf '%s\r\n' "$gate" '-AUTH sufficient \ ' '  pam_fprintd.so' 'auth include system-auth' >"$pam_tmp/etc/pam.d/polkit-1"
cp "$pam_tmp/etc/pam.d/polkit-1" "$pam_tmp/gated"
printf '# auth sufficient pam_fprintd.so\r\n%s\nauth sufficient pam_fprintd.so\r\nauth include system-auth\r\n' "$gate" >"$pam_tmp/expected"
for attempt in 1 2; do
  PATH="$pam_tmp/bin:$PATH" bash "$pam_tmp/apply.sh" >/dev/null
  cmp -s "$pam_tmp/expected" "$pam_tmp/etc/pam.d/sudo" && cmp -s "$pam_tmp/gated" "$pam_tmp/etc/pam.d/polkit-1" ||
    fail "applying CRLF fingerprint rules preserves existing lines on pass $attempt"
done
pass "omarchy-apply-fingerprint-pam gates CRLF rules exactly once and preserves original lines"
