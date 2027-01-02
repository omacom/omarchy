function isProxyPlayer(player) {
  var dbusName = String(player && player.dbusName || "").toLowerCase()
  var desktopEntry = String(player && player.desktopEntry || "").toLowerCase()
  return dbusName.indexOf("playerctld") !== -1 || desktopEntry === "playerctld"
}

function hasMetadata(player) {
  return !!(player && (player.trackTitle || player.trackArtist || player.identity || player.desktopEntry))
}

function hasTrackMetadata(player) {
  return !!(player && (player.trackTitle || player.trackArtist || player.trackAlbum || player.trackArtUrl))
}

// What the bar widget needs before it shows a player at all.
function hasShownTrack(player) {
  return !!(player && (player.trackTitle || player.trackArtist))
}

// A selection slot keeps its first player unless that one would hide the bar and this one would not.
function prefersShown(current, candidate) {
  return !current || (!hasShownTrack(current) && hasShownTrack(candidate))
}

// The player to show when nothing is playing. One the bar would hide, like an idle browser holding
// art-only metadata, loses to one it would show, unless it is the player the user last chose.
function idlePlayer(players, preferred, hasPlaybackStream) {
  var slots = {}
  for (var i = 0; i < players.length; i++) {
    var p = players[i]
    if (!p) continue

    var bucket = hasPlaybackStream(p) ? "stream"
      : hasTrackMetadata(p) ? "track"
      : playerCanControl(p) ? "controllable"
      : hasMetadata(p) ? "identity"
      : ""
    if (!bucket) continue

    var slot = bucket + (isProxyPlayer(p) ? "Proxy" : "Player")
    if (prefersShown(slots[slot], p)) slots[slot] = p
  }

  var streamPreferred = preferred && hasPlaybackStream(preferred) ? preferred : null
  var candidates = [streamPreferred, slots.streamPlayer, slots.streamProxy, preferred, slots.trackPlayer, slots.trackProxy, slots.controllablePlayer, slots.controllableProxy, slots.identityPlayer, slots.identityProxy]
  var fallback = null
  for (var j = 0; j < candidates.length; j++) {
    var candidate = candidates[j]
    if (!candidate) continue
    if (candidate === preferred || hasShownTrack(candidate)) return candidate
    if (!fallback) fallback = candidate
  }
  return fallback
}

function playerCanControl(player) {
  return !!(player && (player.canTogglePlaying || player.canPlay || player.canPause || player.canGoNext || player.canGoPrevious))
}

function canHandleAction(player, action) {
  if (!player) return false
  if (action === "next") return !!player.canGoNext
  if (action === "previous") return !!player.canGoPrevious
  if (action === "play") return !!(player.canPlay || player.canTogglePlaying)
  if (action === "pause") return !!(player.canPause || player.canTogglePlaying)
  if (action === "playPause") return !!(player.canTogglePlaying || player.canPlay || player.canPause)
  return false
}

function canCycleSource(player) {
  return !!(player && hasMetadata(player) && (player.isPlaying || player.canPlay))
}

function nodeProps(node) {
  return node && node.ready && node.properties ? node.properties : {}
}

function isPlaybackStream(node) {
  if (!node || !node.isStream) return false
  if (node.isSink === true) return true

  var mediaClass = String(node.type || "")
  return mediaClass.indexOf("Stream/Output/Audio") !== -1
    || mediaClass.indexOf("AudioOutStream") !== -1
    || mediaClass.indexOf("Output") !== -1
}

function streamLabelKey(label) {
  var key = String(label || "").toLowerCase()
  key = key.replace(/^pipewire alsa \[/, "")
  key = key.replace(/\]$/, "")
  key = key.replace(/^alsa playback \[/, "")
  // Keep non-ASCII letters so unrelated names like "Радио 1" and "Музыка 1" don't both become "1".
  key = key.replace(/(?:\s|[^a-z0-9\u0080-\uffff])+/g, " ").trim()
  return key
}

function rawStreamLabel(node) {
  if (!node) return ""
  var p = nodeProps(node)
  return p["application.name"]
    || node.description
    || p["media.name"]
    || p["node.name"]
    || node.name
}

function playerAppLabel(player) {
  if (!player) return ""
  var dbus = String(player.dbusName || "")
  dbus = dbus.replace(/^org\.mpris\.MediaPlayer2\./, "")
  dbus = dbus.replace(/\.instance[0-9]+$/, "")
  return player.desktopEntry || player.identity || dbus
}

function playerHasPlaybackStream(player, playbackStreams) {
  var app = streamLabelKey(playerAppLabel(player))
  var identity = streamLabelKey(player && player.identity)
  if (!app && !identity) return false

  // Keep qualified names like "Chromium Browser" and "org.mozilla.firefox"
  // related without treating mpv as a stream belonging to mpvnet.
  function containsName(label, key) {
    var compact = key.replace(/ /g, "")
    var words = label.split(" ")
    for (var i = 0; i < words.length; i++) {
      var candidate = ""
      for (var j = i; j < words.length && candidate.length < compact.length; j++) {
        candidate += words[j]
        if (candidate === compact) return true
      }
    }
    return false
  }

  function matches(label, key) {
    return label && key && (containsName(label, key) || containsName(key, label))
  }

  var streams = Array.isArray(playbackStreams) ? playbackStreams : []
  for (var i = 0; i < streams.length; i++) {
    var id = nodeProps(streams[i])["application.id"]
    if (id && id === player.desktopEntry) return true
    var label = streamLabelKey(rawStreamLabel(streams[i]))
    if (matches(label, app) || (identity !== app && matches(label, identity))) return true
  }

  return false
}

function playerKey(player) {
  if (!player) return ""
  return String(player.dbusName || player.desktopEntry || player.identity || "")
}

function labelFor(player) {
  if (!player) return ""
  return player.trackTitle || player.identity || player.desktopEntry || ""
}

function osdMessage(player, fallback) {
  if (!player) return fallback
  var label = labelFor(player)
  if (label && player.trackArtist) return label + " - " + player.trackArtist
  return label || fallback
}

// Whether a skip has landed its player on a track other than the one in skip.message.
// Browsers clear a track's metadata for a moment mid-skip, so a blank title is not it yet.
// A browser also has one player for all its tabs, and reports another tab's paused media
// while the skipping tab stops, so a player that was playing must be playing again.
function skipLanded(skip, player) {
  if (!player || !player.trackTitle) return false
  if (skip.wasPlaying && !player.isPlaying) return false
  return osdMessage(player, "") !== skip.message
}

// What a volume key does to the output, by omarchy-audio-output-volume's rules:
// raise stops at 100 without lowering boosted outputs, and lower stops at 0.
// Both unmute; mute-toggle flips mute and keeps the volume.
function volumeKeyStep(action, percent, muted) {
  if (action === "raise") return { percent: Math.max(percent, Math.min(Math.round(percent) + 5, 100)), muted: false }
  if (action === "lower") return { percent: Math.max(Math.round(percent) - 5, 0), muted: false }
  if (action === "mute-toggle") return { percent: percent, muted: !muted }
  return null
}

function volumeOsdIcon(percent, muted) {
  return muted || percent === 0 ? "volume-muted" : "volume-high"
}

if (typeof module !== "undefined") {
  module.exports = {
    isProxyPlayer: isProxyPlayer,
    hasMetadata: hasMetadata,
    hasTrackMetadata: hasTrackMetadata,
    hasShownTrack: hasShownTrack,
    idlePlayer: idlePlayer,
    playerCanControl: playerCanControl,
    canHandleAction: canHandleAction,
    canCycleSource: canCycleSource,
    nodeProps: nodeProps,
    isPlaybackStream: isPlaybackStream,
    streamLabelKey: streamLabelKey,
    rawStreamLabel: rawStreamLabel,
    playerAppLabel: playerAppLabel,
    playerHasPlaybackStream: playerHasPlaybackStream,
    playerKey: playerKey,
    labelFor: labelFor,
    osdMessage: osdMessage,
    skipLanded: skipLanded,
    volumeKeyStep: volumeKeyStep,
    volumeOsdIcon: volumeOsdIcon
  }
}
