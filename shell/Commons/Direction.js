// Qt lays out a text by its first letter, so a right-to-left translation that
// starts with a hole or a Latin name ("%1 already exists.") would run from
// left to right, with its parts in the wrong order. An invisible
// right-to-left mark (U+200F) in front of that hole or name keeps it right.

const HEBREW_OR_ARABIC = "\\u0590-\\u08ff\\ufb1d-\\ufdff\\ufe70-\\ufefc"
const HAS_LETTER = new RegExp("[" + HEBREW_OR_ARABIC + "]")
const STARTS_LATIN = new RegExp("^((?:<[^>]*>|[^<%&A-Za-z" + HEBREW_OR_ARABIC + "])*)(?=[%&A-Za-z])")

function marked(text) {
  return HAS_LETTER.test(text) ? text.replace(STARTS_LATIN, "$1\u200f") : text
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
