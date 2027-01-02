#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const tailscale = requireFromRoot('shell/plugins/panels/tailscale/Model.js')

assertDeepEqual(
  tailscale.filterIPv4(['100.64.0.1', 'fd7a:115c:a1e0::1', '192.168.1.2']),
  ['100.64.0.1'],
  'tailscale keeps only Tailscale IPv4 addresses'
)
assertDeepEqual(
  tailscale.filterIPv6(['100.64.0.1', 'fd7a:115c:a1e0::1', 'fe80::1']),
  ['fd7a:115c:a1e0::1'],
  'tailscale keeps only Tailscale IPv6 addresses'
)

assertEqual(tailscale.cleanDnsName('work.tailnet.ts.net.'), 'work.tailnet.ts.net', 'tailscale strips trailing DNS dot')
assertEqual(tailscale.displayHostName('localhost', 'work.tailnet.ts.net.'), 'work', 'tailscale falls back from localhost to short DNS name')

// Bridged machines are named the way ssh reaches them, from their MagicDNS
// name rather than their host name, and never offer an unreachable IP.
const bridged = tailscale.bridgePeers([{ tailnet: 'example.com', suffix: 'example.com.local', machines: [
  { id: 'n1', DNSName: 'dhh-nyc-a2.tail1234.ts.net.', OS: 'linux', TaildropTarget: 1 },
  { id: 'n2', DNSName: '', OS: 'linux' }
] }])
assertEqual(bridged.length, 1, 'bridged machines without a MagicDNS name are skipped')
assertEqual(bridged[0].DisplayName, 'dhh-nyc-a2', 'bridged machine is named by its MagicDNS label')
assertEqual(bridged[0].TailnetName, 'dhh-nyc-a2.tail1234.ts.net', 'bridged machine keeps its ts.net name for the browser')
assertEqual(bridged[0].DNSName, 'dhh-nyc-a2.example.com.local', 'bridged machine DNS name is its ssh name through the bridge')
assertDeepEqual(bridged[0].TailscaleIPs, [], 'bridged machine offers no Tailscale IP')
assert(tailscale.isTaildropTarget(bridged[0], ''), 'bridged machine the bridge can send to takes files')

const status = tailscale.parseStatus(JSON.stringify({
  BackendState: 'Running',
  AuthURL: '',
  TailscaleIPs: ['100.74.97.73', 'fd7a:115c:a1e0::ff32:6149'],
  Self: {
    HostName: 'dhh-fd',
    DNSName: 'dhh-fd.tail32f559.ts.net.',
    TailscaleIPs: ['100.74.97.73'],
    UserID: 1001,
    CapMap: { 'https://tailscale.com/cap/file-sharing': null }
  },
  Peer: {
    onlineB: {
      HostName: 'zed',
      DNSName: 'zed.tail32f559.ts.net.',
      TailscaleIPs: ['100.1.1.2'],
      Online: true,
      OS: 'linux',
      ExitNodeOption: true,
      ExitNode: true,
      UserID: 1002,
      TaildropTarget: 5
    },
    offline: {
      HostName: 'offline',
      DNSName: 'offline.tail32f559.ts.net.',
      TailscaleIPs: ['100.1.1.3'],
      Online: false,
      OS: 'linux'
    },
    offlineExit: {
      HostName: 'mbu-ser9',
      DNSName: 'mbu-ser9.tail32f559.ts.net.',
      TailscaleIPs: ['100.125.28.77', 'fd7a:115c:a1e0::1037:1c4d'],
      Online: false,
      OS: 'linux',
      ExitNodeOption: true,
      ExitNode: false
    },
    onlineA: {
      HostName: 'alpha',
      DNSName: 'alpha.tail32f559.ts.net.',
      TailscaleIPs: ['100.1.1.1', 'fd7a:115c:a1e0::1901:334b'],
      Online: true,
      OS: 'macos',
      UserID: 1001,
      TaildropTarget: 1
    },
    mullvadExit: {
      HostName: 'al-tia-wg-003',
      DNSName: 'al-tia-wg-003.mullvad.ts.net.',
      TailscaleIPs: ['100.95.87.11'],
      Online: true,
      OS: 'linux',
      ExitNodeOption: true,
      ExitNode: false
    }
  }
}))

assert(status.ok && status.running, 'tailscale parses running status')
assertEqual(status.selfIp, '100.74.97.73', 'tailscale parses self IP')
assertDeepEqual(status.peers.map(peer => peer.HostName), ['alpha', 'zed'], 'tailscale filters offline and Mullvad peers and sorts online peers')
assertDeepEqual(status.peers[0].TailscaleIPv6, ['fd7a:115c:a1e0::1901:334b'], 'tailscale preserves peer IPv6 addresses for copy menu')
assert(status.peers[1].ExitNodeOption && status.peers[1].ExitNode, 'tailscale preserves exit node flags')
assertDeepEqual(status.exitNodes.map(peer => peer.HostName), ['zed'], 'tailscale lists only online tailnet exit nodes')
assert(tailscale.isMullvadPeer({ HostName: 'al-tia-wg-003', DNSName: 'al-tia-wg-003.mullvad.ts.net.' }), 'tailscale detects Mullvad status peers')

assert(status.fileSharing, 'tailscale reads Taildrop capability from the status capability map')
assertEqual(status.selfUserId, '1001', 'tailscale records the owning user of this machine')
assertDeepEqual(status.peers.map(peer => peer.UserID), ['1001', '1002'], 'tailscale records the owning user of each peer')
assert(
  tailscale.hasFileSharing({ Capabilities: ['https://tailscale.com/cap/file-sharing'] }),
  'tailscale reads Taildrop capability from the legacy capability list'
)
assert(!tailscale.hasFileSharing({ CapMap: { funnel: null } }), 'tailscale reports no Taildrop without the capability')
assertDeepEqual(status.peers.map(peer => peer.TaildropTarget), [1, 5], 'tailscale records how Tailscale grades each Taildrop target')
assert(tailscale.isTaildropTarget({ TaildropTarget: 1, UserID: '1001' }, '2002'), 'tailscale trusts an available Taildrop target')
assert(!tailscale.isTaildropTarget({ TaildropTarget: 7, UserID: '1001' }, '1001'), 'tailscale skips peers Tailscale rules out')
assert(tailscale.isTaildropTarget({ UserID: '1001' }, '1001'), 'tailscale falls back to same-owner peers without a grade')
assert(!tailscale.isTaildropTarget({ UserID: '1002' }, '1001'), 'tailscale skips other owners without a grade')

const mullvadNodes = tailscale.parseExitNodeList(`
 IP                  HOSTNAME                         COUNTRY            CITY                   STATUS
 100.65.216.13       au-adl-wg-301.mullvad.ts.net     Australia          Any                    -
 100.65.216.13       au-adl-wg-301.mullvad.ts.net     Australia          Adelaide               -
 100.70.240.117      au-bne-wg-301.mullvad.ts.net     Australia          Brisbane               -
 100.66.11.119       dk-cph-wg-001.mullvad.ts.net     Denmark            Copenhagen             -
 100.101.10.10       us-chi-wg-001.mullvad.ts.net     United States      Chicago                -
 100.102.10.10       us-nyc-wg-001.mullvad.ts.net     United States      New York               -
 100.1.2.3           office.tailnet.ts.net             Denmark            Office                 -

# To use an exit node, use tailscale set --exit-node=
`)

assertDeepEqual(
  mullvadNodes.map(node => node.DisplayName),
  ['Adelaide, Australia', 'Brisbane, Australia', 'Copenhagen, Denmark', 'Chicago, United States', 'New York, United States'],
  'tailscale parses Mullvad exit nodes and skips duplicate country rows'
)
assertEqual(mullvadNodes[2].DNSName, 'dk-cph-wg-001.mullvad.ts.net', 'tailscale preserves Mullvad hostname as exit node target')
assertDeepEqual(mullvadNodes[2].TailscaleIPs, ['100.66.11.119'], 'tailscale preserves Mullvad exit node IP')
assert(mullvadNodes.every(node => node.Mullvad === true && node.ExitNodeOption === true), 'tailscale marks Mullvad rows as exit nodes')

const mullvadRegions = tailscale.mullvadRegionOptions(mullvadNodes)
assertDeepEqual(
  mullvadRegions.map(node => node.DisplayName),
  ['Adelaide, Australia', 'Brisbane, Australia', 'Copenhagen, Denmark', 'Chicago, United States', 'New York, United States'],
  'tailscale groups Mullvad exit nodes by unique city region'
)
assertDeepEqual(
  mullvadRegions.filter(node => node.Country === 'United States').map(node => node.City),
  ['Chicago', 'New York'],
  'tailscale keeps multiple Mullvad cities within a country'
)
assertEqual(mullvadRegions[0].DNSName, 'au-adl-wg-301.mullvad.ts.net', 'tailscale uses a concrete city endpoint for grouped regions')
assertEqual(mullvadRegions[2].DNSName, 'dk-cph-wg-001.mullvad.ts.net', 'tailscale preserves first available city endpoint')

const stopped = tailscale.parseStatus(JSON.stringify({
  BackendState: 'Stopped',
  Peer: {
    online: {
      HostName: 'alpha',
      DNSName: 'alpha.tail32f559.ts.net.',
      TailscaleIPs: ['100.1.1.1'],
      Online: true,
      OS: 'macos'
    }
  }
}))

assert(stopped.ok && !stopped.running, 'tailscale parses stopped status')

// The status poll prefers tailscaled's LocalAPI Unix socket over spawning the
// Go CLI. The parser must frame both Content-Length and chunked bodies by
// exact UTF-8 byte counts, since JavaScript strings count UTF-16 code units
// and multi-byte characters differ.
assertEqual(tailscale.statusLocalApiPath(false), '/localapi/v0/status?peers=false', 'tailscale builds the light LocalAPI status path')
assertEqual(tailscale.statusLocalApiPath(true), '/localapi/v0/status', 'tailscale builds the full LocalAPI status path')
assertEqual(
  tailscale.statusLocalApiRequest(false),
  'GET /localapi/v0/status?peers=false HTTP/1.1\r\nHost: local-tailscaled.sock\r\n\r\n',
  'tailscale builds the light LocalAPI status request'
)
assertEqual(
  tailscale.statusLocalApiRequest(true),
  'GET /localapi/v0/status HTTP/1.1\r\nHost: local-tailscaled.sock\r\n\r\n',
  'tailscale builds the full LocalAPI status request'
)

function localApiResponse(statusLine, headers, body) {
  return statusLine + '\r\n' + headers.join('\r\n') + '\r\n\r\n' + body
}

function chunkedLocalApiResponse(chunks, extensions, trailer) {
  let body = ''
  chunks.forEach((chunk, index) => {
    const extension = extensions && extensions[index] ? ';' + extensions[index] : ''
    body += Buffer.byteLength(chunk).toString(16) + extension + '\r\n' + chunk + '\r\n'
  })
  body += '0\r\n' + (trailer || '') + '\r\n'
  return 'HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n' + body
}

const asciiStatusBody = '{"BackendState":"Running","Self":{"HostName":"dhh-fd"}}'
const asciiStatus = tailscale.parseLocalApiHttpResponse(
  localApiResponse('HTTP/1.1 200 OK', ['Content-Type: application/json', 'Content-Length: ' + Buffer.byteLength(asciiStatusBody)], asciiStatusBody)
)
assertEqual(asciiStatus.state, 'ok', 'tailscale LocalAPI parser accepts a Content-Length response')
assertEqual(asciiStatus.body, asciiStatusBody, 'tailscale LocalAPI parser returns the Content-Length body')

const fourByteStatusChar = '\uD83D\uDE00'
const utf8StatusBody = 'héllo ' + fourByteStatusChar + ' 世界'
assertEqual(Buffer.byteLength(utf8StatusBody), 18, 'tailscale UTF-8 fixture spans one, two, three and four byte characters')
const utf8Status = tailscale.parseLocalApiHttpResponse(
  'HTTP/1.1 200 OK\r\ncontent-length: 18\r\n\r\n' + utf8StatusBody
)
assertEqual(utf8Status.state, 'ok', 'tailscale LocalAPI parser accepts lower-case Content-Length with multi-byte UTF-8')
assertEqual(utf8Status.body, utf8StatusBody, 'tailscale LocalAPI parser slices multi-byte UTF-8 by exact bytes')

const utf8PaddedStatus = tailscale.parseLocalApiHttpResponse(
  'HTTP/1.1 200 OK\r\nContent-Length: 18\r\n\r\n' + utf8StatusBody + 'TRAILING'
)
assertEqual(utf8PaddedStatus.state, 'ok', 'tailscale LocalAPI parser accepts trailing bytes after Content-Length')
assertEqual(utf8PaddedStatus.body, utf8StatusBody, 'tailscale LocalAPI parser drops bytes past Content-Length')

assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nContent-Length: 18\r\n\r\n' + utf8StatusBody.slice(0, 6)).state,
  'incomplete',
  'tailscale LocalAPI parser waits for the rest of a Content-Length body'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nContent-Length: 17\r\n\r\n' + utf8StatusBody).state,
  'error',
  'tailscale LocalAPI parser rejects a Content-Length that cuts through a UTF-8 character'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nContent-Length: 19\r\n\r\n' + utf8StatusBody).state,
  'incomplete',
  'tailscale LocalAPI parser waits when Content-Length is longer than the received body'
)

const chunkedSingle = tailscale.parseLocalApiHttpResponse(
  chunkedLocalApiResponse([asciiStatusBody])
)
assertEqual(chunkedSingle.state, 'ok', 'tailscale LocalAPI parser accepts a single chunk')
assertEqual(chunkedSingle.body, asciiStatusBody, 'tailscale LocalAPI parser returns a single chunk body')

const chunkedMulti = tailscale.parseLocalApiHttpResponse(
  chunkedLocalApiResponse(['{"BackendState":', '"Running","Self":', '{"HostName":"dhh-fd"}}'])
)
assertEqual(chunkedMulti.state, 'ok', 'tailscale LocalAPI parser accepts multiple chunks')
assertEqual(chunkedMulti.body, asciiStatusBody, 'tailscale LocalAPI parser joins multiple chunks')

const chunkedUtf8 = tailscale.parseLocalApiHttpResponse(
  chunkedLocalApiResponse(['héllo ', fourByteStatusChar + ' 世界'])
)
assertEqual(chunkedUtf8.state, 'ok', 'tailscale LocalAPI parser accepts multi-byte UTF-8 chunks')
assertEqual(chunkedUtf8.body, utf8StatusBody, 'tailscale LocalAPI parser preserves multi-byte UTF-8 chunks')

const chunkedExtensions = tailscale.parseLocalApiHttpResponse(
  'HTTP/1.1 200 OK\r\ntransfer-encoding: chunked\r\n\r\n' +
  Buffer.byteLength(asciiStatusBody).toString(16) + ';name=value\r\n' + asciiStatusBody + '\r\n0\r\n\r\n'
)
assertEqual(chunkedExtensions.state, 'ok', 'tailscale LocalAPI parser accepts lower-case chunked encoding and chunk extensions')
assertEqual(chunkedExtensions.body, asciiStatusBody, 'tailscale LocalAPI parser ignores chunk extensions')

const chunkedTrailer = tailscale.parseLocalApiHttpResponse(
  chunkedLocalApiResponse([asciiStatusBody], [], 'X-Foo: bar\r\n')
)
assertEqual(chunkedTrailer.state, 'ok', 'tailscale LocalAPI parser accepts a trailing header block')
assertEqual(chunkedTrailer.body, asciiStatusBody, 'tailscale LocalAPI parser returns the body before trailers')

assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n5\r\nab').state,
  'incomplete',
  'tailscale LocalAPI parser waits for a truncated chunk payload'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n5\r\nhello').state,
  'incomplete',
  'tailscale LocalAPI parser waits for the CRLF after a chunk payload'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n5').state,
  'incomplete',
  'tailscale LocalAPI parser waits for a chunk size line'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n0\r\nX-Foo: bar\r\n').state,
  'incomplete',
  'tailscale LocalAPI parser waits for the terminating trailer CRLF'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\nzz\r\nhello\r\n0\r\n\r\n').state,
  'error',
  'tailscale LocalAPI parser rejects invalid chunk hex'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n5\r\nhelloXX0\r\n\r\n').state,
  'error',
  'tailscale LocalAPI parser rejects a chunk without CRLF'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n3\r\n' + fourByteStatusChar + '\r\n0\r\n\r\n').state,
  'error',
  'tailscale LocalAPI parser rejects a chunk size that splits a UTF-8 character'
)

for (const statusLine of ['HTTP/1.1 403 Forbidden', 'HTTP/1.1 500 Internal Server Error']) {
  assertEqual(
    tailscale.parseLocalApiHttpResponse(localApiResponse(statusLine, ['Content-Length: 2'], '{}')).state,
    'error',
    'tailscale LocalAPI parser rejects ' + statusLine.slice(9)
  )
}
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 2000 OK\r\nContent-Length: 2\r\n\r\n{}').state,
  'error',
  'tailscale LocalAPI parser rejects a non-200 status line'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nContent-Type: application/json\r\n\r\n{}').state,
  'error',
  'tailscale LocalAPI parser rejects a response with neither Content-Length nor chunked encoding'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: gzip\r\n\r\n{}').state,
  'error',
  'tailscale LocalAPI parser rejects an unsupported Transfer-Encoding'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nContent-Length: 2\r\nContent-Length: 3\r\n\r\n{}').state,
  'error',
  'tailscale LocalAPI parser rejects conflicting Content-Length headers'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nContent-Length: 2\r\nContent-Length: 2\r\n\r\n{}').state,
  'error',
  'tailscale LocalAPI parser rejects duplicate Content-Length headers'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nContent-Length: 2, 2\r\n\r\n{}').state,
  'error',
  'tailscale LocalAPI parser rejects comma-separated Content-Length values'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nContent-Length: -1\r\n\r\n').state,
  'error',
  'tailscale LocalAPI parser rejects an invalid Content-Length'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nX-Big: ' + 'a'.repeat(65536)).state,
  'error',
  'tailscale LocalAPI parser rejects an oversized header block'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nX-Small: yes').state,
  'incomplete',
  'tailscale LocalAPI parser waits for the header terminator'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nContent-Length: 33554433\r\n\r\n').state,
  'error',
  'tailscale LocalAPI parser rejects content larger than the 32 MiB limit'
)

for (const [headers, label] of [
  [['Transfer-Encoding: gzip, chunked'], 'gzip, chunked'],
  [['Transfer-Encoding: chunked, gzip'], 'chunked, gzip'],
  [['Transfer-Encoding: chunked', 'Transfer-Encoding: chunked'], 'duplicate chunked'],
  [['Transfer-Encoding: identity'], 'identity'],
  [['Transfer-Encoding: '], 'empty Transfer-Encoding'],
  [['Transfer-Encoding: chunked', 'Content-Length: 2'], 'Transfer-Encoding with Content-Length']
]) {
  assertEqual(
    tailscale.parseLocalApiHttpResponse(localApiResponse('HTTP/1.1 200 OK', headers, '{}')).state,
    'error',
    'tailscale LocalAPI parser rejects ' + label
  )
}

assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nContent-Length: 10\r\n\r\n{"a":"\uFFFD"}').state,
  'error',
  'tailscale LocalAPI parser rejects a body containing U+FFFD'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n3\r\n\uFFFD\r\n0\r\n\r\n').state,
  'error',
  'tailscale LocalAPI parser rejects U+FFFD in a chunk stream'
)

const incrementalResponse = chunkedLocalApiResponse(['{"BackendState":', '"Running","Self":', '{"HostName":"dhh-fd"}}'])
const lineParser = tailscale.createLocalApiHttpParser()
let lineResult = { state: 'incomplete' }
for (const line of incrementalResponse.match(/[^\n]*\n|[^\n]+$/g)) {
  lineResult = lineParser.feed(line)
  assert(lineResult.state !== 'error', 'incremental LocalAPI parser accepts line-sized feeds')
}
assertEqual(lineResult.state, 'ok', 'incremental LocalAPI parser completes a line-fed response')
assertEqual(lineResult.body, asciiStatusBody, 'incremental LocalAPI parser returns the line-fed body')

const byteParser = tailscale.createLocalApiHttpParser()
let byteResult = { state: 'incomplete' }
for (let i = 0; i < incrementalResponse.length; i++) {
  byteResult = byteParser.feed(incrementalResponse.charAt(i))
  if (byteResult.state !== 'incomplete') break
}
assertEqual(byteResult.state, 'ok', 'incremental LocalAPI parser completes a single-character-fed response')
assertEqual(byteResult.body, asciiStatusBody, 'incremental LocalAPI parser returns the single-character-fed body')

const utf8IncrementalResponse = chunkedLocalApiResponse(['héllo ', fourByteStatusChar + ' 世界'])
const charParser = tailscale.createLocalApiHttpParser()
let charResult = { state: 'incomplete' }
for (const ch of utf8IncrementalResponse) {
  charResult = charParser.feed(ch)
  if (charResult.state !== 'incomplete') break
}
assertEqual(charResult.state, 'ok', 'incremental LocalAPI parser accepts multi-byte UTF-8 one character at a time')
assertEqual(charResult.body, utf8StatusBody, 'incremental LocalAPI parser preserves multi-byte UTF-8 one character at a time')

const bigBodyPrefix = '{"BackendState":"Running","Padding":"'
const bigBodySuffix = '"}'
const bigBodySize = Math.round(4.6 * 1024 * 1024)
const bigBody = bigBodyPrefix + 'a'.repeat(bigBodySize - bigBodyPrefix.length - bigBodySuffix.length) + bigBodySuffix
const bigChunkCount = 295
const chunkWeights = []
let chunkWeightTotal = 0
for (let i = 0; i < bigChunkCount; i++) {
  const weight = ((i * 29) % 17) + 1
  chunkWeights.push(weight)
  chunkWeightTotal += weight
}
let bigResponse = 'HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n'
let bigBodyOffset = 0
for (let i = 0; i < bigChunkCount; i++) {
  const chunkLength = i === bigChunkCount - 1
    ? bigBody.length - bigBodyOffset
    : Math.max(1, Math.floor(bigBody.length * chunkWeights[i] / chunkWeightTotal))
  const part = bigBody.slice(bigBodyOffset, bigBodyOffset + chunkLength)
  bigBodyOffset += part.length
  bigResponse += part.length.toString(16) + '\r\n' + part + '\r\n'
}
bigResponse += '0\r\n\r\n'
assertEqual(bigBodyOffset, bigBody.length, 'uneven chunk fixture covers the full multi-megabyte body')

const bigParser = tailscale.createLocalApiHttpParser()
let bigResult = { state: 'incomplete' }
const bigFeedCount = 295
const feedWeights = []
let feedWeightTotal = 0
for (let i = 0; i < bigFeedCount; i++) {
  const weight = ((i * 37) % 23) + 1
  feedWeights.push(weight)
  feedWeightTotal += weight
}
let bigFeedOffset = 0
const bigStart = process.hrtime.bigint()
for (let i = 0; i < bigFeedCount && bigFeedOffset < bigResponse.length; i++) {
  const feedLength = i === bigFeedCount - 1
    ? bigResponse.length - bigFeedOffset
    : Math.max(1, Math.floor(bigResponse.length * feedWeights[i] / feedWeightTotal))
  const part = bigResponse.slice(bigFeedOffset, bigFeedOffset + feedLength)
  bigFeedOffset += part.length
  bigResult = bigParser.feed(part)
  if (bigResult.state !== 'incomplete' && bigFeedOffset < bigResponse.length) {
    throw new Error('uneven incremental LocalAPI parser finished early')
  }
}
const bigElapsedMs = Number(process.hrtime.bigint() - bigStart) / 1e6
assertEqual(bigFeedOffset, bigResponse.length, 'uneven feed fixture covers the full multi-megabyte response')
assertEqual(bigResult.state, 'ok', 'incremental LocalAPI parser completes a multi-megabyte response across 295 uneven feeds')
assertEqual(bigResult.body, bigBody, 'incremental LocalAPI parser returns the full multi-megabyte body unchanged')
assert(bigElapsedMs < 1000, 'incremental LocalAPI parser finishes a 4.6 MiB uneven response in linear time (took ' + bigElapsedMs.toFixed(1) + ' ms)')

function responseWithHeaderTextBytes(byteLength) {
  const prefix = 'HTTP/1.1 200 OK\r\nContent-Length: 2\r\nX-Pad: '
  const headerText = prefix + 'a'.repeat(byteLength - Buffer.byteLength(prefix))
  return { headerText, response: headerText + '\r\n\r\n{}' }
}
const exactHeader = responseWithHeaderTextBytes(65536)
assertEqual(Buffer.byteLength(exactHeader.headerText), 65536, 'header boundary fixture is exactly 65536 bytes')
assertEqual(tailscale.parseLocalApiHttpResponse(exactHeader.response).state, 'ok', 'LocalAPI parser accepts a header block at the 65536 byte limit')
assertEqual(tailscale.parseLocalApiHttpResponse(responseWithHeaderTextBytes(65537).response).state, 'error', 'LocalAPI parser rejects a header block past the 65536 byte limit')
const headerSplitPoint = exactHeader.headerText.length + 3
const exactHeaderSplitParser = tailscale.createLocalApiHttpParser()
assertEqual(exactHeaderSplitParser.feed(exactHeader.response.slice(0, headerSplitPoint)).state, 'incomplete', 'LocalAPI parser waits when the final CRLF is split at the header limit')
assertEqual(exactHeaderSplitParser.feed(exactHeader.response.slice(headerSplitPoint)).state, 'ok', 'LocalAPI parser accepts a 65536 byte header block split between CR and LF')
const oversizedHeaderSplitParser = tailscale.createLocalApiHttpParser()
oversizedHeaderSplitParser.feed(responseWithHeaderTextBytes(65537).response.slice(0, headerSplitPoint + 1))
assertEqual(oversizedHeaderSplitParser.feed(responseWithHeaderTextBytes(65537).response.slice(headerSplitPoint + 1)).state, 'error', 'LocalAPI parser rejects a 65537 byte header block split between CR and LF')

function responseWithChunkSizeLine(lineLength) {
  const line = '1;' + 'a'.repeat(lineLength - 2)
  return { line, response: 'HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n' + line + '\r\nz\r\n0\r\n\r\n' }
}
const exactChunkLine = responseWithChunkSizeLine(4096)
assertEqual(exactChunkLine.line.length, 4096, 'chunk-size boundary fixture is exactly 4096 characters')
assertEqual(tailscale.parseLocalApiHttpResponse(exactChunkLine.response).state, 'ok', 'LocalAPI parser accepts a chunk-size line at the 4096 limit')
assertEqual(tailscale.parseLocalApiHttpResponse(responseWithChunkSizeLine(4097).response).state, 'error', 'LocalAPI parser rejects a chunk-size line past the 4096 limit')
const chunkLineEnd = exactChunkLine.response.indexOf(exactChunkLine.line) + exactChunkLine.line.length
const exactChunkSplitParser = tailscale.createLocalApiHttpParser()
assertEqual(exactChunkSplitParser.feed(exactChunkLine.response.slice(0, chunkLineEnd + 1)).state, 'incomplete', 'LocalAPI parser waits when the chunk-size line ends with a split CR')
assertEqual(exactChunkSplitParser.feed(exactChunkLine.response.slice(chunkLineEnd + 1)).state, 'ok', 'LocalAPI parser accepts a 4096 character chunk-size line split between CR and LF')
const oversizedChunk = responseWithChunkSizeLine(4097)
const oversizedChunkSplitPoint = oversizedChunk.response.indexOf(oversizedChunk.line) + oversizedChunk.line.length + 1
const oversizedChunkSplitParser = tailscale.createLocalApiHttpParser()
oversizedChunkSplitParser.feed(oversizedChunk.response.slice(0, oversizedChunkSplitPoint))
assertEqual(oversizedChunkSplitParser.feed(oversizedChunk.response.slice(oversizedChunkSplitPoint)).state, 'error', 'LocalAPI parser rejects a 4097 character chunk-size line split between CR and LF')

assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nX-A: 1\nX-B: 2\r\nContent-Length: 2\r\n\r\n{}').state,
  'error',
  'LocalAPI parser rejects bare LF header smuggling'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n1;ext\nbad\r\nz\r\n0\r\n\r\n').state,
  'error',
  'LocalAPI parser rejects bare LF in a chunk-size line'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n0\r\nX-Foo: bar\nX-Bar: baz\r\n\r\n').state,
  'error',
  'LocalAPI parser rejects bare LF in a trailer line'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n0\r\nGARBAGE\r\n\r\n').state,
  'error',
  'LocalAPI parser rejects a colon-less trailer line'
)
assertEqual(
  tailscale.parseLocalApiHttpResponse('HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n0\r\n: value\r\n\r\n').state,
  'error',
  'LocalAPI parser rejects a trailer with an empty field name'
)

const accounts = tailscale.parseAccounts(JSON.stringify([
  {
    id: 'db1b',
    nickname: 'Home',
    tailnet: 'dhh.github',
    account: 'dhh@github',
    selected: true
  },
  {
    id: '1785',
    nickname: 'Work',
    tailnet: '37signals.com',
    account: 'david@37signals.com',
    selected: false
  }
]))

assertEqual(accounts.accounts.length, 2, 'tailscale parses multiple connections')
assertEqual(accounts.selectedAccountId, 'db1b', 'tailscale records selected connection id')
assertEqual(accounts.selectedAccountLabel, 'Home', 'tailscale labels connections by nickname')
assertDeepEqual(
  accounts.accounts.map(account => account.nickname),
  ['Home', 'Work'],
  'tailscale preserves connection nicknames'
)
assertEqual(
  tailscale.accountLabel({ nickname: '', tailnet: 'tailnet.example', account: 'user@example', id: 'abcd' }),
  'tailnet.example',
  'tailscale labels connections by tailnet when nickname is missing'
)
assertEqual(
  tailscale.accountLabel({ nickname: 'dhh@github', tailnet: 'Omacom', account: 'dhh@github', id: 'dd30' }),
  'Omacom',
  'tailscale labels connections by tailnet when nickname mirrors the account'
)

assertDeepEqual(
  tailscale.loginPlan(true, 'https://login.tailscale.com/a/existing'),
  { authUrl: 'https://login.tailscale.com/a/existing', command: [] },
  'tailscale reuses the daemon authorization URL without replacing node identity'
)
const reauthPlan = tailscale.loginPlan(true, '')
assertEqual(reauthPlan.authUrl, '', 'tailscale requests a login URL when the daemon has not supplied one')
assert(
  reauthPlan.command[0] === 'bash' && reauthPlan.command[1] === '-c' && reauthPlan.command[2].includes('/localapi/v0/login-interactive'),
  'tailscale uses the LocalAPI to re-authenticate without clobbering saved flags'
)
assertDeepEqual(
  tailscale.loginPlan(false, 'https://login.tailscale.com/a/stale'),
  { authUrl: '', command: ['tailscale', 'up'] },
  'tailscale ignores stale authorization URLs outside the login state'
)

assertDeepEqual(
  tailscale.addAccountPlan('alice_1'),
  { command: ['pkexec', 'tailscale', 'login', '--operator=alice_1', '--accept-routes', '--timeout=5m'] },
  'tailscale builds a privileged add-account login command with operator authorization'
)
assertEqual(tailscale.addAccountPlan('--evil=1'), null, 'tailscale add-account plan rejects malformed usernames')
assertEqual(tailscale.addAccountPlan(''), null, 'tailscale add-account plan rejects empty usernames')

assertDeepEqual(
  tailscale.connectionRows(
    [{ id: 'db1b', tailnet: 'dhh.github', selected: true }],
    [
      { tailnet: 'dhh.github', state: 'Running' },
      { tailnet: '37signals.com', state: 'Running' }
    ]
  ),
  [
    { id: 'db1b', tailnet: 'dhh.github', selected: true },
    { id: 'bridge:37signals.com', nickname: '', tailnet: '37signals.com', account: '', selected: false, bridgeOnly: true }
  ],
  'tailscale appends standalone bridges to the connections list without duplicating existing accounts'
)

assertDeepEqual(
  tailscale.renamePlan('dd11', 'dd11', 'Home'),
  { command: ['bash', '-c', 'tailscale set --nickname=Home'] },
  'tailscale renames the selected connection in place'
)
assertDeepEqual(
  tailscale.renamePlan('dd30', 'dd11', 'Home'),
  { command: ['bash', '-c', "r=0; s=0; tailscale switch dd30 || r=$?; if (( r == 0 )); then tailscale set --nickname=Home || r=$?; fi; tailscale switch dd11 || s=$?; (( r == 0 )) && r=$s; exit $r"] },
  'tailscale renames another connection by switching there and back'
)
assertEqual(
  tailscale.renamePlan('dd30', 'dd11', "Dave's tailnet").command[2],
  "r=0; s=0; tailscale switch dd30 || r=$?; if (( r == 0 )); then tailscale set --nickname='Dave'\\''s tailnet' || r=$?; fi; tailscale switch dd11 || s=$?; (( r == 0 )) && r=$s; exit $r",
  'tailscale quotes nicknames that need shell escaping'
)
assertEqual(tailscale.renamePlan('dd11', 'dd11', '  '), null, 'tailscale refuses empty rename nicknames')
assertEqual(tailscale.renamePlan('', 'dd11', 'Home'), null, 'tailscale refuses renames without a profile id')
assertEqual(tailscale.renamePlan('dd30', '', 'Home'), null, 'tailscale refuses off-profile renames with no selected profile to return to')

// Run the generated scripts against a stubbed tailscale binary to prove the
// status contract: the first failure wins, restoration always runs.
const spawnSync = require('child_process').spawnSync
const stubFs = require('fs'), stubOs = require('os'), stubPath = require('path')
const stubDir = stubFs.mkdtempSync(stubPath.join(stubOs.tmpdir(), 'ts-stub-'))
stubFs.writeFileSync(stubPath.join(stubDir, 'tailscale'), [
  '#!/bin/bash',
  'echo "$1 $2" >> "$TS_LOG"',
  'case "$1 $2" in',
  '  "set --nickname=Fail") exit 23;;',
  '  "switch lost") exit 9;;',
  '  "switch backfail") exit 9;;',
  '  *) exit 0;;',
  'esac',
  ''
].join('\n'))
stubFs.chmodSync(stubPath.join(stubDir, 'tailscale'), 0o755)
const stubEnv = Object.assign({}, process.env, {
  PATH: stubDir + stubPath.delimiter + process.env.PATH,
  TS_LOG: stubPath.join(stubDir, 'calls.log')
})
function runPlan(plan) {
  stubFs.rmSync(stubEnv.TS_LOG, { force: true })
  const status = spawnSync(plan.command[0], plan.command.slice(1), { env: stubEnv, encoding: 'utf8' }).status
  return { status, calls: stubFs.readFileSync(stubEnv.TS_LOG, 'utf8') }
}
assertEqual(runPlan(tailscale.renamePlan('dd30', 'dd11', 'Good')).status, 0, 'tailscale rename script succeeds end to end')
assertEqual(runPlan(tailscale.renamePlan('dd30', 'dd11', 'Fail')).status, 23, 'rename failure survives a successful switch-back')
const lostRun = runPlan(tailscale.renamePlan('lost', 'dd11', 'Good'))
assertEqual(lostRun.status, 9, 'initial switch failure survives')
assert(lostRun.calls.includes('switch dd11'), 'switch-back still runs after a failed first switch')
const backfailRun = runPlan(tailscale.renamePlan('dd30', 'backfail', 'Good'))
assertEqual(backfailRun.status, 9, 'switch-back failure is reported when nothing else failed')
assert(backfailRun.calls.includes('switch backfail'), 'restoration attempt is the failed switch-back itself')
assertEqual(runPlan(tailscale.renamePlan('dd11', 'dd11', 'Fail')).status, 23, 'in-place rename failure is reported')

assertDeepEqual(tailscale.parseStatus('{'), { ok: false, unavailable: true, message: 'Status error', error: 'Failed to parse tailscale status' }, 'tailscale reports invalid status JSON')
assertDeepEqual(tailscale.parseAccounts('{'), { accounts: [], selectedAccountId: '', selectedAccountLabel: '' }, 'tailscale handles invalid account JSON')

const fs = require('fs')
const vm = require('vm')

// Verify Mullvad region search accepts typing "j" and "k" while Down/Up still move selection.
const panelQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/tailscale/Panel.qml'), 'utf8')
const mullvadKeyBody = panelQml.match(/id: mullvadSearch[\s\S]*?Keys\.onPressed: function\(event\) \{([\s\S]*?)\n                \}/)[1]
const keyCtx = {
  moves: [],
  activated: 0,
  mullvadPickerOpen: true,
  Qt: { Key_Down: 1, Key_Up: 2, Key_Return: 3, Key_Enter: 4, Key_Escape: 5 },
  keyCatcher: { forceActiveFocus() {} },
  moveMullvadRegionCursor(d) { this.moves.push(d) },
  activateMullvadRegionCursor() { this.activated += 1 }
}
keyCtx.root = keyCtx
vm.runInNewContext(`function press(event) {${mullvadKeyBody}}`, keyCtx)

for (const ch of ['j', 'k']) {
  const ev = { key: 0, text: ch, accepted: false }
  keyCtx.press(ev)
  assert(!ev.accepted, `mullvad search lets "${ch}" reach the text field`)
}
assertDeepEqual(keyCtx.moves, [], 'typing j/k in mullvad search does not move region cursor')
const downEv = { key: 1, text: '', accepted: false }
keyCtx.press(downEv)
assert(downEv.accepted && keyCtx.moves[0] === 1, 'mullvad search still navigates regions with Down arrow')

// Verify clicking a peer row moves the cursor and opens the copy menu, and
// the shared copy popup is modal so outside clicks dismiss without reopening it.
const peerClickBody = panelQml.match(/component PeerRow:[\s\S]*?MouseArea \{[\s\S]*?onClicked: \{([\s\S]*?)\n      \}/)[1]
const peerCtx = {
  cursor: null,
  opened: 0,
  root: { setPeerCursor(i) { peerCtx.cursor = i } },
  peerRow: { rowIndex: 2, openCopyMenu() { peerCtx.opened += 1 } }
}
vm.runInNewContext(`function click() {${peerClickBody}}`, peerCtx)
peerCtx.click()
assertEqual(peerCtx.cursor, 2, 'clicking a peer row moves the peer cursor to that row')
assertEqual(peerCtx.opened, 1, 'clicking a peer row opens the copy menu')
const copyPopupBlock = panelQml.match(/id: sharedCopyPopup[\s\S]*?closePolicy:/)[0]
assert(/\bmodal:\s*true\b/.test(copyPopupBlock), 'sharedCopyPopup is modal so outside clicks do not pass through to peer rows')

// Verify peer rows expose the SSH terminal stop and launch an SSH terminal
// (including for bridged peers) while closing the panel.
const lineStopsFn = panelQml.match(/function lineStops\(section, index\) \{[\s\S]*?\n  \}/)[0]
const activateCursorFn = panelQml.match(/function activateCursor\(\) \{[\s\S]*?\n  \}/)[0]
const sshPeerFn = panelQml.match(/function sshPeer\(peer\) \{[\s\S]*?\n  \}/)[0]
const textKeyBody = panelQml.match(/onTextKey: function\(t\) \{([\s\S]*?)\n      \}/)[1]
const panelSshCtx = {
  filteredPeers: [
    { HostName: 'alpha', DNSName: 'alpha.tail32f559.ts.net', TaildropTarget: 1 },
    { HostName: 'zed', DNSName: 'zed.tail32f559.ts.net', TaildropTarget: 5 }
  ],
  focusSection: 'peers',
  peerIndex: 0,
  keyStop: 'ssh',
  closed: 0,
  sshed: [],
  tailscale: {
    connections: [],
    machines: [],
    canSendFiles: p => p && p.TaildropTarget === 1,
    canSsh: p => !!(p && p.DNSName),
    sshTo: p => panelSshCtx.sshed.push(p.DNSName)
  },
  ensureCursor: () => {},
  selectedPeer: () => panelSshCtx.filteredPeers[panelSshCtx.peerIndex],
  bridgeButtonShown: () => false,
  close: () => { panelSshCtx.closed += 1 }
}
panelSshCtx.root = panelSshCtx
vm.runInNewContext(`${lineStopsFn}\n${activateCursorFn}\n${sshPeerFn}\nfunction onTextKey(t) {${textKeyBody}}`, panelSshCtx)
assertDeepEqual(panelSshCtx.lineStops('peers', 0), ['send', 'ssh', 'copy'], 'peer row stops include send, ssh, and copy when Taildrop is available')
assertDeepEqual(panelSshCtx.lineStops('peers', 1), ['ssh', 'copy'], 'peer row stops include ssh and copy when Taildrop is unavailable')
panelSshCtx.activateCursor()
assertDeepEqual(panelSshCtx.sshed, ['alpha.tail32f559.ts.net'], 'activating the ssh stop delegates to tailscale.sshTo')
assertEqual(panelSshCtx.closed, 1, 'activating the ssh stop closes the panel')
panelSshCtx.onTextKey('o')
assertEqual(panelSshCtx.sshed.length, 2, 'pressing o launches SSH for the selected peer')
assertEqual(panelSshCtx.closed, 2, 'pressing o closes the panel')
const sshButtonBlock = panelQml.match(/id: sshButton[\s\S]*?\n        \}/)[0]
const sshVisibleExpr = sshButtonBlock.match(/visible:\s*(.+)/)[1]
const sshHasCursorExpr = sshButtonBlock.match(/hasCursor:\s*(.+)/)[1]
const sshHoveredExpr = sshButtonBlock.match(/onHovered:\s*(.+)/)[1]
const sshClickedExpr = sshButtonBlock.match(/onClicked:\s*(.+)/)[1]
const sshBtnCtx = Object.assign({}, panelSshCtx, {
  cursorStop: null,
  peerRow: { rowIndex: 1, peer: panelSshCtx.filteredPeers[1] },
  hasStop: (section, index, stop) => section === 'peers' && index === 1 && stop === sshBtnCtx.cursorStop,
  setPeerCursor: (index, stop) => {
    sshBtnCtx.cursorStop = index === 1 ? stop : null
    panelSshCtx.peerIndex = index
    panelSshCtx.keyStop = stop
  }
})
sshBtnCtx.root = sshBtnCtx
vm.runInNewContext(`
  function isVisible() { return (${sshVisibleExpr}) }
  function hasCursor() { return (${sshHasCursorExpr}) }
  function hover(on) { return (${sshHoveredExpr})(on) }
  function click() { ${sshClickedExpr} }
`, sshBtnCtx)
assert(sshBtnCtx.isVisible(), 'sshButton is visible for a reachable peer')
sshBtnCtx.peerRow.peer = {}
assert(!sshBtnCtx.isVisible(), 'sshButton hides when the peer has no SSH address')
sshBtnCtx.peerRow.peer = panelSshCtx.filteredPeers[1]
assert(!sshBtnCtx.hasCursor(), 'sshButton does not hold cursor before hover')
panelSshCtx.keyStop = 'copy'
sshBtnCtx.hover(true)
assertEqual(sshBtnCtx.cursorStop, 'ssh', 'hovering sshButton selects the ssh stop')
assert(sshBtnCtx.hasCursor(), 'hovering sshButton highlights the ssh button')
panelSshCtx.activateCursor()
assertEqual(panelSshCtx.sshed[panelSshCtx.sshed.length - 1], 'zed.tail32f559.ts.net', 'activating after hovering sshButton launches SSH for the hovered peer')
panelSshCtx.peerIndex = 0
sshBtnCtx.click()
assertEqual(panelSshCtx.sshed[panelSshCtx.sshed.length - 1], 'zed.tail32f559.ts.net', 'clicking sshButton launches SSH for that row peer even when another row is selected')
assertEqual(panelSshCtx.closed, 4, 'clicking sshButton closes the panel')

// Verify closed background polls skip Mullvad exit-node and account list subprocesses,
// and authorizeTailscaleOperator rejects malformed usernames.
const serviceQml = fs.readFileSync(path.join(root, 'shell/plugins/panels/tailscale/Service.qml'), 'utf8')
const refreshFn = serviceQml.match(/function refreshStatusAndAccounts\(forceAccounts, fullPeers\) \{[\s\S]*?\n  \}/)[0]
const startStatusFn = serviceQml.match(/function startStatusProcess\(\) \{[\s\S]*?\n  \}/)[0]
const fallbackStatusFn = serviceQml.match(/function fallbackStatusFromSocket\(\) \{[\s\S]*?\n  \}/)[0]
const authFn = serviceQml.match(/function authorizeTailscaleOperator\(\) \{[\s\S]*?\n  \}/)[0]

function makeServiceCtx(overrides) {
  const statusSocket = {
    connected: false,
    writes: [],
    flushes: 0,
    write(data) { this.writes.push(data) },
    flush() { this.flushes += 1 }
  }
  const ctx = Object.assign({
    installed: true,
    peersWanted: false,
    accounts: [],
    _statusOutput: '', _statusError: '', refreshing: false,
    _statusFullPeers: false, _pendingFullPeers: false,
    _statusSocketActive: false, _statusSocketClosing: false, _statusSocketBuf: '',
    _statusSocketParser: null, _statusSocketRetryAfterMs: 0,
    _mullvadExitNodesOutput: '', _mullvadExitNodesError: '',
    _accountsOutput: '', _accountsError: '', _lastAccountsRefreshMs: 0,
    _operatorOutput: '', _operatorError: '', actionStatus: '',
    userName: 'dhh',
    I18n: { t: k => k },
    Model: tailscale,
    statusSocket,
    statusProcess: { running: false, command: [] },
    mullvadExitNodesProcess: { running: false, command: [] },
    accountsProcess: { running: false, command: [] },
    bridgesProcess: { running: false },
    operatorProcess: { running: false, command: [] },
    pollWatchdog: {
      running: false,
      starts: 0,
      restarts: 0,
      start() { this.starts += 1; this.running = true },
      restart() { this.restarts += 1; this.running = true }
    }
  }, overrides)
  vm.runInNewContext(`${startStatusFn}\n${fallbackStatusFn}\n${refreshFn}\n${authFn}`, ctx)
  return ctx
}

const idleCtx = makeServiceCtx({ peersWanted: false })
idleCtx.refreshStatusAndAccounts(false, false)
assert(idleCtx._statusSocketActive && idleCtx.statusSocket.connected, 'idle tailscale poll queries tailscaled over its LocalAPI socket')
assertEqual(idleCtx._statusFullPeers, false, 'idle tailscale poll requests light status over the socket')
assert(!idleCtx.statusProcess.running, 'idle tailscale poll does not spawn the tailscale CLI when the socket is available')
assert(!idleCtx.mullvadExitNodesProcess.running, 'idle tailscale poll skips exit-node list while panel is closed')
assert(!idleCtx.accountsProcess.running, 'idle tailscale poll skips account list while panel is closed')
assert(!idleCtx.bridgesProcess.running, 'idle tailscale poll skips bridge list while panel is closed')

const openCtx = makeServiceCtx({ peersWanted: true })
openCtx.refreshStatusAndAccounts(false, false)
assert(openCtx._statusSocketActive && openCtx.statusSocket.connected, 'open tailscale panel queries tailscaled over its LocalAPI socket')
assertEqual(openCtx._statusFullPeers, true, 'open tailscale panel requests full peers over the socket')
assert(!openCtx.statusProcess.running, 'open tailscale panel does not spawn the tailscale CLI when the socket is available')
assert(openCtx.mullvadExitNodesProcess.running, 'open tailscale panel fetches Mullvad exit nodes')
assert(openCtx.accountsProcess.running, 'open tailscale panel fetches account list')
assert(openCtx.bridgesProcess.running, 'open tailscale panel fetches bridge list')

const pendingCtx = makeServiceCtx({ peersWanted: false })
pendingCtx.refreshStatusAndAccounts(false, false)
pendingCtx.refreshStatusAndAccounts(false, true)
assertEqual(pendingCtx._pendingFullPeers, true, 'full-peer request during a light socket poll is queued')
assertEqual(pendingCtx._statusFullPeers, false, 'queued full-peer request does not disturb the in-flight light socket poll')
assert(pendingCtx._statusSocketActive && !pendingCtx.statusProcess.running, 'queued full-peer request keeps the socket poll in flight')

const connectedCtx = makeServiceCtx({ peersWanted: false })
connectedCtx.statusSocket.connected = true
connectedCtx.refreshStatusAndAccounts(false, false)
assert(!connectedCtx._statusSocketActive, 'poll with an already connected socket does not reuse a stale socket')
assert(connectedCtx.statusProcess.running && connectedCtx.statusProcess.command.includes('--peers=false'), 'poll with an already connected socket falls back to the CLI')
assertEqual(connectedCtx._statusSocketRetryAfterMs, 0, 'falling back from a connected socket does not arm the backoff')

const closingCtx = makeServiceCtx({ peersWanted: false, _statusSocketClosing: true })
closingCtx.statusSocket.connected = true
closingCtx.refreshStatusAndAccounts(false, false)
assert(!closingCtx._statusSocketActive, 'refresh during a socket close does not open another socket poll')
assert(closingCtx.statusProcess.running && closingCtx.statusProcess.command.includes('--peers=false'), 'refresh during a socket close uses the CLI')
assertEqual(closingCtx._statusSocketRetryAfterMs, 0, 'refresh during a socket close does not arm the five minute backoff')

const fallbackLightCtx = makeServiceCtx({ _statusSocketActive: true, _statusSocketBuf: 'partial', _statusFullPeers: false, _statusSocketParser: tailscale.createLocalApiHttpParser() })
fallbackLightCtx.statusSocket.connected = true
const fallbackLightStart = Date.now()
fallbackLightCtx.fallbackStatusFromSocket()
assert(!fallbackLightCtx._statusSocketActive && fallbackLightCtx._statusSocketBuf === '' && !fallbackLightCtx.statusSocket.connected, 'socket fallback clears the socket state')
assertEqual(fallbackLightCtx._statusSocketParser, null, 'socket fallback clears the retained socket parser')
assert(fallbackLightCtx._statusSocketClosing, 'socket fallback marks the socket as closing before disconnecting')
assert(fallbackLightCtx._statusSocketRetryAfterMs >= fallbackLightStart + 300000, 'socket fallback arms the five minute socket retry backoff')
assert(fallbackLightCtx.refreshing, 'socket fallback keeps refreshing true while the CLI status process runs')
assert(fallbackLightCtx.statusProcess.running && fallbackLightCtx.statusProcess.command.includes('--peers=false'), 'socket fallback polls light status through the CLI')

const fallbackFullCtx = makeServiceCtx({ _statusSocketActive: true, _statusSocketBuf: 'partial', _statusFullPeers: true })
fallbackFullCtx.statusSocket.connected = true
fallbackFullCtx.fallbackStatusFromSocket()
assert(fallbackFullCtx.statusProcess.running && !fallbackFullCtx.statusProcess.command.includes('--peers=false'), 'socket fallback polls full status through the CLI when the panel needs peers')

const backoffCtx = makeServiceCtx({ peersWanted: false })
backoffCtx.refreshStatusAndAccounts(false, false)
const backoffStart = Date.now()
backoffCtx.fallbackStatusFromSocket()
assert(backoffCtx._statusSocketRetryAfterMs >= backoffStart + 300000, 'socket fallback arms the five minute socket retry backoff')
const skipSocketCtx = makeServiceCtx({ peersWanted: false, _statusSocketRetryAfterMs: Date.now() + 300000 })
skipSocketCtx.refreshStatusAndAccounts(false, false)
assert(!skipSocketCtx._statusSocketActive && !skipSocketCtx.statusSocket.connected, 'poll within socket backoff does not touch the socket')
assert(skipSocketCtx.statusProcess.running && skipSocketCtx.statusProcess.command.includes('--peers=false'), 'poll within socket backoff goes straight to the CLI')

const applyParsedStatusFn = serviceQml.match(/function applyParsedStatus\(parsed\) \{[\s\S]*?\n  \}/)[0]
const parseStatusFn = serviceQml.match(/function parseStatus\(raw\) \{[\s\S]*?\n  \}/)[0]
function makeParseStatusCtx(overrides) {
  const ctx = Object.assign({
    running: false,
    _desired: -1,
    _loginInProgress: false,
    _loginUrlOpened: false,
    _preLoginAuthUrl: '',
    _statusFullPeers: false,
    _statusSocketRetryAfterMs: 0,
    lastError: '',
    Model: tailscale,
    I18n: { t: k => k },
    publishPeers() {},
    publishTailnetExitNodes() {},
    syncExitNodes() {},
    resetUnavailable() {},
    openAuthUrlFrom() {},
    loginProcess: { running: false },
    loginTimeoutTimer: { stop() {} }
  }, overrides)
  ctx.root = ctx
  vm.runInNewContext(`${applyParsedStatusFn}\n${parseStatusFn}`, ctx)
  return ctx
}

const recoveryCtx = makeParseStatusCtx({ running: false, _statusSocketRetryAfterMs: Date.now() + 300000 })
recoveryCtx.parseStatus('{"BackendState":"Running","Self":{}}')
assertEqual(recoveryCtx.running, true, 'tailscale status transition starts the daemon')
assertEqual(recoveryCtx._statusSocketRetryAfterMs, 0, 'daemon recovery resets the socket retry backoff')
const stillStoppedCtx = makeParseStatusCtx({ running: false, _statusSocketRetryAfterMs: Date.now() + 300000 })
const keptRetry = stillStoppedCtx._statusSocketRetryAfterMs
stillStoppedCtx.parseStatus('{"BackendState":"Stopped"}')
assertEqual(stillStoppedCtx._statusSocketRetryAfterMs, keptRetry, 'stopped status keeps the socket retry backoff')

const statusConnectedBody = serviceQml.match(/id: statusSocket[\s\S]*?onConnectedChanged: \{([\s\S]*?)\n    \}/)[1]
const statusErrorBody = serviceQml.match(/id: statusSocket[\s\S]*?onError: \{([\s\S]*?)\n    \}/)[1]
const statusReadBody = serviceQml.match(/id: statusSocket[\s\S]*?splitMarker: "\\n"[\s\S]*?onRead: function\(data\) \{([\s\S]*?)\n      \}/)[1]
const watchdogBody = serviceQml.match(/id: pollWatchdog[\s\S]*?onTriggered: \{([\s\S]*?)\n    \}/)[1]
function makeSocketHandlerCtx(overrides) {
  const ctx = makeServiceCtx(overrides)
  ctx.applied = []
  ctx.parseStatusCalls = 0
  const model = tailscale
  ctx.Model = Object.assign({}, model, {
    parseStatus: function(raw, tr) {
      ctx.parseStatusCalls += 1
      return model.parseStatus(raw, tr)
    }
  })
  ctx.applyParsedStatus = function(parsed) { ctx.applied.push(parsed) }
  ctx.root = ctx
  ctx._splitBuf = ''
  Object.defineProperty(ctx, 'connected', {
    get() { return ctx.statusSocket.connected },
    set(value) { ctx.statusSocket.connected = value },
    enumerable: true,
    configurable: true
  })
  vm.runInNewContext(`
    function onStatusConnectedChanged(connected) { ${statusConnectedBody} }
    function onStatusError() { ${statusErrorBody} }
    function onStatusRead(data) { ${statusReadBody} }
    function onPollWatchdog() { ${watchdogBody} }
  `, ctx)
  const connectedHandler = ctx.onStatusConnectedChanged
  ctx.onStatusConnectedChanged = function(connected) {
    if (!connected) ctx._splitBuf = ''
    return connectedHandler(connected)
  }
  return ctx
}
function feedStatusResponse(ctx, raw) {
  ctx._splitBuf = (ctx._splitBuf || '') + raw
  let newline = ctx._splitBuf.indexOf('\n')
  while (newline !== -1) {
    const line = ctx._splitBuf.slice(0, newline)
    ctx._splitBuf = ctx._splitBuf.slice(newline + 1)
    ctx.onStatusRead(line)
    newline = ctx._splitBuf.indexOf('\n')
  }
}

const pendingSocketCtx = makeSocketHandlerCtx({ peersWanted: false })
pendingSocketCtx.refreshStatusAndAccounts(false, false)
pendingSocketCtx.refreshStatusAndAccounts(false, true)
feedStatusResponse(pendingSocketCtx, localApiResponse('HTTP/1.1 200 OK', ['Content-Type: application/json', 'Content-Length: ' + Buffer.byteLength(asciiStatusBody)], asciiStatusBody) + '\n')
assertEqual(pendingSocketCtx.applied.length, 1, 'socket response applies the parsed status body')
assertEqual(pendingSocketCtx.parseStatusCalls, 1, 'socket response calls Model.parseStatus exactly once')
assertEqual(pendingSocketCtx._pendingFullPeers, true, 'queued full-peer request waits while the socket disconnects')
assertEqual(pendingSocketCtx._statusSocketActive, false, 'completed light socket poll stops being active before disconnect handoff')
assertEqual(pendingSocketCtx.statusSocket.connected, false, 'completed light socket poll closes the socket')
assert(!pendingSocketCtx.statusProcess.running, 'queued full-peer request does not start before the socket finishes disconnecting')
assertEqual(pendingSocketCtx._statusFullPeers, false, 'queued full-peer request waits for the disconnect handoff')
pendingSocketCtx.onStatusConnectedChanged(false)
assertEqual(pendingSocketCtx._pendingFullPeers, false, 'disconnect handoff consumes the queued full-peer request')
assert(pendingSocketCtx._statusSocketActive && pendingSocketCtx._statusFullPeers, 'disconnect handoff starts the queued full-peer socket poll')
assert(pendingSocketCtx.statusSocket.connected, 'disconnect handoff reopens the socket for the full-peer poll')

const singleParseCtx = makeSocketHandlerCtx({ peersWanted: false })
singleParseCtx.refreshStatusAndAccounts(false, false)
feedStatusResponse(singleParseCtx, localApiResponse('HTTP/1.1 200 OK', ['Content-Type: application/json', 'Content-Length: ' + Buffer.byteLength(asciiStatusBody)], asciiStatusBody) + '\n')
assertEqual(singleParseCtx.parseStatusCalls, 1, 'successful socket response parses the body once instead of twice')
assertEqual(singleParseCtx.applied.length, 1, 'successful socket response applies the single parsed status')
assertEqual(singleParseCtx.applied[0].backendState, 'Running', 'single parsed socket status carries the backend state')

const splitHelperCtx = makeSocketHandlerCtx({ peersWanted: false })
splitHelperCtx.refreshStatusAndAccounts(false, false)
const splitHeaders = 'HTTP/1.1 200 OK\r\nContent-Length: ' + Buffer.byteLength(asciiStatusBody) + '\r\n\r\n'
feedStatusResponse(splitHelperCtx, splitHeaders)
feedStatusResponse(splitHelperCtx, asciiStatusBody)
assertEqual(splitHelperCtx.applied.length, 0, 'split parser helper holds back an unterminated final line')
feedStatusResponse(splitHelperCtx, '\n')
assertEqual(splitHelperCtx.applied.length, 1, 'split parser helper delivers the held line after the newline arrives')

const splitDiscardCtx = makeSocketHandlerCtx({ peersWanted: false })
splitDiscardCtx.refreshStatusAndAccounts(false, false)
feedStatusResponse(splitDiscardCtx, splitHeaders + '{"BackendState":"Run')
assertEqual(splitDiscardCtx._splitBuf, '{"BackendState":"Run', 'split parser helper buffers unterminated trailing text')
splitDiscardCtx.onStatusConnectedChanged(false)
assertEqual(splitDiscardCtx._splitBuf, '', 'split parser helper discards unterminated text on disconnect')
assertEqual(splitDiscardCtx.applied.length, 0, 'split parser helper never delivers an unterminated trailing line')

const alreadyClosedCtx = makeSocketHandlerCtx({ peersWanted: false })
alreadyClosedCtx.refreshStatusAndAccounts(false, false)
alreadyClosedCtx.refreshStatusAndAccounts(false, true)
alreadyClosedCtx.statusSocket.connected = false
feedStatusResponse(alreadyClosedCtx, localApiResponse('HTTP/1.1 200 OK', ['Content-Type: application/json', 'Content-Length: ' + Buffer.byteLength(asciiStatusBody)], asciiStatusBody) + '\n')
assertEqual(alreadyClosedCtx._pendingFullPeers, false, 'already closed socket consumes the queued full-peer request immediately')
assert(alreadyClosedCtx._statusSocketActive && alreadyClosedCtx._statusFullPeers, 'already closed socket starts the queued full-peer poll immediately')

const malformedSocketCtx = makeSocketHandlerCtx({ peersWanted: false })
malformedSocketCtx.refreshStatusAndAccounts(false, false)
const malformedStart = Date.now()
feedStatusResponse(malformedSocketCtx, localApiResponse('HTTP/1.1 200 OK', ['Content-Length: 4'], '{bad') + '\n')
assertEqual(malformedSocketCtx.applied.length, 0, 'malformed socket JSON is not applied as a status error')
assert(malformedSocketCtx.statusProcess.running && malformedSocketCtx.statusProcess.command.includes('--peers=false'), 'malformed socket JSON falls back to the CLI')
assert(malformedSocketCtx._statusSocketRetryAfterMs >= malformedStart + 300000, 'malformed socket JSON arms the socket retry backoff')

const emptySocketCtx = makeSocketHandlerCtx({ peersWanted: false })
emptySocketCtx.refreshStatusAndAccounts(false, false)
feedStatusResponse(emptySocketCtx, 'HTTP/1.1 200 OK\r\nContent-Length: 0\r\n\r\n')
assertEqual(emptySocketCtx.applied.length, 0, 'empty socket JSON is not applied as a status error')
assert(emptySocketCtx.statusProcess.running && emptySocketCtx.statusProcess.command.includes('--peers=false'), 'empty socket JSON falls back to the CLI')

const watchCtx = makeSocketHandlerCtx({ peersWanted: false })
watchCtx.refreshStatusAndAccounts(false, false)
const unterminatedChunked = 'HTTP/1.1 200 OK\r\nTransfer-Encoding: chunked\r\n\r\n' +
  Buffer.byteLength(asciiStatusBody).toString(16) + '\r\n' + asciiStatusBody + '\r\n'
feedStatusResponse(watchCtx, unterminatedChunked)
assert(watchCtx._statusSocketActive && watchCtx._statusSocketParser !== null, 'keep-alive unterminated chunked JSON retains the socket parser')
assertEqual(watchCtx.applied.length, 0, 'keep-alive unterminated chunked JSON is not applied yet')
const watchStart = Date.now()
watchCtx.onPollWatchdog()
assert(!watchCtx._statusSocketActive, 'watchdog timeout stops the active socket poll')
assertEqual(watchCtx._statusSocketParser, null, 'watchdog timeout clears the retained socket parser')
assertEqual(watchCtx._statusSocketBuf, '', 'watchdog timeout clears the socket buffer')
assert(watchCtx._statusSocketRetryAfterMs >= watchStart + 300000, 'watchdog timeout arms the five minute backoff')
assertEqual(watchCtx.pollWatchdog.restarts, 1, 'watchdog restarts itself so the fallback CLI process has a fresh timeout')
assert(watchCtx.statusProcess.running && watchCtx.statusProcess.command.includes('--peers=false'), 'watchdog timeout starts the CLI status fallback')
assertEqual(watchCtx.refreshing, true, 'watchdog timeout keeps refreshing true while the CLI runs')
assert(watchCtx._statusSocketClosing, 'watchdog timeout marks the socket closing when disconnecting')

const peerClosedCtx = makeSocketHandlerCtx({ peersWanted: false })
peerClosedCtx.refreshStatusAndAccounts(false, false)
feedStatusResponse(peerClosedCtx, 'HTTP/1.1 200 OK\r\nContent-Length: ' + Buffer.byteLength(asciiStatusBody) + '\r\n\r\n{"BackendState":"Run')
assert(peerClosedCtx._statusSocketActive && peerClosedCtx.statusSocket.connected, 'unterminated socket response keeps the poll active while the peer closes')
const peerClosedStart = Date.now()
peerClosedCtx.onStatusError()
assertEqual(peerClosedCtx.statusSocket.connected, true, 'socket onError while connected does not tear down the connected socket synchronously')
assert(!peerClosedCtx.statusProcess.running, 'socket onError while connected does not launch the CLI from inside onError')
assert(peerClosedCtx._statusSocketActive, 'socket onError while connected leaves the poll for the disconnect handoff')
peerClosedCtx.onStatusConnectedChanged(false)
assert(!peerClosedCtx._statusSocketActive, 'peer disconnect stops the socket poll')
assertEqual(peerClosedCtx._statusSocketParser, null, 'peer disconnect clears the retained socket parser')
assertEqual(peerClosedCtx._statusSocketBuf, '', 'peer disconnect clears the socket buffer')
assert(peerClosedCtx._statusSocketRetryAfterMs >= peerClosedStart + 300000, 'peer disconnect arms the five minute backoff')
assert(peerClosedCtx.refreshing, 'peer disconnect keeps refreshing true while the CLI status process runs')
assert(peerClosedCtx.statusProcess.running && peerClosedCtx.statusProcess.command.includes('--peers=false'), 'peer disconnect falls back to the CLI status process')

const serverNotFoundCtx = makeSocketHandlerCtx({ peersWanted: false })
serverNotFoundCtx.refreshStatusAndAccounts(false, false)
serverNotFoundCtx.statusSocket.connected = false
const serverNotFoundStart = Date.now()
serverNotFoundCtx.onStatusError()
assert(!serverNotFoundCtx._statusSocketActive, 'socket onError while disconnected stops the socket poll')
assertEqual(serverNotFoundCtx._statusSocketParser, null, 'socket connect failure clears the retained socket parser')
assert(serverNotFoundCtx._statusSocketRetryAfterMs >= serverNotFoundStart + 300000, 'socket connect failure arms the five minute backoff')
assert(serverNotFoundCtx.refreshing, 'socket connect failure keeps refreshing true while the CLI status process runs')
assert(serverNotFoundCtx.statusProcess.running && serverNotFoundCtx.statusProcess.command.includes('--peers=false'), 'socket connect failure falls back to the CLI immediately')

const badUserCtx = makeServiceCtx({ userName: '--evil=1' })
badUserCtx.authorizeTailscaleOperator()
assert(!badUserCtx.operatorProcess.running, 'tailscale operator auth rejects malformed username')
const goodUserCtx = makeServiceCtx({ userName: 'alice_1' })
goodUserCtx.authorizeTailscaleOperator()
assertDeepEqual(goodUserCtx.operatorProcess.command, ['pkexec', 'tailscale', 'set', '--operator=alice_1'], 'tailscale operator auth accepts valid username')

const peerAddressFn = serviceQml.match(/function peerAddress\(peer\) \{[\s\S]*?\n  \}/)[0]
const canSshFn = serviceQml.match(/function canSsh\(peer\) \{[\s\S]*?\n  \}/)[0]
const sshToFn = serviceQml.match(/function sshTo\(peer\) \{[\s\S]*?\n  \}/)[0]
function makeSshCtx(overrides) {
  const launched = []
  const ctx = Object.assign({
    running: true,
    launched,
    cleanDnsName: tailscale.cleanDnsName,
    filterIPv4: tailscale.filterIPv4,
    Util: { execArgv: argv => launched.push(argv) }
  }, overrides)
  vm.runInNewContext(`${peerAddressFn}\n${canSshFn}\n${sshToFn}`, ctx)
  return ctx
}

const sshCtx = makeSshCtx({ running: true })
assert(sshCtx.canSsh({ DNSName: 'alpha.tail32f559.ts.net' }), 'canSsh accepts an online tailnet peer with a DNS name')
assert(!sshCtx.canSsh({}), 'canSsh rejects a peer without any address')
sshCtx.sshTo({ DNSName: 'alpha.tail32f559.ts.net.' })
sshCtx.sshTo({ DNSName: 'ops.example.com.local', Bridge: 'example.com' })
assertDeepEqual(
  sshCtx.launched,
  [
    ['omarchy-launch-terminal', '--', 'ssh', '--', 'alpha.tail32f559.ts.net'],
    ['omarchy-launch-terminal', '--', 'ssh', '--', 'ops.example.com.local']
  ],
  'sshTo launches the default terminal with ssh -- <target> for tailnet and bridged peers'
)

const stoppedSshCtx = makeSshCtx({ running: false })
assert(!stoppedSshCtx.canSsh({ DNSName: 'alpha.tail32f559.ts.net' }), 'canSsh refuses primary tailnet peers while Tailscale is stopped')
assert(stoppedSshCtx.canSsh({ DNSName: 'ops.example.com.local', Bridge: 'example.com' }), 'canSsh still allows bridged peers while primary Tailscale is stopped')

// Verify addAccount launches pkexec login, handles dismissed polkit prompts
// silently, avoids reopening URLs on exit 0, and never falls back to stale URLs.
const addFn = serviceQml.match(/function addAccount\(\) \{[\s\S]*?\n  \}/)[0]
const addBridgeFn = serviceQml.match(/function addBridge\(\) \{[\s\S]*?\n  \}/)[0]
const openUrlFn = serviceQml.match(/function openAuthUrlFrom\(text, allowFallback\) \{[\s\S]*?\n  \}/)[0]
const handleLoginFn = serviceQml.match(/function handleLoginOutput\(data, isError\) \{[\s\S]*?\n  \}/)[0]
const loginTimeoutBody = serviceQml.match(/id: loginTimeoutTimer[\s\S]*?onTriggered: \{([\s\S]*?)\n    \}/)[1]
const loginExitedBody = serviceQml.match(/id: loginProcess[\s\S]*?onExited: function\(exitCode\) \{([\s\S]*?)\n    \}/)[1]
const addBridgeExitedBody = serviceQml.match(/id: addBridgeProcess[\s\S]*?onExited: function\(exitCode\) \{([\s\S]*?)\n    \}/)[1]
function makeLoginCtx(overrides) {
  const openedUrls = []
  const detached = []
  const ctx = Object.assign({
    installed: true,
    accountActionBusy: false,
    accounts: [],
    accountsAccessDenied: false,
    running: false,
    needsLogin: false,
    authUrl: '',
    userName: 'dhh',
    bridgePendingTailnet: '',
    _desired: -1,
    _loginOutput: '',
    _loginError: '',
    _addingAccount: false,
    _loginInProgress: false,
    _loginUrlOpened: false,
    _preLoginAuthUrl: '',
    _addBridgeOutput: '',
    _addBridgeError: '',
    _restartAddBridge: false,
    _lastAccountsRefreshMs: 999999,
    actionStatus: '',
    lastError: '',
    openedUrls,
    detached,
    refreshed: 0,
    Model: tailscale,
    I18n: { t: k => k },
    Util: { execArgv: argv => openedUrls.push(argv) },
    Quickshell: { execDetached: argv => detached.push(argv) },
    elideStatus: s => String(s || '').trim(),
    loginProcess: { running: false, command: [] },
    addBridgeProcess: { running: false, starts: 0 },
    addBridgeStdout: { text: '' },
    addBridgeStderr: { text: '' },
    loginTimeoutTimer: { stop() {} },
    actionStatusTimer: { restart() {} },
    delayedRefresh: { restart() { ctx.refreshed += 1 } }
  }, overrides)
  ctx.root = ctx
  vm.runInNewContext(`${addFn}\n${addBridgeFn}\n${openUrlFn}\n${handleLoginFn}\nfunction onLoginTimeout() {${loginTimeoutBody}}\nfunction onLoginExited(exitCode) {${loginExitedBody}}\nfunction onAddBridgeExited(exitCode) {${addBridgeExitedBody}}`, ctx)
  return ctx
}

const addCtx = makeLoginCtx({ accounts: [{ id: 'eb10', selected: true }] })
addCtx.addAccount()
assert(addCtx.loginProcess.running && addCtx._addingAccount && addCtx._loginInProgress, 'addAccount starts privileged login process')
assertDeepEqual(
  addCtx.loginProcess.command,
  ['pkexec', 'tailscale', 'login', '--operator=dhh', '--accept-routes', '--timeout=5m'],
  'addAccount runs pkexec tailscale login with operator flag'
)
addCtx.openAuthUrlFrom('https://login.tailscale.com/a/new-acct', false)
assertDeepEqual(
  addCtx.openedUrls,
  [['omarchy-launch-browser', 'https://login.tailscale.com/a/new-acct']],
  'adding another account opens the login URL in the normal browser window'
)

const bridgeAddCtx = makeLoginCtx()
bridgeAddCtx.addBridge()
assert(bridgeAddCtx.addBridgeProcess.running, 'addBridge starts the tracked addBridgeProcess')
bridgeAddCtx.lastError = ''
bridgeAddCtx.addBridge()
assert(!bridgeAddCtx.addBridgeProcess.running, 'clicking again while a bridge sign-in waits stops the stale attempt')
bridgeAddCtx.addBridgeStderr.text = 'killed'
bridgeAddCtx.onAddBridgeExited(1)
assert(bridgeAddCtx.addBridgeProcess.running, 'a superseded bridge sign-in starts over once the stale attempt exits')
assertEqual(bridgeAddCtx.lastError, '', 'a superseded bridge sign-in reports no error')
bridgeAddCtx.addBridgeStderr.text = 'Signing in to bridge a tailnet did not finish.'
bridgeAddCtx.onAddBridgeExited(1)
assertEqual(bridgeAddCtx.lastError, 'Signing in to bridge a tailnet did not finish.', 'failed addBridge surfaces command error output')

const firstAddCtx = makeLoginCtx()
firstAddCtx.addAccount()
firstAddCtx.openAuthUrlFrom('https://login.tailscale.com/a/first-acct', false)
assertDeepEqual(
  firstAddCtx.openedUrls,
  [['omarchy-launch-browser', 'https://login.tailscale.com/a/first-acct']],
  'adding the first account opens the login URL in the normal browser window'
)

const cancelCtx = makeLoginCtx({ _addingAccount: true, _loginInProgress: true, actionStatus: 'tailscale.addingAccount' })
cancelCtx.onLoginExited(126)
assertEqual(cancelCtx.lastError, '', 'dismissed polkit dialog on addAccount does not set an error')
assertEqual(cancelCtx.actionStatus, '', 'dismissed polkit dialog clears actionStatus')
assertEqual(cancelCtx.openedUrls.length, 0, 'dismissed polkit dialog does not open a browser')

const failCtx = makeLoginCtx({ _addingAccount: true, _loginInProgress: true, authUrl: 'https://login.tailscale.com/a/stale' })
failCtx.onLoginExited(127)
assertEqual(failCtx.openedUrls.length, 0, 'failed addAccount does not fall back to a stale authUrl')
assertEqual(failCtx.lastError, 'tailscale.addAccountFailed', 'failed addAccount reports an error')

const okCtx = makeLoginCtx({
  _addingAccount: true,
  _loginUrlOpened: false,
  _loginError: 'To authenticate, visit:\n\thttps://login.tailscale.com/a/already-done\n'
})
okCtx.onLoginExited(0)
assertEqual(okCtx.openedUrls.length, 0, 'completed addAccount does not reopen the login URL on exit 0')
assertEqual(okCtx._lastAccountsRefreshMs, 0, 'completed addAccount invalidates the accounts cache')
assertEqual(okCtx.refreshed, 1, 'completed addAccount schedules a refresh')

const reopenCtx = makeLoginCtx({
  loginProcess: { running: true, command: [] },
  _loginUrlOpened: true,
  needsLogin: true,
  authUrl: 'https://login.tailscale.com/a/pending'
})
reopenCtx.addAccount()
assertDeepEqual(reopenCtx.openedUrls, [['omarchy-launch-browser', 'https://login.tailscale.com/a/pending']], 'clicking addAccount while a login URL is pending reopens the browser')

const reauthExitCtx = makeLoginCtx({
  _loginInProgress: true,
  _loginUrlOpened: false,
  _loginOutput: 'https://login.tailscale.com/a/reauth-exit\n'
})
reauthExitCtx.onLoginExited(0)
assertDeepEqual(
  reauthExitCtx.openedUrls,
  [['omarchy-launch-browser', 'https://login.tailscale.com/a/reauth-exit']],
  're-authenticating opens the login URL if it arrived right as the process exited'
)

const reauthAlreadyOpenedCtx = makeLoginCtx({
  _loginInProgress: false,
  _loginUrlOpened: true,
  _loginOutput: 'https://login.tailscale.com/a/already-opened\n'
})
reauthAlreadyOpenedCtx.onLoginExited(0)
assertEqual(reauthAlreadyOpenedCtx.openedUrls.length, 0, 're-authenticating does not reopen a URL already opened from stdout')

const reauthTimeoutCtx = makeLoginCtx({
  _loginInProgress: true,
  _loginUrlOpened: false
})
reauthTimeoutCtx.onLoginExited(1)
assertEqual(reauthTimeoutCtx.lastError, 'tailscale.loginLinkUnavailable', 're-authenticating without a URL reports login link unavailable')

const lateUrlCtx = makeLoginCtx({
  _loginInProgress: true,
  _loginUrlOpened: false,
  loginProcess: { running: true, command: [] }
})
lateUrlCtx.onLoginTimeout()
assertEqual(lateUrlCtx.actionStatus, 'tailscale.loginLinkUnavailable', 'login timeout reports that the login link is not available yet')
assert(lateUrlCtx._loginInProgress, 'login timeout keeps accepting a late URL while loginProcess is still running')
lateUrlCtx.handleLoginOutput('https://login.tailscale.com/a/late-link', false)
assertDeepEqual(
  lateUrlCtx.openedUrls,
  [['omarchy-launch-browser', 'https://login.tailscale.com/a/late-link']],
  'a login URL arriving after the timeout still opens the browser'
)

// Run the interactive login LocalAPI script end to end against a mock Unix-socket tailscaled.
const http = require('http')
const { spawn } = require('child_process')

function runLocalApiPlan(handler) {
  return new Promise((resolve, reject) => {
    const sockDir = stubFs.mkdtempSync(stubPath.join(stubOs.tmpdir(), 'ts-sock-'))
    const sockPath = stubPath.join(sockDir, 'tailscaled.sock')
    const requests = []
    const server = http.createServer((req, res) => {
      let body = ''
      req.setEncoding('utf8')
      req.on('data', chunk => { body += chunk })
      req.on('end', () => {
        requests.push({ method: req.method, url: req.url, body })
        handler(req, res, body, requests)
      })
    })
    const cleanup = () => {
      server.close()
      stubFs.rmSync(sockDir, { recursive: true, force: true })
    }
    server.on('error', err => { cleanup(); reject(err) })
    server.listen(sockPath, () => {
      const plan = tailscale.loginPlan(true, '')
      const child = spawn(plan.command[0], plan.command.slice(1), {
        env: Object.assign({}, process.env, { TAILSCALE_SOCKET: sockPath })
      })
      let stdout = ''
      let stderr = ''
      child.stdout.setEncoding('utf8')
      child.stderr.setEncoding('utf8')
      child.stdout.on('data', d => { stdout += d })
      child.stderr.on('data', d => { stderr += d })
      child.on('error', err => { cleanup(); reject(err) })
      child.on('close', status => {
        cleanup()
        resolve({ status, stdout, stderr, requests })
      })
    })
  })
}

;(async () => {
  let statusCalls = 0
  const okRun = await runLocalApiPlan((req, res) => {
    if (req.method === 'PATCH' && req.url === '/localapi/v0/prefs') {
      res.writeHead(200, { 'Content-Type': 'application/json' })
      res.end(JSON.stringify({ ControlURL: 'https://controlplane.tailscale.com', RouteAll: true }))
    } else if (req.method === 'POST' && req.url === '/localapi/v0/login-interactive') {
      res.writeHead(204)
      res.end()
    } else if (req.method === 'GET' && req.url === '/localapi/v0/status') {
      statusCalls += 1
      res.writeHead(200, { 'Content-Type': 'application/json' })
      res.end(JSON.stringify({
        BackendState: 'NeedsLogin',
        AuthURL: statusCalls < 2 ? '' : 'https://login.tailscale.com/a/fresh123'
      }))
    } else {
      res.writeHead(404)
      res.end('not found')
    }
  })
  assertEqual(okRun.status, 0, 'LocalAPI interactive login succeeds end to end')
  assertEqual(okRun.stdout.trim(), 'https://login.tailscale.com/a/fresh123', 'LocalAPI interactive login prints only the AuthURL without leaking ControlURL')
  assertDeepEqual(
    JSON.parse(okRun.requests[0].body),
    { WantRunning: true, WantRunningSet: true, LoggedOut: false, LoggedOutSet: true },
    'LocalAPI interactive login enables WantRunning and clears LoggedOut without touching other prefs'
  )
  assertEqual(okRun.requests[1].method + ' ' + okRun.requests[1].url, 'POST /localapi/v0/login-interactive', 'LocalAPI interactive login calls /localapi/v0/login-interactive')

  const runningRun = await runLocalApiPlan((req, res) => {
    if (req.method === 'PATCH' && req.url === '/localapi/v0/prefs') {
      res.writeHead(200, { 'Content-Type': 'application/json' })
      res.end('{}')
    } else if (req.method === 'POST' && req.url === '/localapi/v0/login-interactive') {
      res.writeHead(204)
      res.end()
    } else if (req.method === 'GET' && req.url === '/localapi/v0/status') {
      res.writeHead(200, { 'Content-Type': 'application/json' })
      res.end(JSON.stringify({ BackendState: 'Running', AuthURL: '' }))
    }
  })
  assertEqual(runningRun.status, 0, 'LocalAPI interactive login exits cleanly if daemon is already Running')
  assertEqual(runningRun.stdout.trim(), '', 'LocalAPI interactive login prints no URL when already Running')

  const deniedRun = await runLocalApiPlan((req, res) => {
    res.writeHead(403, { 'Content-Type': 'text/plain' })
    res.end('Access denied: prefs write access denied')
  })
  assertEqual(deniedRun.status, 1, 'LocalAPI interactive login fails when prefs write is denied')
  assert(deniedRun.stderr.includes('Access denied: prefs write access denied'), 'LocalAPI interactive login surfaces daemon access denied errors')
  assertEqual(deniedRun.requests.length, 1, 'LocalAPI interactive login stops before login-interactive when prefs PATCH is denied')
})().catch(err => {
  console.error(err)
  process.exit(1)
})
JS

send_dir=$(mktemp -d)
cleanup_send_dir() { rm -rf "$send_dir"; }
trap cleanup_send_dir EXIT

mkdir -p "$send_dir/bin"
echo "#!/bin/bash" >"$send_dir/bin/omarchy-notification-send"

cat >"$send_dir/bin/omarchy-file-select" <<SH
#!/bin/bash
: >"$send_dir/chooser.called"
SH

chmod +x "$send_dir/bin/omarchy-notification-send" "$send_dir/bin/omarchy-file-select"

send_status=0
OMARCHY_PATH="$ROOT" HOME="$send_dir" PATH="$send_dir/bin:$ROOT/bin" \
  "$ROOT/bin/omarchy-tailscale-send" dhh-fd.tailnet.ts.net || send_status=$?

(( send_status == 1 )) || fail "tailscale send exits 1 when tailscale CLI is missing" "exit=$send_status"
[[ ! -e $send_dir/chooser.called ]] || fail "tailscale send skips the file chooser when tailscale CLI is missing"
pass "tailscale send refuses cleanly when the tailscale CLI is missing"

# Bridges write to the global git config, which must be the fixtures' own.
unset GIT_CONFIG_GLOBAL

# A bridge's ssh ProxyCommand dials the machine name, without the bridge
# suffix, through the socket of the bridge with the longest suffix the host
# ends in.
bridge_state="$send_dir/state/omarchy/tailscale-bridges"
mkdir -p "$bridge_state/example.com" "$bridge_state/work.example.com"
printf 'TAILNET=example.com\nPORT=1055\n' >"$bridge_state/example.com/env"
printf 'TAILNET=work.example.com\nPORT=1056\n' >"$bridge_state/work.example.com/env"
bridge_bin="$send_dir/bridge-bin"
mkdir -p "$bridge_bin"
cat >"$bridge_bin/tailscale" <<'SH'
#!/bin/bash
if [[ $* == "switch --list --json" ]]; then
  echo '[]'
else
  echo "$*"
fi
SH
chmod +x "$bridge_bin/tailscale"

bridge_connect() {
  XDG_STATE_HOME="$send_dir/state" XDG_RUNTIME_DIR="$send_dir/rt" PATH="$bridge_bin:$PATH" "$ROOT/bin/omarchy-tailscale-bridge" connect "$@"
}

[[ $(bridge_connect ops.example.com.local 22) == "--socket=$send_dir/rt/omarchy-tailscale-bridge-example.com.sock nc ops 22" ]] || fail "bridge connect dials the machine on its bridge"
[[ $(bridge_connect ops.work.example.com.local 22) == "--socket=$send_dir/rt/omarchy-tailscale-bridge-work.example.com.sock nc ops 22" ]] || fail "bridge connect picks the longest matching bridge"
! bridge_connect ops.other.local 22 2>/dev/null || fail "bridge connect refuses a host no bridge serves"
route=$(XDG_STATE_HOME="$send_dir/state" XDG_RUNTIME_DIR="$send_dir/rt" "$ROOT/bin/omarchy-tailscale-bridge" route ops.work.example.com.local)
[[ $route == "$send_dir/rt/omarchy-tailscale-bridge-work.example.com.sock"$'\t'"ops" ]] || fail "bridge route names the bridge socket and machine" "$route"
pass "tailscale bridge connect routes each host to its own bridge"

# Browsers get each bridge's MagicDNS suffix and, when it's a domain, its
# tailnet's name, but never the mail domain or GitHub name an account is
# named after.
mkdir -p "$bridge_state/someone-gmail.com" "$bridge_state/someone.github"
echo "MAGICDNS=tail1234.ts.net" >>"$bridge_state/example.com/env"
printf 'TAILNET=someone@gmail.com\nPORT=1057\nMAGICDNS=tail5678.ts.net\n' >"$bridge_state/someone-gmail.com/env"
printf 'TAILNET=someone.github\nPORT=1058\n' >"$bridge_state/someone.github/env"
rules=$(XDG_STATE_HOME="$send_dir/state" "$ROOT/bin/omarchy-tailscale-bridge" proxy-rules)
proxy_for() {
  RULES="$rules" node -e '
    const dnsDomainIs = (host, domain) => host.endsWith(domain)
    eval(process.env.RULES)
    console.log(FindProxyForURL("https://" + process.argv[1] + "/", process.argv[1]))
  ' "$1"
}
[[ $(proxy_for server.example.com) == "SOCKS5 127.0.0.1:1055; DIRECT" ]] || fail "bridge proxy rules route the tailnet's domain" "$rules"
[[ $(proxy_for server.work.example.com) == "SOCKS5 127.0.0.1:1056; DIRECT" ]] || fail "bridge proxy rules pick the longest matching domain" "$rules"
[[ $(proxy_for server.tail1234.ts.net) == "SOCKS5 127.0.0.1:1055; DIRECT" ]] || fail "bridge proxy rules route the MagicDNS suffix" "$rules"
[[ $(proxy_for server.tail5678.ts.net) == "SOCKS5 127.0.0.1:1057; DIRECT" ]] || fail "bridge proxy rules route an email tailnet's MagicDNS suffix" "$rules"
[[ $(proxy_for mail.gmail.com) == "DIRECT" && $(proxy_for someone.github) == "DIRECT" ]] || fail "bridge proxy rules leave account names alone" "$rules"
pass "tailscale bridge proxy rules route only each tailnet's own domains"

# The rules replace only their own line in a browser's flags, never a proxy
# someone set by hand.
mkdir -p "$send_dir/config"
printf -- '--proxy-pac-url=data:application/x-ns-proxy-autoconfig;base64,bWluZQ==\n' >"$send_dir/config/chrome-flags.conf"
for _ in 1 2; do
  XDG_STATE_HOME="$send_dir/state" XDG_CONFIG_HOME="$send_dir/config" "$ROOT/bin/omarchy-tailscale-bridge" browsers
done
flags=$(<"$send_dir/config/chrome-flags.conf")
[[ $flags == *'base64,bWluZQ=='* ]] || fail "bridge browser rules keep a proxy set by hand" "$flags"
(($(grep -c 'omarchy-tailscale-bridge' <<<"$flags") == 1)) || fail "bridge browser rules are written once" "$flags"
pass "tailscale bridge browser rules leave other proxy flags alone"

fresh_home="$send_dir/fresh-home"
mkdir -p "$fresh_home"
cat >"$bridge_bin/systemctl" <<'SH'
#!/bin/bash
if [[ $1 == --user && $2 == enable ]]; then
  : >"$HOME/bridge-start-attempted"
fi
exit 1
SH
printf '#!/bin/bash\n' >"$bridge_bin/omarchy-shell"
printf '#!/bin/bash\nexit 1\n' >"$bridge_bin/tailscaled"
chmod +x "$bridge_bin/systemctl" "$bridge_bin/omarchy-shell" "$bridge_bin/tailscaled"

HOME="$fresh_home" XDG_STATE_HOME="$fresh_home/state" XDG_CONFIG_HOME="$fresh_home/config" \
  XDG_RUNTIME_DIR="$fresh_home/run" PATH="$bridge_bin:$PATH" \
  "$ROOT/bin/omarchy-tailscale-bridge" add work.example.com || true
[[ -f $fresh_home/bridge-start-attempted && -f $fresh_home/.ssh/config ]] ||
  fail "bridge add writes SSH config and reaches service startup on a fresh home"
pass "bridge add writes SSH config and reaches service startup on a fresh home"

# Direct `omarchy-tailscale-bridge add` (no tailnet argument) signs in via a
# staging userspace daemon, promotes the authenticated state without a second
# sign-in, and never touches the primary tailnet.
direct_home="$send_dir/direct-bridge"
direct_bin="$send_dir/direct-bridge-bin"
mkdir -p "$direct_home/config" "$direct_home/run" "$direct_bin"
cat >"$direct_bin/tailscaled" <<'SH'
#!/bin/bash
sock=""
statedir=""
for arg in "$@"; do
  case "$arg" in
    --socket=*) sock="${arg#--socket=}" ;;
    --statedir=*) statedir="${arg#--statedir=}" ;;
  esac
done
python3 - "$sock" "$statedir" <<'PY' &
import os, signal, socket, sys, time
sock_path, statedir = sys.argv[1], sys.argv[2]
s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
s.bind(sock_path)
s.listen(1)
with open(os.path.join(statedir, "tailscaled.state"), "w") as f:
    f.write('{"_machinekey":"c3RhZ2Vk"}')
stop = False
def handler(*_):
    global stop
    stop = True
signal.signal(signal.SIGTERM, handler)
while not stop:
    time.sleep(0.05)
s.close()
PY
child=$!
trap 'kill "$child" 2>/dev/null || true; wait "$child" 2>/dev/null || true; exit 0' TERM INT
wait "$child"
SH
cat >"$direct_bin/tailscale" <<'SH'
#!/bin/bash
if [[ $1 == --socket=* ]]; then
  shift
  if [[ $1 == up ]]; then
    if [[ ${STUB_BRIDGE_WAIT_UP:-} == 1 ]]; then
      touch "$HOME/bridge-waiting"
      exec sleep 60
    fi
    sleep 0.3
    exit "${STUB_BRIDGE_UP_EXIT:-0}"
  elif [[ $1 == status ]]; then
    printf '{"BackendState":"Running","AuthURL":"https://login.tailscale.com/a/bridge-new","CurrentTailnet":{"Name":"%s","MagicDNSSuffix":"tail9999.ts.net"}}\n' "${STUB_BRIDGE_JOINED:-37signals.com}"
    exit 0
  elif [[ $1 == logout ]]; then
    : >"$HOME/bridge-logged-out"
    exit 0
  fi
elif [[ $1 == status ]]; then
  echo '{"BackendState":"Running","CurrentTailnet":{"Name":"dhh.github"}}'
  exit 0
fi
exit 0
SH
cat >"$direct_bin/systemctl" <<'SH'
#!/bin/bash
echo "$*" >>"$HOME/systemctl.log"
if [[ $1 == --user && $2 == stop && ${STUB_BRIDGE_PAUSE_STOP:-} == 1 ]]; then
  touch "$HOME/bridge-stopped"
  while [[ ! -e $HOME/bridge-retry-sent ]]; do sleep 0.05; done
fi
if [[ $1 == --user && $2 == enable ]]; then
  unit="${4#omarchy-tailscale-bridge@}"
  unit="${unit%.service}"
  python3 - "$XDG_RUNTIME_DIR/omarchy-tailscale-bridge-$unit.sock" <<'PY'
import os, socket, sys
try: os.unlink(sys.argv[1])
except FileNotFoundError: pass
s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
s.bind(sys.argv[1])
s.close()
PY
fi
exit 0
SH
cat >"$direct_bin/omarchy-launch-browser" <<'SH'
#!/bin/bash
echo "$*" >>"$HOME/browser.log"
SH
printf '#!/bin/bash\n' >"$direct_bin/omarchy-shell"
printf '#!/bin/bash\n' >"$direct_bin/omarchy-notification-send"
printf '#!/bin/bash\nexit 1\n' >"$direct_bin/omarchy-runs-browser"
printf '#!/bin/bash\n' >"$direct_bin/omarchy-restart-browser"
printf '#!/bin/bash\necho "$*"\n' >"$direct_bin/omarchy-i18n"
chmod +x "$direct_bin"/*

# A concurrent Git config write must not prevent the bridge from starting.
: >"$direct_home/.gitconfig.lock"
HOME="$direct_home" XDG_STATE_HOME="$direct_home/state" XDG_CONFIG_HOME="$direct_home/config" \
  XDG_RUNTIME_DIR="$direct_home/run" PATH="$direct_bin:$PATH" \
  "$ROOT/bin/omarchy-tailscale-bridge" add >/dev/null

[[ -f $direct_home/state/omarchy/tailscale-bridges/37signals.com/tailscaled.state ]] ||
  fail "direct bridge add promotes staged tailscaled.state into the bridge directory"
grep -qxF 'TAILNET=37signals.com' "$direct_home/state/omarchy/tailscale-bridges/37signals.com/env" ||
  fail "direct bridge add records the discovered tailnet name in env"
grep -qxF 'MAGICDNS=tail9999.ts.net' "$direct_home/state/omarchy/tailscale-bridges/37signals.com/env" ||
  fail "direct bridge add records the discovered MagicDNS suffix in env"
grep -qxF 'https://login.tailscale.com/a/bridge-new' "$direct_home/browser.log" ||
  fail "direct bridge add opens the sign-in URL in the normal browser"
grep -qF 'omarchy-tailscale-bridge@37signals.com.service' "$direct_home/systemctl.log" ||
  fail "direct bridge add enables the real bridge service"
pass "direct bridge add discovers tailnet, promotes state, and starts bridge without touching primary tailnet"
rm "$direct_home/.gitconfig.lock"

HOME="$direct_home" XDG_STATE_HOME="$direct_home/state" XDG_CONFIG_HOME="$direct_home/config" \
  XDG_RUNTIME_DIR="$direct_home/run" PATH="$direct_bin:$PATH" STUB_BRIDGE_WAIT_UP=1 \
  "$ROOT/bin/omarchy-tailscale-bridge" add >/dev/null &
waiting_add_pid=$!
for _ in {1..200}; do
  [[ -e $direct_home/bridge-waiting ]] && break
  sleep 0.05
done
[[ -e $direct_home/bridge-waiting ]] || fail "first bridge sign-in reached its auth wait"
HOME="$direct_home" XDG_STATE_HOME="$direct_home/state" XDG_CONFIG_HOME="$direct_home/config" \
  XDG_RUNTIME_DIR="$direct_home/run" PATH="$direct_bin:$PATH" STUB_BRIDGE_JOINED="retry.example" \
  "$ROOT/bin/omarchy-tailscale-bridge" add >/dev/null
if kill -0 "$waiting_add_pid" 2>/dev/null; then
  kill -TERM "$waiting_add_pid"
  fail "a new bridge add stops the abandoned sign-in"
fi
if wait "$waiting_add_pid"; then
  fail "the abandoned sign-in exits unsuccessfully"
fi
[[ -f $direct_home/state/omarchy/tailscale-bridges/retry.example/tailscaled.state ]] ||
  fail "the replacement sign-in promotes its own state"
if compgen -G "$direct_home/state/omarchy/tailscale-bridges/.staging-*" >/dev/null; then
  fail "retrying a bridge sign-in cleans up its staging directories"
fi
pass "direct bridge add supersedes an abandoned sign-in"

prev_added_by=$(sed -n 's/^ADDED_BY=//p' "$direct_home/state/omarchy/tailscale-bridges/37signals.com/env")
: >"$direct_home/systemctl.log"
HOME="$direct_home" XDG_STATE_HOME="$direct_home/state" XDG_CONFIG_HOME="$direct_home/config" \
  XDG_RUNTIME_DIR="$direct_home/run" PATH="$direct_bin:$PATH" STUB_BRIDGE_PAUSE_STOP=1 \
  "$ROOT/bin/omarchy-tailscale-bridge" add >/dev/null &
bridge_add_pid=$!
for _ in {1..200}; do
  [[ -e $direct_home/bridge-stopped ]] && break
  sleep 0.05
done
kill -TERM "$bridge_add_pid" 2>/dev/null || true
touch "$direct_home/bridge-retry-sent"
[[ -e $direct_home/bridge-stopped ]] || fail "bridge replacement reached service stop before the retry"
wait "$bridge_add_pid" || fail "a retry during promotion lets bridge replacement finish"
grep -qF -- '--user enable --now omarchy-tailscale-bridge@37signals.com.service' "$direct_home/systemctl.log" ||
  fail "a retry during promotion brings the existing bridge back up"
next_added_by=$(sed -n 's/^ADDED_BY=//p' "$direct_home/state/omarchy/tailscale-bridges/37signals.com/env")
[[ -n $next_added_by && $next_added_by != "$prev_added_by" ]] ||
  fail "direct bridge add updates ADDED_BY when replacing an existing bridge" "$prev_added_by -> $next_added_by"
pass "direct bridge add updates ADDED_BY when replacing an existing bridge"

same_status=0
HOME="$direct_home" XDG_STATE_HOME="$direct_home/state" XDG_CONFIG_HOME="$direct_home/config" \
  XDG_RUNTIME_DIR="$direct_home/run" PATH="$direct_bin:$PATH" STUB_BRIDGE_JOINED="dhh.github" \
  "$ROOT/bin/omarchy-tailscale-bridge" add >/dev/null 2>&1 || same_status=$?
(( same_status == 1 )) || fail "direct bridge add refuses bridging the tailnet already active" "exit=$same_status"
[[ -f $direct_home/bridge-logged-out ]] || fail "direct bridge add logs out the staging bridge when signing into the active tailnet"
[[ ! -d $direct_home/state/omarchy/tailscale-bridges/dhh.github ]] || fail "direct bridge add leaves no bridge directory for the active tailnet"
pass "direct bridge add rejects bridging the currently active tailnet"

# Each add form needs both the CLI and daemon before writing bridge state.
missing_home="$send_dir/missing-home"
missing_bin="$send_dir/missing-bin"
mkdir -p "$missing_home" "$missing_bin"
cat >"$missing_bin/omarchy-cmd-present" <<'SH'
#!/bin/bash
for cmd in "$@"; do
  [[ $cmd == "$MISSING_TAILSCALE_COMMAND" ]] && exit 1
done
command -v -- "$@" &>/dev/null
SH
cat >"$missing_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\n' "$@" >"$HOME/bridge-notification"
SH
chmod +x "$missing_bin/omarchy-cmd-present" "$missing_bin/omarchy-notification-send"

missing_status=0
missing_out=$(HOME="$missing_home" XDG_STATE_HOME="$missing_home/state" XDG_CONFIG_HOME="$missing_home/config" \
  OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$missing_home/no-language" \
  XDG_RUNTIME_DIR="$missing_home/run" PATH="$missing_bin:$direct_bin:$ROOT/bin:$PATH" MISSING_TAILSCALE_COMMAND=tailscale \
  "$ROOT/bin/omarchy-tailscale-bridge" add 2>&1) || missing_status=$?
(( missing_status == 1 )) || fail "bridge add without the Tailscale CLI exits 1" "exit=$missing_status out=$missing_out"
[[ $missing_out == *"Tailscale is not installed. Install it with Install > Service > Tailscale."* ]] ||
  fail "bridge add without the Tailscale CLI points at Install > Service > Tailscale" "$missing_out"
[[ ! -e $missing_home/state ]] || fail "bridge add without the Tailscale CLI writes no bridge state"
pass "bridge add without the Tailscale CLI refuses before staging"

rm -f "$missing_home/bridge-notification"
named_missing_status=0
named_missing_out=$(HOME="$missing_home" XDG_STATE_HOME="$missing_home/state" XDG_CONFIG_HOME="$missing_home/config" \
  OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$missing_home/no-language" \
  XDG_RUNTIME_DIR="$missing_home/run" PATH="$missing_bin:$bridge_bin:$ROOT/bin:$PATH" MISSING_TAILSCALE_COMMAND=tailscaled \
  "$ROOT/bin/omarchy-tailscale-bridge" add example.com 2>&1) || named_missing_status=$?
(( named_missing_status == 1 )) || fail "named bridge add without tailscaled exits 1" "exit=$named_missing_status out=$named_missing_out"
[[ $named_missing_out == *"Tailscale is not installed. Install it with Install > Service > Tailscale."* ]] ||
  fail "named bridge add without tailscaled points at Install > Service > Tailscale" "$named_missing_out"
[[ ! -e $missing_home/state ]] || fail "named bridge add without tailscaled writes no bridge state"
[[ $named_missing_out == *"omarchy install-service-tailscale"* ]] ||
  fail "named bridge add prints a copyable Tailscale install command" "$named_missing_out"
expected_hint=$(OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$missing_home/no-language" \
  "$ROOT/bin/omarchy-i18n" tailscale.bridgeInstallHint 'omarchy install-service-tailscale')
grep -Fxq "$expected_hint" "$missing_home/bridge-notification" ||
  fail "named bridge add notifies the user how to install Tailscale"
pass "named bridge add without tailscaled refuses before starting its service"

# A staging tailscaled that fails at startup shows its real error, not just
# the generic daemon failure, and leaves no staging directory behind.
failing_home="$send_dir/failing-home"
failing_bin="$send_dir/failing-bin"
mkdir -p "$failing_home" "$failing_bin"
cat >"$failing_bin/tailscaled" <<'SH'
#!/bin/bash
echo "fake-tailscaled-startup-error" >&2
exit 1
SH
cat >"$failing_bin/tailscale" <<'SH'
#!/bin/bash
echo '{"BackendState":"Stopped"}'
exit 0
SH
chmod +x "$failing_bin/tailscaled" "$failing_bin/tailscale"

failing_status=0
failing_out=$(HOME="$failing_home" XDG_STATE_HOME="$failing_home/state" XDG_CONFIG_HOME="$failing_home/config" \
  XDG_RUNTIME_DIR="$failing_home/run" PATH="$failing_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-tailscale-bridge" add 2>&1) || failing_status=$?
(( failing_status == 1 )) || fail "bridge add with a failing staging daemon exits 1" "exit=$failing_status out=$failing_out"
[[ $failing_out == *"Could not start staging Tailscale bridge daemon."* ]] ||
  fail "bridge add with a failing staging daemon reports the daemon failure" "$failing_out"
[[ $failing_out == *"fake-tailscaled-startup-error"* ]] ||
  fail "bridge add with a failing staging daemon shows the daemon's error" "$failing_out"
if compgen -G "$failing_home/state/omarchy/tailscale-bridges/.staging-*" >/dev/null; then
  fail "bridge add with a failing staging daemon cleans up its staging directory"
fi
pass "bridge add shows the staging daemon error and cleans up its staging directory"

# Git doesn't read the ssh or browser config, so https remotes need the proxy
# from its own, gone again with the bridge.
git_proxy() {
  HOME="$direct_home" XDG_CONFIG_HOME="$direct_home/config" git config --global --includes --get-urlmatch http.proxy "$1" || true
}
[[ $(git_proxy https://forge.37signals.com/app.git) == "socks5h://127.0.0.1:"* ]] || fail "bridge add proxies git for the tailnet's domain"
[[ $(git_proxy https://forge.tail9999.ts.net/app.git) == "socks5h://127.0.0.1:"* ]] || fail "bridge add proxies git for the MagicDNS suffix"
[[ -z $(git_proxy https://github.com/app.git) ]] || fail "bridge add leaves git's other remotes alone"
HOME="$direct_home" XDG_STATE_HOME="$direct_home/state" XDG_CONFIG_HOME="$direct_home/config" \
  XDG_RUNTIME_DIR="$direct_home/run" PATH="$direct_bin:$PATH" \
  "$ROOT/bin/omarchy-tailscale-bridge" remove 37signals.com >/dev/null
[[ -z $(git_proxy https://forge.37signals.com/app.git) ]] || fail "bridge remove stops proxying git"
pass "tailscale bridge proxies git over https only for its own tailnet"
