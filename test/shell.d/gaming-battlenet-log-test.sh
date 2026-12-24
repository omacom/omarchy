#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
# A quote in the home directory checks the installer path survives as one argument.
test_home="$test_tmp/home's games"
mkdir -p "$stub_bin" "$test_home"

for command in omarchy-install-gaming-gpu-lib32 omarchy-pkg-add curl sudo update-desktop-database; do
  printf '#!/bin/bash\nexit 0\n' >"$stub_bin/$command"
done

cat >"$stub_bin/setsid" <<'SH'
#!/bin/bash
[[ $1 == "-f" ]] || exit 98
shift
exec "$@"
SH
cat >"$stub_bin/umu-run" <<'SH'
#!/bin/bash
[[ $# == 1 && $1 == "$HOME/.cache/omarchy/Battle.net-Setup.exe" ]] || exit 97
printf 'installer argument preserved\n'
SH
chmod +x "$stub_bin"/*

env -u XDG_RUNTIME_DIR HOME="$test_home" XDG_STATE_HOME="$test_tmp/state" OMARCHY_PATH="$ROOT" \
  PATH="$stub_bin:$PATH" \
  bash "$ROOT/bin/omarchy-install-gaming-battlenet" >"$test_tmp/output"
log="$test_tmp/state/omarchy/omarchy-battlenet-installer.log"
[[ -e $log && ! -L $log ]] || fail "battlenet installer log is kept in the private state dir" "$(<"$test_tmp/output")"
grep -F "Installer log: $log" "$test_tmp/output" >/dev/null ||
  fail "battlenet installer tells the user where the log went"
grep -qx 'installer argument preserved' "$log" ||
  fail "the wizard receives the quoted path as one argument and writes to the installer log"
pass "battlenet installer log stays out of /tmp"
