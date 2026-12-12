#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const { execFileSync } = require('child_process')
const clock = requireFromRoot('shell/plugins/panels/clock/Model.js')
const tz = requireFromRoot('shell/Commons/TimeZoneModel.js')

// 1. Offset bounds and IANA name parity.
assertEqual(clock.parseFixedZoneOffset('UTC'), 0, 'UTC parses as 0')
assertEqual(clock.parseFixedZoneOffset('Z'), 0, 'Z parses as 0')
assertEqual(clock.parseFixedZoneOffset('UTC-12:00'), -720, 'UTC-12:00 is allowed')
assertEqual(clock.parseFixedZoneOffset('UTC-13'), null, 'UTC-13 is rejected')
assertEqual(clock.parseFixedZoneOffset('UTC+14:00'), 840, 'UTC+14:00 is allowed')
assertEqual(clock.parseFixedZoneOffset('UTC+14:30'), null, 'UTC+14:30 is rejected')
assertEqual(clock.parseFixedZoneOffset('+05:30'), 330, 'bare +05:30 parses')
assertEqual(clock.parseFixedZoneOffset('+123'), null, 'three-digit offset without colon is rejected')
for (const sample of ['America/New_York', 'US/Eastern', 'Etc/GMT+5', 'UTC', '../etc/passwd', 'America/New York']) {
  assertEqual(clock.isIanaZoneName(sample), tz.isIanaZoneName(sample), `isIanaZoneName parity for ${sample}`)
}

// 2. Segment splitting, backtracking guard, and nested braces.
assertDeepEqual(
  clock.splitClockFormatSegments("yyyyMMdd hh:mm AP [HHmm / {UTC:HHmm} 'Z']"),
  [
    { zone: null, offsetMinutes: null, format: 'yyyyMMdd hh:mm AP [HHmm / ', raw: 'yyyyMMdd hh:mm AP [HHmm / ' },
    { zone: null, offsetMinutes: 0, format: 'HHmm', raw: '{UTC:HHmm}' },
    { zone: null, offsetMinutes: null, format: " 'Z']", raw: " 'Z']" }
  ],
  'compact local+UTC splits cleanly'
)
assertDeepEqual(
  clock.splitClockFormatSegments('HH:mm / {UTC+5:30:HH:mm} / {-5:h:mm AP}'),
  [
    { zone: null, offsetMinutes: null, format: 'HH:mm / ', raw: 'HH:mm / ' },
    { zone: null, offsetMinutes: 330, format: 'HH:mm', raw: '{UTC+5:30:HH:mm}' },
    { zone: null, offsetMinutes: null, format: ' / ', raw: ' / ' },
    { zone: null, offsetMinutes: -300, format: 'h:mm AP', raw: '{-5:h:mm AP}' }
  ],
  'colons inside UTC+5:30 do not split the sub-format early'
)
assertDeepEqual(
  clock.splitClockFormatSegments('{UTC+05:30} {+05:30} {-04:00}'),
  [{ zone: null, offsetMinutes: null, format: '{UTC+05:30} {+05:30} {-04:00}', raw: '{UTC+05:30} {+05:30} {-04:00}' }],
  'bare colon offsets without :format stay literal instead of backtracking'
)
assertDeepEqual(
  clock.splitClockFormatSegments('{UTC: {America/New_York:HH:mm}}'),
  [
    { zone: null, offsetMinutes: null, format: '{UTC: ', raw: '{UTC: ' },
    { zone: 'America/New_York', offsetMinutes: null, format: 'HH:mm', raw: '{America/New_York:HH:mm}' },
    { zone: null, offsetMinutes: null, format: '}', raw: '}' }
  ],
  'outer unquoted brace does not swallow an inner timezone block'
)
assertDeepEqual(
  clock.clockIanaZones(clock.splitClockFormatSegments('{America/New_York:HH:mm} {Asia/Tokyo:HH:mm} {America/New_York:t}')),
  ['America/New_York', 'Asia/Tokyo'],
  'clockIanaZones deduplicates referenced IANA zones'
)
assertDeepEqual(
  clock.splitClockFormatSegments("'{UTC:HHmm}' {bad:HH} {UTC:HH"),
  [{ zone: null, offsetMinutes: null, format: "'{UTC:HHmm}' {bad:HH} {UTC:HH", raw: "'{UTC:HHmm}' {bad:HH} {UTC:HH" }],
  'quoted, invalid, and unclosed braces remain literal'
)

// 3. Seconds detection ignores zone names and quoted literals.
assertEqual(clock.clockNeedsSeconds('HH:mm / {Asia/Tokyo:HH:mm:ss}'), true, 'seconds in IANA block trigger 1s ticks')
assertEqual(clock.clockNeedsSeconds('HH:mm / {Asia/Tokyo:HH:mm}'), false, 's in Asia/Tokyo does not trigger 1s ticks')
assertEqual(clock.clockNeedsSeconds("HH:mm / {UTC:HH:mm 'sec'}"), false, 'quoted s inside block is ignored')

// 4. Zone tokens (t/tt/ttt/tttt), escaped apostrophes, and invalid vs pending states.
const sample = new Date('2026-12-07T03:15:00Z')
const nySeg = clock.prepareClockSegment(
  { zone: 'America/New_York', offsetMinutes: null, format: "h 'o''clock' 'a'''t '('t')' tt ttt tttt", raw: '{America/New_York:...}' },
  sample,
  null,
  { 'America/New_York': -300 },
  { 'America/New_York': 'EST' }
)
assertEqual(nySeg.date.getDate(), 6, 'UTC-5 rolls back to Dec 6')
assertEqual(nySeg.date.getHours(), 22, 'UTC-5 shifts hour to 22')
assertEqual(
  nySeg.format,
  "h 'o''clock' 'a''EST' '(EST)' '-0500' '-05:00' 'America/New_York'",
  't/tt/ttt/tttt preserve Qt escaped apostrophes and use zone id for tttt'
)

const pendingIana = clock.prepareClockSegment({ zone: 'America/New_York', offsetMinutes: null, format: 'HH:mm', raw: '{America/New_York:HH:mm}' }, sample, null, {})
assertEqual(pendingIana.pending, true, 'unprobed IANA zone is pending')

const invalidIana = clock.prepareClockSegment({ zone: 'America/New_Yrok', offsetMinutes: null, format: 'HH:mm', raw: '{America/New_Yrok:HH:mm}' }, sample, null, { 'America/New_Yrok': null })
assertEqual(invalidIana.invalid, true, 'nonexistent IANA zone resolves as invalid')
assertEqual(invalidIana.literal, '{America/New_Yrok:HH:mm}', 'invalid IANA zone falls back to raw block text')

// 5. Local format composition and end-to-end display formatting.
const splitAmPm = clock.splitClockFormatSegments('h {UTC:HH} AP')
assertEqual(clock.composeLocalFormat(splitAmPm, ['', '15', '']), "h '15' AP", 'local segments keep shared AP context')
const adjacentQuote = clock.splitClockFormatSegments("{UTC:HHmm}'Z'")
assertEqual(clock.composeLocalFormat(adjacentQuote, ['2125', '']), "'2125Z'", 'spliced text adjacent to quoted literal merges cleanly')

const fakeFmt = (d, fmt) => `${d.getHours()}:${d.getMinutes()}|${fmt}`
const typoDisplay = clock.formatClockDisplay(
  clock.splitClockFormatSegments('{America/New_Yrok:HH:mm}'),
  sample,
  fakeFmt,
  null,
  { 'America/New_Yrok': null },
  {}
)
assert(typoDisplay.includes("'{America/New_Yrok:HH:mm}'"), 'invalid IANA zone stays visible as raw block text', typoDisplay)

// 5b. Tracked-zone reconciliation: re-adding a dropped zone re-probes; in-flight zones do not duplicate.
const readded = tz.reconcileTrackedZones([], { m1: ['America/New_York'] }, { 'America/New_York': -300 }, [])
assertEqual(readded.needsProbe, true, 're-adding a previously dropped cached zone triggers a fresh probe')
const inFlight = tz.reconcileTrackedZones(['America/New_York'], { m1: ['America/New_York'], m2: ['America/New_York'] }, {}, ['America/New_York'])
assertEqual(inFlight.needsProbe, false, 'second monitor joining an in-flight probe does not queue another')
const steady = tz.reconcileTrackedZones(['America/New_York'], { m1: ['America/New_York'] }, { 'America/New_York': -300 }, [])
assertEqual(steady.needsProbe, false, 'already tracked and resolved zone needs no probe')

// 6. TimeZoneModel transition parsing (spring, straddled probe, abbreviation-only, live zoneinfo).
const nyProbe = [
  'NOW|America/New_York|-0500|EST',
  'America/New_York  Sun Mar  8 06:59:59 2026 UT = Sun Mar  8 01:59:59 2026 EST isdst=0 gmtoff=-18000',
  'America/New_York  Sun Mar  8 07:00:00 2026 UT = Sun Mar  8 03:00:00 2026 EDT isdst=1 gmtoff=-14400',
  'America/New_York  Sun Nov  1 05:59:59 2026 UT = Sun Nov  1 01:59:59 2026 EDT isdst=1 gmtoff=-14400',
  'America/New_York  Sun Nov  1 06:00:00 2026 UT = Sun Nov  1 01:00:00 2026 EST isdst=0 gmtoff=-18000'
].join('\n')

const straddled = tz.parseProbeOutput(nyProbe + '\nNOW|Asia/Tokyo|+0900|JST', Date.UTC(2026, 2, 8, 6, 59, 59))
assertEqual(straddled.nextTransitionMs, Date.UTC(2026, 2, 8, 7, 0, 0), 'probe sampled before transition retains that transition even if completion is later')
assertEqual(tz.earliestTransition(['America/New_York', 'Asia/Tokyo'], straddled.transitions), Date.UTC(2026, 2, 8, 7, 0, 0), 'earliestTransition picks New York transition while tracked')
assertEqual(tz.earliestTransition(['Asia/Tokyo'], straddled.transitions), Infinity, 'removing New York drops its scheduled transition when only Tokyo remains')

const lisbonAbbrOnly = [
  'NOW|Europe/Lisbon|+0100|WEST',
  'Europe/Lisbon  Sun Sep 27 00:59:59 1992 UT = Sun Sep 27 01:59:59 1992 WEST isdst=1 gmtoff=3600',
  'Europe/Lisbon  Sun Sep 27 01:00:00 1992 UT = Sun Sep 27 02:00:00 1992 CET isdst=0 gmtoff=3600'
].join('\n')
assertEqual(
  tz.parseProbeOutput(lisbonAbbrOnly, Date.UTC(1992, 8, 26, 0, 0, 0)).nextTransitionMs,
  Date.UTC(1992, 8, 27, 1, 0, 0),
  'abbreviation-only transition at same offset is detected'
)
assertEqual(tz.parseProbeOutput('NOW|Asia/Tokyo|+0900|JST\n', Date.UTC(2026, 0, 1)).nextTransitionMs, Infinity, 'non-DST zone schedules no transition')

const cmd = tz.probeCommand(['Asia/Tokyo', 'Fake/Zone'], 2026)
const liveParsed = tz.parseProbeOutput(execFileSync(cmd[0], cmd.slice(1), { encoding: 'utf8' }), Date.now())
assertEqual(liveParsed.offsets['Asia/Tokyo'], 540, 'live probe resolves Asia/Tokyo offset')
assertEqual(liveParsed.abbreviations['Asia/Tokyo'], 'JST', 'live probe resolves Asia/Tokyo abbreviation')
assertEqual(Object.prototype.hasOwnProperty.call(liveParsed.offsets, 'Fake/Zone'), false, 'live probe rejects nonexistent zone')
JS

# 7. Host DST spring-forward gaps: 1h (New York), midnight + single-letter `a` (Cairo), 2h (Troll).
TZ=America/New_York run_node_test <<'JS'
const clock = requireFromRoot('shell/plugins/panels/clock/Model.js')
const prepared = clock.prepareClockSegment({ zone: null, offsetMinutes: 0, format: 'yyyyMMdd hh:mm AP HHmm' }, new Date('2026-03-08T02:30:00Z'))
assertEqual(prepared.date.getHours(), 6, '1h DST gap steps to safe AM hour')
assertEqual(prepared.format, 'yyyyMMdd 02:mm AP 02mm', '1h DST gap substitutes exact hour tokens')
JS

TZ=Africa/Cairo run_node_test <<'JS'
const clock = requireFromRoot('shell/plugins/panels/clock/Model.js')
const prepared = clock.prepareClockSegment({ zone: null, offsetMinutes: 0, format: 'yyyy-MM-dd h:mm a' }, new Date('2026-04-24T00:30:00Z'))
assertEqual(prepared.date.getHours(), 6, 'midnight DST gap steps to safe AM hour')
assertEqual(prepared.format, 'yyyy-MM-dd 12:mm a', 'single-letter a triggers 12-hour conversion on midnight DST gap')
JS

TZ=Antarctica/Troll run_node_test <<'JS'
const clock = requireFromRoot('shell/plugins/panels/clock/Model.js')
const prepared = clock.prepareClockSegment({ zone: null, offsetMinutes: 0, format: 'yyyy-MM-dd HH:mm' }, new Date('2026-03-29T02:30:00Z'))
assertEqual(prepared.date.getHours(), 6, '2h DST gap steps clear of both skipped hours')
assertEqual(prepared.format, 'yyyy-MM-dd 02:mm', '2h DST gap substitutes exact hour')
JS
