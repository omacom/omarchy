#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf -- "$test_tmp"' EXIT
export HOME="$test_tmp/home" PATH="$test_tmp/bin:$PATH"
mkdir -p "$HOME" "$test_tmp/bin"

cat >"$test_tmp/bin/pacman" <<'STUB'
#!/bin/bash
[[ ${!#} == "omarchy-android-control" && $CONTROL_AVAILABLE == "yes" ]]
STUB

cat >"$test_tmp/bin/omarchy-pkg-add" <<'STUB'
#!/bin/bash
for package in "$@"; do
  if [[ $package == "omarchy-android-control" && $CONTROL_AVAILABLE == "no" ]]; then
    echo "package unavailable: $package" >&2
    exit 1
  fi
done
printf '%s\n' "$@" >>"$HOME/packages"
STUB

printf '#!/bin/bash\ntouch "$HOME/setup"\n' >"$test_tmp/bin/omarchy-setup-phone"
printf '#!/bin/bash\nexit 0\n' >"$test_tmp/bin/omarchy-launch-phone"
chmod +x "$test_tmp/bin/"*

CONTROL_AVAILABLE=no "$ROOT/bin/omarchy-install-phone" || fail "Phone installs without Android control in the repositories"
[[ $(cat "$HOME/packages") == "scrcpy" ]] || fail "Phone requests only scrcpy when Android control is unavailable"
[[ -f $HOME/setup && -f $HOME/.local/share/applications/scrcpy-phone-apps.desktop ]] ||
  fail "Phone creates its launcher and reaches setup when Android control is unavailable"
pass "Phone installs mirroring when Android control is unavailable"

: >"$HOME/packages"
CONTROL_AVAILABLE=yes "$ROOT/bin/omarchy-install-phone" || fail "Phone installs after Android control becomes available"
[[ $(cat "$HOME/packages") == $'scrcpy\nomarchy-android-control' ]] ||
  fail "Phone requests both packages when Android control is available"
pass "Running the installer again requests Android control when it becomes available"
