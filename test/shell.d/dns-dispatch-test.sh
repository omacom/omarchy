#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

dns="$ROOT/bin/omarchy-dns"

if [[ ${1:-} != "--inside" ]]; then
  [[ -x $ROOT/bin/omarchy-dns-dispatch ]] ||
    fail "dispatcher hook is executable so NetworkManager can run it"
  pass "DNS dispatcher hook is executable"

  # omarchy-dns pins PATH and reads /etc/systemd/resolved.conf as root, so run
  # the rest once inside a private user+mount namespace with an nmcli stub over
  # /usr/local/bin and a scratch resolved.conf bound over the real one.
  if ! unshare --user --map-root-user --mount true 2>/dev/null; then
    skip "dns dispatcher checks need unprivileged user and mount namespaces"
    exit 0
  fi
  exec unshare --user --map-root-user --mount bash "$0" --inside
fi

uuid=11111111-2222-3333-4444-555555555555
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

mkdir -p "$work/bin"
cat >"$work/bin/nmcli" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$STUB_LOG"
# STUB_PORT names the one profile that is a bridge port; STUB_REJECT the one
# whose modify nmcli refuses.
controller=""
if [[ -n ${STUB_PORT:-} && ${*: -1} == "$STUB_PORT" ]]; then
  controller=br0
fi
case "$*" in
  "-g GENERAL.DBUS-PATH connection show "*)
    [[ ${STUB_EXTERNAL:-no} != "yes" && ${STUB_ACTIVE:-no} != "yes" ]] || echo /org/freedesktop/NetworkManager/ActiveConnection/1
    ;;
  "-t -f UUID,TYPE connection show") printf '%s\n' "${STUB_PROFILES:-}" ;;
  "device reapply wlan0") [[ ${STUB_REAPPLY:-yes} == yes ]] ;;
  "-g GENERAL.CON-UUID device show wlan0") echo "$STUB_UUID" ;;
  "--escape no -g connection.type,connection.controller,ipv4.method,ipv4.ignore-auto-dns,ipv6.method,ipv6.ignore-auto-dns,ipv4.dns,ipv6.dns connection show "*)
    # nmcli prints nothing for a port's ip settings, since it has none.
    if [[ -n $controller ]]; then
      printf '%s\n%s\n' "${STUB_TYPE:-802-3-ethernet}" "$controller"
    else
      printf '%s\n\n%s\n%s\n%s\n%s\n%s\n%s\n' "${STUB_TYPE:-802-3-ethernet}" "${STUB_METHOD4:-auto}" "${STUB_IGNORE4:-no}" "${STUB_METHOD6:-auto}" "${STUB_IGNORE6:-no}" "${STUB_DNS4-1.1.1.1,1.0.0.1}" "${STUB_DNS6-2606:4700:4700::1111,2606:4700:4700::1001}"
    fi
    ;;
  "connection modify ${STUB_REJECT:-none} "*) exit 1 ;;
esac
SH
cat >"$work/bin/busctl" <<'SH'
#!/bin/bash
echo "u ${STUB_FLAGS:-128}"
SH
# With STUB_FLOCK_SIGNAL set, report on that descriptor which file is about to
# be locked, then lock it for real, so the test knows a child has reached the
# lock without guessing how long it takes to get there.
cat >"$work/bin/flock" <<'SH'
#!/bin/bash
if [[ -n ${STUB_FLOCK_SIGNAL:-} ]]; then
  readlink "/proc/self/fd/${*: -1}" >&"$STUB_FLOCK_SIGNAL"
fi
exec /usr/bin/flock "$@"
SH
cat >"$work/bin/systemctl" <<'SH'
#!/bin/bash
# Report every unit inactive so the provider path skips its NetworkManager
# reloads; reload/restart of resolved just succeed.
[[ $1 != "is-active" ]]
SH
chmod +x "$work/bin/nmcli" "$work/bin/systemctl" "$work/bin/busctl" "$work/bin/flock"
touch "$work/resolved.conf"
mount --bind "$work/bin" /usr/local/bin
mount --bind "$work/resolved.conf" /etc/systemd/resolved.conf
mkdir -p "$work/lock" "$work/NetworkManager"
mount --bind "$work/lock" /run/lock
mount --bind "$work/NetworkManager" /etc/NetworkManager

cloudflare='[Resolve]
DNS=1.1.1.1#cloudflare-dns.com 1.0.0.1#cloudflare-dns.com 2606:4700:4700::1111#cloudflare-dns.com 2606:4700:4700::1001#cloudflare-dns.com'
dhcp='[Resolve]
DNSOverTLS=no'

# pin <resolved.conf body> <connection type> <ipv4.ignore-auto-dns> [ipv6.ignore-auto-dns] [ipv6.method] [ipv4.method]
pin() {
  printf '%s\n' "$1" >"$work/resolved.conf"
  : >"$work/log"
  STUB_LOG="$work/log" STUB_TYPE="$2" STUB_IGNORE4="$3" STUB_IGNORE6="${4:-$3}" STUB_METHOD6="${5:-auto}" STUB_METHOD4="${6:-auto}" \
    bash "$dns" --pin-connection "$uuid" wlan0
}

refute_modify() {
  if grep -q '^connection modify' "$work/log"; then
    fail "$1" "log: $(cat "$work/log")"
  fi
  pass "$1"
}

modify="connection modify $uuid ipv4.ignore-auto-dns yes ipv4.dns 1.1.1.1 1.0.0.1 ipv6.ignore-auto-dns yes ipv6.dns 2606:4700:4700::1111 2606:4700:4700::1001"

for type in 802-11-wireless 802-3-ethernet bridge bond vlan team; do
  pin "$cloudflare" "$type" no
  grep -Fx "$modify" "$work/log" >/dev/null ||
    fail "dispatcher pins the provider on a new $type profile" "log: $(cat "$work/log")"
  grep -Fx 'device reapply wlan0' "$work/log" >/dev/null ||
    fail "dispatcher reapplies the device so the pinned DNS takes effect now"
done
pass "dispatcher pins the provider on uplink profiles that still take DHCP DNS"

STUB_ACTIVE=yes STUB_FLAGS=65 pin "$cloudflare" bridge no
grep -Fx "$modify" "$work/log" >/dev/null ||
  fail "dispatcher pins a managed bridge with non-external activation flags" "log: $(cat "$work/log")"
pass "dispatcher pins a managed bridge with non-external activation flags"

STUB_EXTERNAL=yes STUB_DNS4="" STUB_DNS6="" pin "$cloudflare" bridge no
refute_modify "dispatcher leaves externally managed bridges alone"

for provider in Cloudflare DHCP; do
  printf '%s\n' "$dhcp" >"$work/resolved.conf"
  : >"$work/log"
  STUB_LOG="$work/log" STUB_EXTERNAL=yes STUB_PROFILES="$uuid:bridge" STUB_TYPE=bridge \
    bash "$dns" "$provider" </dev/null >/dev/null 2>&1
  refute_modify "$provider leaves externally managed bridges alone"
done

printf '%s\n' "$cloudflare" >"$work/resolved.conf"
bash "$dns" --has-managed-dns && fail "manual DNS alone does not identify an Omarchy selection"
STUB_LOG=/dev/null bash "$dns" Cloudflare
bash "$dns" --has-managed-dns || fail "recognizes the generated provider without the old drop-in"
pass "only the generated resolved.conf identifies a legacy provider"

for saved in 192.0.2.53 1.1.1.1,1.0.0.1; do
  STUB_LOG=/dev/null bash "$dns" Cloudflare
  : >"$work/log"
  STUB_LOG="$work/log" STUB_PROFILES="$uuid:bridge" STUB_TYPE=bridge STUB_METHOD4=manual STUB_IGNORE4=yes STUB_DNS4=$saved STUB_METHOD6=disabled \
    bash "$dns" DHCP
  if [[ $saved == "192.0.2.53" ]]; then
    refute_modify "DHCP preserves a static bridge's own DNS"
  else
    grep -Fq "connection modify $uuid ipv4.ignore-auto-dns no ipv4.dns " "$work/log" ||
      fail "DHCP clears the outgoing provider on a pinned bridge"
  fi
done

# A bridge or bond port is an Ethernet profile that takes its IP settings from
# the controller, and nmcli prints none of them.
STUB_PORT=$uuid pin "$cloudflare" 802-3-ethernet no ||
  fail "dispatcher succeeds on a bridge port" "log: $(cat "$work/log")"
refute_modify "dispatcher leaves a bridge port to its controller"

for type in vpn tun wireguard; do
  pin "$cloudflare" "$type" no
  refute_modify "dispatcher leaves $type connections to the DNS they push"
done

pin "$cloudflare" 802-11-wireless yes no
grep -Fx "$modify" "$work/log" >/dev/null ||
  fail "dispatcher pins a profile whose IPv6 DNS is still automatic" "log: $(cat "$work/log")"
pass "dispatcher pins a profile whose IPv6 DNS is still automatic"

pin "$cloudflare" 802-11-wireless yes
refute_modify "dispatcher leaves an already pinned profile alone"

: >"$work/log"
STUB_LOG="$work/log" STUB_TYPE=802-11-wireless STUB_IGNORE4=yes STUB_IGNORE6=yes \
  bash "$dns" --pin-connection "$uuid" wlan0 --reapply
grep -Fx 'device reapply wlan0' "$work/log" >/dev/null ||
  fail "migration reapplies the active device when the saved profile already matches"
refute_modify "migration does not rewrite a saved profile that already matches"

STUB_REAPPLY=no STUB_UUID=$uuid pin "$cloudflare" 802-11-wireless no
grep -Fx "${modify/connection modify $uuid/device modify wlan0}" "$work/log" >/dev/null ||
  fail "dispatcher applies just DNS when Wi-Fi cannot reapply a saved SSID change"
pass "live DNS survives a rejected profile reapply"

STUB_DNS4=192.0.2.53 pin "$cloudflare" 802-3-ethernet yes
grep -Fx "$modify" "$work/log" >/dev/null ||
  fail "dispatcher restores provider DNS after a static DNS edit" "log: $(cat "$work/log")"
pass "dispatcher restores provider DNS after a static DNS edit"

STUB_DNS6=2001:db8::53 pin "$cloudflare" 802-3-ethernet yes
grep -Fx "$modify" "$work/log" >/dev/null ||
  fail "dispatcher restores provider DNS when only IPv6 differs" "log: $(cat "$work/log")"
pass "dispatcher restores provider DNS when only IPv6 differs"

STUB_DNS6="" pin '[Resolve]
DNS=1.1.1.1 1.0.0.1' 802-3-ethernet yes
refute_modify "dispatcher leaves matching IPv4-only Custom DNS alone"

pin '[Resolve]
DNS=1.1.1.1 1.0.0.1 2606:4700:4700:0:0:0:0:1111 2606:4700:4700::1001' 802-3-ethernet yes
refute_modify "dispatcher leaves equivalent IPv6 addresses in place"

# nmcli refuses ipv6.dns on a profile with IPv6 disabled and fails the whole
# modify, which would leave IPv4 on DHCP DNS too.
for method in disabled ignore link-local; do
  pin "$cloudflare" 802-11-wireless no no "$method"
  grep -Fx "connection modify $uuid ipv4.ignore-auto-dns yes ipv4.dns 1.1.1.1 1.0.0.1" "$work/log" >/dev/null ||
    fail "dispatcher pins only IPv4 on a profile with ipv6.method=$method" "log: $(cat "$work/log")"
done
pass "dispatcher pins only IPv4 on a profile whose IPv6 takes no DNS"

pin "$cloudflare" 802-11-wireless yes no disabled
refute_modify "dispatcher leaves a profile alone once IPv4 is pinned and IPv6 is disabled"

for method in disabled link-local; do
  pin "$cloudflare" 802-3-ethernet no no auto "$method"
  grep -Fx "connection modify $uuid ipv6.ignore-auto-dns yes ipv6.dns 2606:4700:4700::1111 2606:4700:4700::1001" "$work/log" >/dev/null ||
    fail "dispatcher pins only IPv6 on a profile with ipv4.method=$method" "log: $(cat "$work/log")"
done
pass "dispatcher pins only IPv6 on a profile whose IPv4 takes no DNS"

# A hotspot shares the host's uplink and resolver; even with IPv6 shared too,
# it has no DNS of its own to pin.
pin "$cloudflare" 802-11-wireless no no shared shared
refute_modify "dispatcher leaves a hotspot alone"

pin "$cloudflare" 802-3-ethernet no no disabled disabled
refute_modify "dispatcher leaves a profile alone when neither family takes DNS"

pin "$dhcp" 802-11-wireless no
refute_modify "dispatcher does nothing while DHCP DNS is the selected provider"

# Provider switches and the hook share one lock, so a hook can't pin servers
# from a resolved.conf a switch is about to replace. Hold the lock, start each
# side in the background, and once it reports that it is taking the lock,
# check it has done nothing yet, then that it finishes the job once the lock
# is released. The child must not inherit the held descriptor, or releasing it
# here would not unlock.
hold_lock() {
  exec {held}>"$work/lock/omarchy-dns.lock"
  flock -x "$held"
}

release_lock() {
  exec {held}>&-
}

# Reads the stub flock's report from a child started with STUB_FLOCK_SIGNAL=9
# and 9>"$work/lock-signal": true once the child is taking the DNS lock. A
# child that exits without locking closes the pipe, so the read ends instead
# of hanging.
reached_lock() {
  local signal path=""

  exec {signal}<"$work/lock-signal"
  read -r -u "$signal" path || true
  exec {signal}<&-
  [[ $path == "/run/lock/omarchy-dns.lock" ]]
}

mkfifo "$work/lock-signal"
printf '%s\n' "$cloudflare" >"$work/resolved.conf"
: >"$work/log"
hold_lock
STUB_LOG="$work/log" STUB_TYPE=802-11-wireless STUB_IGNORE4=no STUB_IGNORE6=no STUB_FLOCK_SIGNAL=9 \
  bash "$dns" --pin-connection "$uuid" wlan0 {held}>&- 9>"$work/lock-signal" &
pid=$!
reached_lock || fail "dispatcher takes the DNS lock" "log: $(cat "$work/log")"
[[ ! -s $work/log ]] || fail "dispatcher leaves profiles alone while a provider change holds the lock" "log: $(cat "$work/log")"
release_lock
wait "$pid" || fail "dispatcher finishes once the lock is released"
grep -Fx "$modify" "$work/log" >/dev/null ||
  fail "dispatcher pins the profile once the lock is released" "log: $(cat "$work/log")"
pass "dispatcher waits for an in-flight provider change, then pins"

printf '%s\n' "$dhcp" >"$work/resolved.conf"
hold_lock
STUB_LOG="$work/log" STUB_FLOCK_SIGNAL=9 bash "$dns" Cloudflare {held}>&- 9>"$work/lock-signal" </dev/null >/dev/null 2>&1 &
pid=$!
reached_lock || fail "provider switch takes the DNS lock"
if grep -q '^DNS=' "$work/resolved.conf"; then
  fail "provider switch leaves resolved.conf alone while the hook holds the lock"
fi
release_lock
wait "$pid" || fail "provider switch finishes once the lock is released"
grep -q '^DNS=1.1.1.1#cloudflare-dns.com' "$work/resolved.conf" ||
  fail "provider switch writes resolved.conf once the lock is released" "got: $(cat "$work/resolved.conf")"
pass "provider switch waits for an in-flight hook, then applies"

# Custom prompts for its servers. A prompt left open must not hold the lock:
# with Custom waiting on input, the lock is free and the hook still pins, then
# Custom applies what it is given. Custom prints its prompt right before it
# reads, so reading the prompt from its output means it is waiting; a Custom
# that exits without asking ends the read instead.
mkfifo "$work/custom-input" "$work/custom-output"
printf '%s\n' "$cloudflare" >"$work/resolved.conf"
STUB_LOG=/dev/null bash "$dns" Custom <"$work/custom-input" >"$work/custom-output" 2>&1 &
custom_pid=$!
exec {custom_input}>"$work/custom-input"
exec {custom_output}<"$work/custom-output"
prompt=""
read -r -u "$custom_output" prompt || true
[[ $prompt == "Enter your DNS servers"* ]] || fail "Custom prompts for its servers" "got: $prompt"
flock -n "$work/lock/omarchy-dns.lock" true ||
  fail "Custom leaves the DNS lock free while it waits at its prompt"
: >"$work/log"
STUB_LOG="$work/log" STUB_TYPE=802-11-wireless STUB_IGNORE4=no STUB_IGNORE6=no \
  bash "$dns" --pin-connection "$uuid" wlan0 {custom_input}>&- ||
  fail "dispatcher runs while Custom waits at its prompt"
grep -Fx "$modify" "$work/log" >/dev/null ||
  fail "dispatcher pins while Custom waits at its prompt" "log: $(cat "$work/log")"
printf '%s\n' "9.9.9.9 149.112.112.112" >&"$custom_input"
exec {custom_input}>&-
wait "$custom_pid" || fail "Custom finishes once it reads its servers"
exec {custom_output}<&-
grep -Fx 'DNS=9.9.9.9 149.112.112.112' "$work/resolved.conf" >/dev/null ||
  fail "Custom writes the servers it read" "got: $(cat "$work/resolved.conf")"
pass "an open Custom prompt does not hold up the dispatcher"

# A provider switch skips ports and keeps going past a profile nmcli rejects,
# so later profiles, resolved.conf and the reloads are still reached.
port=22222222-3333-4444-5555-666666666666
bad=33333333-4444-5555-6666-777777777777
last=44444444-5555-6666-7777-888888888888
profiles="$port:802-3-ethernet
$bad:802-11-wireless
$last:802-11-wireless"
for provider in Cloudflare DHCP; do
  printf '%s\n' "$dhcp" >"$work/resolved.conf"
  : >"$work/log"
  if STUB_LOG="$work/log" STUB_PROFILES="$profiles" STUB_PORT="$port" STUB_REJECT="$bad" \
    bash "$dns" "$provider" </dev/null >/dev/null 2>&1; then
    fail "$provider switch reports the profile it could not update"
  fi
  if grep -q "^connection modify $port " "$work/log"; then
    fail "$provider switch leaves a bridge port alone" "log: $(cat "$work/log")"
  fi
  grep -q "^connection modify $last " "$work/log" ||
    fail "$provider switch keeps going past a rejected profile" "log: $(cat "$work/log")"
done
pass "provider switches skip ports and keep going past a rejected profile"

umount /etc/systemd/resolved.conf
mkdir "$work/systemd"
mount --bind "$work/systemd" /etc/systemd
printf '%s\n' "$dhcp" > "$work/systemd/resolved.conf"
legacy="$work/NetworkManager/conf.d/20-omarchy-dns.conf"
mkdir -p "$(dirname "$legacy")"
printf '[global-dns]\n\n[global-dns-domain-*]\nservers=8.8.8.8,8.8.4.4,2001:4860:4860::8888,2001:4860:4860::8844\n' > "$legacy"
: >"$work/log"
STUB_LOG="$work/log" bash "$dns" --migrate-global-dns
grep -Fx 'DNS=8.8.8.8#dns.google 8.8.4.4#dns.google 2001:4860:4860::8888#dns.google 2001:4860:4860::8844#dns.google' "$work/systemd/resolved.conf" >/dev/null ||
  fail "migration restores the preset servers and TLS names from the legacy drop-in"
grep -Fx 'DNSOverTLS=opportunistic' "$work/systemd/resolved.conf" >/dev/null ||
  fail "migration restores the preset TLS mode after switching from DHCP"
[[ ! -e $legacy ]] || fail "migration retires the global drop-in after restoring the preset"
refute_modify "migration restores the saved provider without rewriting inactive profiles"

printf '[global-dns-domain-' > "$legacy"
cp "$work/systemd/resolved.conf" "$work/expected-resolved.conf"
STUB_LOG="$work/log" bash "$dns" --migrate-global-dns
[[ ! -e $legacy ]] || fail "migration retires a truncated drop-in"
cmp -s "$work/expected-resolved.conf" "$work/systemd/resolved.conf" ||
  fail "migration keeps the current resolver settings when the drop-in has no server list"
pass "migration retires a truncated drop-in and preserves the current resolver settings"

printf '[global-dns-domain-*]\nservers=192.0.2.53,typo,2001:db8::53#dns.test\n' > "$legacy"
STUB_LOG="$work/log" bash "$dns" --migrate-global-dns
grep -Fx 'DNS=192.0.2.53 2001:db8::53#dns.test' "$work/systemd/resolved.conf" >/dev/null ||
  fail "migration keeps valid Custom servers without passing a typo to active profiles"
[[ ! -e $legacy ]] || fail "migration retires a malformed Custom drop-in"
pass "migration recovers valid Custom servers from a partially rejected list"

cp "$work/systemd/resolved.conf" "$work/expected-resolved.conf"
printf '[global-dns-domain-*]\nservers=typo\n' > "$legacy"
STUB_LOG="$work/log" bash "$dns" --migrate-global-dns
if STUB_LOG="$work/log" bash "$dns" Custom <<<"192.0.2.54 typo" >/dev/null 2>&1; then
  fail "Custom rejects a malformed list before writing it"
fi
cmp -s "$work/expected-resolved.conf" "$work/systemd/resolved.conf" ||
  fail "an unusable Custom list leaves the prior resolver intact"
pass "invalid Custom input preserves the previous resolver"
