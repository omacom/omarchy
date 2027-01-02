// Don't recycle generated IDs. A late follow-up could otherwise edit a different note.
var nextId = 1

var keywords = ("as async await bool break case catch class const continue def else elif enum export false False float " +
  "fn for from func function if import in int let local new None null return static struct switch throw true True " +
  "try var void while with yield align allowzero anyerror anyopaque anytype asm callconv comptime comptime_int " +
  "comptime_float defer errdefer type " +
  "error extern inline isize linksection noalias noinline noreturn opaque orelse packed pub resume suspend test " +
  "threadlocal undefined union unreachable usize usingnamespace volatile").split(" ")

// Only our own color spans and line breaks reach StyledText. Keep the original for edits and copies.
function highlight(code, colors) {
  var escaped = code.replace(/&/g, "&amp;").replace(/</g, "&lt;").replace(/>/g, "&gt;")
    .replace(/\t/g, "    ").replace(/ /g, "&nbsp;")
  var tokens = /(\/\/[^\n]*|#[^\n]*|\/\*[\s\S]*?\*\/)|("(?:\\.|[^"\\\n])*"|'(?:\\.|[^'\\\n])*'|\\\\[^\n]*)|(\b(?:0x[\da-fA-F]+|\d+(?:\.\d+)?)\b)|(@?\b\w+\b)/g
  return escaped.replace(tokens, function(token, comment, string, number, word) {
    if (word && !keywords.includes(word) && !/^(@\w+|[iuf]\d+)$/.test(word)) return word
    var color = comment ? colors.accent : string ? colors.cyan : number ? colors.warning : colors.magenta
    return '<font color="' + color + '">' + token + '</font>'
  }).replace(/\r?\n/g, "<br>")
}

// Workspaces can move between monitors. Only expose marks on visible workspaces.
function list(items, screens) {
  var result = []
  for (var item of items) {
    var screen = screens.find(s => s.workspace === item.workspace)
    if (!screen) continue
    var summary = Object.assign({screen: screen.name}, item)
    if (item.text !== undefined) {
      summary.lines = item.text.split("\n").length
      delete summary.text
    }
    result.push(summary)
  }
  return result
}

// A card near an edge slides back onto the screen. Use its visible bounds, not its anchor.
function fitNote(items, note, request, screen, measure) {
  function bounds(item) {
    var {width, height} = measure(item, screen)
    var x = Math.min(item.x * screen.width, screen.width - width)
    var y = Math.min(item.y * screen.height, screen.height - height)
    return {x, y, width, height}
  }
  var card = bounds(note)
  if (card.height > screen.height) throw Error("Note does not fit. Use fewer lines or a smaller font.")
  if (request.action !== "create" || (request.x !== undefined && request.y !== undefined)) return

  // Try the usual spot first, then stack below earlier cards or start another column.
  var used = items.filter(i => i.workspace === note.workspace && i.text).map(bounds)
  if (!used.length) return
  var gap = 12
  var xs = [card.x], ys = [card.y]
  if (request.x === undefined) xs = xs.concat(used.map(r => r.x + r.width + gap), 0)
  if (request.y === undefined) ys = ys.concat(used.map(r => r.y + r.height + gap), 0)
  for (var x of xs) {
    for (var y of ys) {
      if (x + card.width > screen.width || y + card.height > screen.height) continue
      if (used.some(r => x < r.x + r.width + gap && x + card.width + gap > r.x &&
                         y < r.y + r.height + gap && y + card.height + gap > r.y)) continue
      if (request.x === undefined) note.x = x / screen.width
      if (request.y === undefined) note.y = y / screen.height
      return
    }
  }
  throw Error("No room for another note. Move or remove a note first.")
}

// Work on a copy so a bad edit can't erase a good mark.
function edit(items, request, screens, focused, measure) {
  if (!request || typeof request !== "object" || Array.isArray(request)) throw Error("Expected an object")
  var {action, id} = request
  if (action === "clear") {
    if (Object.keys(request).length !== 1) throw Error("Use delete to remove one id")
    var current = screens.find(s => s.name === focused)
    if (!current) throw Error("No focused workspace")
    return items.filter(item => item.workspace !== current.workspace)
  }
  var creating = action === "create"
  if (creating && id === undefined) {
    do { id = "mark" + nextId++ } while (items.some(item => item.id === id))
  }
  if (typeof id !== "string" || !/^[a-zA-Z0-9_-]{1,48}$/.test(id)) throw Error("Expected a short id")
  var index = items.findIndex(item => item.id === id)
  if (creating && index >= 0) throw Error("ID already exists")
  if (creating && items.length >= 64) throw Error("Scratchpad full")
  if (!creating && (index < 0 || !screens.some(s => s.workspace === items[index].workspace))) throw Error("Unknown id")
  if (action === "delete") return items.filter(item => item.id !== id)

  var item = creating ? {id, type: request.type, x: 0.1, y: 0.1} : Object.assign({}, items[index])
  var label = ["text", "code"].includes(item.type)
  var arrow = item.type === "arrow"
  if (!label && !arrow && !["rectangle", "ellipse", "highlight"].includes(item.type)) throw Error("Unknown type")

  var position = ["screen", "x", "y"]
  var style = label ? ["color", "size"] : ["color"]
  var content = label ? ["text"] : arrow ? ["x2", "y2"] : ["width", "height"]
  var fields = position.concat(style, content)
  if (action === "style") fields = style
  else if (action === "move") fields = position
  else if (!creating && action !== "update") throw Error("Unknown action")
  var changes = Object.keys(request).filter(key => key !== "action" && key !== "id" && key !== "type")
  if (!creating && (!changes.length || (request.type !== undefined && request.type !== item.type))) throw Error("Expected an edit of the same type")
  for (var key of changes) {
    if (key === "line" && label && action === "update") continue
    if (!fields.includes(key)) throw Error("Unexpected field: " + key)
    if (key !== "screen") item[key] = request[key]
  }
  if (creating || request.screen !== undefined) {
    var screen = screens.find(s => s.name === (request.screen === undefined ? focused : request.screen))
    if (!screen) throw Error("Unknown screen")
    item.workspace = screen.workspace
  }
  if (item.color !== undefined && (typeof item.color !== "string" ||
      !/^(accent|foreground|red|green|blue|yellow|cyan|magenta|#[\da-fA-F]{6})$/.test(item.color))) throw Error("Invalid color")

  function fraction(n) { return Number.isFinite(n) && n >= 0 && n <= 1 }
  if (!fraction(item.x) || !fraction(item.y)) throw Error("Use x and y from 0 to 1")
  if (label) {
    // Replace one line without sending the rest of the note back to the agent.
    if (request.line !== undefined) {
      var lines = items[index].text.split("\n")
      var line = request.line - 1
      if (!Number.isInteger(request.line) || line < 0 || line >= lines.length ||
          typeof request.text !== "string" || /[\r\n]/.test(request.text)) throw Error("Expected one replacement line")
      lines[line] = request.text + (lines[line].endsWith("\r") ? "\r" : "")
      item.text = lines.join("\n")
    }
    if (typeof item.text !== "string" || !item.text.trim() || item.text.length > 4096) throw Error("Expected 1 to 4096 characters")
    if (creating && item.size === undefined) item.size = 22
    if (!Number.isInteger(item.size) || item.size < 12 || item.size > 96) throw Error("Use a size from 12 to 96")
    fitNote(items, item, request, screens.find(s => s.workspace === item.workspace), measure)
  } else if (arrow) {
    if (action === "move") {
      item.x2 += item.x - items[index].x
      item.y2 += item.y - items[index].y
    }
    if (!fraction(item.x2) || !fraction(item.y2) || (item.x === item.x2 && item.y === item.y2)) throw Error("Invalid arrow tip")
  } else if (!fraction(item.width) || !fraction(item.height) || !item.width || !item.height ||
             item.x + item.width > 1 || item.y + item.height > 1) {
    throw Error("Expected a box within the screen")
  }
  var next = items.slice()
  next[creating ? items.length : index] = item
  return next
}

if (typeof module !== "undefined") module.exports = { edit, list, highlight }
