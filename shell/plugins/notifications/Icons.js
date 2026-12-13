// The names a card's icon may go by, best first. Toast.qml looks them up in
// the icon theme and the desktop entries, in the shell like
// the dock does; nothing here touches a file.
.pragma library
.import "Security.js" as Security

// A name as an icon file would spell it: "Google Chrome" -> google-chrome.
function slug(text) {
  return String(text || "").slice(0, 256).toLowerCase()
    .replace(/[^a-z0-9._-]+/g, "-").replace(/^[-.]+|[-.]+$/g, "").slice(0, 100)
}

function unique(names) {
  var out = []
  for (var i = 0; i < names.length; i++)
    if (names[i] && out.indexOf(names[i]) < 0) out.push(names[i])
  return out
}

// app.slack.com -> app.slack.com, slack. The middle label is almost always the
// name of the thing; the site is never fetched, only named.
var SITE_PREFIXES = ["www", "app", "web", "my", "m"]
function siteNames(source) {
  var host = Security.canonicalHostname(String(source || ""))
  if (!host) return []
  var labels = host.split(".").filter(function(label) { return SITE_PREFIXES.indexOf(label) < 0 })
  var names = [host]
  if (labels.length >= 2) names.push(labels[labels.length - 2])
  if (labels.length) names.push(labels[0])
  return unique(names)
}

// Use the panel's theme-aware marks where available. Other agents keep
// their launcher mark, falling back to Herdr when it isn't installed.
function herdrMark(row, light) {
  if (row.app !== "Herdr") return ""
  var match = /^omarchy-agent-([a-z0-9-]+)-logo$/.exec(row.appIcon)
  if (!match) return ""
  var id = match[1] === "cursor-agent" ? "cursor" : match[1]
  if (id === "claude" || id === "qwen") return id + ".svg"
  if (/^(agy|codex|copilot|cursor|devin|grok|hermes|kimi|muse|opencode)$/.test(id))
    return id + (light ? "-light.svg" : ".svg")
  return ""
}

// What to look for, in order. A site comes first and its browser last, and a
// site's names only as exact icon names: a fuzzy desktop-entry match on
// a domain label is how mail.google.com ends up wearing Google Contacts. The
// hint of a browser notification always names the browser, so it waits too.
// An anonymous sender (omarchy-action, notify-send) names no app: looked up,
// omarchy-action resolves to the Omarchy logo, covering the glyph it sent.
function candidates(row) {
  row = row || {}
  var site = String(row.groupKey || "").indexOf("web:") === 0 ? siteNames(row.source) : []
  var appIcon = String(row.appIcon || ""), source = String(row.source || ""), app = String(row.app || "")
  if (app === "omarchy-action" || app === "notify-send") app = source = ""
  var own = [appIcon, source, app]
  var themed = site.length ? site : [appIcon]
  for (var i = 0; i < own.length; i++) themed = themed.concat([own[i], slug(own[i])])
  return {
    themed: unique(themed.map(function(name) { return /^[A-Za-z0-9_][A-Za-z0-9_.-]{0,255}$/.test(name) ? name : "" })),
    entries: unique(site.length ? [appIcon, app] : own)
  }
}

// A one-colour icon to tint with the theme's text colour, known by the
// freedesktop -symbolic name, as an image://icon/ name or a file path.
function isSymbolic(source) {
  var text = String(source || "").split("?")[0]
  return /-symbolic$/.test(text) || text.indexOf("/symbolic/") >= 0 || /-symbolic\.[A-Za-z]+$/.test(text)
}
