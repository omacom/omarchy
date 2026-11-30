.pragma library

// The bar builds the agents panel once per monitor, and the shell loads this
// file once for all of them. The oldest copy still standing owns the timed
// refresh, so the next takes over when its monitor goes.
var copies = []

function join(copy) {
  copies.push(copy)
}

function leave(copy) {
  copies = copies.filter(function(other) { return other !== copy })
}

function owns(copy) {
  return copies[0] === copy
}
