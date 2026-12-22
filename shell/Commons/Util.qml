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
      + '_omarchy_qb=$(printf "%s\\n" "$_omarchy_senv" | sed -n "s/^QT_QUICK_BACKEND=//p" | head -n1); '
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
  // service in-process: "low" (the default), "normal" or "critical". The
  // command stands in only when that service isn't running here.
  function notify(summary, body, urgency) {
    var level = urgency || "low"
    if (IpcRegistry.call("notifications", "notify", [summary, body || "", level]).ran) return
    execArgv(["omarchy-notification-send", "-u", level, summary].concat(body ? [body] : []))
  }

  function isPlainObject(value) {
    return value !== null && typeof value === "object" && !Array.isArray(value)
  }

  function canonicalWidgetId(id) {
    return String(id || "")
  }

  // Best-effort base64 decode. Returns "" on parse failure rather than
  // surfacing garbage downstream.
  function decodeBase64(value) {
    var s = String(value || "")
    if (!s) return ""
    try { return Qt.atob(s) } catch (e) { return "" }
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
