// Qt lays out a text by its first letter, so a right-to-left translation that
// starts with a hole or a Latin name ("%1 already exists.") would run from
// left to right, with its parts in the wrong order. An invisible
// right-to-left mark (U+200F) in front of that hole or name keeps it right.
// A left-to-right mark (U+200E) then holds the plus that ends a name such as
// "MV7+" to it.

const HEBREW_OR_ARABIC = "\\u0590-\\u08ff\\ufb1d-\\ufdff\\ufe70-\\ufefc"
const HAS_LETTER = new RegExp("[" + HEBREW_OR_ARABIC + "]")
// Latin, Greek and Cyrillic, spelled out: Qt's engine has no \p{L}.
const LEFT_TO_RIGHT = "A-Za-z\\u00c0-\\u00d6\\u00d8-\\u00f6\\u00f8-\\u02af\\u0370-\\u058f"
const STARTS_LEFT_TO_RIGHT = new RegExp("^((?:<[^>]*>|[^<%&" + LEFT_TO_RIGHT + HEBREW_OR_ARABIC + "])*)(?=[%&" + LEFT_TO_RIGHT + "])")
const NAME_WITH_PLUS = /([A-Za-z0-9]\++)(?=\s|$)/g

function marked(text) {
  if (!HAS_LETTER.test(text) || !STARTS_LEFT_TO_RIGHT.test(text)) return text
  return text.replace(STARTS_LEFT_TO_RIGHT, "$1\u200f").replace(NAME_WITH_PLUS, "$1\u200e")
}

// A catalog with every text marked, its plural forms too.
function markedCatalog(catalog) {
  const out = {}
  for (const key in catalog) {
    const value = catalog[key]
    if (typeof value === "string") out[key] = marked(value)
    else if (value && typeof value === "object") out[key] = markedCatalog(value)
    else out[key] = value
  }
  return out
}

if (typeof module !== "undefined") {
  module.exports = { marked, markedCatalog }
}
