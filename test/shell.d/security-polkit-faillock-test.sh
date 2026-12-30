#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Arch ships the Polkit policy under /usr/lib. Fingerprint setup should
# retain its system-auth includes, which carry the shared faillock policy.
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
for phase in auth account password session; do
  echo "$phase include system-auth"
done > "$scratch/vendor"

for setup in omarchy-apply-fingerprint-pam omarchy-security-fido2; do
  if [[ $setup == "omarchy-apply-fingerprint-pam" ]]; then
    python3 -I -B - "$ROOT/default/fingerprint" "$scratch" <<'PY'
from pathlib import Path
import sys
sys.path.insert(0, sys.argv[1])
import sudo_pam

directory = Path(sys.argv[2])
sudo_pam.configure(directory / "polkit-1", True, directory / "vendor", initial=True)
PY
    body=$(<"$scratch/polkit-1")
    grep -q 'pam_fprintd.so' <<<"$body" || fail "$setup adds fingerprint authentication"
  else
    body=$(sed -n "/tee \/etc\/pam.d\/polkit-1/,/^EOF\$/p" "$ROOT/bin/$setup")
  fi
  [[ -n $body ]] || fail "$setup writes a polkit-1 stack"

  for phase in auth account password session; do
    grep -qE "^${phase}[[:space:]]+include[[:space:]]+system-auth" <<<"$body" ||
      fail "$setup polkit-1 $phase defers to system-auth (keeps faillock)" "$body"
  done

  ! grep -qE "^(account|password|session)[[:space:]]+required[[:space:]]+pam_unix" <<<"$body" ||
    fail "$setup polkit-1 does not hand-roll a bare pam_unix stack" "$body"

  pass "$setup creates a polkit-1 stack that includes system-auth"
done
