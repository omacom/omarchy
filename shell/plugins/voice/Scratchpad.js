// Don't recycle generated IDs. A late follow-up could otherwise edit a different note.
var nextId = 1

// Work on a copy so a bad edit can't erase a good mark.
function edit(items, request, screens, focused) {
  if (!request || typeof request !== "object" || Array.isArray(request)) throw Error("Expected an object")
  var {action, id} = request
  if (action === "clear") {
    if (Object.keys(request).length !== 1) throw Error("Use delete to remove one id")
    return []
  }
  var creating = action === "create"
  if (creating && id === undefined) {
    do { id = "mark" + nextId++ } while (items.some(item => item.id === id))
  }
  if (typeof id !== "string" || !/^[a-zA-Z0-9_-]{1,48}$/.test(id)) throw Error("Expected a short id")
  var index = items.findIndex(item => item.id === id)
  if (creating && index >= 0) throw Error("ID already exists")
  if (creating && items.length >= 64) throw Error("Scratchpad full")
  if (!creating && index < 0) throw Error("Unknown id")
  if (action === "delete") return items.filter(item => item.id !== id)

  var item = creating ? {id, type: request.type, screen: focused, x: 0.1, y: 0.1} : Object.assign({}, items[index])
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
    if (!fields.includes(key)) throw Error("Unexpected field: " + key)
    item[key] = request[key]
  }
  if (!screens.includes(item.screen)) throw Error("Unknown screen")
  if (item.color !== undefined && (typeof item.color !== "string" ||
      !/^(accent|foreground|red|green|blue|yellow|cyan|magenta|#[\da-fA-F]{6})$/.test(item.color))) throw Error("Invalid color")

  function fraction(n) { return Number.isFinite(n) && n >= 0 && n <= 1 }
  if (!fraction(item.x) || !fraction(item.y)) throw Error("Use x and y from 0 to 1")
  if (label) {
    if (typeof item.text !== "string" || !item.text.trim() || item.text.length > 4096) throw Error("Expected 1 to 4096 characters")
    if (creating && item.size === undefined) item.size = 22
    if (!Number.isInteger(item.size) || item.size < 12 || item.size > 96) throw Error("Use a size from 12 to 96")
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

if (typeof module !== "undefined") module.exports = { edit }
