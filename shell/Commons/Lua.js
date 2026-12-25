.pragma library

// Keep monitor names inside a Lua string literal when building a dispatch.
// The plain module lets the Qt test load it without Quickshell.
function quote(value) {
  return "\"" + String(value || "")
    .replace(/\\/g, "\\\\")
    .replace(/"/g, "\\\"")
    .replace(/\n/g, "\\n")
    .replace(/\r/g, "\\r")
    .replace(/\t/g, "\\t")
    .replace(/[\x00-\x1f\x7f]/g, function(character) {
      return "\\" + ("00" + character.charCodeAt(0).toString()).slice(-3)
    }) + "\""
}
