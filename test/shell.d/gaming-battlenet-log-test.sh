#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
# A quote in the home directory checks the installer path survives as one argument.
test_home="$test_tmp/home's games"
mkdir -p "$stub_bin" "$test_home"

for command in omarchy-install-gaming-gpu-lib32 omarchy-pkg-add sudo update-desktop-database; do
  printf '#!/bin/bash\nexit 0\n' >"$stub_bin/$command"
done
chmod +x "$stub_bin"/*

# A fresh install used to append the wizard log at a fixed /tmp name.
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/curl"
cat >"$stub_bin/setsid" <<'SH'
#!/bin/bash
[[ $1 == "-f" ]] || exit 98
shift
exec "$@"
SH
cat >"$stub_bin/umu-run" <<'SH'
#!/bin/bash
[[ $# == 1 && $1 == "$HOME/.cache/omarchy/Battle.net-Setup.exe" ]] || exit 97
printf 'installer argument preserved\n' >>"$OMARCHY_TEST_CALLS"
SH
chmod +x "$stub_bin/curl" "$stub_bin/setsid" "$stub_bin/umu-run"
env -u XDG_RUNTIME_DIR HOME="$test_home" XDG_STATE_HOME="$test_tmp/state" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_CALLS="$test_tmp/calls" PATH="$stub_bin:$PATH" \
  bash "$ROOT/bin/omarchy-install-gaming-battlenet" >"$test_tmp/output"
log="$test_tmp/state/omarchy/omarchy-battlenet-installer.log"
[[ -e $log && ! -L $log ]] || fail "battlenet installer log is kept in the private state dir" "$(<"$test_tmp/output")"
grep -F "Installer log: $log" "$test_tmp/output" >/dev/null ||
  fail "battlenet installer tells the user where the log went"
grep -qx 'installer argument preserved' "$test_tmp/calls" ||
  fail "the installer path with a quote is passed as one unchanged argument"
pass "battlenet installer log stays out of /tmp"
