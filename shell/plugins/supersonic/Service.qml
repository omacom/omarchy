import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Mpris

Item {
  id: root
  property int consumers: 0
  property bool active: consumers > 0
  readonly property string runtime: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property var player: active ? Mpris.players.values.find(p => p.dbusName === "org.mpris.MediaPlayer2.Supersonic") ?? null : null
  property bool refreshPending: false
  property bool timingPending: false
  property string helperPath: Qt.resolvedUrl("ipc.py").toString().replace(/^file:\/\//, "")
  property string state: "loading"
  property var track: null
  property var year: null
  property string yearTrackId: ""
  property string yearAttemptId: ""
  property var albumTracks: null
  property string albumMetadataId: ""
  property string albumAttemptId: ""
  property string actionState: ""
  property string timingTrackId: ""
  property string timingContextId: ""
  property int timingGeneration: 0
  property int timingRequestGeneration: -1
  property string displayedTimingId: ""
  property var elapsed: null
  property var duration: null
  property var playing: null
  readonly property string timingLabel: "[" + formatTime(elapsed) + "/" + formatTime(duration) + "]"
  readonly property bool actionBusy: actionRequest.busy
  readonly property bool canControl: (state === "ready" || state === "idle") && !actionBusy
  readonly property string yearLabel: year === null ? "Year unknown" : String(year)
  readonly property string albumPositionLabel: "[" + formatCount(track ? track.trackNumber : null) + "/" + formatCount(albumTracks) + "]"
  readonly property string metadataLabel: track ? ((track.artist || "Artist unknown") + ' | "' + (track.title || "Track unknown") + '" | ' + (track.album || "Album unknown") + " " + albumPositionLabel + " | " + yearLabel) : stateMessage(state)


  function formatTime(value) {
    if (typeof value !== "number" || !isFinite(value) || value < 0) return "--:--"
    var seconds = Math.floor(value)
    var hours = Math.floor(seconds / 3600)
    var minutes = Math.floor(seconds / 60) % 60
    var tail = String(seconds % 60).padStart(2, "0")
    return hours ? hours + ":" + String(minutes).padStart(2, "0") + ":" + tail : minutes + ":" + tail
  }
  function formatCount(value) {
    return typeof value === "number" && isFinite(value) && Math.floor(value) === value && value > 0 && value <= 1000000 ? String(value) : "?"
  }
  function acceptAlbum(value) {
    // Counts belong to the album, not the queue or the request's former track.
    if (!track || !albumMetadataId || value.id !== track.albumId || value.id !== albumMetadataId) return
    albumTracks = value.state === "ready" && formatCount(value.albumTracks) !== "?" ? value.albumTracks : null
  }
  function lookupAlbum() {
    if (!active || !track || track.type !== 0 || !albumMetadataId || albumRequest.busy || albumAttemptId === albumMetadataId) return
    albumAttemptId = albumMetadataId
    if (!track.album || track.album.trim().length < 2 || track.album.length > 256) return
    albumRequest.start({op: "album", id: albumMetadataId, query: track.album})
  }
  function clearTiming() {
    elapsed = null; duration = null; playing = null; displayedTimingId = ""
  }
  function refreshTiming() {
    if (!track) return
    timingPending = timingRequest.busy
    if (timingPending) return
    timingTrackId = track.id
    timingRequestGeneration = timingGeneration
    timingRequest.start({op: "timing", id: timingTrackId})
  }
  function acceptTiming(value, requestId, requestGeneration) {
    // The helper validates the exact player and encoded MPRIS song ID. Also
    // reject replies overtaken by track/availability transitions, even A-B-A.
    if (requestGeneration !== timingGeneration || !track || requestId !== track.id) return
    if (value.state !== "ready" || value.id !== track.id) { clearTiming(); return }
    duration = typeof value.duration === "number" && isFinite(value.duration) && value.duration > 0 ? value.duration : null
    elapsed = typeof value.elapsed === "number" && isFinite(value.elapsed) && value.elapsed >= 0 ? value.elapsed : null
    if (elapsed !== null && duration !== null) elapsed = Math.min(elapsed, duration)
    playing = typeof value.playing === "boolean" ? value.playing : null
    displayedTimingId = track.id
    clock.restartMs()
  }
  onTrackChanged: {
    var nextId = track ? track.id : ""
    if (nextId !== timingContextId) {
      timingContextId = nextId
      timingGeneration += 1
    }
    if (!track || track.id !== displayedTimingId) clearTiming()
  }
  // Advance only a verified position. A display tick does not start a helper.
  ElapsedTimer { id: clock }
  Timer {
    interval: 1000
    repeat: true
    running: root.active && root.playing === true && root.elapsed !== null && (root.duration === null || root.elapsed < root.duration)
    onTriggered: {
      var next = root.elapsed + clock.restartMs() / 1000 * (root.player?.rate || 1)
      root.elapsed = root.duration === null ? next : Math.min(next, root.duration)
    }
  }

  function stateMessage(value) {
    var messages = {loading: "Connecting to Supersonic…", absent: "Supersonic unavailable — open the app", idle: "Supersonic — nothing queued", timeout: "Supersonic IPC timed out", "unsafe-socket": "Supersonic socket refused", "too-large": "Supersonic response too large", "invalid-query": "Supersonic metadata query invalid", "invalid-response": "Supersonic response unsupported", "ipc-error": "Supersonic request failed — check the app", "helper-error": "Supersonic helper failed"}
    return messages[value] || "Supersonic request failed"
  }

  // Collapse a burst of signals, but never drop a change while IPC is busy.
  function scheduleRefresh() {
    if (!active) return
    refreshPending = true
    settle.restart()
  }

  function refresh() {
    if (!active || !refreshPending || settle.running || statusRequest.busy || actionRequest.busy) return
    refreshPending = false
    statusRequest.start({op: "status"})
  }

  function acceptStatus(value) {
    state = value.state
    track = value.state === "ready" && value.track ? value.track : null
    if (!track || track.id !== yearTrackId) {
      year = null
      yearTrackId = track ? track.id : ""
    }
    if (!track) yearAttemptId = ""
    var nextAlbumId = track && track.albumId ? track.albumId : ""
    if (nextAlbumId !== albumMetadataId) {
      albumMetadataId = nextAlbumId
      albumTracks = null
      albumAttemptId = ""
    }
    lookupAlbum()
    lookupYear()
    if (active && track) refreshTiming()
  }

  function lookupYear() {
    if (!active || !track || track.type !== 0 || yearRequest.busy || yearAttemptId === track.id) return
    yearAttemptId = track.id
    if (!track.title || track.title.trim().length < 2 || track.title.length > 256) return
    yearRequest.start({op: "year", id: track.id, query: track.title})
  }

  function action(op) {
    if (!canControl || (op !== "playpause" && op !== "next" && op !== "previous")) return false
    actionState = "requesting"
    return actionRequest.start({op: op})
  }
  IPCRequest {
    id: statusRequest
    helperPath: root.helperPath
    onCompleted: function(value) {
      if (root.refreshPending) root.refresh()
      else if (root.active && !root.actionBusy) root.acceptStatus(value)
    }
  }
  IPCRequest {
    id: timingRequest
    helperPath: root.helperPath
    onCompleted: function(value) {
      if (root.timingPending && root.active && root.track) root.refreshTiming()
      else root.acceptTiming(value, root.timingTrackId, root.timingRequestGeneration)
    }
  }
  IPCRequest {
    id: yearRequest
    helperPath: root.helperPath
    onCompleted: function(value) {
      if (value.state === "ready" && root.track && value.id === root.track.id)
        root.year = value.year === null || value.year === undefined ? null : value.year
      root.lookupYear()
    }
  }
  IPCRequest {
    id: albumRequest
    helperPath: root.helperPath
    onCompleted: function(value) {
      root.acceptAlbum(value)
      root.lookupAlbum()
    }
  }
  IPCRequest {
    id: actionRequest
    helperPath: root.helperPath
    onCompleted: function(value) {
      root.actionState = value.state
      root.scheduleRefresh()
    }
  }

  Timer { id: settle; interval: 100; onTriggered: root.refresh() }

  function playerChangedTrack() {
    timingGeneration++
    clearTiming()
    scheduleRefresh()
  }
  onPlayerChanged: playerChangedTrack()
  Connections {
    target: root.player
    function onTrackChanged() { root.playerChangedTrack() }
    function onMetadataChanged() { root.scheduleRefresh() }
    function onPlaybackStateChanged() { root.scheduleRefresh() }
    function onPositionChanged() { root.scheduleRefresh() }
    function onRateChanged() { root.scheduleRefresh() }
  }

  // The socket also works without MPRIS. Watch just its name: unrelated
  // changes in the runtime directory must not wake the status helper.
  Process {
    id: watcher
    command: ["setpriv", "--pdeathsig", "TERM", "inotifywait", "-m", "-q", "-e", "create,delete,move",
              "--include", "/supersonic[.]sock$", "--format", "%e", root.runtime]
    running: root.active && root.runtime.startsWith("/") && !retryWatch.running
    onStarted: root.scheduleRefresh()
    stdout: SplitParser {
      onRead: function(event) {
        root.acceptStatus({state: "absent"})
        root.scheduleRefresh()
      }
    }
    onExited: if (root.active) retryWatch.start()
  }
  Timer { id: retryWatch; interval: 30000 }

  // Only an open IPC-only player lacks track-change signals. Also retry
  // transient IPC failures, never a missing socket or a refused path.
  Timer {
    interval: 10000
    repeat: true
    running: root.active && (root.state === "ready" || root.state === "idle" ? !root.player
      : !["loading", "absent", "unsafe-socket"].includes(root.state))
    onTriggered: root.scheduleRefresh()
  }
  onActiveChanged: if (!active) {
    settle.stop()
    retryWatch.stop()
    refreshPending = false
    timingPending = false
    acceptStatus({state: "absent"})
  }
  Component.onDestruction: watcher.running = false
}
