// The time format matching the bar's clock, 12-hour or 24-hour, or "" to go by
// the region when the bar has no clock or it shows no time.
function timeFormat(bar) {
  var layout = bar && bar.layout || {}
  var vertical = bar && (bar.position === "left" || bar.position === "right")
  for (var section in layout) {
    var widgets = Array.isArray(layout[section]) ? layout[section] : []
    for (var i = 0; i < widgets.length; i++) {
      var widget = widgets[i]
      if (!widget || (widget.id || widget) !== "omarchy.clock") continue
      // What is quoted is text, not the time.
      var format = String(widget[vertical ? "verticalFormat" : "format"] || "HH:mm").replace(/'[^']*'?/g, "")
      if (/h/i.test(format)) return /a/i.test(format) ? "h:mm AP" : "HH:mm"
    }
  }
  return ""
}

if (typeof module !== "undefined") module.exports = { timeFormat: timeFormat }
