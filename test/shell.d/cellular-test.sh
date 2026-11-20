#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const cellular = requireFromRoot('shell/plugins/panels/cellular/Model.js')

// A Quectel EM05-CN on beeline, captured with `mmcli -m any -K` and
// `mmcli -b 1 -K`, trimmed of the band and mode lists.
const connected = `modem.dbus-path                                 : /org/freedesktop/ModemManager1/Modem/1
modem.generic.manufacturer                      : Quectel
modem.generic.model                             : Quectel EM05-CN
modem.generic.primary-port                      : cdc-wdm0
modem.generic.ports.value[3]                    : wwp0s20f0u5u3i1 (net)
modem.generic.unlock-required                   : sim-pin2
modem.generic.unlock-retries.value[1]           : sim-pin2 (3)
modem.generic.state                             : connected
modem.generic.state-failed-reason               : --
modem.generic.power-state                       : on
modem.generic.access-technologies.length        : 1
modem.generic.access-technologies.value[1]      : lte
modem.generic.signal-quality.value              : 54
modem.generic.signal-quality.recent             : yes
modem.generic.current-modes                     : allowed: 2g, 3g, 4g; preferred: 4g
modem.3gpp.operator-code                        : 25099
modem.3gpp.operator-name                        : beeline
modem.3gpp.registration-state                   : home
modem.3gpp.packet-service-state                 : attached
modem.3gpp.eps.initial-bearer.dbus-path         : /org/freedesktop/ModemManager1/Bearer/0
modem.3gpp.eps.initial-bearer.settings.apn      : 3g.ge
modem.generic.sim                               : /org/freedesktop/ModemManager1/SIM/0
modem.generic.bearers.length                    : 1
modem.generic.bearers.value[1]                  : /org/freedesktop/ModemManager1/Bearer/1
bearer.dbus-path                         : /org/freedesktop/ModemManager1/Bearer/1
bearer.type                              : default
bearer.status.connected                  : yes
bearer.status.interface                  : wwp0s20f0u5u3i1
bearer.properties.apn                    : home.beeline.ru
bearer.properties.ip-type                : ipv4v6
bearer.ipv4-config.method                : static
bearer.ipv4-config.address               : 10.42.181.217
bearer.ipv4-config.prefix                : 30
bearer.ipv4-config.gateway               : 10.42.181.218
bearer.ipv6-config.address               : --
bearer.stats.start-date                  : 1794651728
bearer.stats.bytes-rx                    : --
`

// /proc/net/route while the modem's bearer holds the default route.
const routes = `Iface	Destination	Gateway 	Flags	RefCnt	Use	Metric	Mask		MTU	Window	IRTT
wwp0s20f0u5u3i1	00000000	DAB52A0A	0003	0	0	700	00000000	0	0	0
wwp0s20f0u5u3i1	D8B52A0A	00000000	0001	0	0	700	FCFFFFFF	0	0	0
`

const registeredOnly = `modem.dbus-path                                 : /org/freedesktop/ModemManager1/Modem/0
modem.generic.primary-port                      : cdc-wdm0
modem.generic.state                             : registered
modem.generic.access-technologies.length        : 1
modem.generic.access-technologies.value[1]      : umts
modem.generic.signal-quality.value              : 31
modem.3gpp.operator-name                        : Vodafone
modem.3gpp.registration-state                   : roaming
modem.generic.bearers.length                    : 0
`

const simMissing = `modem.dbus-path                                 : /org/freedesktop/ModemManager1/Modem/2
modem.generic.model                             : Quectel EM05-CN
modem.generic.primary-port                      : cdc-wdm0
modem.generic.unlock-required                   : --
modem.generic.state                             : failed
modem.generic.state-failed-reason               : sim-missing
modem.generic.power-state                       : on
modem.generic.access-technologies.length        : 0
modem.generic.signal-quality.value              : 0
modem.generic.signal-quality.recent             : no
modem.3gpp.operator-code                        : --
modem.3gpp.operator-name                        : --
modem.3gpp.registration-state                   : --
modem.generic.sim                               : --
modem.generic.bearers.length                    : 0
`

const pinLocked = `modem.dbus-path                                 : /org/freedesktop/ModemManager1/Modem/3
modem.generic.primary-port                      : cdc-wdm0
modem.generic.unlock-required                   : sim-pin
modem.generic.unlock-retries.value[1]           : sim-pin (3)
modem.generic.state                             : locked
modem.generic.state-failed-reason               : --
modem.generic.signal-quality.value              : 0
modem.generic.bearers.length                    : 0
`

// Parsing: every field the bar and panel show, from a real capture.
const status = cellular.parseStatus(connected, true)
assertDeepEqual(
  {
    present: status.present, state: status.state, signal: status.signal, tech: status.tech,
    operatorName: status.operatorName, operatorCode: status.operatorCode, registration: status.registration,
    apn: status.apn, primaryPort: status.primaryPort, model: status.model, unlockRequired: status.unlockRequired
  },
  {
    present: true, state: 'connected', signal: 54, tech: 'lte',
    operatorName: 'beeline', operatorCode: '25099', registration: 'home',
    apn: 'home.beeline.ru', primaryPort: 'cdc-wdm0', model: 'Quectel EM05-CN', unlockRequired: 'sim-pin2'
  },
  'cellular parses a connected modem from mmcli keyvalue output'
)
assertDeepEqual(
  status.bearer,
  {
    path: '/org/freedesktop/ModemManager1/Bearer/1', connected: true, iface: 'wwp0s20f0u5u3i1', apn: 'home.beeline.ru',
    ipType: 'ipv4v6', ipv4: '10.42.181.217', prefix: '30', gateway: '10.42.181.218',
    ipv6: '', ipv6Prefix: '', dns: [], mtu: '', downlinkSpeed: 0, uplinkSpeed: 0, duration: 0, startDate: 1794651728
  },
  'cellular parses the connected bearer'
)
assertEqual(cellular.formatAddress(status.bearer), '10.42.181.217/30', 'cellular formats the bearer address with its prefix')
assertEqual(cellular.primaryRouteInterface(routes), 'wwp0s20f0u5u3i1', 'cellular finds the default-route interface in /proc/net/route')
assertDeepEqual(
  [status.path, status.objectPaths],
  ['/org/freedesktop/ModemManager1/Modem/1', [
    '/org/freedesktop/ModemManager1/Modem/1', '/org/freedesktop/ModemManager1/SIM/0',
    '/org/freedesktop/ModemManager1/Bearer/0', '/org/freedesktop/ModemManager1/Bearer/1'
  ]],
  'cellular records the modem and the SIM and bearers it owns'
)
assertEqual(
  cellular.primaryRouteInterface('Iface\tDestination\tGateway\tFlags\tRefCnt\tUse\tMetric\tMask\nwwan0\t00000000\t01000A0A\t0003\t0\t0\t700\t00000000\t0\t0\t0\nwlan0\t00000000\t0101A8C0\t0003\t0\t0\t600\t00000000\t0\t0\t0\n'),
  'wlan0',
  'cellular picks the default route with the lowest metric'
)

const registered = cellular.parseStatus(registeredOnly, true)
assertDeepEqual(
  [registered.present, registered.state, registered.signal, registered.tech, registered.registration, registered.bearer, registered.apn],
  [true, 'registered', 31, 'umts', 'roaming', null, ''],
  'cellular parses a registered modem with no bearer'
)

const missing = cellular.parseStatus(simMissing, true)
assertDeepEqual(
  [missing.present, missing.state, missing.failedReason, missing.operatorName, missing.registration, missing.tech],
  [true, 'failed', 'sim-missing', '', '', ''],
  'cellular parses a modem without a SIM, reading -- as empty'
)

const empty = cellular.parseStatus('', true)
assertDeepEqual([empty.installed, empty.daemon, empty.present], [true, true, false], 'cellular reads empty output as no modem')
const garbage = cellular.parseStatus('\u0000\u0001 not mmcli at all\n:::\n{"json": true}\n', true)
assertDeepEqual([garbage.daemon, garbage.present, garbage.state, garbage.signal], [true, false, '', -1], 'cellular survives garbage input')
assertEqual(cellular.parseStatus('error: couldn\'t find modem\n', true).present, false, 'cellular reads the mmcli no-modem error as no modem')
assertEqual(cellular.parseStatus('error: couldn\'t find the ModemManager process in the bus\n', true).daemon, false, 'cellular reads a missing daemon from mmcli')
assertEqual(cellular.parseStatus('', false).installed, false, 'cellular reads a missing mmcli as not installed')

// Signal bars: raw levels at the boundaries, then hysteresis.
assertDeepEqual(
  [0, 9, 10, 29, 30, 49, 50, 69, 70, 100].map(q => cellular.signalLevel(q, -1)),
  [0, 0, 1, 1, 2, 2, 3, 3, 4, 4],
  'cellular maps signal quality to four bars at 10/30/50/70'
)
function levels(samples, start) {
  let level = start === undefined ? -1 : start
  return samples.map(q => (level = cellular.signalLevel(q, level)))
}
assertDeepEqual(levels([48, 45, 40, 30, 20]), [2, 2, 2, 2, 1], 'cellular steps down through a falling signal without bouncing back')
assertDeepEqual(levels([54, 48, 45, 44, 40, 30, 20]), [3, 3, 3, 2, 2, 2, 1], 'cellular holds a bar until the signal clears the threshold by the margin')
assertDeepEqual(levels([49, 51, 49, 51, 50, 48, 52]), [2, 2, 2, 2, 2, 2, 2], 'cellular does not flicker on a signal hovering at a threshold')
assertDeepEqual(levels([51, 49, 51, 46, 54, 55]), [3, 3, 3, 3, 3, 3], 'cellular keeps the higher count hovering just above a threshold')
assertDeepEqual(levels([50, 55, 60, 75, 74, 66, 64]), [3, 3, 3, 4, 4, 4, 3], 'cellular steps up only past threshold plus margin and back down below threshold minus margin')

// State mapping: what the bar draws and what the tooltip says.
function present(raw, level, primary) {
  const s = cellular.parseStatus(raw, true)
  return cellular.presentation(s, level === undefined ? cellular.signalLevel(s.signal, -1) : level, primary || '')
}
let view = present(connected, undefined, 'wwp0s20f0u5u3i1')
assertDeepEqual(
  [view.kind, view.visual, view.level, view.crossed, view.badge, view.connected, view.canToggle, view.title, view.tech],
  ['connected', 'normal', 3, false, '', true, true, 'beeline', 'LTE'],
  'cellular draws a connected primary link at full color'
)
assertEqual(view.tooltip, 'beeline · LTE\nConnected · 54% signal', 'cellular tooltip names operator, technology, state and signal')

view = present(connected, undefined, 'wlan0')
assertDeepEqual([view.kind, view.visual], ['connected', 'dimmed'], 'cellular dims a connected link that is not the default route')
assertEqual(view.tooltip, 'beeline · LTE\nConnected · 54% signal\nNot the primary connection', 'cellular tooltip says when another connection is primary')

view = present(registeredOnly)
assertDeepEqual(
  [view.kind, view.visual, view.level, view.roaming, view.badge, view.connected, view.canToggle],
  ['registered', 'dimmed', 2, true, 'R', false, true],
  'cellular dims a registered link without data and badges roaming'
)
assertEqual(view.tooltip, 'Vodafone · 3G\nRegistered, no data · 31% signal · Roaming', 'cellular tooltip for a roaming registration without data')
view = present(registeredOnly.replace(': registered', ': connecting'))
assertDeepEqual(
  [view.kind, view.visual, view.transition, view.canToggle, view.statusText],
  ['registered', 'dimmed', 'connecting', false, 'Connecting…'],
  'cellular marks a link that is still connecting and holds the data switch'
)

view = present(simMissing)
assertDeepEqual([view.kind, view.visual, view.crossed, view.canToggle], ['sim-missing', 'alarm', true, false], 'cellular raises an alarm for a missing SIM')
assertEqual(view.tooltip, 'Cellular\nNo SIM card', 'cellular tooltip for a missing SIM')

view = present(pinLocked)
assertDeepEqual([view.kind, view.visual, view.badge, view.crossed], ['pin-locked', 'alarm', '!', false], 'cellular raises an alarm for a SIM waiting for its PIN')
assertEqual(view.tooltip, 'Cellular\nSIM PIN required', 'cellular tooltip for a PIN-locked SIM')
var pukView = present(pinLocked.replace('sim-pin\n', 'sim-puk\n'))
assertDeepEqual([pukView.kind, pukView.statusText], ['puk-locked', 'SIM PUK required'], 'cellular distinguishes a PUK lock from a PIN lock')
var otherLockView = present(pinLocked.replace('sim-pin\n', 'network-pin\n'))
assertDeepEqual([otherLockView.kind, otherLockView.statusText], ['sim-locked', 'SIM locked'], 'cellular handles non-PIN modem locks')
assertEqual(present(connected).kind, 'connected', 'cellular ignores sim-pin2 on a connected modem')

view = present(simMissing.replace('sim-missing', 'unknown'))
assertDeepEqual([view.kind, view.visual, view.tooltip], ['failed', 'alarm', 'Cellular\nModem failed'], 'cellular raises an alarm for a failed modem')
assertEqual(present(simMissing.replace('sim-missing', 'sim-error')).statusText, 'Modem failed: sim-error', 'cellular names the failure reason')

view = present(registeredOnly.replace('registered', 'disabled'))
assertDeepEqual([view.kind, view.visual, view.crossed], ['disabled', 'dimmed', true], 'cellular crosses out a disabled modem without alarm')
view = present(registeredOnly.replace(': registered', ': searching').replace(': roaming', ': searching'))
assertDeepEqual([view.kind, view.visual, view.statusText], ['searching', 'dimmed', 'Searching for network'], 'cellular dims a modem searching for a network')

view = cellular.presentation(cellular.parseStatus('error: couldn\'t find modem', true), 0, '')
assertDeepEqual([view.kind, view.visual, view.crossed, view.tooltip], ['no-modem', 'dimmed', true, 'No modem'], 'cellular shows a missing modem dimmed and crossed')
assertEqual(cellular.presentation(cellular.parseStatus('', false), 0, '').visual, 'hidden', 'cellular hides without ModemManager installed')
assertEqual(cellular.presentation(cellular.parseStatus('error: couldn\'t find the ModemManager process in the bus', true), 0, '').visual, 'hidden', 'cellular hides while ModemManager is not running')

const tr = (key, english) => '[' + key + ']'
view = cellular.presentation(cellular.parseStatus(simMissing, true), 0, '', tr)
assertEqual(view.tooltip, '[cellular.title]\n[cellular.simMissing]', 'cellular translates its tooltip through tr')
assertEqual(cellular.registrationLabel('home', tr), '[cellular.registrationHome]', 'cellular translates the registration label')
assertEqual(cellular.registrationLabel('roaming-sms-only'), 'Roaming', 'cellular labels every roaming registration as roaming')

// The gdbus stream: signal quality is applied in place, stats are dropped,
// and everything else costs one read.
function monitorLine(path, iface, props) {
  return path + ": org.freedesktop.DBus.Properties.PropertiesChanged ('" + iface + "', {" + props + "}, @as [])"
}
const modem1 = '/org/freedesktop/ModemManager1/Modem/1'
const modem2 = '/org/freedesktop/ModemManager1/Modem/2'
const modemIface = 'org.freedesktop.ModemManager1.Modem'
const bearerIface = 'org.freedesktop.ModemManager1.Bearer'
assertDeepEqual(
  cellular.classifyMonitorLine("/org/freedesktop/ModemManager1/Modem/1: org.freedesktop.DBus.Properties.PropertiesChanged ('org.freedesktop.ModemManager1.Modem', {'SignalQuality': <(uint32 48, true)>}, @as [])"),
  { kind: 'signal', quality: 48 },
  'cellular reads signal quality straight off the monitor stream'
)
assertEqual(
  cellular.classifyMonitorLine("/org/freedesktop/ModemManager1/Bearer/1: org.freedesktop.DBus.Properties.PropertiesChanged ('org.freedesktop.ModemManager1.Bearer', {'Stats': <{'duration': <uint32 2790>, 'rx-bytes': <uint64 0>, 'tx-bytes': <uint64 0>, 'start-date': <uint64 1794651728>, 'attempts': <uint32 4>, 'failed-attempts': <uint32 0>, 'total-duration': <uint32 4705>, 'total-rx-bytes': <uint64 0>, 'total-tx-bytes': <uint64 0>}>}, @as [])").kind,
  'ignore',
  'cellular drops periodic bearer stats'
)
assertEqual(
  cellular.classifyMonitorLine(monitorLine(modem1, modemIface, "'State': <11>, 'SignalQuality': <(uint32 48, true)>"), status).kind,
  'refresh',
  'cellular reads the modem again when state changes alongside the signal'
)
assertEqual(
  cellular.classifyMonitorLine("/org/freedesktop/ModemManager1: org.freedesktop.DBus.ObjectManager.InterfacesAdded (objectpath '/org/freedesktop/ModemManager1/Modem/2', {})", status).kind,
  'refresh',
  'cellular reads again when a modem appears'
)
assertEqual(
  cellular.classifyMonitorLine("/org/freedesktop/ModemManager1: org.freedesktop.DBus.ObjectManager.InterfacesRemoved (objectpath '/org/freedesktop/ModemManager1/Modem/1', ['org.freedesktop.ModemManager1.Modem'])", status).kind,
  'refresh',
  'cellular reads again when a modem goes'
)

// Two modems attached: the monitor sees both, the widget shows the one mmcli
// picked (Modem/1 here), and the other's events never reach it.
assertDeepEqual(
  cellular.classifyMonitorLine(monitorLine(modem1, modemIface, "'SignalQuality': <(uint32 48, true)>"), status),
  { kind: 'signal', quality: 48 },
  'cellular applies the shown modem\'s signal with a second modem attached'
)
assertEqual(
  cellular.classifyMonitorLine(monitorLine(modem2, modemIface, "'SignalQuality': <(uint32 12, true)>"), status).kind,
  'ignore',
  'cellular ignores the signal of a modem it does not show'
)
assertEqual(
  cellular.classifyMonitorLine(monitorLine(modem2, modemIface, "'State': <4>"), status).kind,
  'ignore',
  'cellular ignores state changes of a modem it does not show'
)
assertEqual(
  cellular.classifyMonitorLine(monitorLine(modem2, modemIface + '.Modem3gpp', "'RegistrationState': <uint32 5>"), status).kind,
  'ignore',
  'cellular ignores registration changes of a modem it does not show'
)
assertEqual(
  cellular.classifyMonitorLine(monitorLine('/org/freedesktop/ModemManager1/Bearer/4', bearerIface, "'Connected': <true>"), status).kind,
  'ignore',
  'cellular ignores a bearer the shown modem does not own'
)
assertEqual(
  cellular.classifyMonitorLine(monitorLine('/org/freedesktop/ModemManager1/Bearer/1', bearerIface, "'Connected': <false>"), status).kind,
  'refresh',
  'cellular reads again when the shown modem\'s bearer changes'
)
assertEqual(
  cellular.classifyMonitorLine(monitorLine(modem2, modemIface, "'State': <8>"), cellular.parseStatus('error: couldn\'t find modem', true)).kind,
  'refresh',
  'cellular reads any modem\'s change while it shows none'
)
// Folding the stream as the service does: the shown modem keeps its own signal.
let shownSignal = status.signal
for (const line of [
  monitorLine(modem1, modemIface, "'SignalQuality': <(uint32 61, true)>"),
  monitorLine(modem2, modemIface, "'SignalQuality': <(uint32 7, true)>")
]) {
  const event = cellular.classifyMonitorLine(line, status)
  if (event.kind === 'signal') shownSignal = event.quality
}
assertEqual(shownSignal, 61, 'cellular keeps the shown modem\'s signal when a second modem reports its own')

assertDeepEqual(cellular.classifyMonitorLine('The name org.freedesktop.ModemManager1 is owned by :1.7760'), { kind: 'owner', present: true }, 'cellular notices ModemManager on the bus')
assertDeepEqual(cellular.classifyMonitorLine('The name org.freedesktop.ModemManager1 does not have an owner'), { kind: 'owner', present: false }, 'cellular notices ModemManager leaving the bus')
assertEqual(cellular.classifyMonitorLine('Monitoring signals from all objects owned by org.freedesktop.ModemManager1').kind, 'ignore', 'cellular skips the monitor banner')

// Formatting the panel owns.
assertEqual(cellular.formatBytes(39478369), '37.6 MB', 'cellular formats byte counts')
assertEqual(cellular.formatBytes(512), '512 B', 'cellular formats small byte counts')
assertEqual(cellular.formatBytes(-1), '0 B', 'cellular floors invalid byte counts')
assertEqual(cellular.formatBytes(1536, (v, d) => String(v).replace('.', ',')), '1,5 KB', 'cellular formats bytes through the language formatter')
assertEqual(cellular.parseCounter('39478369\n'), 39478369, 'cellular parses a sysfs interface counter')
assertEqual(cellular.parseCounter(''), -1, 'cellular reports an unreadable sysfs counter')
assertEqual(cellular.formatUptime(1794651728, 1794651728 + 46 * 60 + 5), '46m', 'cellular formats bearer uptime in minutes')
assertEqual(cellular.formatUptime(1794651728, 1794651728 + 125 * 60), '2h 5m', 'cellular formats bearer uptime in hours')
assertEqual(cellular.formatUptime(0, 1794651728), '', 'cellular has no uptime without a start date')
assertEqual(cellular.techLabel('5gnr'), '5G', 'cellular labels 5G')
assertEqual(cellular.techLabel('unknown'), '', 'cellular leaves unknown technology blank')

// A failed data switch keeps nmcli's English reason and becomes a sentence
// only when shown, so a language switch re-renders it.
const reason = cellular.actionError("Error: Device 'cdc-wdm0' (/org/freedesktop/NetworkManager/Devices/5) disconnecting failed:\n  This device is not active\n", 4)
assertEqual(reason, "Device 'cdc-wdm0' (/org/freedesktop/NetworkManager/Devices/5) disconnecting failed: This device is not active", 'cellular keeps nmcli\'s reason untranslated')
assertEqual(cellular.actionError('', 8), '8', 'cellular falls back to the exit code for a silent failure')
assertEqual(cellular.actionError('Error: ignored\n', 0), '', 'cellular has no error after a successful switch')
assertEqual(cellular.actionErrorText(reason), "Couldn't change mobile data: " + reason, 'cellular shows a failed switch in English by default')
assertEqual(cellular.actionErrorText('$& costs', (key, english) => '<' + key + '> %1'), '<cellular.actionFailed> $& costs', 'cellular translates a failed switch at display time')
assertEqual(cellular.actionErrorText('', tr), '', 'cellular shows nothing without an error')

// Synthetic Quectel RM520N-GL 5G NSA fixture: access-technologies, SIM pin2 quirk,
// supported/current modes, rich bearer telemetry, on-demand RF & cell location JSON.
const rm520nNsa = `modem.dbus-path                                 : /org/freedesktop/ModemManager1/Modem/0
modem.generic.manufacturer                      : Quectel
modem.generic.model                             : RM520N-GL
modem.generic.primary-port                      : wwan0mbim0
modem.generic.unlock-required                   : sim-pin2
modem.generic.state                             : connected
modem.generic.state-failed-reason               : --
modem.generic.power-state                       : on
modem.generic.access-technologies.length        : 2
modem.generic.access-technologies.value[1]      : lte
modem.generic.access-technologies.value[2]      : 5gnr
modem.generic.signal-quality.value              : 74
modem.generic.supported-modes.length            : 5
modem.generic.supported-modes.value[1]          : allowed: 3g; preferred: none
modem.generic.supported-modes.value[2]          : allowed: 4g; preferred: none
modem.generic.supported-modes.value[3]          : allowed: 5g; preferred: none
modem.generic.supported-modes.value[4]          : allowed: 4g, 5g; preferred: 5g
modem.generic.supported-modes.value[5]          : allowed: 3g, 4g, 5g; preferred: 5g
modem.generic.current-modes                     : allowed: 4g, 5g; preferred: 5g
modem.3gpp.operator-code                        : 27411
modem.3gpp.operator-name                        : Nova
modem.3gpp.registration-state                   : home
modem.generic.sim                               : /org/freedesktop/ModemManager1/SIM/0
modem.generic.bearers.length                    : 1
modem.generic.bearers.value[1]                  : /org/freedesktop/ModemManager1/Bearer/0
bearer.dbus-path                         : /org/freedesktop/ModemManager1/Bearer/0
bearer.status.connected                  : yes
bearer.status.interface                  : wwan0
bearer.properties.apn                    : net.nova.is
bearer.properties.ip-type                : ipv4v6
bearer.ipv4-config.address               : 10.90.12.44
bearer.ipv4-config.prefix                : 29
bearer.ipv4-config.gateway               : 10.90.12.41
bearer.ipv4-config.dns.length            : 2
bearer.ipv4-config.dns.value[1]          : 1.1.1.1
bearer.ipv4-config.dns.value[2]          : 8.8.8.8
bearer.ipv4-config.mtu                   : 1420
bearer.ipv6-config.address               : 2001:db8:1234::5
bearer.ipv6-config.prefix                : 64
bearer.ipv6-config.dns.length            : 1
bearer.ipv6-config.dns.value[1]          : 2001:db8::53
bearer.stats.duration                    : 3720
bearer.stats.downlink-speed              : 1250000000
bearer.stats.uplink-speed                : 150000000
bearer.stats.start-date                  : --
`

const nsaStatus = cellular.parseStatus(rm520nNsa, true)
assertDeepEqual(nsaStatus.techs, ['lte', '5gnr'], 'cellular keeps full access-technologies list for 5G NSA')
assertEqual(nsaStatus.tech, '5gnr', 'cellular picks highest-generation primary tech for 5G NSA')
const nsaView = cellular.presentation(nsaStatus, cellular.signalLevel(nsaStatus.signal, -1), 'wwan0')
assertDeepEqual([nsaView.kind, nsaView.tech], ['connected', '5G NSA'], 'cellular labels [lte, 5gnr] as 5G NSA and ignores sim-pin2')
assertEqual(cellular.techLabel(['5gnr', 'lte']), '5G NSA', 'cellular labels [5gnr, lte] as 5G NSA regardless of order')
assertEqual(cellular.techLabel(['5gnr']), '5G SA', 'cellular labels standalone [5gnr] as 5G SA')

// Quectel SIM lock quirk: sim-pin2 / sim-puk2 never raise a locked indicator even on locked/registered states.
assertEqual(cellular.isBlockingUnlock('sim-pin'), true, 'cellular treats sim-pin as blocking lock')
assertEqual(cellular.isBlockingUnlock('sim-puk'), true, 'cellular treats sim-puk as blocking lock')
assertEqual(cellular.isBlockingUnlock('sim-pin2'), false, 'cellular ignores non-blocking sim-pin2')
assertEqual(cellular.isBlockingUnlock('sim-puk2'), false, 'cellular ignores non-blocking sim-puk2')
assertEqual(present(pinLocked.replace('sim-pin\n', 'sim-pin2\n')).visual, 'dimmed', 'cellular does not raise lock alarm for sim-pin2')
assertEqual(present(registeredOnly + 'modem.generic.unlock-required : sim-pin2\n').kind, 'registered', 'cellular ignores sim-pin2 on a registered modem')

// Mode switching presets from supported-modes.
const rmModes = cellular.modeOptions(nsaStatus.supportedModes)
assertDeepEqual(
  rmModes.map(m => [m.id, m.label, m.args]),
  [
    ['auto', 'Auto', ['--set-allowed-modes=3g|4g|5g', '--set-preferred-mode=5g']],
    ['5g4g', '5G+4G', ['--set-allowed-modes=4g|5g', '--set-preferred-mode=5g']],
    ['5g', '5G', ['--set-allowed-modes=5g']],
    ['4g', '4G', ['--set-allowed-modes=4g']]
  ],
  'cellular builds Auto / 5G+4G / 5G / 4G mode presets from RM520N-GL supported-modes'
)
assertEqual(cellular.activeModeId(rmModes, nsaStatus.currentMode), '5g4g', 'cellular identifies active 5G+4G mode')
assertEqual(
  cellular.modeOptions([cellular.parseModeSpec('allowed: 4g; preferred: none')]).length,
  0,
  'cellular hides mode selector when fewer than two presets are supported'
)
const lteModes = cellular.modeOptions([
  cellular.parseModeSpec('allowed: 2g, 3g, 4g; preferred: 4g'),
  cellular.parseModeSpec('allowed: 4g; preferred: none')
])
assertDeepEqual(lteModes.map(m => m.id), ['auto', '4g'], 'cellular exposes Auto and 4G only on an LTE-only modem')
assertEqual(cellular.actionErrorText('unsupported mode', null, 'mode'), "Couldn't change network mode: unsupported mode", 'cellular formats mode-switch failures distinctly')

// Rich bearer telemetry (IPv6, DNS, MTU, link capacity, duration fallback) + JSON bearer parser.
assertEqual(cellular.formatIpv6Address(nsaStatus.bearer), '2001:db8:1234::5/64', 'cellular formats IPv6 address with prefix')
assertDeepEqual(nsaStatus.bearer.dns, ['1.1.1.1', '8.8.8.8', '2001:db8::53'], 'cellular collects IPv4 and IPv6 DNS servers')
assertEqual(nsaStatus.bearer.mtu, '1420', 'cellular parses bearer MTU')
assertEqual(cellular.formatLinkCapacity(nsaStatus.bearer), '↓ 1.25 Gbps · ↑ 150 Mbps', 'cellular formats bearer link capacity')
assertEqual(cellular.formatUptime(nsaStatus.bearer.startDate, 0, null, null, nsaStatus.bearer.duration), '1h 2m', 'cellular falls back to bearer duration when start-date is absent')
assertEqual(cellular.formatIpv6Address(status.bearer), '', 'cellular normalizes -- IPv6 fields to empty on IPv4-only bearers')
assertEqual(
  cellular.activeModeId(rmModes, cellular.parseModeSpec('allowed: 4g, 5g; preferred: 4g')),
  '',
  'cellular requires preferred mode to match before treating mode selection as already active'
)

// On-demand RF telemetry (--signal-get -J) and Modem.Signal monitor event routing.
assertEqual(
  cellular.classifyMonitorLine(monitorLine(modem1, modemIface + '.Signal', "'Nr5g': <{'rsrp': <-88.0>}>"), status).kind,
  'rf',
  'cellular routes Modem.Signal updates to on-demand RF reader'
)
const rfParsed = cellular.parseSignalJson(JSON.stringify({
  modem: {
    signal: {
      lte: { rssi: '-64.00', rsrq: '-10.00', rsrp: '-93.00', snr: '14.20' },
      '5g': { rsrq: '-11.00', rsrp: '-88.00', snr: '18.50' }
    }
  }
}))
assertEqual(cellular.formatRfMetrics(rfParsed.nr), 'RSRP -88 dBm · RSRQ -11 dB · SNR 18.5 dB', 'cellular formats 5G NR RF telemetry')
assertEqual(cellular.formatRfMetrics(rfParsed.lte), 'RSRP -93 dBm · RSRQ -10 dB · SNR 14.2 dB', 'cellular formats LTE RF telemetry')
assertEqual(cellular.parseSignalJson('{"modem":{"signal":{"lte":{"rsrp":"--"}}}}'), null, 'cellular returns null for empty RF telemetry')

// 3GPP cell location telemetry (--location-get -J).
const locParsed = cellular.parseLocationJson(JSON.stringify({
  modem: { location: { '3gpp': { mcc: '274', mnc: '11', lac: '--', tac: '01A4', cid: '00123456' } } }
}))
assertEqual(cellular.formatCellLocation(locParsed), 'TAC 01A4 · CID 00123456', 'cellular formats 3GPP TAC and CID')
assertEqual(cellular.formatPlmn({ operatorCode: '' }, locParsed), '27411', 'cellular falls back to location MCC+MNC when operator code is blank')
const locOpCode = cellular.parseLocationJson(JSON.stringify({
  modem: { location: { '3gpp': { 'operator-code': '27411', tac: '01A4', cid: '00123456' } } }
}))
assertEqual(cellular.formatPlmn({ operatorCode: '' }, locOpCode), '27411', 'cellular accepts location 3gpp operator-code as PLMN fallback')
assertEqual(cellular.parseLocationJson('not json'), null, 'cellular survives malformed location JSON')

// LTE-only modem with both preferred:none and preferred:4g picks preferred:4g for Auto.
const ltePrefModes = cellular.modeOptions([
  cellular.parseModeSpec('allowed: 2g, 3g, 4g; preferred: none'),
  cellular.parseModeSpec('allowed: 2g, 3g, 4g; preferred: 4g'),
  cellular.parseModeSpec('allowed: 4g; preferred: none')
])
assertDeepEqual(
  ltePrefModes[0].args,
  ['--set-allowed-modes=2g|3g|4g', '--set-preferred-mode=4g'],
  'cellular prefers highest-generation preference when multiple Auto specs exist'
)

// Structural invariants and end-to-end behavioral tests of the production
// Model.rfSessionCommand() helper across open/close, post-ready SIGTERM with
// open stdin, in-flight SIGTERM, transient disable failure + retry, cross-
// instance replacement ownership handoff, and unsupported-modem failure.
const fs = require('fs')
const os = require('os')
const cp = require('child_process')

const serviceQml = fs.readFileSync(process.env.ROOT + '/shell/plugins/panels/cellular/Service.qml', 'utf8')
assertEqual(serviceQml.includes('Model.rfSessionCommand'), true, 'service delegates RF session lifecycle to Model.rfSessionCommand')
assertEqual(serviceQml.includes('stdinEnabled: true'), true, 'service communicates close signal via rfSession stdin')
assertEqual(serviceQml.includes('Component.onDestruction'), true, 'service closes active RF session on destruction')
assertEqual(serviceQml.includes('_rfFailedPath'), true, 'service records failed RF setup to avoid retry loops')
assertEqual(/on_[A-Z]/.test(serviceQml), false, 'service does not use underscore-prefixed QML signal handlers')

const rfTmp = fs.mkdtempSync(path.join(os.tmpdir(), 'omarchy-cellular-rf-test-'))
fs.chmodSync(rfTmp, 0o700)
try {
  const fakeMmcli = path.join(rfTmp, 'mmcli')
  fs.writeFileSync(fakeMmcli, `#!/bin/sh
rate=""
for arg in "$@"; do
  case "$arg" in
    --signal-setup=*) rate="\${arg#--signal-setup=}" ;;
  esac
done
if [ -n "\${RF_FAIL_SETUP:-}" ] && [ "$rate" = "3" ]; then
  exit 1
fi
if [ -n "\${RF_FAIL_ONCE_FILE:-}" ] && [ "$rate" = "0" ] && [ -e "$RF_FAIL_ONCE_FILE" ]; then
  rm -f "$RF_FAIL_ONCE_FILE"
  exit 1
fi
if [ -n "\${RF_STARTED_FILE:-}" ] && [ "$rate" = "3" ]; then
  : > "$RF_STARTED_FILE"
  sleep 0.15
fi
printf '%s\n' "$rate" >> "$RF_LOG"
`, { mode: 0o755 })

  const baseEnv = Object.assign({}, process.env, {
    PATH: rfTmp + ':' + process.env.PATH,
    XDG_RUNTIME_DIR: rfTmp,
    RF_RETRY_SLEEP: '0.02'
  })
  const readLog = (logPath) => fs.existsSync(logPath) ? fs.readFileSync(logPath, 'utf8').trim().split('\n').filter(Boolean) : []

  // Case A: normal open -> prints "ready" -> write "close\n" -> disables with 0 and exits 0.
  const cmdA = cellular.rfSessionCommand('/org/freedesktop/ModemManager1/Modem/10')
  const logA = path.join(rfTmp, 'a.log')
  const resA = cp.spawnSync(cmdA[0], cmdA.slice(1), {
    input: 'close\n',
    env: Object.assign({}, baseEnv, { RF_LOG: logA }),
    encoding: 'utf8'
  })
  assertEqual(resA.status, 0, 'Case A: normal open/close exits 0')
  assertEqual(resA.stdout.trim(), 'ready', 'Case A: prints ready once signal-setup=3 succeeds')
  assertDeepEqual(readLog(logA), ['3', '0'], 'Case A: enables with 3 and disables with 0 on close')

  // Case B: SIGTERM after ready while stdin is HELD OPEN still runs cleanup immediately and exits 0.
  const cmdB = cellular.rfSessionCommand('/org/freedesktop/ModemManager1/Modem/11')
  const logB = path.join(rfTmp, 'b.log')
  const fifoB = path.join(rfTmp, 'b.fifo')
  const outB = path.join(rfTmp, 'b.out')
  cp.spawnSync('mkfifo', [fifoB])
  const resB = cp.spawnSync('bash', ['-c', `
    exec 3<>"$1"
    bash -c "$2" "$3" "$4" "$5" <&3 >"$6" &
    pid=$!
    i=0
    while ! grep -qx ready "$6" 2>/dev/null && [ "$i" -lt 200 ]; do sleep 0.01; i=$((i + 1)); done
    kill -TERM "$pid"
    wait "$pid"
    rc=$?
    exec 3>&-
    exit "$rc"
  `, '_', fifoB, cmdB[2], cmdB[3], cmdB[4], cmdB[5], outB], {
    env: Object.assign({}, baseEnv, { RF_LOG: logB }),
    encoding: 'utf8'
  })
  assertEqual(resB.status, 0, 'Case B: post-ready SIGTERM with stdin held open exits cleanly')
  assertDeepEqual(readLog(logB), ['3', '0'], 'Case B: post-ready SIGTERM runs cleanup with stdin still open')

  // Case C: SIGTERM arriving while signal-setup=3 is still in flight waits for 3 then runs 0.
  const cmdC = cellular.rfSessionCommand('/org/freedesktop/ModemManager1/Modem/12')
  const logC = path.join(rfTmp, 'c.log')
  const startedC = path.join(rfTmp, 'c.started')
  const resC = cp.spawnSync('bash', ['-c', `
    RF_STARTED_FILE="$1" bash -c "$2" "$3" "$4" "$5" &
    pid=$!
    i=0
    while [ ! -e "$1" ] && [ "$i" -lt 200 ]; do sleep 0.01; i=$((i + 1)); done
    kill -TERM "$pid"
    wait "$pid"
  `, '_', startedC, cmdC[2], cmdC[3], cmdC[4], cmdC[5]], {
    env: Object.assign({}, baseEnv, { RF_LOG: logC }),
    encoding: 'utf8'
  })
  assertEqual(resC.status, 0, 'Case C: SIGTERM during in-flight setup=3 exits cleanly after cleanup')
  assertDeepEqual(readLog(logC), ['3', '0'], 'Case C: in-flight setup=3 followed by SIGTERM runs 3 then 0 in order')

  // Case D: transient disable failure is retried and succeeds without leaving RF enabled.
  const cmdD = cellular.rfSessionCommand('/org/freedesktop/ModemManager1/Modem/13')
  const logD = path.join(rfTmp, 'd.log')
  const failOnceD = path.join(rfTmp, 'd.failonce')
  fs.writeFileSync(failOnceD, '1')
  const resD = cp.spawnSync(cmdD[0], cmdD.slice(1), {
    input: 'close\n',
    env: Object.assign({}, baseEnv, { RF_LOG: logD, RF_FAIL_ONCE_FILE: failOnceD }),
    encoding: 'utf8'
  })
  assertEqual(resD.status, 0, 'Case D: transient disable failure recovers via bounded retry')
  assertDeepEqual(readLog(logD), ['3', '0'], 'Case D: retry turns RF reporting off cleanly')

  // Case E: cross-instance replacement: session B enables while session A is still alive,
  // then A closes (skips disable because B owns the modem), then B closes (disables cleanly).
  const cmdE = cellular.rfSessionCommand('/org/freedesktop/ModemManager1/Modem/14')
  const logE = path.join(rfTmp, 'e.log')
  const fifoE1 = path.join(rfTmp, 'e1.fifo')
  const fifoE2 = path.join(rfTmp, 'e2.fifo')
  const outE1 = path.join(rfTmp, 'e1.out')
  const outE2 = path.join(rfTmp, 'e2.out')
  cp.spawnSync('mkfifo', [fifoE1])
  cp.spawnSync('mkfifo', [fifoE2])
  const resE = cp.spawnSync('bash', ['-c', `
    exec 3<>"$1"
    exec 4<>"$2"
    bash -c "$3" "$4" "$5" "$6" <&3 >"$7" &
    p1=$!
    i=0
    while ! grep -qx ready "$7" 2>/dev/null && [ "$i" -lt 200 ]; do sleep 0.01; i=$((i + 1)); done
    bash -c "$3" "$4" "$5" "$6" <&4 >"$8" &
    p2=$!
    i=0
    while ! grep -qx ready "$8" 2>/dev/null && [ "$i" -lt 200 ]; do sleep 0.01; i=$((i + 1)); done
    printf 'close\n' >&3
    wait "$p1"
    mid=$(tr '\n' ',' < "$RF_LOG")
    printf 'close\n' >&4
    wait "$p2"
    printf '%s\n' "$mid"
    exec 3>&-
    exec 4>&-
  `, '_', fifoE1, fifoE2, cmdE[2], cmdE[3], cmdE[4], cmdE[5], outE1, outE2], {
    env: Object.assign({}, baseEnv, { RF_LOG: logE }),
    encoding: 'utf8'
  })
  assertEqual(resE.status, 0, 'Case E: cross-instance handoff exits 0')
  assertEqual(resE.stdout.trim(), '3,3,', 'Case E: old session closing after replacement claims modem leaves rate at 3')
  assertDeepEqual(readLog(logE), ['3', '3', '0'], 'Case E: replacement session closing disables RF reporting cleanly')

  // Case F: unsupported modem (signal-setup=3 fails) exits non-zero and does not call setup=0.
  const cmdF = cellular.rfSessionCommand('/org/freedesktop/ModemManager1/Modem/15')
  const logF = path.join(rfTmp, 'f.log')
  const resF = cp.spawnSync(cmdF[0], cmdF.slice(1), {
    input: 'close\n',
    env: Object.assign({}, baseEnv, { RF_LOG: logF, RF_FAIL_SETUP: '1' }),
    encoding: 'utf8'
  })
  assertEqual(resF.status !== 0, true, 'Case F: unsupported modem exits non-zero')
  assertDeepEqual(readLog(logF), [], 'Case F: failed setup=3 does not run redundant setup=0')

  // Case G: SIGTERM arriving during disable retry backoff does not abort or
  // re-enter cleanup; the retry finishes and disables RF cleanly.
  const cmdG = cellular.rfSessionCommand('/org/freedesktop/ModemManager1/Modem/16')
  const logG = path.join(rfTmp, 'g.log')
  const failOnceG = path.join(rfTmp, 'g.failonce')
  fs.writeFileSync(failOnceG, '1')
  const resG = cp.spawnSync('bash', ['-c', `
    RF_FAIL_ONCE_FILE="$1" RF_RETRY_SLEEP=0.2 bash -c "$2" "$3" "$4" "$5" </dev/null >/dev/null &
    pid=$!
    i=0
    while [ -e "$1" ] && [ "$i" -lt 200 ]; do sleep 0.01; i=$((i + 1)); done
    kill -TERM "$pid"
    wait "$pid"
  `, '_', failOnceG, cmdG[2], cmdG[3], cmdG[4], cmdG[5]], {
    env: Object.assign({}, baseEnv, { RF_LOG: logG }),
    encoding: 'utf8'
  })
  assertEqual(resG.status, 0, 'Case G: SIGTERM during disable retry backoff still exits cleanly')
  assertDeepEqual(readLog(logG), ['3', '0'], 'Case G: SIGTERM during disable retry backoff completes retry and disables RF')
} finally {
  fs.rmSync(rfTmp, { recursive: true, force: true })
}
JS
