.pragma library

// Symbols from the Nerd Font, and the logo from Omarchy's own.
var ICONS = {
  Super: "\ue900",
  Shift: String.fromCodePoint(0xf0636),
  Return: String.fromCodePoint(0xf0311),
  Tab: String.fromCodePoint(0xf0312),
  Backspace: String.fromCodePoint(0xf006e),
  Space: String.fromCodePoint(0xf1050)
}

// XKB's names for the keys that are known by something else.
var NAMES = {
  left: "←", right: "→", up: "↑", down: "↓", escape: "Esc", prior: "Page Up", next: "Page Down",
  minus: "-", equal: "=", comma: ",", period: ".", slash: "/", backslash: "\\", semicolon: ";", apostrophe: "'",
  grave: "`", bracketleft: "[", bracketright: "]", less: "<", plus: "+", numbersign: "#",
  ae: "Æ", oslash: "Ø", aring: "Å", adiaeresis: "Ä", odiaeresis: "Ö", udiaeresis: "Ü", ssharp: "ß", eacute: "É", egrave: "È", agrave: "À", ccedilla: "Ç", ntilde: "Ñ"
}

function label(key) {
  return NAMES[key.toLowerCase()] || key.charAt(0).toUpperCase() + key.slice(1).replace(/_/g, " ")
}

function icon(label) {
  return ICONS[label] || ""
}
