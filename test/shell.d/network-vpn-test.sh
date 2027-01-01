#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const network = requireFromRoot('shell/plugins/panels/network/Model.js')

assertDeepEqual(
  network.parseVpnProfiles('u4\tyes\twork\nu1\tno\twork\nu2\tno\thome\nu3\tno\ta\tb: *\\\nstray\n'),
  [
    { uuid: 'u3', name: 'a\tb: *\\', active: false },
    { uuid: 'u2', name: 'home', active: false },
    { uuid: 'u1', name: 'work', active: false },
    { uuid: 'u4', name: 'work', active: true }
  ],
  'VPN profiles sort by name whether on or off, and keep odd and repeated names'
)
const warning = "Warning: password for 'vpn.secrets.password' not given in 'passwd-file' and nmcli cannot ask without '--ask' option.\n"
const hint = "Hint: use 'journalctl -xe NM_CONNECTION=u1 + NM_DEVICE=eth0' to get more details.\n"
assertEqual(
  network.nmcliError(warning + 'Error: Connection activation failed: No valid secrets\n' + hint),
  'No valid secrets',
  'a VPN row shows only the reason from nmcli'
)
assertEqual(
  network.nmcliError(warning.replace('Warning', 'Warnung') + 'Fehler: nein\n' + hint),
  'Fehler: nein',
  "a VPN row shows nmcli's reason in the user's language"
)
JS

# A NetworkManager made of files: `profiles` has "uuid;type;name;IPv4 routes;IPv6
# routes" lines and `active` a file for each profile that is on. The routes are
# as nmcli 1.58 prints them for real tunnels.
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
mkdir -p "$tmp_dir/bin" "$tmp_dir/active"
export FAKE_NM="$tmp_dir"

cat >"$tmp_dir/bin/nmcli" <<'STUB'
#!/bin/bash
cd "$FAKE_NM"
case "$*" in
  "-e no -g UUID,TYPE,ACTIVE,NAME connection show")
    [[ ! -e broken ]] || exit 8
    yes=yes
    [[ ${LC_ALL:-} == "C" ]] || yes=ja  # nmcli translates this
    while IFS=";" read -r uuid type name _; do
      active=no
      [[ ! -e active/$uuid ]] || active=$yes
      printf '%s:%s:%s:%s\n' "$uuid" "$type" "$active" "$name"
    done <profiles
    ;;
  "-e no -g IP4.ROUTE,IP6.ROUTE connection show uuid "*)
    [[ ! -e active/${!#} ]] || awk -F';' -v uuid="${!#}" '$1 == uuid { print $4; print $5 }' profiles
    ;;
  "connection up uuid "*)
    echo "up ${!#}" >>log
    sleep 0.2
    if [[ -e fail-up-${!#} ]] || [[ -e active/${!#} ]]; then
      touch "active/${!#}"  # can still finish after nmcli gives up
      echo "Error: Connection activation failed: No valid secrets" >&2
      exit 4
    fi
    touch "active/${!#}"
    ;;
  "connection down uuid "*)
    echo "down ${!#}" >>log
    rm "active/${!#}" 2>/dev/null || exit 10
    [[ ! -e fail-again-${!#} ]] || touch "fail-up-${!#}"
    ;;
  *)
    echo "unexpected: nmcli $*" >&2
    exit 2
    ;;
esac
STUB

# Each line of `ping` is the exit status of one ping, 0 once they run out.
cat >"$tmp_dir/bin/ping" <<'STUB'
#!/bin/bash
cd "$FAKE_NM"
echo "ping ${!#}" >>log
status=$(head -1 ping 2>/dev/null)
sed -i 1d ping 2>/dev/null
exit "${status:-0}"
STUB
chmod +x "$tmp_dir/bin/nmcli" "$tmp_dir/bin/ping"

cat >"$tmp_dir/profiles" <<'PROFILES'
eth;802-3-ethernet;Wired;dst = 0.0.0.0/0, nh = 192.0.2.1, mt = 100;
split-a;wireguard;home: a*;dst = 10.1.0.0/24, nh = 0.0.0.0, mt = 50;dst = fd00:1::/64, nh = ::, mt = 50
split-b;vpn;home: a*;dst = 10.0.0.0/8, nh = 10.2.0.1, mt = 50;dst = fc00::/7, nh = ::, mt = 50
full-a;wireguard;*;dst = 0.0.0.0/0, nh = 0.0.0.0, mt = 50, table=52308;dst = ::/0, nh = ::, mt = 50, table=52308
full-vpn;vpn;full;dst = 10.91.0.0/24, nh = 0.0.0.0, mt = 50 | dst = 0.0.0.0/0, nh = 10.91.0.1, mt = 50;
full-halves;wireguard;halves;dst = 0.0.0.0/1, nh = 0.0.0.0, mt = 50 | dst = 128.0.0.0/1, nh = 0.0.0.0, mt = 50;
full-lan;wireguard;all but the LAN;dst = 0.0.0.0/5, nh = 0.0.0.0, mt = 50 | dst = 32.0.0.0/3, nh = 0.0.0.0, mt = 50;
full-v6;wireguard;IPv6;dst = 10.6.0.0/24, nh = 0.0.0.0, mt = 50;dst = ::/0, nh = ::, mt = 50, table=52312
PROFILES

vpn() {
  XDG_RUNTIME_DIR="$tmp_dir" PATH="$tmp_dir/bin:$PATH" "$ROOT/bin/omarchy-network-vpn" "$@"
}

# start <uuid>...: only these are on, and nothing is set to fail.
start() {
  rm -f "$tmp_dir"/active/* "$tmp_dir"/fail-* "$tmp_dir/ping" "$tmp_dir/log"
  (( $# == 0 )) || touch "${@/#/$tmp_dir/active/}"
}

# check <exit status> <uuids on afterwards> <description> <args>...
check() {
  local expected=$1 on=$2 description=$3 status=0
  shift 3
  vpn "$@" >"$tmp_dir/out" 2>&1 || status=$?
  (( status == expected )) || fail "$description" "exit status $status: $(<"$tmp_dir/out")"
  [[ $(ls "$tmp_dir/active" | xargs) == "$on" ]] || fail "$description" "on: $(ls "$tmp_dir/active" | xargs)"$'\n'"$(<"$tmp_dir/log")"
  pass "$description"
}

start split-b
[[ $(vpn) == *$'split-a\tno\thome: a*\nsplit-b\tyes\thome: a*\nfull-a\tno\t*\n'* && $(vpn) != *Wired* ]] ||
  fail "network vpn lists WireGuard and VPN profiles with their names as they are" "$(vpn)"
pass "network vpn lists WireGuard and VPN profiles with their names as they are"
touch "$tmp_dir/broken"
! vpn >/dev/null || fail "network vpn fails when NetworkManager can't be read, rather than listing nothing"
rm "$tmp_dir/broken"
pass "network vpn fails when NetworkManager can't be read, rather than listing nothing"

start split-a
check 0 "split-a split-b" "a split tunnel joins another" up split-b
start split-a full-a
check 0 "full-a split-a split-b" "a split tunnel leaves a full one alone" up split-b
start eth split-a full-a
for uuid in full-vpn full-halves full-lan full-v6 full-a; do
  check 0 "eth $uuid split-a" "$uuid replaces the other full tunnel and nothing else" up "$uuid"
done
grep -qx "ping 2606:4700:4700::1111" "$tmp_dir/log" || fail "an IPv6-only tunnel is tested over IPv6" "$(<"$tmp_dir/log")"
pass "an IPv6-only tunnel is tested over IPv6"

start split-a full-a
touch "$tmp_dir/fail-up-full-vpn"
check 1 "full-a split-a" "a failed activation leaves everything as it was" up full-vpn
grep -q "No valid secrets" "$tmp_dir/out" || fail "a failed activation passes on nmcli's reason" "$(<"$tmp_dir/out")"
! grep -qx "down full-a" "$tmp_dir/log" || fail "a failed activation never drops the working tunnel" "$(<"$tmp_dir/log")"
pass "a failed activation passes on nmcli's reason and never drops the working tunnel"

start full-vpn
printf '1\n1\n' >"$tmp_dir/ping"
check 75 "full-a" "a full tunnel that carries nothing stays up and says so" up full-a

start full-a
echo 1 >"$tmp_dir/ping"
check 0 "full-vpn" "a VPN that lost its connection with the tunnel it replaced connects again" up full-vpn
start full-vpn
echo 1 >"$tmp_dir/ping"
check 0 "full-a" "so does WireGuard that looked up its server through a dead one" up full-a
start full-a
echo 1 >"$tmp_dir/ping"
touch "$tmp_dir/fail-again-full-vpn"
check 1 "full-a" "the replaced tunnel comes back when that fails" up full-vpn

start full-vpn
check 0 "full-vpn" "turning on a VPN that is on keeps it" up full-vpn
start full-a split-a
check 0 "split-a" "turning a VPN off leaves the others" down full-a
check 10 "split-a" "turning off a VPN that is off fails" down full-a

start split-a
vpn up full-a &
vpn up full-lan &
wait
[[ $(ls "$tmp_dir/active" | xargs) =~ ^full-(a|lan)\ split-a$ ]] ||
  fail "two full tunnels turned on together leave one" "$(ls "$tmp_dir/active")"$'\n'"$(<"$tmp_dir/log")"
pass "two full tunnels turned on together leave one"
