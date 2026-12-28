import QtQuick

// Instance, not a singleton — instantiated once by shell.qml and injected into
// plugins that need to read or extend the widget catalogue. Relative-path
// singleton imports were creating per-importer instances which prevented the
// shell host from seeing what the bar registered.
QtObject {
  id: registry

  // { widgetId: { component: Component, metadata: var } }
  property var widgets: ({})
  property int revision: 0
  property var _metadataJsonById: ({})

  signal changed()

  function register(id, component, metadata) {
    var key = String(id)
    if (!key) return
    var comp = component || null
    var meta = metadata || ({})
    var metaJson = JSON.stringify(meta)
    var existing = Object.prototype.hasOwnProperty.call(widgets, key) ? widgets[key] : null
    if (existing && existing.component === comp
        && Object.prototype.hasOwnProperty.call(_metadataJsonById, key)
        && _metadataJsonById[key] === metaJson) return
    var next = {}
    for (var k in widgets) {
      if (Object.prototype.hasOwnProperty.call(widgets, k)) next[k] = widgets[k]
    }
    next[key] = { component: comp, metadata: meta }
    _metadataJsonById[key] = metaJson
    widgets = next
    revision++
    changed()
  }

  function registerBatch(entries) {
    if (!entries) return
    var keys = Object.keys(entries)
    if (keys.length === 0) return
    var next = null
    var updated = false
    for (var i = 0; i < keys.length; i++) {
      var key = String(keys[i])
      if (!key) continue
      var item = entries[keys[i]]
      var comp = item.component || null
      var meta = item.metadata || ({})
      var metaJson = JSON.stringify(meta)
      var existing = Object.prototype.hasOwnProperty.call(widgets, key) ? widgets[key] : null
      if (existing && existing.component === comp
          && Object.prototype.hasOwnProperty.call(_metadataJsonById, key)
          && _metadataJsonById[key] === metaJson) continue
      if (!next) {
        next = {}
        for (var k in widgets) {
          if (Object.prototype.hasOwnProperty.call(widgets, k)) next[k] = widgets[k]
        }
      }
      next[key] = { component: comp, metadata: meta }
      _metadataJsonById[key] = metaJson
      updated = true
    }
    if (!updated) return
    widgets = next
    revision++
    changed()
  }

  function unregister(id) {
    var key = String(id)
    if (!Object.prototype.hasOwnProperty.call(widgets, key)) return
    var next = {}
    for (var k in widgets) {
      if (Object.prototype.hasOwnProperty.call(widgets, k) && k !== key) next[k] = widgets[k]
    }
    delete _metadataJsonById[key]
    widgets = next
    revision++
    changed()
  }

  function unregisterBatch(ids) {
    if (!Array.isArray(ids) || ids.length === 0) return
    var remove = Object.create(null)
    var updated = false
    for (var i = 0; i < ids.length; i++) {
      var key = String(ids[i] || "")
      if (!key || !Object.prototype.hasOwnProperty.call(widgets, key)) continue
      remove[key] = true
      updated = true
    }
    if (!updated) return
    var next = {}
    for (var k in widgets) {
      if (!Object.prototype.hasOwnProperty.call(widgets, k)) continue
      if (remove[k]) delete _metadataJsonById[k]
      else next[k] = widgets[k]
    }
    widgets = next
    revision++
    changed()
  }

  function metadataFor(id) {
    var key = String(id)
    var entry = Object.prototype.hasOwnProperty.call(widgets, key) ? widgets[key] : null
    return entry ? entry.metadata : null
  }

  function availableIds() {
    return Object.keys(widgets)
  }

  function has(id) {
    return Object.prototype.hasOwnProperty.call(widgets, String(id))
  }
}
