pragma Singleton
import QtQuick
import qs.Commons as Commons
import "ShadowGeometry.js" as Geometry

// Read the merged dictionary in the binding, so both theme IPC and watched
// machine overrides update shadows without restarting the shell.
QtObject {
  function none() {
    var spec = Geometry.emptySpec()
    spec.color = Qt.rgba(0, 0, 0, 0)
    return spec
  }

  function resolveLayerColor(raw, alphaMult, fallbackBlack) {
    // Reuse border color syntax and its cycle-safe role-reference resolver.
    var token = Border.resolveValueRef(raw)
    var compact = token.replace(/\s+/g, "")
    var lower = compact.toLowerCase()
    var resolved = (lower === "muted" && Commons.Color.muted !== undefined)
      ? Commons.Color.muted
      : Border.cssColor(compact, 1)
    try {
      var color = typeof resolved === "string" ? Qt.color(resolved) : resolved
      if (color && color.valid !== false && color.r !== undefined)
        return Qt.rgba(color.r, color.g, color.b, color.a * alphaMult)
    } catch (error) {
      // Invalid theme colors fall back cleanly, never a broken QML binding.
    }
    return fallbackBlack ? Qt.rgba(0, 0, 0, alphaMult) : null
  }

  function finalizeSpec(rawSpec) {
    var layers = []
    var outerLayers = []
    var insetLayers = []
    var rawLayers = rawSpec.layers || []
    for (var i = 0; i < rawLayers.length; i++) {
      var layer = rawLayers[i]
      var alphaMult = layer.legacy ? layer.alpha : 1
      var color = resolveLayerColor(layer.rawColor, alphaMult, !!layer.legacy)
      if (!color || color.a <= 0) continue
      var resolved = {
        inset: !!layer.inset,
        offsetX: layer.offsetX,
        offsetY: layer.offsetY,
        blur: layer.blur,
        spread: layer.spread,
        color: color,
        alpha: color.a,
      }
      layers.push(resolved)
      if (resolved.inset) insetLayers.push(resolved)
      else outerLayers.push(resolved)
    }

    var enabled = layers.length > 0
    var env = enabled ? Geometry.envelope(outerLayers) : { left: 0, right: 0, top: 0, bottom: 0 }
    var primary = outerLayers.length > 0 ? outerLayers[0] : (insetLayers.length > 0 ? insetLayers[0] : null)
    return {
      enabled: enabled,
      layers: layers,
      outerLayers: outerLayers,
      insetLayers: insetLayers,
      color: primary ? primary.color : Qt.rgba(0, 0, 0, rawSpec.alpha || 0),
      alpha: primary ? primary.alpha : (rawSpec.alpha || 0),
      blur: primary ? primary.blur : rawSpec.blur,
      spread: primary ? primary.spread : rawSpec.spread,
      offsetX: primary ? primary.offsetX : rawSpec.offsetX,
      offsetY: primary ? primary.offsetY : rawSpec.offsetY,
      left: env.left,
      right: env.right,
      top: env.top,
      bottom: env.bottom,
    }
  }

  function surfaceSpec(section) {
    return finalizeSpec(Geometry.spec(Commons.Color.shellValues, section))
  }

  function hasToken(section, key) {
    var raw = Commons.Color.shellValues[section + "." + key]
    return raw !== undefined && raw !== null && String(raw).trim() !== ""
  }

  function hasControlToken(key) {
    return hasToken("controls", key) || hasToken("style", key)
  }

  function tokenSpec(section, key) {
    var values = Commons.Color.shellValues
    if (section === "controls" && !hasToken("controls", key) && hasToken("style", key))
      return finalizeSpec(Geometry.tokenSpec(values, "style", key))
    return finalizeSpec(Geometry.tokenSpec(values, section, key))
  }

  function controlShadow(state, bordered, fallbackState) {
    if (state === "normal")
      return bordered && hasControlToken("normal-shadows") ? tokenSpec("controls", "normal-shadows") : none()
    var key = state + "-shadows"
    if (hasControlToken(key)) return tokenSpec("controls", key)
    if (state === "pressed" && fallbackState)
      return controlShadow(fallbackState, bordered)
    if (state === "focus" && hasControlToken("hover-cursor-shadows"))
      return tokenSpec("controls", "hover-cursor-shadows")
    if (bordered && hasControlToken("normal-shadows"))
      return tokenSpec("controls", "normal-shadows")
    return none()
  }

  function fieldShadow(focused) {
    if (focused && hasControlToken("field-focus-shadows"))
      return tokenSpec("controls", "field-focus-shadows")
    if (hasControlToken("field-shadows"))
      return tokenSpec("controls", "field-shadows")
    if (focused && hasControlToken("focus-shadows"))
      return tokenSpec("controls", "focus-shadows")
    return none()
  }
}
