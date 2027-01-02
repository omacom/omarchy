#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  skip "restart fixtures require an unprivileged user; root entry always uses real sysfs"
  exit 0
fi

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/bin" "$tmp_dir/net"

cat >"$tmp_dir/bin/rfkill" <<'EOF'
#!/bin/bash
printf 'rfkill %s\n' "$*" >>"$CALLS"
if [[ $* == "--raw --noheadings --output HARD list wifi" ]]; then
  printf '%s\n' "${WIFI_HARD_BLOCK:-unblocked}"
elif [[ $1 == "list" ]]; then
  printf '0: phy0: Wireless LAN\n\tSoft blocked: no\n\tHard blocked: no\n'
fi
EOF

cat >"$tmp_dir/bin/nmcli" <<'EOF'
#!/bin/bash
printf 'nmcli %s\n' "$*" >>"$CALLS"
EOF

cat >"$tmp_dir/bin/sudo" <<'EOF'
#!/bin/bash
printf 'sudo %s\n' "$*" >>"$CALLS"
exit 1
EOF

cat >"$tmp_dir/bin/modprobe" <<'EOF'
#!/bin/bash
printf 'modprobe %s\n' "$*" >>"$CALLS"
EOF

cat >"$tmp_dir/bin/lsmod" <<'EOF'
#!/bin/bash
cat "$LSMOD_FILE"
EOF

chmod +x "$tmp_dir/bin"/*

add_iface() {
  local name=$1
  local driver=$2 module=${3:-$2}

  mkdir -p "$tmp_dir/net/$name/wireless" "$tmp_dir/net/$name/device" "$tmp_dir/drivers/$driver" "$tmp_dir/modules/$module/holders"
  ln -sfn "$tmp_dir/modules/$module" "$tmp_dir/drivers/$driver/module"
  ln -sfn "$tmp_dir/drivers/$driver" "$tmp_dir/net/$name/device/driver"
}

run_restart() {
  : >"$tmp_dir/calls"
  set +e
  # Match the protected interpreter and allow TERM even if the surrounding
  # test runner ignores it. Only signal this fixture's shell, never its parent.
  CALLS="$tmp_dir/calls" LSMOD_FILE="$tmp_dir/lsmod" \
    OMARCHY_WIFI_NET_ROOT="$tmp_dir/net" \
    PATH="$tmp_dir/bin:$PATH" \
    env --default-signal=TERM /bin/bash -pc '
      set -euo pipefail
      source "$ROOT/install/helpers/wifi-restart.sh"
      NET_ROOT=$OMARCHY_WIFI_NET_ROOT
      export RESTART_PID=$BASHPID
      wifi_restart "$@"
    ' bash "$@" >/dev/null
  echo $? >"$tmp_dir/rc"
  set -e
}

# A wedged AX210 is the case this command used to miss: rfkill was already
# clear, and only unloading iwlmvm+iwlwifi brought the firmware back.
printf 'iwlmvm 1 0\niwlwifi 1 1\n' >"$tmp_dir/lsmod"
add_iface wlp9s0 iwlwifi
run_restart

grep -qx 'rfkill unblock wifi' "$tmp_dir/calls" ||
  fail "wifi still lifts the rfkill block" "$(cat "$tmp_dir/calls")"
grep -qx 'modprobe -r -- iwlmvm iwlwifi' "$tmp_dir/calls" ||
  fail "wifi unloads iwlmvm before iwlwifi" "$(cat "$tmp_dir/calls")"
grep -qx 'modprobe -- iwlwifi' "$tmp_dir/calls" ||
  fail "wifi reloads iwlwifi" "$(cat "$tmp_dir/calls")"
grep -qx 'nmcli radio wifi on' "$tmp_dir/calls" ||
  fail "wifi turns the radio back on after the reload" "$(cat "$tmp_dir/calls")"
pass "wifi reloads a wedged iwlwifi/iwlmvm radio"

[[ $(<"$tmp_dir/rc") == "0" ]] ||
  fail "wifi reports success when the driver reloads" "$(cat "$tmp_dir/rc")"
pass "wifi reports success when the driver reloads"

WIFI_HARD_BLOCK=blocked run_restart
[[ $(<"$tmp_dir/rc") == "1" ]] || fail "wifi reports success while still hardware-blocked"
pass "manual restart reports a hardware block after software unblock"

# BE200+ uses iwlmld, not iwlmvm. Same PCI driver name, different helper.
printf 'iwlmld 1 0\niwlwifi 1 1\n' >"$tmp_dir/lsmod"
rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
mkdir -p "$tmp_dir/net"
add_iface wlan0 iwlwifi
run_restart

grep -qx 'modprobe -r -- iwlmld iwlwifi' "$tmp_dir/calls" ||
  fail "wifi unloads iwlmld before iwlwifi" "$(cat "$tmp_dir/calls")"
pass "wifi reloads a wedged iwlwifi/iwlmld radio"


# Older Intel cards use iwldvm.
printf 'iwldvm 1 0\niwlwifi 1 1\n' >"$tmp_dir/lsmod"
rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
mkdir -p "$tmp_dir/net"
add_iface wlan0 iwlwifi
run_restart

grep -qx 'modprobe -r -- iwldvm iwlwifi' "$tmp_dir/calls" ||
  fail "wifi unloads iwldvm before iwlwifi" "$(cat "$tmp_dir/calls")"
pass "wifi reloads a wedged iwlwifi/iwldvm radio"



# RTL8852BE (#7003) binds as rtw89_8852be. There is no Intel-style helper.
printf 'rtw89_8852be 1 0\n' >"$tmp_dir/lsmod"
rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
mkdir -p "$tmp_dir/net"
add_iface wlp2s0 rtw89_8852be
run_restart

grep -qx 'modprobe -r -- rtw89_8852be' "$tmp_dir/calls" ||
  fail "wifi unloads the Realtek PCI driver" "$(cat "$tmp_dir/calls")"
grep -qx 'modprobe -- rtw89_8852be' "$tmp_dir/calls" ||
  fail "wifi reloads the Realtek PCI driver" "$(cat "$tmp_dir/calls")"
grep -q iwlwifi "$tmp_dir/calls" &&
  fail "wifi does not touch iwlwifi on a Realtek radio" "$(cat "$tmp_dir/calls")"
pass "wifi reloads a wedged rtw89 radio"

rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
add_iface wlan0 ath12k_wifi7_pci ath12k_wifi7
run_restart --interface wlan0
grep -qx 'modprobe -r -- ath12k_wifi7' "$tmp_dir/calls" &&
  grep -qx 'modprobe -- ath12k_wifi7' "$tmp_dir/calls" ||
  fail "targeted restart must use the loadable Qualcomm module" "$(cat "$tmp_dir/calls")"
add_iface wlan1 ath12k_wifi7_ahb ath12k_wifi7
run_restart --interface wlan0
[[ $(<"$tmp_dir/rc") == "1" && ! -s $tmp_dir/calls ]] ||
  fail "distinct driver names hid another radio on the same module" "$(cat "$tmp_dir/calls")"
run_restart
(( $(grep -cx 'modprobe -r -- ath12k_wifi7' "$tmp_dir/calls") == 1 )) &&
  (( $(grep -cx 'modprobe -- ath12k_wifi7' "$tmp_dir/calls") == 1 )) ||
  fail "manual restart must reload the shared Qualcomm module only once" "$(cat "$tmp_dir/calls")"
pass "the module, not the driver name, determines reload and sibling protection"

rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
add_iface wlan0 brcmfmac
holders="$tmp_dir/modules/brcmfmac/holders"
mkdir "$holders/brcmfmac_wcc"
run_restart --interface wlan0
grep -qx 'modprobe -r -- brcmfmac_wcc brcmfmac' "$tmp_dir/calls" &&
  grep -qx 'modprobe -- brcmfmac' "$tmp_dir/calls" ||
  fail "Broadcom reload must release the vendor module first" "$(cat "$tmp_dir/calls")"
mkdir "$holders/brcmfmac_cyw"
run_restart --interface wlan0
[[ $(<"$tmp_dir/rc") == "1" && ! -s $tmp_dir/calls ]] ||
  fail "Broadcom reload must not detach a chip from a shared core" "$(cat "$tmp_dir/calls")"
pass "Broadcom reload releases wcc only when no other module holds the core"

# The core can become busy between checking its holders and unloading it.
rmdir "$holders/brcmfmac_cyw"
mv "$tmp_dir/bin/modprobe" "$tmp_dir/modprobe"
cat >"$tmp_dir/bin/modprobe" <<'EOF'
#!/bin/bash
holder="$OMARCHY_WIFI_NET_ROOT/wlan0/device/driver/module/holders/brcmfmac_wcc"
if [[ $1 == "-r" ]]; then
  rmdir "$holder"
  exit 1
elif [[ $* == "-- brcmfmac_wcc" ]]; then
  mkdir "$holder"
fi
EOF
chmod +x "$tmp_dir/bin/modprobe"
run_restart --interface wlan0
[[ $(<"$tmp_dir/rc") == "1" && -d $holders/brcmfmac_wcc ]] ||
  fail "a failed core removal must restore the Broadcom vendor module"
mv "$tmp_dir/modprobe" "$tmp_dir/bin/modprobe"
pass "a partial Broadcom unload restores the chip driver"

# Two virtual interfaces on one phy must not unload the driver twice.
printf 'iwlmvm 1 0\niwlwifi 1 1\n' >"$tmp_dir/lsmod"
rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
mkdir -p "$tmp_dir/net"
add_iface wlp9s0 iwlwifi
add_iface p2p-dev-wlp9s0 iwlwifi
run_restart

unload_count=$(grep -c 'modprobe -r -- iwlmvm iwlwifi' "$tmp_dir/calls" || true)
(( unload_count == 1 )) ||
  fail "wifi reloads a shared driver once" "$(cat "$tmp_dir/calls")"
pass "wifi reloads a shared driver once"

# No wireless device: still unblock and turn the radio on.
rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
mkdir -p "$tmp_dir/net"
printf '' >"$tmp_dir/lsmod"
run_restart

grep -q 'modprobe' "$tmp_dir/calls" &&
  fail "wifi does not reload a driver when none is bound" "$(cat "$tmp_dir/calls")"
grep -qx 'rfkill unblock wifi' "$tmp_dir/calls" ||
  fail "wifi still unblocks when no device is present" "$(cat "$tmp_dir/calls")"
grep -qx 'nmcli radio wifi on' "$tmp_dir/calls" ||
  fail "wifi still enables the radio when no device is present" "$(cat "$tmp_dir/calls")"
pass "wifi skips the reload when no radio is bound"

[[ $(<"$tmp_dir/rc") == "0" ]] ||
  fail "wifi still succeeds when there is no driver to reload" "$(cat "$tmp_dir/rc")"

# A loaded module can leave one of two physical adapters missing.
add_iface wlan0 iwlwifi
add_iface wlan1 iwlwifi
cat >"$tmp_dir/bin/modprobe" <<'EOF'
#!/bin/bash
if [[ $1 == "-r" ]]; then
  mv "$OMARCHY_WIFI_NET_ROOT/wlan0" "$OMARCHY_WIFI_NET_ROOT/../missing"
fi
EOF
run_restart
[[ $(<"$tmp_dir/rc") == "1" ]] ||
  fail "manual restart reported success with a missing adapter"
pass "manual restart notices a missing adapter even when its sibling returns"

# A failed unload must not look like success to the watcher.
cat >"$tmp_dir/bin/modprobe" <<'EOF'
#!/bin/bash
printf 'modprobe %s\n' "$*" >>"$CALLS"
[[ $1 == "-r" ]] && exit 1
exit 0
EOF
chmod +x "$tmp_dir/bin/modprobe"
printf 'iwlmvm 1 0\niwlwifi 1 1\n' >"$tmp_dir/lsmod"
rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
mkdir -p "$tmp_dir/net"
add_iface wlp9s0 iwlwifi
run_restart
[[ $(<"$tmp_dir/rc") == "1" ]] ||
  fail "wifi reports a failed driver unload" "$(cat "$tmp_dir/rc"; cat "$tmp_dir/calls")"
grep -qx 'modprobe -- iwlwifi' "$tmp_dir/calls" &&
  fail "wifi does not reload after a failed unload" "$(cat "$tmp_dir/calls")"
pass "wifi reports a failed driver unload"

# Unload succeeded, insert failed: retry insert and do not exit 0.
cat >"$tmp_dir/bin/modprobe" <<'EOF'
#!/bin/bash
printf 'modprobe %s\n' "$*" >>"$CALLS"
[[ $1 == "-r" ]] && exit 0
exit 1
EOF
chmod +x "$tmp_dir/bin/modprobe"
printf 'iwlmvm 1 0\niwlwifi 1 1\n' >"$tmp_dir/lsmod"
rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
mkdir -p "$tmp_dir/net"
add_iface wlp9s0 iwlwifi
run_restart
[[ $(<"$tmp_dir/rc") == "1" ]] ||
  fail "wifi reports a failed driver insert" "$(cat "$tmp_dir/rc"; cat "$tmp_dir/calls")"
(( $(grep -c 'modprobe -- iwlwifi' "$tmp_dir/calls" || true) >= 2 )) ||
  fail "wifi retries a failed insert" "$(cat "$tmp_dir/calls")"
pass "wifi reports a failed driver insert"

# Deliver the timeout signal in the gap after removal, without racing a timer.
# The helper must still reinsert by name when there is no interface to find.
cat >"$tmp_dir/bin/modprobe" <<'EOF'
#!/bin/bash
printf 'modprobe %s\n' "$*" >>"$CALLS"
if [[ $1 == "-r" ]]; then
  mv "$OMARCHY_WIFI_NET_ROOT/wlp9s0" "$OMARCHY_WIFI_NET_ROOT/../removed"
  kill -TERM "$RESTART_PID"
elif [[ $* == "-- iwlwifi" ]]; then
  mv "$OMARCHY_WIFI_NET_ROOT/../removed" "$OMARCHY_WIFI_NET_ROOT/wlp9s0"
fi
EOF
run_restart --interface wlp9s0
[[ -d $tmp_dir/net/wlp9s0 && $(<"$tmp_dir/rc") == "1" ]] ||
  fail "interrupted reload did not restore the removed adapter and report interruption" "status=$(<"$tmp_dir/rc"): $(cat "$tmp_dir/calls")"
pass "interrupted restart restores the driver before exiting"

# iwlmei pins iwlwifi on Intel platforms that ship the management engine
# interface, and modprobe -r fails while it is loaded.
cat >"$tmp_dir/bin/modprobe" <<'EOF'
#!/bin/bash
printf 'modprobe %s\n' "$*" >>"$CALLS"
EOF
chmod +x "$tmp_dir/bin/modprobe"
printf 'iwlmei 1 0\niwlwifi 1 1\n' >"$tmp_dir/lsmod"
rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
mkdir -p "$tmp_dir/net"
add_iface wlp9s0 iwlwifi
run_restart

grep -qx 'modprobe -r -- iwlmei iwlwifi' "$tmp_dir/calls" ||
  fail "wifi unloads iwlmei before iwlwifi" "$(cat "$tmp_dir/calls")"
pass "wifi unloads iwlmei before iwlwifi"

# One busy driver must not leave a working adapter dark. The radio toggle is
# what brings the reloaded one back, so it has to run regardless.
cat >"$tmp_dir/bin/modprobe" <<'EOF'
#!/bin/bash
printf 'modprobe %s\n' "$*" >>"$CALLS"
[[ $* == *rtw89_8852be* ]] && exit 1
exit 0
EOF
chmod +x "$tmp_dir/bin/modprobe"
printf 'iwlmvm 1 0\niwlwifi 1 1\nrtw89_8852be 1 0\n' >"$tmp_dir/lsmod"
rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
mkdir -p "$tmp_dir/net"
add_iface wlp9s0 iwlwifi
add_iface wlp2s0 rtw89_8852be
run_restart

grep -qx 'modprobe -- iwlwifi' "$tmp_dir/calls" ||
  fail "wifi reloads the driver that can be reloaded" "$(cat "$tmp_dir/calls")"
grep -qx 'nmcli radio wifi on' "$tmp_dir/calls" ||
  fail "wifi turns the radio back on for the adapter that did reload" "$(cat "$tmp_dir/calls")"
[[ $(<"$tmp_dir/rc") == "1" ]] ||
  fail "wifi still reports the driver that failed" "$(cat "$tmp_dir/rc")"
pass "wifi restores the radio for the adapter that did reload"

# NetworkManager refusing the radio is not a recovery. The watcher toasts on
# exit 0, so this has to be the difference between success and failure.
cat >"$tmp_dir/bin/modprobe" <<'EOF'
#!/bin/bash
printf 'modprobe %s\n' "$*" >>"$CALLS"
EOF
cat >"$tmp_dir/bin/nmcli" <<'EOF'
#!/bin/bash
printf 'nmcli %s\n' "$*" >>"$CALLS"
[[ $1 == "radio" ]] && exit 1
exit 0
EOF
chmod +x "$tmp_dir/bin/modprobe" "$tmp_dir/bin/nmcli"
printf 'iwlmvm 1 0\niwlwifi 1 1\n' >"$tmp_dir/lsmod"
rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
mkdir -p "$tmp_dir/net"
add_iface wlp9s0 iwlwifi
run_restart

[[ $(<"$tmp_dir/rc") == "1" ]] ||
  fail "wifi reports a radio NetworkManager would not turn on" "$(cat "$tmp_dir/rc"; cat "$tmp_dir/calls")"
pass "wifi reports a radio NetworkManager would not turn on"

cat >"$tmp_dir/bin/nmcli" <<'EOF'
#!/bin/bash
printf 'nmcli %s\n' "$*" >>"$CALLS"
EOF
chmod +x "$tmp_dir/bin/nmcli"


if bash "$ROOT/bin/omarchy-restart-wifi" -p >/dev/null 2>&1; then
  fail "ordinary Bash with decoy -p reaches the privileged boundary"
fi
pass "restart rejects an ordinary Bash launch with a decoy protected-mode argument"

# A targeted reload never lifts a sibling's block or disconnects its hotspot.
rm -rf "$tmp_dir/net" "$tmp_dir/drivers"
mkdir -p "$tmp_dir/net"
add_iface wlan0 iwlwifi
add_iface wlan1 rtw89_8852be
printf 'iwlmvm 1 0\niwlwifi 1 1\nrtw89_8852be 1 0\n' >"$tmp_dir/lsmod"
run_restart --interface wlan0
[[ $(<"$tmp_dir/rc") == "0" ]] || fail "targeted reload succeeds"
! grep -q 'rfkill unblock\|nmcli radio\|nmcli networking\|modprobe.*rtw89' "$tmp_dir/calls" || fail "targeted reload affects sibling radios"
grep -q 'rescan ifname wlan0' "$tmp_dir/calls" || fail "rescan is not scoped to the recovered adapter"
pass "automatic reload touches only the requested adapter and preserves global radio state"
rm -f "$tmp_dir/net/wlan1/device/driver"
ln -s "$tmp_dir/drivers/iwlwifi" "$tmp_dir/net/wlan1/device/driver"
run_restart --interface wlan0
[[ $(<"$tmp_dir/rc") == "1" ]] || fail "shared physical driver reload was allowed"
[[ ! -s $tmp_dir/calls ]] || fail "shared driver refusal changed radio state"
pass "automatic reload refuses a shared driver instead of interrupting a sibling"
