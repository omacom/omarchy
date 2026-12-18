#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/fixtures/locale-test.sh"

tmp=$(cd -- "$(mktemp -d)" && pwd -P)
trap 'rm -rf "$tmp"' EXIT

root=$tmp/root
omarchy=$tmp/omarchy
stub_bin=$tmp/bin
conf=$root/etc/conf.d/wireless-regdom
calls=$tmp/calls
mkdir -p "$stub_bin" "$omarchy/bin"

apply="$omarchy/bin/omarchy-apply-timezone"
apply_country="$omarchy/bin/omarchy-apply-wifi-country"
sed -e "s|/etc/|$root/etc/|g" -e "s|/run/omarchy-timezone.lock|$tmp/lock|" \
  -e "s|^export PATH=/usr/bin$|export PATH=$stub_bin:/usr/bin|" \
  "$ROOT/bin/omarchy-apply-wifi-country" >"$apply_country"
sed -e "s|/usr/bin/timedatectl|$stub_bin/timedatectl|" -e "s|/usr/bin/omarchy-apply-wifi-country|$apply_country|" \
  "$ROOT/bin/omarchy-apply-timezone" >"$apply"
chmod +x "$apply" "$apply_country"

cat >"$stub_bin/timedatectl" <<SH
#!/bin/bash
[[ \$1 == set-timezone ]] || exit 1
shift
[[ \$1 != -- ]] || shift
[[ -f "/usr/share/zoneinfo/\$1" ]] || exit 1
ln -sfn "../usr/share/zoneinfo/\$1" "$root/etc/localtime"
SH
cat >"$stub_bin/set-wireless-regdom" <<SH
#!/bin/bash

unset WIRELESS_REGDOM
. "$conf"
[ -n "\${WIRELESS_REGDOM}" ] && iw reg set \${WIRELESS_REGDOM}
SH
cat >"$stub_bin/iw" <<SH
#!/bin/bash
if [[ \$1 == phy ]]; then
  [[ -e "$tmp/no-wifi" ]] || echo 'Wiphy phy0'
else
  echo "iw \$*" >>"$calls"
fi
SH
chmod +x "$stub_bin"/*

fresh_root() {
  rm -rf "$root" "$calls" "$tmp/no-wifi"
  mkdir -p "$root/etc/conf.d"
  printf '#\n# Wireless regulatory domain configuration\n#\n#WIRELESS_REGDOM="AU"\n#WIRELESS_REGDOM="US"\n#WIRELESS_REGDOM="DE"\n' >"$conf"
  ln -s ../usr/share/zoneinfo/UTC "$root/etc/localtime"
  : >"$calls"
}

export PATH="$stub_bin:$omarchy/bin:$PATH"
export OMARCHY_PATH=$omarchy

# Run the owner setup functions against the fixture root.
sed -n '/^configure_timezone() {/,/^}/p; /^configure_region() {/,/^}/p' "$ROOT/bin/omarchy-provision-owner" |
  sed -e "s|/usr/share/zoneinfo|$root/usr/share/zoneinfo|g" -e "s|/etc/|$root/etc/|g" >"$tmp/setup.sh"
# shellcheck disable=SC1091
source "$tmp/setup.sh"

regdom_lines() {
  grep '^WIRELESS_REGDOM=' "$conf" || true
}

# An install chroot persists the country for boot without touching the host radios.
fresh_root
ln -sfn ../usr/share/zoneinfo/America/New_York "$root/etc/localtime"
bash "$ROOT/install/hardware/set-wireless-regdom.sh"
[[ $(regdom_lines) == 'WIRELESS_REGDOM="US"' ]] || fail "an up-front install persists its timezone's country" "$(cat "$conf")"
[[ ! -s $calls ]] || fail "an up-front install leaves the radios alone" "$(cat "$calls")"
pass "an up-front install persists its timezone's country and leaves the radios to the reboot"

fresh_root
bash "$ROOT/install/hardware/set-wireless-regdom.sh"
[[ -z $(regdom_lines) ]] || fail "the UTC placeholder names no country" "$(cat "$conf")"
pass "a deferred install's hardware step sets nothing from the UTC placeholder"

timezone=Australia/Brisbane
configure_timezone >/dev/null
[[ $(readlink "$root/etc/localtime") == ../usr/share/zoneinfo/Australia/Brisbane ]] ||
  fail "setup applies the owner's timezone"
[[ $(regdom_lines) == 'WIRELESS_REGDOM="AU"' ]] || fail "setup persists the owner's country" "$(cat "$conf")"
[[ $(cat "$calls") == "iw reg set AU" ]] || fail "setup applies the owner's country to the radios" "$(cat "$calls")"
pass "setup persists the owner's timezone's country and applies it without a reboot"

configure_timezone >/dev/null
[[ $(regdom_lines) == 'WIRELESS_REGDOM="AU"' ]] || fail "a retried setup writes the domain once" "$(cat "$conf")"
pass "a retried setup keeps one regulatory domain line"

fresh_root
timezone=Etc/UTC
configure_timezone >/dev/null
[[ -z $(regdom_lines) ]] || fail "a timezone without a country sets no domain" "$(cat "$conf")"
[[ ! -s $calls ]] || fail "a timezone without a country leaves the radios alone" "$(cat "$calls")"
pass "a timezone without a country sets no regulatory domain"

fresh_root
: >"$tmp/no-wifi"
timezone=America/New_York
configure_timezone >/dev/null || fail "setup goes on on a machine without Wi-Fi"
[[ $(regdom_lines) == 'WIRELESS_REGDOM="US"' ]] || fail "a machine without Wi-Fi still gets the domain for later" "$(cat "$conf")"
[[ ! -s $calls ]] || fail "a machine without Wi-Fi skips iw reg set" "$(cat "$calls")"
pass "a machine without Wi-Fi finishes setup with the domain persisted for its next boot"

fresh_root
timezone=Omarchy/Nowhere
configure_timezone >/dev/null || fail "setup goes on after a timezone it cannot apply"
[[ -z $(regdom_lines) && ! -s $calls ]] || fail "a timezone that did not apply sets no domain" "$(cat "$conf" "$calls")"
pass "a timezone that could not be applied sets no regulatory domain"

for mapping in Europe/Copenhagen:DK America/New_York:US Asia/Tokyo:JP; do
  zone=${mapping%:*} country=${mapping#*:}
  : >"$calls"
  "$apply" "$zone"
  [[ $(regdom_lines) == "WIRELESS_REGDOM=\"$country\"" && $(<"$calls") == "iw reg set $country" ]] ||
    fail "$zone sets and applies $country" "$(cat "$conf" "$calls")"
done
pass "changing the time zone replaces the previous automatic Wi-Fi country"

: >"$calls"
"$apply" US/Eastern
[[ $(regdom_lines) == 'WIRELESS_REGDOM="JP"' && ! -s $calls ]] || fail "zones absent from zone.tab leave the Wi-Fi country alone"
pass "zones absent from zone.tab leave the Wi-Fi country alone"

fresh_root
sed -i 's/^#WIRELESS_REGDOM="DE"/WIRELESS_REGDOM="DE"/' "$conf"
"$apply" Asia/Tokyo
"$apply" Europe/Copenhagen
[[ $(regdom_lines) == $'WIRELESS_REGDOM="DK"\nWIRELESS_REGDOM="DE"' && $(<"$calls") == $'iw reg set DE\niw reg set DE' ]] ||
  fail "uncommenting a country overrides the automatic one" "$(cat "$conf" "$calls")"
pass "uncommenting an Arch country entry overrides the automatic one"

# IT contains an ASCII letter missing from [A-Z] under Turkish collation.
if turkish_locale "$tmp/locales"; then
  fresh_root
  ln -sfn ../usr/share/zoneinfo/Europe/Rome "$root/etc/localtime"
  in_turkish bash "$ROOT/install/hardware/set-wireless-regdom.sh"
  [[ $(regdom_lines) == 'WIRELESS_REGDOM="IT"' ]] || fail "a Turkish-locale install persists Italy's regulatory country" "$(cat "$conf")"
  [[ ! -s $calls ]] || fail "a Turkish-locale install leaves the radios alone" "$(cat "$calls")"
  pass "a Turkish-locale install persists Italy's regulatory country for boot"
else
  skip "no tr_TR.UTF-8 locale that misses i in [a-z] can be built here; skipping the Wi-Fi country locale check"
fi
