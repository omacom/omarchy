// Which themes to show, and in what order.

function visible(themes, search, mode, sort) {
  var words = search.toLowerCase().split(/\s+/).filter(Boolean)

  return themes.filter(function(theme) {
    return (mode === "all" || theme.mode === mode)
      && words.every(function(word) { return theme.words.indexOf(word) !== -1 })
  }).sort(function(a, b) {
    return (sort === "newest" && b.added.localeCompare(a.added))
      || (sort === "trending" && b.installs - a.installs)
      || b.stars - a.stars
      || a.title.localeCompare(b.title)
  })
}

if (typeof module !== "undefined") module.exports = { visible: visible }
