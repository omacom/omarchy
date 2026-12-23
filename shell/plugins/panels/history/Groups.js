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
    result.push({ name: name, count: messages.length, folded: folded })
    if (!folded)
      for (var message of messages) result.push({ name: name, entry: message })
  })
  return result
}
