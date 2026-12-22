#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

# Isolate the GPU setup, system file edit, and application launch.
for command in omarchy-install-gaming-gpu-lib32 sudo setsid; do
  printf '#!/bin/bash\nexit 0\n' >"$stub_bin/$command"
done

# pacman -Q wine also matches the provider from wine-staging.
cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
installed=" ${OMARCHY_TEST_INSTALLED:-} "
[[ $installed == *" wine-staging "* ]] && installed+="wine "
[[ $1 == "-Q" && $installed == *" ${!#} "* ]]
SH

cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$OMARCHY_TEST_PACKAGES"
SH
chmod +x "$stub_bin"/*

for case in ":wine-staging" "wine:wine" "wine-staging:wine-staging"; do
  installed=${case%%:*} expected=${case##*:}
  : >"$test_tmp/packages"
  HOME="$test_tmp" PATH="$stub_bin:$ROOT/bin:$PATH" \
    OMARCHY_TEST_INSTALLED="$installed" OMARCHY_TEST_PACKAGES="$test_tmp/packages" \
    bash "$ROOT/bin/omarchy-install-gaming-lutris" >"$test_tmp/output" 2>&1 ||
    fail "Lutris installs with '${installed:-no Wine}' present" "$(<"$test_tmp/output")"
  requested=$(sed -n -E '/^wine(-staging)?$/p' "$test_tmp/packages")
  [[ $requested == "$expected" ]] ||
    fail "Lutris requests $expected with '${installed:-no Wine}' present" "$(<"$test_tmp/packages")"
  pass "Lutris requests $expected with '${installed:-no Wine}' present"
done
