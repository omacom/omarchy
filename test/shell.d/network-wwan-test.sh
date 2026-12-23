#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node
require_command bash
require_command awk

# End-to-end probe contract: run the real Model.wwanStatusScript with stubbed
# nmcli and mmcli binaries under a non-C outer locale, then feed its stdout to
# the real Model.parseWwanStatus. If the script fails to pin LC_ALL=C, the stub
# nmcli answers localized strings and these assertions fail.
run_node_test <<'JS'
const { execFileSync } = require('child_process')
const fs = require('fs')
const os = require('os')
const network = requireFromRoot('shell/plugins/panels/network/Model.js')

const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'wwan-probe-test-'))
try {
  const bin = path.join(dir, 'bin')
  fs.mkdirSync(bin)
  const script = (name, body) => {
    const p = path.join(bin, name)
    fs.writeFileSync(p, '#!/bin/bash\n' + body, { mode: 0o755 })
  }

  // Simulate a localized session unless LC_ALL is pinned to C; emit an
  // active profile on the second modem and an inactive profile named with
  // an escaped colon to prove both device mappings and unescaping.
  fs.writeFileSync(path.join(bin, 'nmcli'), `#!/bin/bash
case "$*" in
  "-t -f wwan radio")
    if [ "$LC_ALL" = "C" ]; then echo enabled; else echo activé; fi ;;
  "-t -f DEVICE,TYPE device")
    printf 'cdc-wdm0:gsm\\ncdc-wdm1:gsm\\n' ;;
  "-g GENERAL.IP-IFACE device show cdc-wdm0") echo wwan0 ;;
  "-g GENERAL.IP-IFACE device show cdc-wdm1") echo wwan1 ;;
  "-t -f UUID,ACTIVE,TYPE,DEVICE,NAME connection show")
    printf 'uuid-one:no:gsm::Idle\\\\: Profile\\n'
    printf 'uuid-two:yes:gsm:cdc-wdm1:Phone\\\\: LTE\\n' ;;
esac
exit 0
`, { mode: 0o755 })

  script('mmcli', `
if [ "$1" = "-L" ]; then
  printf '    /org/freedesktop/ModemManager1/Modem/0 [Q] First\\n'
  printf '    /org/freedesktop/ModemManager1/Modem/1 [Q] Second\\n'
  exit 0
fi
if [ "$1" = "-J" ] && [ "$2" = "-m" ]; then
  case "$3" in
    0) printf '{"modem":{"generic":{"primary-port":"cdc-wdm0","ports":["cdc-wdm0 (qmi)","wwan0 (net)"],"state":"registered","signal-quality":{"value":41},"access-technologies":["lte"]},"3gpp":{"operator-name":"FirstNet"}}}' ;;
    1) printf '{"modem":{"generic":{"primary-port":"cdc-wdm1","ports":["cdc-wdm1 (qmi)","wwan1 (net)"],"state":"connected","signal-quality":{"value":88},"access-technologies":["nr5g"]},"3gpp":{"operator-name":"SecondNet"}}}' ;;
  esac
fi
exit 0
`)

  const raw = execFileSync('bash', ['-c', network.wwanStatusScript], {
    env: Object.assign({}, process.env, { PATH: bin + ':' + process.env.PATH, LC_ALL: 'C.UTF-8' }),
    encoding: 'utf8'
  })
  const status = network.parseWwanStatus(raw)
  assertEqual(status.available, true, 'a modem answering the real probe script makes cellular available')
  assertEqual(status.radio, 'enabled', 'LC_ALL=C in the script keeps radio state parseable under non-C locale')
  assertEqual(status.modems.length, 2, 'both mmcli modems produce their own header entries')
  assertEqual(status.profiles.length, 2, 'both GSM profiles parse from the real probe output')
  const active = status.profiles[0]
  assertEqual(active.name, 'Phone: LTE', 'escaped colon in profile name unescapes without column shift')
  assertEqual(active.uuid, 'uuid-two', 'active profile uuid stays aligned beside a colon-containing name')
  assertEqual(active.device, 'cdc-wdm1', 'active profile records the modem device it is connected on')
  assertEqual(status.netdev, 'cdc-wdm1', 'top-level primary modem follows the active profile modem')
  assertEqual(status.operator, 'SecondNet', 'top-level operator comes from the active profile modem')

  assertEqual(network.wwanModemForInterface(status, 'wwan0').operator, 'FirstNet',
    'wwanModemForInterface finds the first modem by its bearer netif')
  assertEqual(network.wwanModemForInterface(status, 'cdc-wdm1').operator, 'SecondNet',
    'wwanModemForInterface finds the second modem by control netdev')
  assertEqual(network.wwanModemForInterface(status, 'enp1s0'), null,
    'a non-modem interface matches no modem')
} finally {
  fs.rmSync(dir, { recursive: true, force: true })
}

// Pure parser fallbacks and icon/label helpers.
const single = network.parseWwanStatus(
  'wwan\tregistered\t73\tlte\tCHINA MOBILE\tenabled\tcdc-wdm0\twwan0\n' +
  'profile\tChina Mobile LTE\tfb1b894e\tno\n')
assertEqual(single.state, 'registered', 'single modem state parses')
assertEqual(single.signal, 73, 'single modem signal parses')
assertEqual(single.netdev, 'cdc-wdm0', 'single modem control netdev parses')
assertEqual(single.netif, 'wwan0', 'single modem bearer netif parses')
assertEqual(single.modems.length, 1, 'single modem populates modems list too')

const none = network.parseWwanStatus('')
assertEqual(none.available, false, 'empty probe output means no cellular support')
assertEqual(none.profiles.length, 0, 'no probe output lists no profiles')

const sparse = network.parseWwanStatus('wwan\t\t\t\t\tenabled\tcdc-wdm0\tcdc-wdm0')
assertEqual(sparse.available, true, 'a modem without cached readings is still available')
assertEqual(sparse.signal, -1, 'missing signal falls back to -1')
assertEqual(sparse.netif, 'cdc-wdm0', 'a modem without a bearer falls back to the control device for netif')

assertEqual(network.accessTechLabel('lte'), '4G', 'lte maps to 4G')
assertEqual(network.accessTechLabel('nr5g'), '5G', 'nr5g maps to 5G')
assertEqual(network.accessTechLabel('umts'), '3G', 'umts maps to 3G')
assertEqual(network.accessTechLabel('edge'), '2G', 'edge maps to 2G')

assertEqual(network.wwanIconFor(-1), '󰣽', 'no reading renders the empty-bars icon')
assertEqual(network.wwanIconFor(21), '󰣴', 'one bar bucket renders one bar')
assertEqual(network.wwanIconFor(73), '󰣸', 'mid-high signal renders three bars')
assertEqual(network.wwanIconFor(100), '󰣺', 'full signal renders four bars')
assertEqual(network.connectionIcon('wwan', 73), '󰣸', 'the bar pill icon recognises wwan')

assertEqual(network.headerDetail({ type: 'wwan', wwan_tech: 'lte', wwan_signal: 73 }), '4G · 73%',
  'hero detail pairs technology with signal')
JS

pass "network wwan probe script and model behavior"
