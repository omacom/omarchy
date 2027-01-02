// Which themes to show, and in what order.

function visible(themes, search, mode, sort, superOnly) {
  var words = search.toLowerCase().split(/\s+/).filter(Boolean)

  return themes.filter(function(theme) {
    return (!superOnly || theme.supertheme === true)
      && (mode === "all" || theme.mode === mode || (Array.isArray(theme.modes) && theme.modes.indexOf(mode) !== -1))
      && words.every(function(word) { return theme.words.indexOf(word) !== -1 })
  }).sort(function(a, b) {
    return (sort === "newest" && b.added.localeCompare(a.added))
      || (sort === "trending" && b.recent - a.recent)
      || b.stars - a.stars
      || a.title.localeCompare(b.title)
  })
}

if (typeof module !== "undefined") module.exports = { visible: visible }
