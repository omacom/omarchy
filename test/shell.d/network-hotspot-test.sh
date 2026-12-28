#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command bash
require_command python3

SCRIPT="$ROOT/shell/plugins/panels/network/bin/omarchy-network-hotspot"
[[ -x $SCRIPT ]] || fail "the hotspot script ships executable with the network panel"
pass "hotspot script is present and executable"

bash -n "$SCRIPT"
pass "hotspot script parses"

scratch=$(mktemp -d)
trap 'rm -rf -- "$scratch"' EXIT

expect_fail() {
  local label=$1 needle=$2
  shift 2
  local out rc
  set +e
  out=$("$@" 2>&1)
  rc=$?
  set -e
  [[ $rc -ne 0 ]] || fail "$label" "expected non-zero exit, got 0: $out"
  [[ $out == *"$needle"* ]] || fail "$label" "$out"
  pass "$label"
}

expect_fail "an unknown verb prints usage" "Usage:" env HOTSPOT_STATE_FILE="$scratch/unused.state" "$SCRIPT" bogus
expect_fail "an empty SSID is refused" "SSID cannot be empty" env HOTSPOT_STATE_FILE="$scratch/unused.state" "$SCRIPT" start --ssid ""
long_ssid=$(printf 'x%.0s' {1..33})
expect_fail "an over-long SSID is refused" "32 bytes or fewer" env HOTSPOT_STATE_FILE="$scratch/unused.state" "$SCRIPT" start --ssid "$long_ssid"
expect_fail "an unsupported band is refused" "Unsupported band" env HOTSPOT_STATE_FILE="$scratch/unused.state" "$SCRIPT" start --band 5
expect_fail "qr refuses while the hotspot is off" "not running" env HOTSPOT_STATE_FILE="$scratch/unused.state" NMCLI=/bin/true QR=/bin/echo "$SCRIPT" qr

if [[ $(id -u) -ne 0 ]]; then
  expect_fail "forward refuses without root and names sudo" "sudo" env HOTSPOT_STATE_FILE="$scratch/unused.state" "$SCRIPT" forward
fi

# ---- Stateful NetworkManager + ufw stubs ----------------------------------
# Exercises the real start/stop/status/forward flows end to end. The nmcli
# mock emulates `nmcli -t -f` escaping (`\:` in NAME), radio state, profile
# activation and pinned station restoration.
bin="$scratch/bin"
mkdir -p "$bin"
export MOCK_STATE_DIR="$scratch/nmstate"
mkdir -p "$MOCK_STATE_DIR"

cat >"$bin/nmcli" <<'PY'
#!/usr/bin/env python3
import json, os, sys

d = os.environ["MOCK_STATE_DIR"]
state_file = os.path.join(d, "state.json")
log_file = os.path.join(d, "calls.log")
args = sys.argv[1:]

with open(log_file, "a") as f:
    f.write(" ".join(args) + "\n")

st = json.load(open(state_file))

def save():
    tmp = state_file + ".tmp"
    with open(tmp, "w") as f:
        json.dump(st, f)
    os.replace(tmp, state_file)

def esc(v):
    return str(v).replace("\\", "\\\\").replace(":", "\\:")

def val_for(r, k):
    return {"NAME": r["name"], "UUID": r["uuid"], "ACTIVE": r["active"], "TYPE": r["type"], "DEVICE": r["device"]}.get(k, "")

cmd_i = next((i for i, a in enumerate(args) if a in ("radio", "device", "connection")), None)
if cmd_i is None:
    sys.exit(0)
sub = args[cmd_i:]

if sub[0] == "radio":
    if len(sub) >= 3 and sub[1] == "wifi" and sub[2] in ("on", "off"):
        st["radio"] = "enabled" if sub[2] == "on" else "disabled"
        save()
        sys.exit(0)
    print(st["radio"])
    sys.exit(0)

if sub[0] == "device":
    if "status" in sub:
        state_word = "connected" if st.get("station_active") else "disconnected"
        rows = [{"DEVICE": "wlan0", "TYPE": "wifi", "STATE": state_word}]
        fields = args[args.index("-f") + 1].split(",")
        for r in rows:
            print(":".join(esc(r.get(k, "")) for k in fields))
        sys.exit(0)
    field = args[args.index("-g") + 1] if "-g" in args else ""
    if field == "WIFI-PROPERTIES.AP":
        print("yes" if st.get("ap_capable", True) else "no")
    elif field == "IP4.ADDRESS" and st.get("hotspot_active"):
        print("10.42.0.1/24")
    sys.exit(0)

if sub[0] == "connection":
    verb = sub[1] if len(sub) > 1 else ""
    if verb == "add":
        st["has_profile"] = True
        save()
        sys.exit(0)
    if verb == "modify":
        sys.exit(0)
    if verb == "edit":
        sys.stdin.read()
        st["psk"] = True
        save()
        sys.exit(0)
    if verb == "up":
        u = args[args.index("uuid") + 1] if "uuid" in args else ""
        if u == "hs-uuid":
            st["hotspot_active"] = True
            st["station_active"] = False
            save()
            sys.exit(0)
        elif u == st.get("station_uuid"):
            st["station_active"] = True
            st["hotspot_active"] = False
            save()
            sys.exit(0)
        sys.exit(1)
    if verb == "down":
        st["hotspot_active"] = False
        save()
        sys.exit(0)
    if verb == "show":
        rest = args[args.index("show") + 1:]
        target = None
        if len(rest) >= 2 and rest[0] == "uuid":
            target = rest[1]
        elif len(rest) == 1 and not rest[0].startswith("--"):
            target = rest[0]
        if "-g" in args:
            field = args[args.index("-g") + 1]
            if field == "connection.uuid":
                if (target in (None, "omarchy-hotspot", "hs-uuid")) and st.get("has_profile"):
                    print("hs-uuid")
                sys.exit(0)
            if target in ("hs-uuid", "omarchy-hotspot"):
                if field == "802-11-wireless-security.key-mgmt":
                    print("wpa-psk")
                elif field == "802-11-wireless-security.psk" and st.get("psk"):
                    print("hotspotsecret")
                elif field == "802-11-wireless.ssid":
                    print("Host-hotspot")
            sys.exit(0)
        if "--active" in rest:
            rows = []
            if st.get("hotspot_active"):
                rows.append({"name": "omarchy-hotspot", "uuid": "hs-uuid", "active": "yes", "type": "802-11-wireless", "device": "wlan0"})
            if st.get("station_active"):
                rows.append({"name": st["station_name"], "uuid": st["station_uuid"], "active": "yes", "type": "802-11-wireless", "device": "wlan0"})
            fields = args[args.index("-f") + 1].split(",") if "-f" in args else []
            for r in rows:
                print(":".join(esc(val_for(r, k)) for k in fields))
        sys.exit(0)

sys.exit(0)
PY
chmod +x "$bin/nmcli"

set_nm_state() {
  python3 - "$MOCK_STATE_DIR/state.json" "$@" <<'PY'
import json, sys
p = sys.argv[1]
pairs = dict(a.split("=", 1) for a in sys.argv[2:])
st = {k: (True if v == "true" else False if v == "false" else v) for k, v in pairs.items()}
st.setdefault("psk", True)
json.dump(st, open(p, "w"))
PY
}

hs() {
  env NMCLI="$bin/nmcli" IP=/bin/true PATH="$bin:$PATH" \
    HOTSPOT_STATE_FILE="$MOCK_STATE_DIR/hotspot.state" \
    "$SCRIPT" "$@"
}

# 1. Station restore with a colon in the profile name: stop() must reconnect
# the exact station UUID saved before the hotspot started.
set_nm_state radio=enabled station_name="Phone: Wi-Fi" station_uuid="st-uuid-1" station_active=true hotspot_active=false has_profile=false
hs start --ssid GuestAP >/dev/null
python3 - <<'PY'
import json, os
d = os.environ["MOCK_STATE_DIR"]
st = json.load(open(os.path.join(d, "state.json")))
assert st["hotspot_active"] is True and st["station_active"] is False, f"hotspot must take over radio: {st}"
saved = {}
for line in open(os.path.join(d, "hotspot.state")):
    if "=" in line and not line.startswith("#"):
        k, v = line.strip().split("=", 1)
        saved[k] = v
assert saved.get("station_uuid") == "st-uuid-1", f"saved station uuid must be st-uuid-1, got {saved}"
PY
hs stop >/dev/null
python3 - <<'PY'
import json, os
d = os.environ["MOCK_STATE_DIR"]
st = json.load(open(os.path.join(d, "state.json")))
assert st["hotspot_active"] is False and st["station_active"] is True, f"stop must restore previous station: {st}"
log = open(os.path.join(d, "calls.log")).read()
assert "connection up uuid st-uuid-1" in log, "stop must pin the station UUID from state"
PY
pass "hotspot start/stop saves and restores a station profile whose name contains a colon"

# 2. Radio initially disabled must be disabled again after stop.
set_nm_state radio=disabled station_name="Home" station_uuid="st-uuid-1" station_active=false hotspot_active=false has_profile=true
hs start --ssid GuestAP >/dev/null
python3 - <<'PY'
import json, os
st = json.load(open(os.path.join(os.environ["MOCK_STATE_DIR"], "state.json")))
assert st["radio"] == "enabled" and st["hotspot_active"] is True, f"start must turn radio on for AP: {st}"
PY
hs stop >/dev/null
python3 - <<'PY'
import json, os
st = json.load(open(os.path.join(os.environ["MOCK_STATE_DIR"], "state.json")))
assert st["radio"] == "disabled" and st["hotspot_active"] is False, f"stop must restore disabled radio state: {st}"
PY
pass "hotspot stop restores a Wi-Fi radio that was initially disabled"

# 3. ufw DROP rules do not count as permission; ufw off blocks nothing; real
# `forward` verb installs rules that `status` accepts. Stub `id` and `ufw` so
# forward's root check passes and rules land in a temp user.rules.
cat >"$bin/id" <<'SH'
#!/bin/bash
[[ "${1:-}" == "-u" ]] && { echo 0; exit 0; }
exec /usr/bin/id "$@"
SH
cat >"$bin/ufw" <<'SH'
#!/bin/bash
set -euo pipefail
rules="${HOTSPOT_UFW_RULES:?}"
printf 'ufw %s\n' "$*" >> "${MOCK_UFW_LOG:?}"
if [[ "${1:-}" == route && "${2:-}" == allow && "${3:-}" == in && "${4:-}" == on ]]; then
  iface=$5
  printf -- '-A ufw-user-forward -i %s -j ACCEPT\n' "$iface" >> "$rules"
elif [[ "${1:-}" == allow && "${2:-}" == in && "${3:-}" == on ]]; then
  iface=$4
  port="" proto=""
  for ((i=1; i<=$#; i++)); do
    if [[ "${!i}" == port ]]; then j=$((i+1)); port=${!j}; fi
    if [[ "${!i}" == proto ]]; then j=$((i+1)); proto=${!j}; fi
  done
  [[ -n $proto ]] || proto=udp
  printf -- '-A ufw-user-input -i %s -p %s --dport %s -j ACCEPT\n' "$iface" "$proto" "$port" >> "$rules"
fi
SH
chmod +x "$bin/id" "$bin/ufw"
export HOTSPOT_UFW_CONF="$MOCK_STATE_DIR/ufw.conf"
export HOTSPOT_UFW_RULES="$MOCK_STATE_DIR/user.rules"
export MOCK_UFW_LOG="$MOCK_STATE_DIR/ufw.log"
export HS_SCRIPT="$SCRIPT"
export HS_BIN="$bin"

# Set active hotspot state for status checks.
set_nm_state radio=enabled station_name="Home" station_uuid="st-uuid-1" station_active=false hotspot_active=true has_profile=true

run_node_test <<'JS'
const { execFileSync } = require('child_process')
const fs = require('fs')
const network = requireFromRoot('shell/plugins/panels/network/Model.js')

const d = process.env.MOCK_STATE_DIR
const env = Object.assign({}, process.env, {
  NMCLI: path.join(process.env.HS_BIN, "nmcli"),
  IP: "/bin/true",
  PATH: process.env.HS_BIN + ":" + process.env.PATH,
  HOTSPOT_STATE_FILE: path.join(d, "hotspot.state"),
  HOTSPOT_UFW_CONF: process.env.HOTSPOT_UFW_CONF,
  HOTSPOT_UFW_RULES: process.env.HOTSPOT_UFW_RULES,
  MOCK_UFW_LOG: process.env.MOCK_UFW_LOG,
})
const script = process.env.HS_SCRIPT
const runScript = (args) => execFileSync(script, args, { env, encoding: "utf8" })
const readStatus = () => network.parseHotspotStatus(runScript(["status"]))

// Active hotspot, enabled ufw, DROP rules plus out-of-scope ACCEPT on DNS.
fs.writeFileSync(process.env.HOTSPOT_UFW_CONF, "[Service]\nENABLED=yes\n")
fs.writeFileSync(process.env.HOTSPOT_UFW_RULES,
  "-A ufw-user-input -i wlan0 -p udp --dport 67 -j ACCEPT\n" +
  "-A ufw-user-input -i wlan0 -p udp --dport 53 -j DROP\n" +
  "-A ufw-user-input -i wlan0 -p udp -d 192.0.2.1 --dport 53 -j ACCEPT\n" +
  "-A ufw-user-forward -i wlan0 -j DROP\n")
let s = readStatus()
assertEqual(s.active, true, "hotspot status reads active from mock NM")
assertEqual(s.dns, false, "a DROP rule and a wrongly-scoped ACCEPT do not satisfy DNS")
assertEqual(s.forward, false, "a DROP forward rule does not satisfy forwarding")
assertEqual(network.hotspotBlocked(s), "DNS, forwarding",
  "DROP and out-of-scope rules leave clients blocked on DNS and forwarding")

// UDP-only DNS (common when a user allowed DNS before TCP support) is not enough.
fs.writeFileSync(process.env.HOTSPOT_UFW_RULES,
  "-A ufw-user-input -i wlan0 -p udp --dport 67 -j ACCEPT\n" +
  "-A ufw-user-input -i wlan0 -p udp --dport 53 -j ACCEPT\n" +
  "-A ufw-user-forward -i wlan0 -j ACCEPT\n")
s = readStatus()
assertEqual(s.dns, false, "DNS stays reported as blocked when TCP 53 is closed even with UDP 53 open")
assertEqual(network.hotspotBlocked(s), "DNS", "TCP-only gap keeps the DNS warning visible")

// Real `forward` verb must install ACCEPT rules (UDP+TCP DNS, DHCP, FORWARD) that status accepts.
const fwdOut = runScript(["forward"])
assertEqual(fwdOut.includes("forward\tyes"), true, "forward verb reports forwarding allowed after installing rules")
s = readStatus()
assertEqual(s.dns, true, "after forward runs both UDP and TCP DNS are open")
assertEqual(network.hotspotBlocked(s), "", "after forward runs, hotspotBlocked clears for a working firewall")

// UFW disabled must never report blocked clients even with no rules at all.
fs.writeFileSync(process.env.HOTSPOT_UFW_RULES, "")
fs.writeFileSync(process.env.HOTSPOT_UFW_CONF, "ENABLED=no\n")
s = readStatus()
assertEqual(s.firewallEnabled, false, "ENABLED=no marks firewall as disabled")
assertEqual(network.hotspotBlocked(s), "", "an inactive firewall cannot block hotspot clients")

// Uplink labels come from the default route and connected bearer, not modem presence.
const wConnected = network.parseWwanStatus("wwan\tconnected\t73\tlte\tCHINA MOBILE\tenabled\tcdc-wdm0\twwan0\n")
const wIdle = network.parseWwanStatus("wwan\tregistered\t73\tlte\tCHINA MOBILE\tenabled\tcdc-wdm0\twwan0\n")
assertEqual(network.hotspotEgress({ routeIface: "wwan0" }, wConnected), "4G", "cellular bearer route yields technology label")
const wUnknownTech = network.parseWwanStatus("wwan\tconnected\t73\t\tCarrier X\tenabled\tcdc-wdm0\twwan0\n")
assertEqual(network.hotspotEgress({ routeIface: "wwan0" }, wUnknownTech), "Carrier X",
  "connected cellular bearer with unrecognized tech falls back to operator without ReferenceError")
assertEqual(network.hotspotCarrier({ routeIface: "wwan0" }, wConnected), "CHINA MOBILE", "cellular route carrier names operator")
assertEqual(network.hotspotEgress({ routeIface: "enp1s0" }, wConnected), "Ethernet", "ethernet default route wins over a connected modem")
assertEqual(network.hotspotEgress({ routeIface: "enp1s0" }, wIdle), "Ethernet", "idle modem with ethernet uplink reports Ethernet, not Cellular")
assertEqual(network.hotspotEgress({ routeIface: "" }, wIdle), "", "registered-but-disconnected modem with no route has no uplink label")
assertEqual(network.hotspotEgress({ routeIface: "wwan0" }, wIdle), "", "a stale wwan route with a disconnected modem reports no uplink instead of Ethernet")
assertEqual(network.hotspotEgress({ routeIface: "enp1s0" }, { available: false }), "Ethernet", "ethernet-only machine sharing hotspot reports Ethernet uplink")
assertEqual(network.hotspotCarrier({ routeIface: "enp1s0" }, { available: false }), "Ethernet", "carrier row names Ethernet for wired uplink")

// Model parser basics.
const active = network.parseHotspotStatus(
  "state\tyes\niface\twlp195s0\nap\tyes\nforward\tno\ndhcp\tyes\ndns\tyes\n" +
  "address\t10.42.0.1\nssid\tHost-hotspot\nclients\t2\n")
assertEqual(active.clients, 2, "client count parses")
assertEqual(active.apCapable, true, "ap=yes parses")
const none = network.parseHotspotStatus("")
assertEqual(none.available, false, "empty status means unavailable")
assertEqual(network.connectionIcon("hotspot", -1, "full"), "󰀃", "hotspot kind renders access-point glyph")
JS

pass "hotspot script status/forward and Model parsing and uplink labels behave correctly end to end"
