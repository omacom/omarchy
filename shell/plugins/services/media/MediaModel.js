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
  key = key.replace(/[^a-z0-9]+/g, "")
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
  var playerKey = streamLabelKey(playerAppLabel(player))
  if (!playerKey) return false

  var streams = Array.isArray(playbackStreams) ? playbackStreams : []
  for (var i = 0; i < streams.length; i++) {
    var streamKey = streamLabelKey(rawStreamLabel(streams[i]))
    if (!streamKey) continue
    if (streamKey === playerKey
        || streamKey.indexOf(playerKey) !== -1
        || playerKey.indexOf(streamKey) !== -1)
      return true
  }

  return false
}

function playerKey(player) {
  if (!player) return ""
  return String(player.dbusName || player.desktopEntry || player.identity || "")
}

function trackSignature(player) {
  if (!player) return ""
  return [
    player.trackTitle || "",
    player.trackArtist || "",
    player.trackAlbum || "",
    player.trackArtUrl || ""
  ].join("\u001f")
}

// Browsers clear a track's metadata for a moment mid-skip before the next one
// arrives, so a change to a blank title is not the new track yet. A browser
// also has one player for all its tabs, and reports another tab's paused media
// while the skipping tab stops, so a player that was playing must be playing again.
function trackChanged(previousSignature, player, wasPlaying) {
  if (!player || !player.trackTitle) return false
  if (wasPlaying && !player.isPlaying) return false
  return trackSignature(player) !== String(previousSignature || "")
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

// One check of a skip OSD that is waiting on its player: "show" the track, "wait" and check
// again, or "done". Quick skips in a row land one track at a time, so after showing a track
// it keeps following the player for a while and shows again when a later one arrives.
function skipOsdStep(pending, player) {
  var arrived = trackChanged(pending.before, player, pending.wasPlaying)
  var timedOut = pending.attempts >= 10
  if (pending.shown === undefined) return arrived || timedOut ? "show" : "wait"
  if (arrived && osdMessage(player, "") !== pending.shown) return "show"
  return timedOut ? "done" : "wait"
}

// What a volume key does to the output, by omarchy-audio-output-volume's rules:
// raise and lower step 5 and clamp to 0..100 (so a boosted sink drops to 100
// on raise), unmuting as they go; mute-toggle flips mute and keeps the volume.
function volumeKeyStep(action, percent, muted) {
  if (action === "raise") return { percent: Math.min(percent + 5, 100), muted: false }
  if (action === "lower") return { percent: Math.max(percent - 5, 0), muted: false }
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
    trackSignature: trackSignature,
    trackChanged: trackChanged,
    labelFor: labelFor,
    osdMessage: osdMessage,
    skipOsdStep: skipOsdStep,
    volumeKeyStep: volumeKeyStep,
    volumeOsdIcon: volumeOsdIcon
  }
}
