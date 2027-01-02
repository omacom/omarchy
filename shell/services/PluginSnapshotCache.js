// Intentionally not `.pragma library`: QML JavaScript imports get a private
// module instance per importing component so each shell host owns its own
// revision-keyed snapshot cache.

var barConfigCache = { revision: -1, source: null, json: "" }
var styledBarConfigCache = { revision: -1, source: null, value: null }
var configCaches = Object.create(null)
var barWidgetCache = { revision: -1, source: null, entries: [], metadataJson: "{}" }
var manifestCache = { revision: -1, byId: Object.create(null) }

function styledBarConfig(revision, rawBar, styler) {
  var source = rawBar || ({})
  if (styledBarConfigCache.revision !== revision || styledBarConfigCache.source !== source || styledBarConfigCache.value === null) {
    var next = typeof styler === "function" ? styler(source) : source
    styledBarConfigCache.revision = revision
    styledBarConfigCache.source = source
    styledBarConfigCache.value = next
  }
  return styledBarConfigCache.value
}

function barConfigJson(revision, barConfig) {
  var source = barConfig || ({})
  if (barConfigCache.revision !== revision || barConfigCache.source !== source || barConfigCache.json === "") {
    barConfigCache.revision = revision
    barConfigCache.source = source
    barConfigCache.json = JSON.stringify(source)
  }
  return barConfigCache.json
}

function publicBarConfig(revision, barConfig) {
  return JSON.parse(barConfigJson(revision, barConfig))
}

function configJson(name, revision, config) {
  var key = String(name || "")
  var source = config || ({})
  var cached = configCaches[key]
  if (!cached || cached.revision !== revision || cached.source !== source || cached.json === "") {
    cached = { revision: revision, source: source, json: JSON.stringify(source) }
    configCaches[key] = cached
  }
  return cached.json
}

function publicConfig(name, revision, config) {
  return JSON.parse(configJson(name, revision, config))
}

function idleConfigJson(revision, idleConfig) {
  return configJson("idle", revision, idleConfig)
}

function publicIdleConfig(revision, idleConfig) {
  return publicConfig("idle", revision, idleConfig)
}

function publicManifestJson(revision, manifest) {
  if (!manifest) return ""
  if (manifestCache.revision !== revision) {
    manifestCache.revision = revision
    manifestCache.byId = Object.create(null)
  }
  var key = String(manifest.id || "")
  var cached = key ? manifestCache.byId[key] : null
  if (cached && cached.source === manifest) return cached.json
  var shallow = ({})
  for (var field in manifest) {
    if (!Object.prototype.hasOwnProperty.call(manifest, field)) continue
    if (field === "__isFirstParty" || field === "__hostCapabilities") continue
    shallow[field] = manifest[field]
  }
  var json = JSON.stringify(shallow)
  if (key) manifestCache.byId[key] = { source: manifest, json: json }
  return json
}

function publicManifest(revision, manifest) {
  if (!manifest) return null
  if (manifest.__isFirstParty) return manifest
  var json = publicManifestJson(revision, manifest)
  return json ? JSON.parse(json) : null
}

function barWidgetSnapshot(revision, widgets) {
  var source = widgets || ({})
  if (barWidgetCache.revision !== revision || barWidgetCache.source !== source) {
    var entries = []
    var metadataMap = ({})
    for (var id in source) {
      var entry = source[id]
      if (!entry) continue
      entries.push({ id: id, component: entry.component })
      metadataMap[id] = entry.metadata || ({})
    }
    barWidgetCache.revision = revision
    barWidgetCache.source = source
    barWidgetCache.entries = entries
    barWidgetCache.metadataJson = entries.length > 0 ? JSON.stringify(metadataMap) : "{}"
  }
  var cachedEntries = barWidgetCache.entries
  if (cachedEntries.length === 0) return ({})
  var metadata = JSON.parse(barWidgetCache.metadataJson)
  var snapshot = ({})
  for (var i = 0; i < cachedEntries.length; i++) {
    var item = cachedEntries[i]
    snapshot[item.id] = {
      component: item.component,
      metadata: metadata[item.id]
    }
  }
  return snapshot
}

function reset() {
  barConfigCache = { revision: -1, source: null, json: "" }
  styledBarConfigCache = { revision: -1, source: null, value: null }
  configCaches = Object.create(null)
  barWidgetCache = { revision: -1, source: null, entries: [], metadataJson: "{}" }
  manifestCache = { revision: -1, byId: Object.create(null) }
}

if (typeof module !== "undefined") {
  module.exports = {
    styledBarConfig: styledBarConfig,
    barConfigJson: barConfigJson,
    publicBarConfig: publicBarConfig,
    configJson: configJson,
    publicConfig: publicConfig,
    idleConfigJson: idleConfigJson,
    publicIdleConfig: publicIdleConfig,
    publicManifestJson: publicManifestJson,
    publicManifest: publicManifest,
    barWidgetSnapshot: barWidgetSnapshot,
    reset: reset
  }
}
