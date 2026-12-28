// Logical-pixel geometry shared by the renderer and tightly sized windows.
// Keep limits here so a theme cannot request unbounded render targets.
var MAX_LAYERS = 4

function clamp(n, min, max) {
  return Math.max(min, Math.min(max, n))
}

function number(values, key, fallback, min, max) {
  var raw = values[key]
  if (raw === undefined || raw === null || String(raw).trim() === "") return fallback
  var n = Number(raw)
  return isFinite(n) ? clamp(n, min, max) : fallback
}

function splitLayers(raw) {
  var s = String(raw || "")
  var out = []
  var depth = 0
  var start = 0
  for (var i = 0; i < s.length; i++) {
    var ch = s.charAt(i)
    if (ch === "(") depth++
    else if (ch === ")" && depth > 0) depth--
    else if (ch === "," && depth === 0) {
      var part = s.slice(start, i).trim()
      if (part) out.push(part)
      start = i + 1
    }
  }
  var tail = s.slice(start).trim()
  if (tail) out.push(tail)
  return out
}

function tokenizeLayer(raw) {
  var s = String(raw || "")
  var tokens = []
  var cur = ""
  var depth = 0
  for (var i = 0; i < s.length; i++) {
    var ch = s.charAt(i)
    if (ch === "(") { depth++; cur += ch }
    else if (ch === ")") { if (depth > 0) depth--; cur += ch }
    else if (/\s/.test(ch) && depth === 0) {
      if (cur) { tokens.push(cur); cur = "" }
    } else {
      cur += ch
    }
  }
  if (cur) tokens.push(cur)
  return tokens
}

function parseLayer(raw) {
  var tokens = tokenizeLayer(raw)
  if (tokens.length < 4) return null
  var inset = false
  if (tokens[0].toLowerCase() === "inset") {
    inset = true
    tokens.shift()
  } else if (tokens[tokens.length - 1].toLowerCase() === "inset") {
    inset = true
    tokens.pop()
  }
  if (tokens.length !== 4 && tokens.length !== 5) return null
  var offsetX = Number(tokens[0])
  var offsetY = Number(tokens[1])
  var blur = Number(tokens[2])
  var hasSpread = tokens.length === 5
  var spread = hasSpread ? Number(tokens[3]) : 0
  var rawColor = hasSpread ? tokens[4] : tokens[3]
  if (!isFinite(offsetX) || !isFinite(offsetY) || !isFinite(blur) || !isFinite(spread) || !rawColor) return null
  return {
    inset: inset,
    offsetX: clamp(offsetX, -128, 128),
    offsetY: clamp(offsetY, -128, 128),
    blur: clamp(blur, 0, 128),
    spread: clamp(spread, -64, 64),
    rawColor: rawColor,
  }
}

function parseLayers(raw) {
  var parts = splitLayers(raw)
  var layers = []
  for (var i = 0; i < parts.length && layers.length < MAX_LAYERS; i++) {
    var layer = parseLayer(parts[i])
    if (layer) layers.push(layer)
  }
  return layers
}

function layerEnvelope(layer) {
  // RectangularShadow extends by blur + spread. Round outwards, including
  // one antialiasing pixel, so fractional offsets never lose an edge.
  var extent = Math.max(0, layer.blur + layer.spread) + 1
  return {
    left: Math.ceil(Math.max(0, extent - layer.offsetX)),
    right: Math.ceil(Math.max(0, extent + layer.offsetX)),
    top: Math.ceil(Math.max(0, extent - layer.offsetY)),
    bottom: Math.ceil(Math.max(0, extent + layer.offsetY)),
  }
}

function envelope(outerLayers) {
  var left = 0, right = 0, top = 0, bottom = 0
  for (var i = 0; i < outerLayers.length; i++) {
    var box = layerEnvelope(outerLayers[i])
    if (box.left > left) left = box.left
    if (box.right > right) right = box.right
    if (box.top > top) top = box.top
    if (box.bottom > bottom) bottom = box.bottom
  }
  return { left: left, right: right, top: top, bottom: bottom }
}

function emptySpec() {
  return {
    enabled: false,
    layers: [],
    outerLayers: [],
    insetLayers: [],
    alpha: 0,
    blur: 0,
    spread: 0,
    offsetX: 0,
    offsetY: 0,
    left: 0,
    right: 0,
    top: 0,
    bottom: 0,
  }
}

function buildFromLayers(layers) {
  var outerLayers = []
  var insetLayers = []
  for (var i = 0; i < layers.length; i++) {
    if (layers[i].inset) insetLayers.push(layers[i])
    else outerLayers.push(layers[i])
  }
  var enabled = layers.length > 0
  var env = enabled ? envelope(outerLayers) : { left: 0, right: 0, top: 0, bottom: 0 }
  var primary = outerLayers.length > 0 ? outerLayers[0] : (insetLayers.length > 0 ? insetLayers[0] : null)
  return {
    enabled: enabled,
    layers: layers,
    outerLayers: outerLayers,
    insetLayers: insetLayers,
    alpha: primary ? (primary.alpha !== undefined ? primary.alpha : 1) : 0,
    blur: primary ? primary.blur : 0,
    spread: primary ? primary.spread : 0,
    offsetX: primary ? primary.offsetX : 0,
    offsetY: primary ? primary.offsetY : 0,
    left: env.left,
    right: env.right,
    top: env.top,
    bottom: env.bottom,
  }
}

function tokenSpec(values, section, key) {
  if (!section || !key || !values) return emptySpec()
  var raw = values[section + "." + key]
  if (raw === undefined || raw === null || String(raw).trim() === "") return emptySpec()
  return buildFromLayers(parseLayers(raw))
}

function spec(values, section) {
  if (!section || !values) return emptySpec()
  var multiRaw = values[section + ".shadows"]
  if (multiRaw !== undefined && multiRaw !== null && String(multiRaw).trim() !== "") {
    return buildFromLayers(parseLayers(multiRaw))
  }

  var prefix = section + ".shadow-"
  var alpha = number(values, prefix + "alpha", 0, 0, 1)
  var blur = number(values, prefix + "blur", 24, 0, 128)
  var spread = number(values, prefix + "spread", 0, -64, 64)
  var offsetX = number(values, prefix + "offset-x", 0, -128, 128)
  var offsetY = number(values, prefix + "offset-y", 6, -128, 128)
  var enabled = alpha > 0
  var layers = enabled ? [{
    inset: false,
    offsetX: offsetX,
    offsetY: offsetY,
    blur: blur,
    spread: spread,
    alpha: alpha,
    rawColor: values[prefix + "color"] || "#000000",
    legacy: true,
  }] : []
  var env = enabled ? envelope(layers) : { left: 0, right: 0, top: 0, bottom: 0 }
  return {
    enabled: enabled,
    layers: layers,
    outerLayers: layers,
    insetLayers: [],
    alpha: alpha,
    blur: blur,
    spread: spread,
    offsetX: offsetX,
    offsetY: offsetY,
    left: env.left,
    right: env.right,
    top: env.top,
    bottom: env.bottom,
  }
}

if (typeof module !== "undefined") {
  module.exports = {
    number: number,
    parseLayer: parseLayer,
    parseLayers: parseLayers,
    envelope: envelope,
    emptySpec: emptySpec,
    tokenSpec: tokenSpec,
    spec: spec,
  }
}
