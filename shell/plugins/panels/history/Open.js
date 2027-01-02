.pragma library

// A PID in yesterday's archive may belong to someone else by now. Match
// the app's name or desktop identity, never an icon or a window title.
function identity(value) {
  return String(value || "").trim().toLowerCase().replace(/[\s_-]+/g, "")
}

function target(app, applications, windows) {
  var name = identity(app)
  if (!name) return null
  var desktop = applications.find(function(entry) {
    return identity(entry.id) === name || identity(entry.name) === name || identity(entry.startupClass) === name
  })
  var names = [name, identity(desktop?.id), identity(desktop?.startupClass)]
  var best = null
  for (var win of windows) {
    var id = identity(win?.["class"])
    if (!id || names.indexOf(id) < 0 || !/^0x[0-9a-f]+$/i.test(win.address)) continue
    if (!best || (win.focusHistoryID ?? 9999) < (best.focusHistoryID ?? 9999)) best = win
  }
  if (!best && !desktop) return null
  return {
    address: best?.address || "",
    desktopId: desktop?.id || "",
    acceptsUrl: /(?:^|\s)%[uU](?:\s|$)/.test(desktop?.execString || "")
  }
}
