pragma Singleton
import Quickshell
import QtQuick

// Shared utility helpers used across plugins. Pure functions only — no
// state. Anything stateful belongs on Color, Style, or a service.
QtObject {
  id: root

  // Manual click forwarding must honor the same clipping as Qt's hit test.
  // Collapsed drawers keep their children laid out beyond the visible edge.
  function itemContainsPoint(target, source, x, y) {
    if (!target || !target.contains(target.mapFromItem(source, x, y))) return false
    for (var item = target; item; item = item.parent) {
      if (!item.visible || item.opacity === 0 || !item.enabled) return false
      if (item.clip && !item.contains(item.mapFromItem(source, x, y))) return false
    }
    return true
  }

  function clamp(value, min, max) {
    var n = Number(value)
    if (!isFinite(n)) return min
    return Math.max(min, Math.min(max, n))
  }

  function widgetList(value) {
    return Array.isArray(value) ? value.filter(isPlainObject) : []
  }

  // Where something goes in an area by its { position, offset }: a corner, a side
  // or the center, the offset counted inward from the edges it hangs from.
  function placed(spec, width, height, area) {
    var at = String(spec.position || "center")
    var across = (Number(spec.offset?.[0]) || 0) * Style.effectiveSpacingScale
    var down = (Number(spec.offset?.[1]) || 0) * Style.effectiveSpacingScale
    var x = at.endsWith("left") ? across : at.endsWith("right") ? area.width - width - across : (area.width - width) / 2 + across
    var y = at.startsWith("top") ? down : at.startsWith("bottom") ? area.height - height - down : (area.height - height) / 2 + down
    return Qt.point(Math.round(x), Math.round(y))
  }

  // Of several colors, the one that stands out most from the wallpaper behind an
  // item. `shades` is a small picture of it, { columns, rows, light }, each
  // light a luminance, and it covers the area as the wallpaper does. The first
  // color holds until there is one.
  function standout(colors, shades, item, area) {
    if (colors.length < 2 || !shades || !(area.width > 0 && area.height > 0)) return colors[0]
    var cell = Math.max(area.width / shades.columns, area.height / shades.rows)
    function cells(start, length, extent, count) {
      var edge = start + (count * cell - extent) / 2
      var first = clamp(Math.floor(edge / cell), 0, count - 1)
      return [first, clamp(Math.ceil((edge + length) / cell) - 1, first, count - 1)]
    }
    var across = cells(item.x, item.width, area.width, shades.columns)
    var down = cells(item.y, item.height, area.height, shades.rows)
    var sum = 0
    for (var row = down[0]; row <= down[1]; row++)
      for (var column = across[0]; column <= across[1]; column++) sum += shades.light[row * shades.columns + column]
    var behind = sum / ((down[1] - down[0] + 1) * (across[1] - across[0] + 1)) + 0.05
    function contrast(color) {
      var ink = Qt.color(color)
      var light = (luminance(ink) + 0.05) * ink.a + behind * (1 - ink.a)
      return Math.max(light, behind) / Math.min(light, behind)
    }
    return colors.reduce(function(best, color) { return contrast(color) > contrast(best) ? color : best })
  }

  function clampAlpha(value) {
    return clamp(value, 0, 1)
  }

  function wheelSteps(accumulator, delta) {
    // Some mouse/compositor combinations scale a single notch well beyond
    // Qt's conventional 120 units. Keep one event to one step while still
    // accumulating the smaller deltas emitted by touchpads.
    delta = Math.max(-120, Math.min(120, delta))
    if (accumulator * delta < 0) accumulator = 0
    var total = accumulator + delta
    var steps = total < 0 ? Math.ceil(total / 120) : Math.floor(total / 120)
    return { steps: steps, remainder: total - steps * 120 }
  }

  function clampContentY(flick, y) {
    var bottom = flick.originY + Math.max(0, flick.contentHeight - flick.height)
    flick.contentY = Math.max(flick.originY, Math.min(bottom, y))
  }

  function wheelScroll(flick, event, step) {
    var delta = event.pixelDelta.y * Style.touchpadScrollFactor || event.angleDelta.y / 120 * step
    clampContentY(flick, flick.contentY - delta)
    event.accepted = true
  }

  // The color a share t of the way from a to b, alpha included.
  function mix(a, b, t) {
    return Qt.rgba(a.r + (b.r - a.r) * t, a.g + (b.g - a.g) * t, a.b + (b.b - a.b) * t, a.a + (b.a - a.a) * t)
  }

  // Compose a base color with an opacity. Accepts a color object or a hex
  // string; null/undefined yields transparent black at the requested alpha.
  function alpha(c, opacity) {
    var a = clampAlpha(opacity)
    if (!c) return Qt.rgba(0, 0, 0, a)
    if (typeof c === "string") c = Qt.color(c)
    return Qt.rgba(c.r, c.g, c.b, a)
  }

  // Relative luminance (WCAG) of a Qt color, in 0..1.
  function luminance(color) {
    if (!color) return 0
    function channel(value) {
      var c = Number(value)
      if (!isFinite(c)) return 0
      return c <= 0.03928 ? c / 12.92 : Math.pow((c + 0.055) / 1.055, 2.4)
    }
    return 0.2126 * channel(color.r) + 0.7152 * channel(color.g) + 0.0722 * channel(color.b)
  }

  // file:// URL with each path segment percent-encoded so spaces and
  // special chars in user paths don't break Image.source.
  function fileUrl(path) {
    if (!path) return ""
    return "file://" + String(path).split("/").map(encodeURIComponent).join("/")
  }

  function isVideoPath(path) {
    return /\.(mp4|m4v|mov|webm|mkv|avi)$/i.test(String(path || ""))
  }

  // Single-quote a string for bash. The replace handles embedded single
  // quotes by closing, escaping, and re-opening the literal.
  function shellQuote(value) {
    return "'" + String(value || "").replace(/'/g, "'\\''") + "'"
  }

  function childEnvPrefix() {
    var prefix = [
      "env",
      "-u", "MALLOC_CONF",
      "-u", "QT_NO_XDG_DESKTOP_PORTAL",
      "-u", "OMARCHY_CHILD_QT_QPA_PLATFORMTHEME",
      "-u", "OMARCHY_CHILD_QT_QUICK_BACKEND",
      "-u", "OMARCHY_STARTUP_BACKGROUND",
      "-u", "OMARCHY_STARTUP_COVER_IMAGE"
    ]
    var savedTheme = Quickshell.env("OMARCHY_CHILD_QT_QPA_PLATFORMTHEME")
    if (savedTheme && savedTheme.length > 0) prefix.push("QT_QPA_PLATFORMTHEME=" + savedTheme)
    else prefix.push("-u", "QT_QPA_PLATFORMTHEME")
    var savedBackend = Quickshell.env("OMARCHY_CHILD_QT_QUICK_BACKEND")
    if (savedBackend && savedBackend.length > 0) prefix.push("QT_QUICK_BACKEND=" + savedBackend)
    return prefix
  }

  // Sync a shell-scoped QT_QUICK_BACKEND override against the systemd user
  // session before execing child apps: unset it if absent from the session, or
  // restore the session's exact value (e.g. rhi) if present. Skipped when
  // QT_QUICK_BACKEND is unset or OMARCHY_CHILD_QT_QUICK_BACKEND already restored it.
  function childQtQuickBackendPreamble() {
    var savedBackend = Quickshell.env("OMARCHY_CHILD_QT_QUICK_BACKEND")
    if (savedBackend && savedBackend.length > 0) return ""
    var currentBackend = Quickshell.env("QT_QUICK_BACKEND")
    if (!currentBackend || currentBackend.length === 0) return ""
    return 'if _omarchy_senv=$(systemctl --user show-environment 2>/dev/null); then '
      + '_omarchy_qb=$(sed -n "s/^QT_QUICK_BACKEND=//p" <<<"$_omarchy_senv"); '
      + 'if [ -n "$_omarchy_qb" ]; then export QT_QUICK_BACKEND="$_omarchy_qb"; else unset QT_QUICK_BACKEND; fi; '
      + 'unset _omarchy_senv _omarchy_qb; fi; '
  }

  function execDetached(command) {
    Quickshell.execDetached(childEnvPrefix().concat(["bash", "-lc", childQtQuickBackendPreamble() + command]))
  }

  // Run an argv vector without a shell interpreting it: the constant `exec "$@"`
  // means the args only ever land in positional parameters, which bash expands
  // without re-tokenizing — so untrusted data ($(id), a filename) stays literal.
  // The login shell (-l) keeps the PATH/session env GUI targets (omasnap, omaview,
  // xdg-open) need. Scrub MALLOC_CONF and restore QT_QPA_PLATFORMTHEME / portal
  // settings so shell-only overrides never leak into launched apps. Prefer this
  // over execDetached for anything built from input.
  function execArgv(argv) {
    Quickshell.execDetached(childEnvPrefix().concat(["bash", "-lc", childQtQuickBackendPreamble() + 'exec "$@"', "bash"]).concat(argv))
  }

  // A notification from the shell's own code, handed to the notification
  // service in-process: "low", "normal" (the default) or "critical". The
  // command stands in only when that service isn't running here.
  function notify(summary, body, urgency) {
    var level = urgency || "normal"
    if (IpcRegistry.call("notifications", "notify", [summary, body || "", level]).ran) return
    execArgv(["omarchy-notification-send", "-u", level, summary].concat(body ? [body] : []))
  }

  function isPlainObject(value) {
    return value !== null && typeof value === "object" && !Array.isArray(value)
  }

  function canonicalWidgetId(id) {
    return String(id || "")
  }

  // Best-effort RFC 4648 base64 -> UTF-8 decode. Returns "" on parse failure
  // rather than surfacing garbage downstream.
  function decodeBase64(value) {
    var s = String(value || "").replace(/[\t\n\f\r ]+/g, "")
    if (!s) return ""
    if (s.length % 4 === 1 || (s.indexOf("=") !== -1 && s.length % 4 !== 0)) return ""
    var alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    var bytes = []
    for (var i = 0; i < s.length;) {
      var c0 = alphabet.indexOf(s.charAt(i++))
      var c1 = alphabet.indexOf(s.charAt(i++))
      var p2 = i < s.length ? s.charAt(i++) : "="
      var p3 = i < s.length ? s.charAt(i++) : "="
      var c2 = p2 === "=" ? -1 : alphabet.indexOf(p2)
      var c3 = p3 === "=" ? -1 : alphabet.indexOf(p3)
      if (c0 < 0 || c1 < 0) return ""
      if (p2 === "=") {
        if (p3 !== "=" || i < s.length) return ""
      } else if (c2 < 0) {
        return ""
      } else if (p3 === "=") {
        if (i < s.length) return ""
      } else if (c3 < 0) {
        return ""
      }
      bytes.push((c0 << 2) | (c1 >> 4))
      if (p2 !== "=") bytes.push(((c1 & 0x0F) << 4) | (c2 >> 2))
      if (p3 !== "=") bytes.push(((c2 & 0x03) << 6) | c3)
    }
    var out = ""
    for (var j = 0; j < bytes.length;) {
      var b0 = bytes[j++]
      if (b0 < 0x80) {
        out += String.fromCharCode(b0)
      } else if (b0 >= 0xC2 && b0 <= 0xDF && j < bytes.length && (bytes[j] & 0xC0) === 0x80) {
        out += String.fromCharCode(((b0 & 0x1F) << 6) | (bytes[j++] & 0x3F))
      } else if (b0 >= 0xE0 && b0 <= 0xEF && j + 1 < bytes.length &&
                 (bytes[j] & 0xC0) === 0x80 && (bytes[j + 1] & 0xC0) === 0x80 &&
                 !(b0 === 0xE0 && bytes[j] < 0xA0) && !(b0 === 0xED && bytes[j] >= 0xA0)) {
        out += String.fromCharCode(((b0 & 0x0F) << 12) | ((bytes[j] & 0x3F) << 6) | (bytes[j + 1] & 0x3F))
        j += 2
      } else if (b0 >= 0xF0 && b0 <= 0xF4 && j + 2 < bytes.length &&
                 (bytes[j] & 0xC0) === 0x80 && (bytes[j + 1] & 0xC0) === 0x80 && (bytes[j + 2] & 0xC0) === 0x80 &&
                 !(b0 === 0xF0 && bytes[j] < 0x90) && !(b0 === 0xF4 && bytes[j] >= 0x90)) {
        var cp = (((b0 & 0x07) << 18) | ((bytes[j] & 0x3F) << 12) | ((bytes[j + 1] & 0x3F) << 6) | (bytes[j + 2] & 0x3F)) - 0x10000
        out += String.fromCharCode(0xD800 + (cp >> 10), 0xDC00 + (cp & 0x3FF))
        j += 3
      } else {
        out += "\uFFFD"
      }
    }
    return out
  }

  function cloneJson(value) {
    return JSON.parse(JSON.stringify(value === undefined ? null : value))
  }

  // Parse the last line of a custom-module / indicator process output as
  // waybar-style JSON ({text, class, tooltip, ...}). Falls back to {text: raw}
  // when the output isn't JSON, and {} for empty output.
  function parseModuleJson(raw) {
    var text = String(raw || "").trim()
    if (!text) return {}
    var lines = text.split("\n")
    try {
      return JSON.parse(lines[lines.length - 1])
    } catch (e) {
      return { text: text }
    }
  }

  // Standard Qt text-editing keys shared by every searchable panel's filter:
  //   Backspace       delete previous character
  //   Ctrl+Backspace  delete previous word (Qt DeleteStartOfWord)
  //   Ctrl+U          clear the whole field
  // True only when the event would actually change the text, so an empty
  // filter never swallows the key — panels keep their own empty-filter
  // fallbacks (e.g. menu back-navigation) in later branches.
  // The arrow a horizontal key press means along the reading direction: in a
  // right-to-left layout, mirrored, Left moves forward and Right back. With
  // vim set, h and l count as Left and Right too.
  function readingKey(event, vim) {
    var key = event.key
    if (vim && (key === Qt.Key_H || event.text === "h")) key = Qt.Key_Left
    else if (vim && (key === Qt.Key_L || event.text === "l")) key = Qt.Key_Right
    if (I18n.rightToLeft) {
      if (key === Qt.Key_Left) return Qt.Key_Right
      if (key === Qt.Key_Right) return Qt.Key_Left
    }
    return key
  }

  function editsFilter(event, text) {
    if (!text) return false
    // Alt/Meta-modified sequences belong to other shortcuts — never edit here.
    if (event.modifiers & (Qt.AltModifier | Qt.MetaModifier)) return false
    if (event.key === Qt.Key_U)                     // Ctrl+U only (not Ctrl+Shift+U → Unicode input)
      return event.modifiers === Qt.ControlModifier
    return event.key === Qt.Key_Backspace           // plain, Shift, or Ctrl Backspace
  }

  // New filter text after applying an edit key. Assumes editsFilter(event, text).
  function editedFilter(event, text) {
    if (event.key === Qt.Key_U) return ""                        // Ctrl+U: clear
    if (event.modifiers & Qt.ControlModifier)                    // Ctrl+Backspace: word
      return text.replace(/\s+$/, "").replace(/\S+$/, "")
    return text.slice(0, -1)                                     // Backspace: char
  }

  // Layout normalization shared by bar config consumers
  // so the two never drift. Entries are deep-cloned to decouple from the
  // input config; consumers can mutate without leaking back to shell.json.
  function normalizeLayoutEntry(entry) {
    if (typeof entry === "string") return { id: canonicalWidgetId(entry) }
    if (isPlainObject(entry) && entry.id) {
      var copy = cloneJson(entry)
      copy.id = canonicalWidgetId(copy.id)
      return copy
    }
    return null
  }

  function normalizeLayoutSection(list) {
    if (!Array.isArray(list)) return []
    var out = []
    for (var i = 0; i < list.length; i++) {
      var e = normalizeLayoutEntry(list[i])
      if (e) out.push(e)
    }
    return out
  }

  // The bar's sections in the order they run along it, and tray, drawn
  // inside the tray's drawer. The center box sits in the middle of the bar;
  // centerBegin and centerEnd hang off its two edges.
  readonly property var barSections: ["left", "centerBegin", "center", "centerEnd", "right", "tray"]

  function normalizeLayout(layout) {
    var src = isPlainObject(layout) ? layout : {}
    var out = {}
    for (var i = 0; i < barSections.length; i++)
      out[barSections[i]] = normalizeLayoutSection(src[barSections[i]])
    return out
  }
}
