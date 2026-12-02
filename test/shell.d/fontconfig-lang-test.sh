#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command fc-pattern

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
printf '<fontconfig><include>%s</include></fontconfig>\n' "$ROOT/default/fontconfig/conf.avail/50-omarchy.conf" >"$test_tmp/fonts.conf"
first_family() {
  FONTCONFIG_FILE="$test_tmp/fonts.conf" fc-pattern -c -f '%{family[0]}' "sans-serif:lang=$1"
}
[[ $(first_family ar) == "Noto Naskh Arabic" ]] || fail "Arabic requests use the Arabic preference"
[[ $(first_family es-ar) != "Noto Naskh Arabic" ]] || fail "Argentine Spanish does not take the Arabic preference"
pass "Arabic and Argentine Spanish requests take distinct language preferences"
tamil=$(FONTCONFIG_FILE="$test_tmp/fonts.conf" fc-pattern -c -f '%{family}' ':charset=0baa')
[[ $tamil == *"Noto Sans Tamil"* ]] || fail "a Tamil-only charset receives living-script fallback"
pass "a Tamil-only charset receives living-script fallback"

mkdir -p "$test_tmp/bin" "$test_tmp/home/.config/fontconfig"
cat >"$test_tmp/bin/omarchy-font-set" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$HOME/font-set-calls"
SH
cat >"$test_tmp/bin/fc-list" <<'SH'
#!/bin/bash
printf 'Maple Mono NF CN\n'
SH
cat >"$test_tmp/bin/omarchy-input-method" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$test_tmp/bin/omarchy-language" <<'SH'
#!/bin/bash
echo en
SH
chmod +x "$test_tmp/bin/"*
export HOME="$test_tmp/home" PATH="$test_tmp/bin:$ROOT/bin:$PATH"
printf 'user font config\n' >"$HOME/.config/fontconfig/fonts.conf"
omarchy-region-font cn
[[ ! -e $HOME/font-set-calls ]] || fail "regional seeding keeps a chosen font"
rm "$HOME/.config/fontconfig/fonts.conf"
omarchy-region-font cn
[[ $(<"$HOME/font-set-calls") == "Maple Mono NF CN" ]] || fail "regional seeding still supplies an unconfigured home"
pass "regional defaults seed new homes and preserve existing choices"

printf 'XKBLAYOUT=us,ir\n' >"$test_tmp/vconsole"
OMARCHY_VCONSOLE="$test_tmp/vconsole" bash "$ROOT/install/user/input-method.sh"
[[ $(omarchy-font-persian) == "on" ]] || fail "an initial Persian keyboard seeds the preference without a session"
pass "fresh English installs with a Persian keyboard receive the Persian preference"
