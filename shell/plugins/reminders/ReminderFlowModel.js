function validMinutes(value) {
  var minutes = String(value || "").trim()
  return /^[0-9]+$/.test(minutes) && Number(minutes) > 0 ? minutes : ""
}

function reminderArgs(minutes, message) {
  var valid = validMinutes(minutes)
  if (!valid) return []

  var args = [valid]
  var text = String(message || "")
  if (text.length > 0) args.push(text)
  return args
}

// The prompt has two parts on one line, minutes then message, and `field`
// says which one takes the typing. Digits fill the minutes; the first other
// character moves on to the message, so "30 Tea ready" types straight through.
function emptyEntry() {
  return { field: "minutes", minutes: "", message: "" }
}

function typed(entry, text) {
  var next = { field: entry.field, minutes: entry.minutes, message: entry.message }

  if (next.field === "minutes") {
    if (/^[0-9]$/.test(text)) {
      next.minutes += text
      return next
    }
    next.field = "message"
    if (text === " ") return next
  }

  next.message += text
  return next
}

// Backspace at the start of the message steps back into the minutes, the way
// it would on the single line the two parts look like.
function erased(entry, edit) {
  var next = { field: entry.field, minutes: entry.minutes, message: entry.message }

  if (next.field === "message") {
    if (next.message) next.message = edit(next.message)
    else next.field = "minutes"
  } else {
    next.minutes = edit(next.minutes)
  }
  return next
}

if (typeof module !== "undefined") {
  module.exports = {
    validMinutes: validMinutes,
    reminderArgs: reminderArgs,
    emptyEntry: emptyEntry,
    typed: typed,
    erased: erased
  }
}
