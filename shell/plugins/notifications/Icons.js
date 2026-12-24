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

// Foot passes the launcher's app id. Hooks can name the agent directly.
// Only a known sender can select one of the Agents panel's bundled marks.
function agentLogo(row, light) {
  if (row.appIcon && row.appIcon !== row.app && row.appIcon !== "utilities-terminal") return ""
  if (String(row.groupKey || "").indexOf("web:") === 0) return ""
  switch (String(row.app || "").toLowerCase()) {
  case "org.omarchy.claude": case "claude": case "claude code":
    return "claude.svg"
  case "org.omarchy.codex": case "codex":
    return light ? "codex-light.svg" : "codex.svg"
  case "org.omarchy.agy": case "agy": case "antigravity": case "antigravity cli":
    return light ? "agy-light.svg" : "agy.svg"
  }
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

// Exact case-insensitive desktop entry Name= match, for apps like Claude or
// Codex whose app name differs from their desktop file ID and StartupWMClass
// (which DesktopEntries.heuristicLookup does not match).
function entryByName(entries, name) {
  var target = String(name || "").trim().toLowerCase()
  if (!target || !entries) return null
  for (var i = 0; i < entries.length; i++) {
    var entry = entries[i]
    if (entry && entry.icon && String(entry.name || "").trim().toLowerCase() === target)
      return entry
  }
  return null
}

// A one-colour icon to tint with the theme's text colour, known by the
// freedesktop -symbolic name, as an image://icon/ name or a file path.
function isSymbolic(source) {
  var text = String(source || "").split("?")[0]
  return /-symbolic$/.test(text) || text.indexOf("/symbolic/") >= 0 || /-symbolic\.[A-Za-z]+$/.test(text)
}
