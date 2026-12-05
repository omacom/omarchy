#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

pam="$ROOT/bin/omarchy-face-pam"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

printf '#%%PAM-1.0\nauth\t\tinclude\t\tsystem-auth\naccount\t\tinclude\t\tsystem-auth\nsession\t\tinclude\t\tsystem-auth\n' >"$test_tmp/sudo"
printf '#%%PAM-1.0\nauth sufficient pam_fprintd.so\nauth requisite pam_deny.so\nauth include system-auth\naccount include system-auth\n' >"$test_tmp/polkit-1"
# The block an earlier version wrote, without the faillock check.
printf '#%%PAM-1.0\nauth [success=ignore default=3] pam_exec.so seteuid quiet stdout /usr/bin/omarchy-face-confirm offer\nauth [success=ignore default=2] pam_exec.so seteuid quiet expose_authtok /usr/bin/omarchy-face-confirm consume\nauth [success=done default=ignore] pam_facelock.so\nauth requisite pam_deny.so\nauth include system-auth\n' >"$test_tmp/older"
cp "$test_tmp/sudo" "$test_tmp/sudo.orig"
cp "$test_tmp/polkit-1" "$test_tmp/polkit-1.orig"

# Every jump out of the block on failure must land on the password stack, or a
# typed password would meet pam_deny; this is the arithmetic a new line breaks.
jumps_land_on_password() {
  awk '
    { line[NR] = $0 }
    $1 == "auth" && $2 == "include" && $3 == "system-auth" && !target { target = NR }
    END {
      for (i = 1; i <= NR; i++) {
        if (line[i] ~ /omarchy-face-confirm/ && match(line[i], /default=[0-9]+/)) {
          if (i + substr(line[i], RSTART + 8, RLENGTH - 8) + 1 != target) exit 1
          found++
        }
      }
      exit found != 2
    }
  ' "$1"
}

for service in sudo polkit-1; do
  "$pam" add "$test_tmp/$service"
  jumps_land_on_password "$test_tmp/$service" || fail "$service: the face block's jumps land on the password stack" "$(cat "$test_tmp/$service")"
  grep -q 'pam_faillock.so preauth' "$test_tmp/$service" || fail "$service: a locked-out account stays locked for the face"
  cp "$test_tmp/$service" "$test_tmp/$service.added"
  "$pam" add "$test_tmp/$service"
  cmp -s "$test_tmp/$service" "$test_tmp/$service.added" || fail "$service: adding twice adds once"
  "$pam" remove "$test_tmp/$service"
  cmp -s "$test_tmp/$service" "$test_tmp/$service.orig" || fail "$service: removal restores the file" "$(diff "$test_tmp/$service.orig" "$test_tmp/$service")"
done
(( $(sed -n '2p' "$test_tmp/polkit-1.added" | grep -c pam_fprintd) == 1 )) || fail "the block goes below the fingerprint line"
pass "the face block sends every miss to the password, keeps faillock's lockout, and comes out cleanly"

"$pam" remove "$test_tmp/older"
[[ $(cat "$test_tmp/older") == $'#%PAM-1.0\nauth include system-auth' ]] || fail "an older block comes out too" "$(cat "$test_tmp/older")"
printf '#%%PAM-1.0\naccount include system-auth\n' >"$test_tmp/odd"
"$pam" add "$test_tmp/odd" 2>/dev/null && fail "a file without the password stack is left alone"
grep -q omarchy-face "$test_tmp/odd" && fail "a refused file is unchanged"
pass "an older block is removed, and a file without the password stack is refused"
