// A failed Qt.createComponent is cached for that exact URL. clearComponentCache
// is not on the QML Qt object, so a later load of the same file has to use a
// different URL.

function componentUrl(url, generation) {
  var base = String(url || "")
  var gen = Number(generation) || 0
  if (!base || gen <= 0) return base
  return base + (base.indexOf("?") >= 0 ? "&" : "?") + "omarchyReload=" + gen
}

if (typeof module !== "undefined") module.exports = {
  componentUrl: componentUrl
}
