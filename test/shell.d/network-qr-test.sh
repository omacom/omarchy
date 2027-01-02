#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/bin"
export QR_ROUTE_EXIT=0

# Loopback is never wireless, so exercise the connected-Wi-Fi fallback.
cat >"$tmp/bin/ip" <<'EOF'
#!/bin/bash
[[ $QR_ROUTE_EXIT == "0" ]] || exit "$QR_ROUTE_EXIT"
printf '1.1.1.1 dev lo\n'
EOF

cat >"$tmp/bin/nmcli" <<'EOF'
#!/bin/bash
if [[ $* == *"DEVICE,TYPE,STATE"* ]]; then
  printf 'eth0:ethernet:connected\nwlan0:wifi:connected\n'
elif [[ $* == *GENERAL.CON-UUID* ]]; then
  echo test-uuid
else
  printf '%s' "$QR_NMCLI_FIELDS"
fi
EOF

cat >"$tmp/bin/qrencode" <<'EOF'
#!/bin/bash
for arg in "$@"; do
  [[ $arg != WIFI:* ]] || exit 97
done
payload=$(</dev/stdin)
printf '%s' "$payload" >"$QR_PAYLOAD_FILE"
printf '##    \n  ##  \n    ##\n'
EOF
chmod +x "$tmp/bin/ip" "$tmp/bin/nmcli" "$tmp/bin/qrencode"

run_success_case() {
  local description=$1 fields=$2 expected_payload=$3
  shift 3
  local output meta matrix payload arg with_meta=false
  local expected_matrix expected_security expected_ssid expected_iface="wlan0"

  for arg in "$@"; do
    [[ $arg == "--meta" ]] && with_meta=true || expected_iface=$arg
  done

  export QR_NMCLI_FIELDS=$fields
  export QR_PAYLOAD_FILE="$tmp/payload"
  output=$(PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-network-qr" "$@")

  expected_matrix=$'100\n010\n001'
  if [[ $with_meta == "true" ]]; then
    meta=$(head -n1 <<<"$output")
    matrix=$(tail -n +2 <<<"$output")

    # The metadata reports the requested interface, or the connected Wi-Fi
    # interface supplied by the nmcli stub when no interface was requested.
    expected_security=${expected_payload#WIFI:T:}
    expected_security=${expected_security%%;*}
    expected_ssid=$(head -n1 <<<"$fields")
    [[ $meta == meta$'\t'$expected_iface$'\t'"$expected_security"$'\t'"$expected_ssid" ]] \
      || fail "$description leads with the interface, security, and SSID" "actual: $meta"
  else
    matrix=$output
  fi
  [[ $matrix == "$expected_matrix" ]] || fail "$description emits a compact module matrix" "expected: $expected_matrix\nactual: $matrix"

  payload=$(<"$QR_PAYLOAD_FILE")
  [[ $payload == "$expected_payload" ]] || fail "$description generates the Wi-Fi payload" "expected: $expected_payload\nactual: $payload"
  pass "$description"
}

run_success_case \
  "network QR helper escapes WPA credentials through stdin" \
  $'Cafe;Guest\\5G\nwpa-psk\np,a:ss;word\\42\nno\n' \
  'WIFI:T:WPA;S:Cafe\;Guest\\5G;P:p\,a\:ss\;word\\42;;' \
  --meta wlan0

# Without --meta the output stays a bare matrix, which pre-plugin clones of
# the network widget still parse.
run_success_case \
  "network QR helper keeps the bare matrix without --meta" \
  $'Cafe;Guest\\5G\nwpa-psk\np,a:ss;word\\42\nno\n' \
  'WIFI:T:WPA;S:Cafe\;Guest\\5G;P:p\,a\:ss\;word\\42;;' \
  wlan0

# With no interface argument the helper finds the connected Wi-Fi device.
run_success_case \
  "network QR helper detects the Wi-Fi interface" \
  $'Cafe Detected\nwpa-psk\nsecret\nno\n' \
  'WIFI:T:WPA;S:Cafe Detected;P:secret;;' \
  --meta

QR_ROUTE_EXIT=2 run_success_case \
  "network QR helper detects Wi-Fi when route lookup fails" \
  $'Cafe No Route\nwpa-psk\nsecret\nno\n' \
  'WIFI:T:WPA;S:Cafe No Route;P:secret;;' \
  --meta

run_success_case \
  "network QR helper supports open networks" \
  $'Cafe Open\nnone\n\nno\n' \
  'WIFI:T:nopass;S:Cafe Open;P:;;' \
  --meta wlan0

# Enhanced Open (OWE) encrypts without a password.
run_success_case \
  "network QR helper supports OWE networks" \
  $'Cafe Enhanced\nowe\n\nno\n' \
  'WIFI:T:nopass;S:Cafe Enhanced;P:;;' \
  --meta wlan0

run_success_case \
  "network QR helper ignores old keys on OWE networks" \
  $'Cafe Enhanced\nowe\nold-password\nno\nabcde' \
  'WIFI:T:nopass;S:Cafe Enhanced;P:;;' \
  --meta wlan0

run_success_case \
  "network QR helper marks hidden networks" \
  $'Hidden Network\nwpa-psk\nsecret\nyes\n' \
  'WIFI:T:WPA;S:Hidden Network;P:secret;H:true;;' \
  --meta wlan0

# NetworkManager models WEP as key-mgmt "none" plus a wep-key, which must not
# be mistaken for an open network.
run_success_case \
  "network QR helper encodes WEP networks" \
  $'Old Router\nnone\n\nno\nwep-secret\n' \
  'WIFI:T:WEP;S:Old Router;P:wep-secret;;' \
  --meta wlan0

export QR_NMCLI_FIELDS=$'Enterprise\nwpa-eap\nsecret\nno\n'
export QR_PAYLOAD_FILE="$tmp/enterprise-payload"
if PATH="$tmp/bin:$PATH" "$ROOT/bin/omarchy-network-qr" wlan0 >"$tmp/enterprise-output" 2>"$tmp/enterprise-error"; then
  fail "network QR helper rejects enterprise networks" "helper unexpectedly succeeded"
fi
enterprise_error=$(<"$tmp/enterprise-error")
expected_error="Enterprise Wi-Fi cannot be shared with a password QR code"
[[ $enterprise_error == "$expected_error" ]] || fail "network QR helper rejects enterprise networks" "expected: $expected_error\nactual: $enterprise_error"
[[ ! -e $QR_PAYLOAD_FILE ]] || fail "network QR helper rejects enterprise networks" "qrencode unexpectedly ran"
pass "network QR helper rejects enterprise networks"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')

const wifiqrQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/wifiqr/Panel.qml'), 'utf8')
const fns = [
  wifiqrQml.match(/function safeIface\(value\) \{[\s\S]*?\n  \}/)[0],
  wifiqrQml.match(/function close\(\) \{[\s\S]*?\n  \}/)[0],
  wifiqrQml.match(/function generate\(requestedIface\) \{[\s\S]*?\n  \}/)[0]
].join('\n')

const ctx = {
  opened: true,
  pendingShow: false,
  expectedStop: false,
  pwExpectedStop: false,
  qrSize: 3,
  qrRows: ['101', '010', '101'],
  error: '',
  loading: false,
  iface: 'wlan0',
  ssid: 'Cafe',
  secured: true,
  password: 'old-secret',
  passwordVisible: true,
  passwordError: '',
  I18n: { t: k => k },
  qrProc: { running: false, command: [] },
  pwProc: { running: true, command: [] }
}
ctx.root = ctx
vm.runInNewContext(fns, ctx)

ctx.close()
assert(ctx.pwExpectedStop === true && !ctx.pwProc.running, 'wifiqr close marks an in-flight password fetch as expectedStop')
assertEqual(ctx.password, '', 'wifiqr close clears the password from memory')

ctx.generate('--bad-flag')
assert(!ctx.qrProc.running && ctx.error === 'wifiqr.generateFailed', 'wifiqr rejects dash-prefixed interface names')
ctx.generate('wlan0')
assertDeepEqual(ctx.qrProc.command, ['omarchy-network-qr', '--meta', 'wlan0'], 'wifiqr runs generator for valid interface names')

const collectPassword = new Function('root', 'text', wifiqrQml.match(/id: pwProc[\s\S]*?onStreamFinished: ([^\n]+)/)[1])
for (const password of ['secret123', '  secret123  ', '        ']) {
  const state = { opened: true, pwExpectedStop: false, password: '' }
  collectPassword(state, password + '\n')
  assertDeepEqual(state.password, password, 'password reveal preserves ' + JSON.stringify(password))
}
JS
