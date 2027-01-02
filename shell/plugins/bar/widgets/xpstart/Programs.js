// The six launcher shortcuts remain available in All Programs when displaced
// from the Start menu by recently launched applications.
const shortcuts = ["player", "remote", "folder", "calculator", "notepad", "terminal"]
const groups = [
  ["accessories", "Utility"],
  ["development", "Development"],
  ["education", "Education", "Science"],
  ["games", "Game"],
  ["graphics", "Graphics"],
  ["internet", "Network"],
  ["multimedia", "AudioVideo", "Audio", "Video"],
  ["office", "Office"],
  ["settings", "Settings"],
  ["system", "System"],
  ["other"]
]

function catalog(rows) {
  const apps = {}
  const folders = groups.map(group => ({ key: group[0], children: [] }))
  for (const row of rows) {
    const entry = row.entry
    if (!entry || !entry.id) continue
    const key = "app:" + entry.id
    const categories = entry.categories || []
    const index = groups.findIndex(group => group.slice(1).some(category => categories.indexOf(category) >= 0))
    apps[key] = entry
    folders[index < 0 ? folders.length - 1 : index].children.push(key)
  }
  return { apps, folders: folders.filter(folder => folder.children.length) }
}

// Ignore stale IDs after uninstalls or edits to Omarchy's hidden app list.
// Never treat file contents as commands.
function history(raw, apps) {
  try {
    const ids = JSON.parse(raw || "[]")
    if (Array.isArray(ids)) return ids.filter(key => typeof key === "string" &&
      (shortcuts.includes(key) || (key.startsWith("app:") && !!apps[key]))).slice(0, 6)
  } catch (error) {}
  return []
}

function shortcut(app) {
  const name = String(app.id).toLowerCase().replace(/\.desktop$/, "")
  return ({ omacalc: "calculator", plain: "notepad", foot: "terminal", folio: "folder",
    gliff: "remote", omaview: "player" })[name]
}

function recent(ids, apps) {
  const rows = []
  const used = new Set()
  for (const key of ids.concat(shortcuts)) {
    const entry = apps[key]
    // A launcher for the default file manager or calculator should not
    // appear twice alongside its built-in shortcut.
    const art = entry && shortcut(entry)
    const slot = shortcuts.includes(art) ? art : key
    if (!used.has(slot)) {
      used.add(slot)
      rows.push(key)
    }
    if (rows.length === 6) break
  }
  return rows
}

if (typeof module !== "undefined") module.exports = { catalog, history, recent }
