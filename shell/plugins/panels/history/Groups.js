.pragma library

// The archive is newest first. Keep its order both between apps and within
// each app, regardless of which site sent a browser notification.
function rows(entries, collapsed) {
  var apps = new Map()
  for (var entry of entries) {
    var name = entry.app.trim()
    if (!apps.has(name)) apps.set(name, [])
    apps.get(name).push(entry)
  }

  var result = []
  apps.forEach(function(messages, name) {
    var folded = collapsed.indexOf(name) >= 0
    var sender = messages.find(function(message) {
      return /^[A-Za-z0-9_][A-Za-z0-9_.-]{0,255}$/.test(message.appIcon || "")
    })
    result.push({ name: name, icon: sender ? sender.appIcon : "", count: messages.length, folded: folded })
    if (!folded)
      for (var message of messages) result.push({ name: name, entry: message })
  })
  return result
}
