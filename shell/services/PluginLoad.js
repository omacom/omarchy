// A failed Qt.createComponent is cached for that exact URL. clearComponentCache
// is not on the QML Qt object, so a later load of the same file has to use a
// different URL.

function componentUrl(url, generation) {
  var base = String(url || "")
  var gen = Number(generation) || 0
  if (!base || gen <= 0) return base
  return base + (base.indexOf("?") >= 0 ? "&" : "?") + "omarchyReload=" + gen
}

function nextServiceGeneration(generations, key) {
  var next = ({})
  var source = generations || ({})
  for (var name in source) next[name] = source[name]
  next[key] = (Number(next[key]) || 0) + 1
  return next
}

if (typeof module !== "undefined") module.exports = {
  componentUrl: componentUrl,
  nextServiceGeneration: nextServiceGeneration
}
