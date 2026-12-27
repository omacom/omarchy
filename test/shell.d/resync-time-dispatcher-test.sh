#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

hook="$ROOT/etc/NetworkManager/dispatcher.d/90-omarchy-resync-time"

# NetworkManager only runs dispatcher scripts that are executable, so the
# checkout must carry the bit the package copies into /etc.
[[ -x $hook ]] ||
  fail "the dispatcher script is executable" "mode: $(stat -c '%A' "$hook")"
pass "the dispatcher script is executable"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
call_log="$tmpdir/systemctl-calls"
stamp="$tmpdir/stamp"
mkdir -p "$mock_bin"

cat >"$mock_bin/systemctl" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$call_log"
SH
chmod +x "$mock_bin/systemctl"

restart="--no-block try-restart systemd-timesyncd.service"

# run_hook <interface> <action> [VAR=value...]: the variables stand in for the
# environment NetworkManager passes. The stamp carries over between calls, the
# way /run does between dispatcher events.
run_hook() {
  local interface="$1" action="$2"
  shift 2
  : >"$call_log"
  env -u IP4_GATEWAY -u IP6_GATEWAY PATH="$mock_bin:$PATH" OMARCHY_RESYNC_TIME_STAMP="$stamp" "$@" \
    "$hook" "$interface" "$action"
}

uptime_now() {
  local uptime
  read -r uptime _ </proc/uptime
  echo "${uptime%.*}"
}

# A connection with an IPv4 gateway coming up resyncs the clock, without
# making NetworkManager wait for timesyncd.
run_hook wlan0 up IP4_GATEWAY=192.168.1.1
[[ $(<"$call_log") == "$restart" ]] ||
  fail "a connection coming up restarts timesyncd" "calls: $(<"$call_log")"
pass "a connection coming up restarts timesyncd"

# A second connection right after (Wi-Fi and Ethernet at boot) is covered by
# the first restart.
run_hook enp1s0 up IP4_GATEWAY=10.0.0.1
[[ -z $(<"$call_log") ]] ||
  fail "a second connection within 10 seconds does not restart again" "calls: $(<"$call_log")"
pass "a second connection within 10 seconds does not restart again"

# Once the window has passed, the next connection resyncs again.
echo $(( $(uptime_now) - 11 )) >"$stamp"
run_hook wlan0 up IP4_GATEWAY=192.168.1.1
[[ $(<"$call_log") == "$restart" ]] ||
  fail "a connection after the window restarts timesyncd again" "calls: $(<"$call_log")"
pass "a connection after the window restarts timesyncd again"

# An IPv6-only connection counts too.
rm -f "$stamp"
run_hook wlan0 up IP6_GATEWAY=fe80::1
[[ $(<"$call_log") == "$restart" ]] ||
  fail "an IPv6-only connection restarts timesyncd" "calls: $(<"$call_log")"
pass "an IPv6-only connection restarts timesyncd"

# A stamp that cannot be read as a number does not block the resync.
echo garbage >"$stamp"
run_hook wlan0 up IP4_GATEWAY=192.168.1.1
[[ $(<"$call_log") == "$restart" ]] ||
  fail "an unreadable stamp does not block the resync" "calls: $(<"$call_log")"
pass "an unreadable stamp does not block the resync"

# Local-only links (loopback, container bridges) come up without a gateway,
# which NetworkManager passes as 0.0.0.0 once the link has an address. Each
# case starts without a stamp, so an earlier restart cannot hide this one.
for gateways in "" "IP4_GATEWAY=0.0.0.0" "IP4_GATEWAY=0.0.0.0 IP6_GATEWAY=0.0.0.0" "IP6_GATEWAY=::"; do
  rm -f "$stamp"
  run_hook docker0 up $gateways
  [[ -z $(<"$call_log") ]] ||
    fail "a link without a gateway leaves timesyncd alone" "gateways: ${gateways:-none}; calls: $(<"$call_log")"
done
pass "a link without a gateway leaves timesyncd alone"

# Only "up": going down, DHCP renewals and VPNs do not change whether the
# clock can be reached.
for action in down pre-up dhcp4-change vpn-up connectivity-change hostname; do
  rm -f "$stamp"
  run_hook wlan0 "$action" IP4_GATEWAY=192.168.1.1
  [[ -z $(<"$call_log") ]] ||
    fail "the $action event leaves timesyncd alone" "calls: $(<"$call_log")"
done
pass "events other than up leave timesyncd alone"

# The desktop can suggest local time on a direct connection. A VPN must
# suppress the lookup itself, including when it only takes the IPv6 route.
mkdir -p "$tmpdir/home"
export HOME="$tmpdir/home" XDG_RUNTIME_DIR=$tmpdir PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT"
export profile=12345678-1234-1234-1234-123456789abc
ip() {
  if [[ $3 == *:* ]]; then
    echo "$3 dev ${ipv6:-wlan0}"
  else
    echo "$3 dev wlan0"
  fi
}
nmcli() { printf '%s\n%s\n' wifi "$profile"; }
curl() { echo lookup >"$XDG_RUNTIME_DIR/lookup"; printf '{"timezone":"%s"}' "$guess"; }
timedatectl() {
  if [[ $1 == "show" ]]; then
    echo America/New_York
  else
    printf '%s\n' America/Toronto Europe/Copenhagen
  fi
}
omarchy-notification-send() { echo "$*" >>"$XDG_RUNTIME_DIR/events"; }
sudo() { echo "$*" >>"$XDG_RUNTIME_DIR/changes"; }
omarchy-shell() { :; }
export -f ip nmcli curl timedatectl omarchy-notification-send sudo omarchy-shell

suggest="$ROOT/bin/omarchy-network-suggest-timezone"
export guess=Europe/Copenhagen
ipv6=tailscale0 "$suggest"
[[ ! -e $tmpdir/lookup ]] || fail "a VPN route skips geolocation"
guess=America/Toronto "$suggest"
guess=Unknown/City "$suggest"
[[ ! -e $tmpdir/events ]] || fail "equal offsets and invalid zones stay silent"
"$suggest"
"$suggest"
[[ $(<"$tmpdir/events") == *"Switch to Copenhagen time?"* && $(wc -l <"$tmpdir/events") == 1 ]] ||
  fail "only a valid change of local time prompts, once per connection" "$(<"$tmpdir/events")"
profile=aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa "$suggest" switch "$profile" America/New_York "$guess"
[[ ! -e $tmpdir/changes ]] || fail "suggestions and stale clicks leave the clock alone"
"$suggest" switch "$profile" America/New_York "$guess"
[[ $(<"$tmpdir/changes") == "-n /usr/bin/omarchy-apply-timezone Europe/Copenhagen" ]] ||
  fail "accepting the current suggestion sets the offered zone"
pass "timezone suggestions respect VPN routes, dismissals and network changes"

# Opt-in Auto Timezone locates via nearby Wi-Fi networks (BeaconDB + Open-Meteo),
# so it works behind a VPN, applies the change automatically, and offers Undo.
unset -f ip nmcli curl timedatectl omarchy-notification-send sudo omarchy-shell
auto_dir="$tmpdir/auto"
mkdir -p "$auto_dir/bin" "$auto_dir/home" "$auto_dir/run" "$auto_dir/stub"
export AUTO_STUB="$auto_dir/stub"

cat >"$auto_dir/bin/ip" <<'SH'
#!/bin/bash
if [[ -f $AUTO_STUB/vpn ]]; then
  echo "$3 dev tailscale0"
elif [[ $3 == *:* ]]; then
  echo "$3 dev ${AUTO_IPV6:-wlan0}"
else
  echo "$3 dev ${AUTO_IPV4:-wlan0}"
fi
SH

cat >"$auto_dir/bin/nmcli" <<'SH'
#!/bin/bash
case "$*" in
  *"device show tailscale0"*) printf 'tun\n99999999-9999-9999-9999-999999999999\n' ;;
  *"device show"*) printf '%s\n%s\n' wifi "$(cat "$AUTO_STUB/profile")" ;;
  *"connection show --active"*) printf '802-11-wireless:%s\nwireguard:99999999-9999-9999-9999-999999999999\n' "$(cat "$AUTO_STUB/profile")" ;;
  *"device wifi list"*)
    [[ $VPN_DURING == "scan" ]] && touch "$AUTO_STUB/vpn"
    [[ $DISABLE_DURING == "scan" ]] && omarchy-toggle timezone-auto off
    cat "$AUTO_STUB/scan" 2>/dev/null ;;
esac
SH

cat >"$auto_dir/bin/curl" <<'SH'
#!/bin/bash
url=${*: -1}
while (($#)); do
  case $1 in
    -A) printf '%s\n' "$2" >"$AUTO_STUB/user-agent"; shift 2 ;;
    --data) printf '%s' "$2" >"$AUTO_STUB/request"; shift 2 ;;
    *) shift ;;
  esac
done
case $url in
  *geolocate*)
    [[ $DISABLE_DURING == "beacon" ]] && omarchy-toggle timezone-auto off
    cat "$AUTO_STUB/beacon"
    printf '\n%s' "$(cat "$AUTO_STUB/beacon-status" 2>/dev/null || echo 200)"
    ;;
  *forecast*)
    touch "$AUTO_STUB/forecast"
    printf '{"timezone":"%s"}' "$(cat "$AUTO_STUB/meteo")"
    ;;
  *geo.omarchy.org*)
    [[ $VPN_DURING == "lookup" ]] && touch "$AUTO_STUB/vpn"
    echo called >>"$AUTO_STUB/geo-log"
    printf '{"timezone":"%s"}' "$(cat "$AUTO_STUB/ip-zone")"
    ;;
esac
SH

cat >"$auto_dir/bin/timedatectl" <<'SH'
#!/bin/bash
if [[ $1 == "show" ]]; then
  cat "$AUTO_STUB/zone"
else
  printf '%s\n' America/New_York America/Chicago America/Denver America/Phoenix Europe/Copenhagen Etc/GMT
fi
SH

cat >"$auto_dir/bin/sudo" <<'SH'
#!/bin/bash
[[ $1 == "-n" && $2 == "/usr/bin/omarchy-apply-timezone" ]] || exit 1
printf '%s\n' "$3" >"$AUTO_STUB/zone"
printf '%s\n' "$*" >>"$AUTO_STUB/changes"
SH

cat >"$auto_dir/bin/omarchy-shell" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$auto_dir/bin/omarchy-version" <<'SH'
#!/bin/bash
echo "4.2.0-1"
SH

cat >"$auto_dir/bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$AUTO_STUB/notify"
SH

chmod +x "$auto_dir/bin"/*

run_auto() {
  HOME="$auto_dir/home" XDG_RUNTIME_DIR="$auto_dir/run" OMARCHY_PATH="$ROOT" \
    PATH="$auto_dir/bin:$ROOT/bin:$PATH" "$@"
}

reset_auto() {
  rm -rf "${AUTO_STUB:?}"/* "$auto_dir/run"/*
  echo "12345678-1234-1234-1234-123456789abc" >"$AUTO_STUB/profile"
  echo "America/New_York" >"$AUTO_STUB/zone"
  echo "America/Chicago" >"$AUTO_STUB/meteo"
  echo '{"location":{"lat":36.16,"lng":-86.78},"accuracy":30}' >"$AUTO_STUB/beacon"
  echo "Europe/Copenhagen" >"$AUTO_STUB/ip-zone"
  cat >"$AUTO_STUB/scan" <<'EOF'
A4\:2B\:B0\:11\:22\:33:62:Cafe\: Upstairs
F2\:11\:22\:33\:44\:55:90:ISP Guest
A4\:2B\:B0\:11\:22\:44:40:Neighbors_nomap
00\:1A\:2B\:3C\:4D\:5E:80:Library
EOF
}

reset_auto
run_auto omarchy-toggle timezone-auto on
AUTO_IPV4=tailscale0 AUTO_IPV6=tailscale0 run_auto "$suggest"
[[ $(cat "$AUTO_STUB/zone") == "America/Chicago" ]] ||
  fail "auto timezone moves the clock from nearby Wi-Fi even behind a VPN" "$(cat "$AUTO_STUB/zone")"
jq -e '.considerIp == false and .fallbacks.ipf == false' "$AUTO_STUB/request" >/dev/null ||
  fail "BeaconDB requests disable IP fallback" "$(cat "$AUTO_STUB/request")"
macs=$(jq -r '[.wifiAccessPoints[].macAddress] | join(",")' "$AUTO_STUB/request")
[[ $macs == "f2:11:22:33:44:55,00:1a:2b:3c:4d:5e,a4:2b:b0:11:22:33" ]] ||
  fail "_nomap APs stay off the wire while locally administered ISP APs are kept, strongest first" "$macs"
[[ $(cat "$AUTO_STUB/user-agent") == "omarchy-timezone/4.2.0-1 (+https://omarchy.org)" ]] ||
  fail "User-Agent carries the Omarchy version" "$(cat "$AUTO_STUB/user-agent")"
undo_label=$(run_auto omarchy-i18n timezone.undo)
grep -Fq -- "--action $undo_label omarchy-network-suggest-timezone undo --with 12345678-1234-1234-1234-123456789abc America/Chicago America/New_York" "$AUTO_STUB/notify" ||
  fail "auto switch announces Undo with network and zone guards" "$(cat "$AUTO_STUB/notify")"
pass "auto timezone locates via BeaconDB behind a VPN and offers Undo"

# Stale Undo clicks (wrong network or cleared stamp) are ignored; a valid Undo
# restores the old timezone and declines that switch for the rest of the session.
echo "aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa" >"$AUTO_STUB/profile"
AUTO_IPV4=tailscale0 AUTO_IPV6=tailscale0 run_auto "$suggest" undo 12345678-1234-1234-1234-123456789abc America/Chicago America/New_York
[[ $(cat "$AUTO_STUB/zone") == "America/Chicago" ]] || fail "Undo after switching networks is ignored"

echo "12345678-1234-1234-1234-123456789abc" >"$AUTO_STUB/profile"
AUTO_IPV4=tailscale0 AUTO_IPV6=tailscale0 run_auto "$suggest" undo 12345678-1234-1234-1234-123456789abc America/Chicago America/New_York
[[ $(cat "$AUTO_STUB/zone") == "America/New_York" ]] || fail "Undo restores the previous timezone"
AUTO_IPV4=tailscale0 AUTO_IPV6=tailscale0 run_auto "$suggest"
[[ $(cat "$AUTO_STUB/zone") == "America/New_York" ]] || fail "an undone zone stays declined on the same network"
pass "auto timezone Undo reverts cleanly and suppresses re-switching on that network"

# Imprecise fixes and open-sea Etc zones are rejected, and IP fallback works
# only without a VPN.
reset_auto
echo '{"location":{"lat":36.16,"lng":-86.78},"accuracy":40000}' >"$AUTO_STUB/beacon"
AUTO_IPV4=tailscale0 AUTO_IPV6=tailscale0 run_auto "$suggest"
[[ $(cat "$AUTO_STUB/zone") == "America/New_York" && ! -f $AUTO_STUB/geo-log ]] ||
  fail "imprecise Wi-Fi fixes are rejected and never fall back to IP behind a VPN"

echo '{"location":{"lat":36.16,"lng":-86.78},"accuracy":30}' >"$AUTO_STUB/beacon"
echo "Etc/GMT" >"$AUTO_STUB/meteo"
AUTO_IPV4=tailscale0 AUTO_IPV6=tailscale0 run_auto "$suggest"
[[ $(cat "$AUTO_STUB/zone") == "America/New_York" ]] || fail "open-sea Etc zones are rejected"

echo '00\:1A\:2B\:3C\:4D\:5E:80:Library' >"$AUTO_STUB/scan"
run_auto "$suggest"
[[ $(cat "$AUTO_STUB/zone") == "Europe/Copenhagen" && -f $AUTO_STUB/geo-log ]] ||
  fail "auto timezone falls back to geo.omarchy.org when Wi-Fi cannot locate and no VPN is active"

reset_auto
: >"$AUTO_STUB/scan"
VPN_DURING=lookup run_auto "$suggest"
[[ -f $AUTO_STUB/geo-log && ! -f $AUTO_STUB/changes ]] ||
  fail "a VPN connecting during IP lookup discards the answer"
reset_auto
: >"$AUTO_STUB/scan"
VPN_DURING=scan run_auto "$suggest"
[[ ! -f $AUTO_STUB/geo-log ]] || fail "a VPN connecting during the scan prevents IP lookup"
pass "auto timezone checks the direct route before and after IP fallback"

# Different DST rules (e.g. Denver vs Phoenix in winter) still switch in auto mode.
reset_auto
echo "America/Denver" >"$AUTO_STUB/zone"
echo "America/Phoenix" >"$AUTO_STUB/meteo"
AUTO_IPV4=tailscale0 AUTO_IPV6=tailscale0 run_auto "$suggest"
[[ $(cat "$AUTO_STUB/zone") == "America/Phoenix" ]] ||
  fail "auto timezone switches zones with different DST rules even when their current offset matches"
pass "auto timezone rejects imprecise/Etc fixes, honors DST zone changes, and falls back to IP only off VPN"

reset_auto
DISABLE_DURING=beacon run_auto "$suggest"
[[ -f $AUTO_STUB/request && ! -f $AUTO_STUB/forecast && ! -f $AUTO_STUB/geo-log ]] ||
  fail "turning off auto timezone during BeaconDB lookup stops further requests"
reset_auto
run_auto omarchy-toggle timezone-auto on
DISABLE_DURING=scan run_auto "$suggest"
[[ ! -f $AUTO_STUB/request && ! -f $AUTO_STUB/geo-log && ! -f $AUTO_STUB/changes ]] ||
  fail "turning off auto timezone during a scan keeps access points private and the clock unchanged"

# Toggle flips the flag, checks immediately and announces both states.
run_auto omarchy-toggle-timezone-auto
[[ -f $auto_dir/home/.local/state/omarchy/toggles/timezone-auto ]] || fail "toggle turns auto timezone on"
timeout 10 bash -c 'until grep -Fq "omarchy-network-suggest-timezone undo" "$AUTO_STUB/notify"; do sleep 0.05; done' ||
  fail "enabling auto timezone starts a lookup"
enabled_text=$(run_auto omarchy-i18n timezone.autoEnabled)
grep -Fq -- "$enabled_text" "$AUTO_STUB/notify" || fail "enabling notifies with translated text"
run_auto omarchy-toggle-timezone-auto
[[ ! -f $auto_dir/home/.local/state/omarchy/toggles/timezone-auto ]] || fail "toggle turns auto timezone off"
disabled_text=$(run_auto omarchy-i18n timezone.autoDisabled)
grep -Fq -- "$disabled_text" "$AUTO_STUB/notify" || fail "disabling notifies with translated text"
pass "auto timezone toggle switches the flag and notifies"
