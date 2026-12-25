import QtQuick
import Quickshell.Services.Mpris
import Quickshell.Services.Pipewire
import "MediaModel.js" as MediaModel
import "../../../Commons/AudioNodesModel.js" as Model
import qs.Commons

Item {
  id: root

  property var shell: null
  property string preferredPlayerKey: ""
  property var playerStartedAt: ({})
  property var pendingTrackOsd: null
  property int playSerial: 0

  readonly property var players: Mpris.players ? Mpris.players.values : []
  readonly property var nodes: Pipewire.nodes ? Pipewire.nodes.values : []
  readonly property var playbackStreams: {
    var list = []
    for (var i = 0; i < nodes.length; i++) {
      var n = nodes[i]
      if (n && n.isStream && isPlaybackStream(n) && n.audio) list.push(n)
    }
    return list
  }
  readonly property var sourcePlayers: orderedSourcePlayers()
  readonly property var sourceCyclePlayers: orderedCycleSourcePlayers()
  readonly property var activePlayer: selectActivePlayer()
  readonly property bool hasMedia: activePlayer !== null && (activePlayer.trackTitle || activePlayer.trackArtist)
  readonly property string title: activePlayer ? (activePlayer.trackTitle || "") : ""
  readonly property string artist: activePlayer ? (activePlayer.trackArtist || "") : ""
  readonly property string album: activePlayer && activePlayer.trackAlbum ? activePlayer.trackAlbum : ""
  readonly property string artUrl: activePlayer && activePlayer.trackArtUrl ? activePlayer.trackArtUrl : ""
  readonly property string identity: activePlayer ? (activePlayer.identity || activePlayer.desktopEntry || "") : ""

  function isProxyPlayer(player) {
    return MediaModel.isProxyPlayer(player)
  }

  function hasMetadata(player) {
    return MediaModel.hasMetadata(player)
  }

  function hasTrackMetadata(player) {
    return MediaModel.hasTrackMetadata(player)
  }

  function playerCanControl(player) {
    return MediaModel.playerCanControl(player)
  }

  function canHandleAction(player, action) {
    return MediaModel.canHandleAction(player, action)
  }

  function canCycleSource(player) {
    return MediaModel.canCycleSource(player)
  }

  function nodeProps(node) {
    return MediaModel.nodeProps(node)
  }

  function isPlaybackStream(node) {
    return MediaModel.isPlaybackStream(node)
  }

  function streamLabelKey(label) {
    return MediaModel.streamLabelKey(label)
  }

  function rawStreamLabel(node) {
    return MediaModel.rawStreamLabel(node)
  }

  function playerAppLabel(player) {
    return MediaModel.playerAppLabel(player)
  }

  function playerHasPlaybackStream(player) {
    return MediaModel.playerHasPlaybackStream(player, playbackStreams)
  }

  function playerKey(player) {
    return MediaModel.playerKey(player)
  }

  function playerForKey(key) {
    if (!key) return null
    for (var i = 0; i < players.length; i++) {
      var p = players[i]
      if (playerKey(p) === key) return p
    }
    return null
  }

  function playerOrder(player, fallback) {
    var key = playerKey(player)
    var value = key ? playerStartedAt[key] : undefined
    return value === undefined ? fallback : value
  }

  function syncPlayingOrder() {
    var next = {}
    var alive = {}
    var serial = playSerial

    for (var i = 0; i < players.length; i++) {
      var p = players[i]
      var key = playerKey(p)
      if (!key) continue

      alive[key] = true
      if (!p.isPlaying) continue

      if (playerStartedAt[key] === undefined) {
        serial += 1
        next[key] = serial
      } else {
        next[key] = playerStartedAt[key]
      }
    }

    if (preferredPlayerKey && !alive[preferredPlayerKey]) preferredPlayerKey = ""

    playSerial = serial
    playerStartedAt = next
  }

  function orderedSourcePlayers() {
    var list = []
    for (var i = 0; i < players.length; i++) {
      var p = players[i]
      if (hasMetadata(p)) list.push(p)
    }

    list.sort(function(a, b) {
      if (!!a.isPlaying !== !!b.isPlaying) return a.isPlaying ? -1 : 1
      if (isProxyPlayer(a) !== isProxyPlayer(b)) return isProxyPlayer(a) ? 1 : -1
      if (a.isPlaying && b.isPlaying) {
        var orderDelta = playerOrder(a, 1000) - playerOrder(b, 1000)
        if (orderDelta !== 0) return orderDelta
      }
      return labelFor(a).localeCompare(labelFor(b))
    })

    return list
  }

  function orderedCycleSourcePlayers() {
    var list = []
    for (var i = 0; i < players.length; i++) {
      var p = players[i]
      if (canCycleSource(p)) list.push(p)
    }

    list.sort(function(a, b) {
      if (isProxyPlayer(a) !== isProxyPlayer(b)) return isProxyPlayer(a) ? 1 : -1
      return labelFor(a).localeCompare(labelFor(b))
    })

    return list
  }

  function oldestPlayingPlayer(requirePlaybackStream) {
    var oldest = null
    var oldestOrder = 0
    var playingProxy = null
    var proxyOrder = 0

    for (var i = 0; i < players.length; i++) {
      var p = players[i]
      if (!p) continue

      var proxyPlayer = isProxyPlayer(p)
      if (p.isPlaying) {
        if (requirePlaybackStream && !playerHasPlaybackStream(p)) continue

        var order = playerOrder(p, i + 1000)
        if (!proxyPlayer && (!oldest || order < oldestOrder)) {
          oldest = p
          oldestOrder = order
        } else if (proxyPlayer && (!playingProxy || order < proxyOrder)) {
          playingProxy = p
          proxyOrder = order
        }
      }
    }

    return oldest || playingProxy || null
  }

  function selectActivePlayer() {
    var preferred = null
    for (var i = 0; i < players.length; i++) {
      var p = players[i]
      if (p && preferredPlayerKey && playerKey(p) === preferredPlayerKey && hasMetadata(p)) preferred = p
    }

    if (preferred && preferred.isPlaying) return preferred
    return oldestPlayingPlayer(true) || oldestPlayingPlayer(false) || MediaModel.idlePlayer(players, preferred, playerHasPlaybackStream)
  }

  function labelFor(player) {
    return MediaModel.labelFor(player)
  }

  function osdMessage(player, fallback) {
    return MediaModel.osdMessage(player, fallback)
  }

  function showOsd(actionLabel, iconName, player) {
    if (!shell) return
    shell.summon("omarchy.osd", JSON.stringify({
      icon: iconName || "media",
      message: osdMessage(player || activePlayer, actionLabel)
    }))
  }

  // Shows the track a skip lands on, then keeps following the player for a while: quick skips
  // in a row land one track at a time. A skip that changed nothing by the time it expires,
  // like the last track of a queue, still gets its OSD.
  function checkPendingTrackOsd(expired) {
    var skip = pendingTrackOsd
    if (!skip) return

    if (MediaModel.skipLanded(skip, skip.player) || (expired && !skip.shown)) {
      showOsd(skip.actionLabel, skip.iconName, skip.player)
      skip.message = osdMessage(skip.player, "")
      skip.shown = true
      trackOsdTimeout.restart()
    } else if (expired) {
      pendingTrackOsd = null
    }
  }

  function selectPlayer(key) {
    var player = playerForKey(key)
    if (!player || !hasMetadata(player)) return false
    preferredPlayerKey = playerKey(player)
    return true
  }

  function playPlayer(player) {
    if (!player) return false
    if (player.canPlay) {
      player.play()
      return true
    }
    return false
  }

  function pausePlayer(player) {
    if (!player) return false
    if (player.canPause) {
      player.pause()
      return true
    }
    if (player.canTogglePlaying && player.isPlaying) {
      player.togglePlaying()
      return true
    }
    return false
  }

  function switchSource(delta, transferPlayback, showFeedback) {
    var list = sourceCyclePlayers
    if (!list || list.length === 0) return false

    var activeKey = playerKey(activePlayer)
    var index = 0
    for (var i = 0; i < list.length; i++) {
      if (playerKey(list[i]) === activeKey) {
        index = i
        break
      }
    }

    index = (index + delta + list.length) % list.length
    var current = activePlayer
    var next = list[index]
    var currentWasPlaying = current && current.isPlaying
    var currentKey = playerKey(current)
    var nextKey = playerKey(next)

    preferredPlayerKey = nextKey

    if (transferPlayback && currentWasPlaying && next && nextKey !== currentKey) {
      var nextWasPlaying = next.isPlaying
      var nextStarted = nextWasPlaying || playPlayer(next)
      if (nextStarted) pausePlayer(current)
    }

    // A skip still landing on the old source must not cover the new one's OSD.
    pendingTrackOsd = null
    if (showFeedback !== false) Qt.callLater(function() {
      root.showOsd(I18n.t("media.source"), "media-source", next)
    })

    return true
  }

  function playerForAction(action, targetKey) {
    var targeted = playerForKey(targetKey)
    if (targeted) return targeted

    if (action === "pause" || action === "playPause") {
      var oldest = oldestPlayingPlayer(true) || oldestPlayingPlayer(false)
      if (oldest) return oldest
    }

    if (canHandleAction(activePlayer, action)) return activePlayer

    var list = sourcePlayers
    for (var i = 0; i < list.length; i++) {
      if (canHandleAction(list[i], action)) return list[i]
    }

    return activePlayer
  }

  function runAction(action, showFeedback, targetKey) {
    var player = playerForAction(action, targetKey)
    var key = playerKey(player)
    var actionLabel = I18n.t("media.playPause")
    var iconName = "media"
    var before = { player: player, message: osdMessage(player, ""), wasPlaying: !!(player && player.isPlaying), shown: false }
    var handled = false

    if (action === "next") {
      actionLabel = I18n.t("media.next")
      iconName = "media-next"
      if (player && player.canGoNext) {
        player.next()
        handled = true
      }
    } else if (action === "previous") {
      actionLabel = I18n.t("media.previous")
      iconName = "media-previous"
      if (player && player.canGoPrevious) {
        player.previous()
        handled = true
      }
    } else if (action === "play") {
      actionLabel = I18n.t("media.play")
      iconName = "media-play"
      if (player && player.canPlay) {
        player.play()
        handled = true
      } else if (player && player.canTogglePlaying && !player.isPlaying) {
        player.togglePlaying()
        handled = true
      }
    } else if (action === "pause") {
      actionLabel = I18n.t("media.pause")
      iconName = "media-pause"
      if (player && player.canPause) {
        player.pause()
        handled = true
      } else if (player && player.canTogglePlaying && player.isPlaying) {
        player.togglePlaying()
        handled = true
      }
    } else if (action === "playPause") {
      actionLabel = player && player.isPlaying ? I18n.t("media.pause") : I18n.t("media.play")
      iconName = player && player.isPlaying ? "media-pause" : "media-play"
      if (player && player.isPlaying && player.canPause) {
        player.pause()
        handled = true
      } else if (player && !player.isPlaying && player.canPlay) {
        player.play()
        handled = true
      } else if (player && player.canTogglePlaying) {
        player.togglePlaying()
        handled = true
      }
    }

    if (handled && key) preferredPlayerKey = key
    if (showFeedback === false) return handled

    // A skip pressed while an earlier one is still landing reads the player mid-skip, and the
    // player can refuse it, so it joins the earlier one and keeps what that one knew.
    var skip = action === "next" || action === "previous"
    var earlier = pendingTrackOsd && pendingTrackOsd.player === player ? pendingTrackOsd : null
    if (skip && (handled || earlier)) {
      var pending = earlier || before
      pending.actionLabel = actionLabel
      pending.iconName = iconName
      pendingTrackOsd = pending
      trackOsdTimeout.restart()
    } else {
      // Any other action ends the skip: a pause would leave it waiting on a player to play.
      pendingTrackOsd = null
      Qt.callLater(function() { root.showOsd(actionLabel, iconName, player) })
    }
    return handled
  }

  // Recompute play-order reactively instead of polling every 500ms.
  // syncPlayingOrder only depends on the set of players and each player's
  // isPlaying state: onPlayersChanged covers players appearing/disappearing,
  // and the Instantiator wires isPlayingChanged for each live player.
  Component.onCompleted: root.syncPlayingOrder()
  onPlayersChanged: root.syncPlayingOrder()

  Instantiator {
    model: root.players
    delegate: Connections {
      required property var modelData
      target: modelData
      function onIsPlayingChanged() { root.syncPlayingOrder() }
    }
  }

  // A skip OSD waits on its player's own changes. A browser sends a track's title, artist
  // and playing state apart, title first, so a burst of them is read once it settles.
  Connections {
    target: root.pendingTrackOsd ? root.pendingTrackOsd.player : null
    enabled: trackOsdTimeout.running
    function onTrackTitleChanged() { trackOsdSettle.restart() }
    function onTrackArtistChanged() { trackOsdSettle.restart() }
    function onIsPlayingChanged() { trackOsdSettle.restart() }
  }

  Timer {
    id: trackOsdSettle
    interval: 40
    onTriggered: root.checkPendingTrackOsd(!trackOsdTimeout.running)
  }

  Timer {
    id: trackOsdTimeout
    interval: 1200
    // Let a metadata burst that started before expiry settle first.
    onTriggered: if (!trackOsdSettle.running) root.checkPendingTrackOsd(true)
  }

  PwObjectTracker { objects: root.playbackStreams }

  // ------------------------------------------------------------- volume keys
  //
  // The volume keys arrive as global shortcuts and change the volume here,
  // with no process per press, stepping, clamping, unmuting and debouncing the
  // way omarchy-audio-output-volume does, so either path lands on the same
  // volume and OSD. The target is resolved at call time (#24541): a switch can
  // update the pactl default without the shell receiving an event, and a stale
  // but valid ALSA sink would otherwise pass the check below and keep the keys
  // on the old output. An ALSA or Bluetooth sink is its own physical sink, so
  // keys act here; a DSP filter-chain or an unknown default yields no target,
  // so the caller falls back to the script, which resolves through to the
  // physical.
  readonly property var defaultSink: Pipewire.defaultAudioSink
  readonly property var volumeSink: defaultSink && (String(defaultSink.name).indexOf("alsa_output.") === 0 || String(defaultSink.name).indexOf("bluez_output.") === 0) ? defaultSink : null
  property double lastMuteToggle: 0

  // The sink the keys act on: the output actually playing, the pactl default
  // from the subscribe stream's fresh read, else the cached hardware sink.
  // Null means the script handles it.
  function volumeTarget() {
    return Model.pickVolumeTarget({
      streams: root.playbackStreams,
      freshDefaultName: PulseAudio.defaultSinkName,
      cachedSink: volumeSink,
      nodes: root.nodes
    })
  }

  // Returns false when the target is not one to control here, so the caller
  // falls back to the script.
  function handleVolumeKey(action) {
    var target = volumeTarget()
    var audio = target && target.audio
    if (!audio) return false

    var step = MediaModel.volumeKeyStep(action, Math.round(audio.volume * 100), audio.muted)
    if (!step) return false

    if (action === "mute-toggle") {
      // Some keyboards bounce the mute key; the script ignores a second
      // toggle within 250ms too.
      var now = Date.now()
      if (now - lastMuteToggle < 250) return true
      lastMuteToggle = now
      audio.muted = step.muted
    } else {
      audio.muted = false
      audio.volume = step.percent / 100
    }

    // The payload omarchy-osd builds, from the values just set: the node may
    // not report them back before the OSD draws.
    shell.summon("omarchy.osd", JSON.stringify({
      icon: MediaModel.volumeOsdIcon(step.percent, step.muted),
      message: "",
      value: String(step.percent),
      max: "100",
      duration: ""
    }))
    return true
  }

  PwObjectTracker { objects: root.defaultSink ? [root.defaultSink] : [] }

  function statusJson() {
    var p = activePlayer
    return JSON.stringify({
      hasPlayer: p !== null,
      hasMedia: root.hasMedia,
      playing: p ? !!p.isPlaying : false,
      identity: p ? (p.identity || "") : "",
      desktopEntry: p ? (p.desktopEntry || "") : "",
      title: p ? (p.trackTitle || "") : "",
      artist: p ? (p.trackArtist || "") : "",
      album: p && p.trackAlbum ? p.trackAlbum : "",
      artUrl: p && p.trackArtUrl ? p.trackArtUrl : "",
      canGoNext: p ? !!p.canGoNext : false,
      canGoPrevious: p ? !!p.canGoPrevious : false,
      canTogglePlaying: p ? !!p.canTogglePlaying : false
    })
  }

  // Keybindings reach these handlers as Hyprland global shortcuts, run here
  // exactly as the IPC call would run them, with no client to spawn.
  function runShortcut(method) {
    if (typeof ipcHandler[method] !== "function") return false
    ipcHandler[method]()
    return true
  }

  ShellIpc {
    id: ipcHandler
    target: "media"

    function status(): string {
      return root.statusJson()
    }

    function playPause(): string {
      return root.runAction("playPause", true) ? "ok" : "unhandled"
    }

    function next(): string {
      return root.runAction("next", true) ? "ok" : "unhandled"
    }

    function previous(): string {
      return root.runAction("previous", true) ? "ok" : "unhandled"
    }

    function play(): string {
      return root.runAction("play", true) ? "ok" : "unhandled"
    }

    function pause(): string {
      return root.runAction("pause", true) ? "ok" : "unhandled"
    }

    function sourceNext(): string {
      return root.switchSource(1, false, true) ? "ok" : "unhandled"
    }

    function sourcePrevious(): string {
      return root.switchSource(-1, false, true) ? "ok" : "unhandled"
    }

    function sourceSwitch(): string {
      return root.switchSource(1, true, true) ? "ok" : "unhandled"
    }

    function sourceSwitchPrevious(): string {
      return root.switchSource(-1, true, true) ? "ok" : "unhandled"
    }

    function ping(): string {
      return "ok"
    }
  }
}
