var defaults = { size: 48, zoom: 130, opacity: 35, previews: true,
                 minimize: false, wheel: true, counts: true, media: true,
                 badges: true, fileDrop: true, separators: true,
                 progress: true, estimates: false, motion: true, dividers: [] }

function preferences(config) {
  var out = {}
  for (var key in defaults) {
    var value = config && config[key]
    out[key] = typeof value === typeof defaults[key] ? value : defaults[key]
  }
  out.dividers = Array.isArray(out.dividers) ? out.dividers.filter(function(k) {
    return typeof k === "string" && k.length <= 180
  }).slice(0, 128) : []
  out.size = Math.max(24, Math.min(80, Math.round(out.size)))
  out.zoom = Math.max(100, Math.min(160, Math.round(out.zoom)))
  out.opacity = Math.max(0, Math.min(100, Math.round(out.opacity)))
  return out
}

function addressOf(client) {
  var address = String(client && client.address || "").replace(/^0x/i, "")
  return /^[0-9a-f]+$/i.test(address) ? "0x" + address : ""
}

function cycleIndex(clients, direction) {
  if (!clients || clients.length < 2) return -1
  var active = clients.findIndex(function(c) { return c.toplevel && c.toplevel.activated })
  if (active < 0) return direction > 0 ? 0 : clients.length - 1
  return (active + direction + clients.length) % clients.length
}

function magnification(distance, percent) {
  if (distance >= 1.65) return 1
  return 1 + (percent / 100 - 1) * (1 + Math.cos(distance * Math.PI / 1.65)) / 2
}

function playerFor(key, players) {
  var fallback = null
  var id = String(key).toLowerCase()
  for (var i = 0; i < players.length; ++i) {
    var p = players[i]
    if (!p) continue
    var name = String(p.desktopEntry || p.identity || "").toLowerCase().replace(/\.desktop$/, "")
    if (name !== id && !(id === "com.spotify.client" && name === "spotify")) continue
    if (p.isPlaying) return p
    fallback = p
  }
  return fallback
}

// Fit full rows in the available space. Keep the last rows accessible by
// scrolling instead of shrinking every thumbnail when many windows are open.
function previewLayout(count, width, height, gap, unit, scale) {
  var n = Math.max(1, count)
  var preferred = n <= 4 ? n : n <= 6 ? 3 : 4
  var columns = Math.min(preferred, Math.max(1, Math.floor((width + gap) / (132 * scale + gap))))
  var rows = Math.ceil(n / columns)
  var tileWidth = Math.min(Math.round((n === 1 ? 248 : 218) * scale),
                           Math.floor((width + gap) / columns) - gap)
  var minHeight = unit + Math.round(72 * scale)
  var visibleRows = Math.max(1, Math.min(rows, 3, Math.floor((height + gap) / (minHeight + gap))))
  var tileHeight = Math.min(Math.round(tileWidth * 0.54) + unit + gap,
                            Math.floor((height + gap) / visibleRows) - gap)
  return { columns: columns, rows: rows, visibleRows: visibleRows,
           tileWidth: tileWidth, tileHeight: tileHeight,
           width: columns * (tileWidth + gap) - gap,
           height: visibleRows * (tileHeight + gap) - gap }
}

// The dock rectangle is always computed in its revealed position, so hiding it
// cannot invalidate the intersection and immediately reveal it again.
function overlaps(client, workspace, special, rect) {
  if (!client || client.hidden || client.mapped === false || !client.workspace ||
      !client.at || !client.size || client.workspace.name === "special:minimized") return false
  if (client.workspace.id !== workspace && !client.pinned &&
      !(special && client.workspace.name === special)) return false
  var x = client.at[0], y = client.at[1], w = client.size[0], h = client.size[1]
  return w > 0 && h > 0 && x < rect.x + rect.width && y < rect.y + rect.height &&
         x + w > rect.x && y + h > rect.y
}

function titleCount(item) {
  if (!item || !/^(whatsapp|discord|telegramdesktop|org\.telegram\.desktop|signal|slack|gmail)$/i.test(item.key)) return 0
  var count = 0
  for (var c of item.windows) {
    var title = c.toplevel && c.toplevel.title || ""
    var match = title.match(/^\s*(?:\((\d{1,6})\+?\)|\[(\d{1,6})\+?\])(?:\s|$)/)
    if (match) count = Math.max(count, Number(match[1] || match[2]))
  }
  return count
}

function browserFamily(key) {
  if (/^(brave(-browser|-origin)?|com\.brave\.browser|chromium|google-chrome(-stable)?|microsoft-edge(-stable)?|vivaldi(-stable)?)$/i.test(key)) return "chromium"
  if (/^(firefox(-developer-edition)?|org\.mozilla\.firefox|librewolf)$/i.test(key)) return "firefox"
  return ""
}

// A single Browser pin can own several browsers. Count distinct desktop
// entries within each download family, not slots or individual windows.
function partialFor(key, items, partial) {
  if (!partial || !partial.length) return false
  return partial.some(function(family) {
    if (!family) return false
    var browser = "", owner = ""
    for (var item of items) {
      for (var client of item.windows) {
        var id = client.desktopId || item.key
        if (browserFamily(id) !== family) continue
        if (browser && (browser !== id || owner !== item.key)) return false
        browser = id
        owner = item.key
      }
    }
    return owner === key
  })
}

function localFiles(urls) {
  if (!urls || !urls.length || urls.length > 32) return []
  var list = []
  for (var i = 0; i < urls.length; ++i) {
    var url = String(urls[i])
    if (!/^file:\/\/\/[^/]/i.test(url) || /[?#\x00-\x1f]|%00|\.desktop$/i.test(url) || url.length > 4096) return []
    list.push(url)
  }
  return list
}

function separatorAt(prefs, current, previous) {
  if (!prefs.separators || !current) return false
  var automatic = !previous || (!!previous.pinned && !current.pinned)
  return automatic !== (prefs.dividers.indexOf(current.key) >= 0)
}

// Agent sessions have their own dock icons. Leave the terminal's launch
// policy alone, even when the terminal is hosting another CLI application.
function agentKey(key) {
  return /^(?:omarchy-agent(?:-codex|-opencode)?|org\.omarchy\.(?:agent|codex|opencode))(?:\.desktop)?$/i.test(key)
}

if (typeof module !== "undefined") {
  module.exports = {
    preferences, agentKey, addressOf, cycleIndex, magnification, playerFor,
    previewLayout, overlaps, titleCount, partialFor, localFiles, separatorAt
  }
}
