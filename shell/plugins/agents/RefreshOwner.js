.pragma library

// The bar builds the agents panel once per monitor, and each copy's Main has a
// refresh timer. The shell loads this file once for all of them, so the first
// copy to tick owns the timed refresh and the rest only read its records.
var owner = null
var copies = []

function join(copy) {
  copies.push(copy)
}

// The owner leaving hands the refresh to whichever copy ticks next.
function leave(copy) {
  copies = copies.filter(function(other) { return other !== copy })
  if (owner === copy) owner = null
}

function claim(copy) {
  if (owner === null) owner = copy
  return owner === copy
}

function others(copy) {
  return copies.filter(function(other) { return other !== copy })
}
