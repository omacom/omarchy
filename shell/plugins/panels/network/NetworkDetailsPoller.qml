import QtQuick
import Quickshell.Io
import qs.Commons
import "Model.js" as Model

// Owns live route/interface details, throughput & ping delta sampling, DNS
// provider & region queries, and Wi-Fi band status/mutation runners.
QtObject {
  id: poller

  required property bool opened
  required property bool connectivityChecksEnabled
  required property string kind
  required property bool nativeFull
  required property bool switchingNetwork
  required property var bar

  signal refreshRequested()
  signal closeRequested()

  // Live connection details from `ip` / /sys / iw.
  property var info: ({})

  // Throughput tracking. Rates are computed as deltas between successive
  // `omarchy-network-status --verbose` samples (~1.5s apart via detailsPoll).
  // We hold "prev" alongside a timestamp so the first sample after open or
  // after an interface switch doesn't manufacture a spike.
  property real prevRxBytes: 0
  property real prevTxBytes: 0
  property real prevSampleTime: 0
  property string prevIface: ""
  property real downloadRate: 0  // bytes/sec
  property real uploadRate: 0    // bytes/sec
  property string pingIface: ""
  property var routerPingSamples: []
  property var internetPingSamples: []
  property real routerPingLatency: -1
  property real internetPingLatency: -1
  property int internetPingPacketLoss: 0
  readonly property int pingHistoryWindow: 24
  readonly property int pingAverageWindow: 5

  property string dnsProvider: ""
  property string pendingDnsProvider: ""
  // China offers Alibaba's resolver in place of Cloudflare's and Google's
  // (docs/regions.md); the region comes with the DNS reading.
  property string region: "global"

  // Wi-Fi band state from `omarchy-network-band`. `bandCurrent` is the band
  // the radio is actually on; `bandSelected` is the pinned choice ("auto" when
  // nothing is pinned), and the two differ whenever Auto is in effect.
  property string bandCurrent: ""
  property string bandSelected: "auto"
  property var bandAvailable: []
  property string pendingBand: ""
  readonly property bool bandBusy: pendingBand !== ""

  property string portalIface: ""
  property int detailsGeneration: 0
  property int detailsRequest: -1

  function resetPortalIface() {
    detailsGeneration++
    var gen = detailsGeneration
    Qt.callLater(function() {
      if (detailsGeneration === gen && portalIface !== "") portalIface = ""
    })
  }

  function resetSamples() {
    prevSampleTime = 0
    downloadRate = 0
    uploadRate = 0
    pingIface = ""
    routerPingSamples = []
    internetPingSamples = []
    routerPingLatency = -1
    internetPingLatency = -1
    internetPingPacketLoss = 0
  }

  function startDetailsRead() {
    if (detailsProc.running) return
    detailsRequest = detailsGeneration
    detailsProc.running = true
  }

  function readDns() {
    if (dnsProc.running) return
    dnsProc.command = ["bash", "-c", dnsCommand("") + "; omarchy-region"]
    dnsProc.running = true
  }

  function readBand() {
    if (bandProc.running) return
    bandProc.command = ["omarchy-network-band"]
    bandProc.running = true
  }

  function updateDetails(raw) {
    var next = Model.parseKeyValue(raw)
    if (detailsRequest === detailsGeneration) {
      portalIface = connectivityChecksEnabled && kind !== "disconnected" && !nativeFull
        ? (next.portal_iface || "")
        : ""
    }

    // A band change tears the link down and brings it back, and the status
    // command reports nothing at all while there is no route. Publishing that
    // would blank every stat and unmount the whole section mid-toggle, so the
    // last good sample stands until the reconnect settles. A real disconnect is
    // still reported, because nothing is in flight then.
    if (bandBusy && !next.iface) return

    info = next
    updateThroughput(next)
    updatePingLatency(next)
  }

  function updateThroughput(next) {
    var state = Model.throughputState({
      prevIface: prevIface,
      prevRxBytes: prevRxBytes,
      prevTxBytes: prevTxBytes,
      prevSampleTime: prevSampleTime,
      downloadRate: downloadRate,
      uploadRate: uploadRate
    }, next, Date.now() / 1000)

    prevIface = state.prevIface
    prevRxBytes = state.prevRxBytes
    prevTxBytes = state.prevTxBytes
    prevSampleTime = state.prevSampleTime
    downloadRate = state.downloadRate
    uploadRate = state.uploadRate
  }

  function updatePingLatency(next) {
    var state = Model.pingLatencyState({
      pingIface: pingIface,
      routerPingSamples: routerPingSamples,
      internetPingSamples: internetPingSamples
    }, next, pingHistoryWindow, pingAverageWindow)

    pingIface = state.pingIface
    routerPingSamples = state.routerPingSamples
    internetPingSamples = state.internetPingSamples
    routerPingLatency = state.routerPingLatency
    internetPingLatency = state.internetPingLatency
    internetPingPacketLoss = state.internetPingPacketLoss
  }

  // The provider on the first line, the region on the second.
  function updateDns(raw) {
    var lines = String(raw || "").trim().split("\n")
    dnsProvider = lines[0].trim() || "DHCP"
    region = (lines[1] || "").trim() || "global"
  }

  function updateBand(raw) {
    var status = Model.parseBandStatus(raw)

    // Mid-reconnect there is no connected station, so the command reports
    // nothing. Publishing that would empty the option list and unmount the
    // section on every toggle -- same guard as updateDetails.
    if ((bandBusy || switchingNetwork) && status.available.length === 0) return

    bandCurrent = status.band
    bandSelected = status.selected
    bandAvailable = status.available
  }

  // Pinning a band reassociates, but the panel deliberately stays open: the
  // reconnect is the thing you want to watch, and the details rows above
  // report it as it happens.
  function setBand(band) {
    if (!band || actionProc.running) return

    pendingBand = band
    actionProc.command = ["omarchy-network-wifi", "band", band]
    actionProc.running = true
  }

  function dnsCommand(provider) {
    var command = "omarchy-dns"
    if (provider) command += " " + Util.shellQuote(provider)
    return command
  }

  function setDns(provider) {
    if (!bar || !provider || actionProc.running) return

    if (provider === "Custom") {
      var launcher = "omarchy-launch-floating-terminal-with-presentation"
      bar.run(launcher + " " + Util.shellQuote(dnsCommand(provider)))
      closeRequested()
      return
    }

    // The panel stays open, so the choice can be seen taking hold and another
    // tried without reopening it.
    pendingDnsProvider = provider
    actionProc.command = ["bash", "-c", dnsCommand(provider)]
    actionProc.running = true
  }

  // Pulls everything we want about the active route's interface in one shot.
  property Process detailsProc: Process {
    id: detailsProc
    command: ["omarchy-network-status", "--verbose"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: poller.updateDetails(text)
    }
  }

  property Process dnsProc: Process {
    id: dnsProc
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: poller.updateDns(text)
    }
  }

  property Process bandProc: Process {
    id: bandProc
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: poller.updateBand(text)
    }
  }

  // Slower than detailsPoll on purpose: this shells out to nmcli several times,
  // and band availability only moves when a scan turns up a new BSSID.
  property Timer bandPoll: Timer {
    id: bandPoll
    interval: 4000
    repeat: true
    running: poller.opened
    onTriggered: poller.readBand()
  }

  // Action runner for DNS provider and Wi-Fi band changes.
  property Process actionProc: Process {
    id: actionProc
    stdout: StdioCollector { id: actionStdout; waitForEnd: true }
    stderr: StdioCollector { id: actionStderr; waitForEnd: true }
    onExited: function(exitCode) {
      if (poller.pendingDnsProvider !== "") {
        if (exitCode === 0) poller.dnsProvider = poller.pendingDnsProvider
        poller.pendingDnsProvider = ""
      }
      if (poller.pendingBand !== "") {
        // A refused or reverted pin leaves bandSelected alone, so the pills
        // keep showing what is actually in force rather than what was asked.
        if (exitCode === 0) poller.bandSelected = poller.pendingBand
        poller.pendingBand = ""
        // The panel stayed open through the reconnect, so pull fresh state now
        // instead of leaving stale readings until the next poll tick.
        poller.refreshRequested()
      }
    }
  }

  // Poll details while the panel is open so the IP/route header catches up
  // as soon as NetworkManager finishes activating a connection.
  property Timer detailsPoll: Timer {
    id: detailsPoll
    interval: 1500
    repeat: true
    running: poller.opened
    onTriggered: poller.startDetailsRead()
  }
}
