// name is the BlueZ alias, deviceName the device's own; an alias that is no name
// must not hide a device that has one.
function deviceLabel(device) {
  if (!device) return ""
  var alias = String(device.name || "").trim()
  if (isHumanLabel(alias)) return alias
  return String(device.deviceName || alias).trim()
}

function toArray(values) {
  if (!values) return []
  if (Array.isArray(values)) return values.slice()

  var length = Number(values.length || 0)
  if (!isFinite(length) || length <= 0) return []

  var list = []
  for (var i = 0; i < length; i++) list.push(values[i])
  return list
}

function isUuidLike(value) {
  var text = String(value || "").trim()
  if (text === "") return false
  return /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(text)
    || /^[0-9a-f]{32}$/i.test(text)
    || /^0x[0-9a-f]{4,32}$/i.test(text)
    || /^0000[0-9a-f]{4}-0000-1000-8000-00805f9b34fb$/i.test(text)
}

function isAddressLike(value) {
  var text = String(value || "").trim()
  return /^([0-9a-f]{2}[:-]){5}[0-9a-f]{2}$/i.test(text)
}

function normalizedAddress(value) {
  return String(value || "").trim().toLowerCase().replace(/[^0-9a-f]/g, "")
}

function isHumanLabel(value) {
  var text = String(value || "").trim()
  return text !== "" && !isUuidLike(text) && !isAddressLike(text)
}

function hasHumanName(device) {
  return isHumanLabel(deviceLabel(device))
}

function nodeProps(node) {
  return node && node.ready && node.properties ? node.properties : {}
}

function nodeText(node) {
  var props = nodeProps(node)
  return [
    node ? node.name : "",
    node ? node.description : "",
    node ? node.nickname : "",
    node ? node.nick : "",
    props["node.name"],
    props["node.description"],
    props["node.nick"],
    props["device.name"],
    props["device.description"],
    props["device.product.name"],
    props["device.alias"],
    props["device.string"],
    props["api.bluez5.address"],
    props["bluez5.address"],
    props["media.name"]
  ].join(" ").toLowerCase()
}

function isAudioSink(node) {
  return !!node && node.isSink && !node.isStream
}

function bluetoothSinkMatchesAddress(node, device) {
  if (!isAudioSink(node) || !device) return false
  var address = normalizedAddress(device.address)
  return address !== "" && normalizedAddress(nodeText(node)).indexOf(address) !== -1
}

function bluetoothSinkMatchesLabel(node, device) {
  if (!isAudioSink(node) || !device) return false
  var label = deviceLabel(device).toLowerCase()
  return label !== "" && nodeText(node).indexOf(label) !== -1
}

function bluetoothSinkMatchesDevice(node, device) {
  return bluetoothSinkMatchesAddress(node, device) || bluetoothSinkMatchesLabel(node, device)
}

// The alias is the user's word, and "Headphones" can name a built-in sink too,
// so the label counts only when no sink carries the device's address.
function bluetoothSinkFor(sinks, device) {
  var list = toArray(sinks)
  for (var i = 0; i < list.length; i++) {
    if (bluetoothSinkMatchesAddress(list[i], device)) return list[i]
  }
  for (var j = 0; j < list.length; j++) {
    if (bluetoothSinkMatchesLabel(list[j], device)) return list[j]
  }
  return null
}

function sortedByLabel(devices) {
  var list = toArray(devices)
  list.sort(function(a, b) { return deviceLabel(a).localeCompare(deviceLabel(b)) })
  return list
}

// Primitives-only projection of a BlueZ device for list-model rows. Holding
// the Device QObject in model data puts a live wrapper into every delegate's
// var property, and BlueZ churn (discovery timeouts, unpair) can destroy the
// object while a delegate is still incubating, which segfaults quickshell.
// Actions resolve the backend object via Panel.deviceFor().
function deviceRow(d) {
  if (!d) return null
  return {
    address: d.address || "",
    name: d.name || "",
    deviceName: d.deviceName || "",
    connected: !!d.connected,
    state: d.state !== undefined ? d.state : -1,
    batteryAvailable: !!d.batteryAvailable,
    battery: d.battery !== undefined ? d.battery : 0,
    pairing: !!d.pairing
  }
}

function deviceLists(devices) {
  var values = toArray(devices)
  var connected = []
  var known = []
  var discovered = []

  var unique = new Map()
  for (var i = 0; i < values.length; i++) {
    var d = values[i]
    if (!d || !hasHumanName(d)) continue
    var key = rowKey(d) || d
    var priority = d.connected ? 2 : d.paired || d.bonded || d.trusted ? 1 : 0
    var previous = unique.get(key)
    if (!previous || priority > previous.priority) unique.set(key, { device: d, priority: priority })
  }

  unique.forEach(function (entry) {
    if (entry.priority === 2) connected.push(entry.device)
    else if (entry.priority === 1) known.push(entry.device)
    else discovered.push(entry.device)
  })

  return {
    connected: sortedByLabel(connected),
    known: sortedByLabel(known),
    discovered: sortedByLabel(discovered)
  }
}

// A name is a display group, not a device identity. Keep every address
// selectable when the group is expanded.
function discoveryRows(devices, expanded, selectedKey) {
  var groups = new Map()
  for (var i = 0; i < devices.length; i++) {
    var row = deviceRow(devices[i])
    var label = deviceLabel(row)
    if (!groups.has(label)) groups.set(label, [])
    groups.get(label).push(row)
  }

  var rows = []
  groups.forEach(function (members, label) {
    var key = "group:" + label
    if (members.length === 1 && !expanded[key] && selectedKey !== key) {
      rows.push(members[0])
      return
    }

    var open = !!expanded[key] || members.some(function (row) { return rowKey(row) === selectedKey })
    rows.push({ name: label, groupKey: key, groupCount: members.length, expanded: open })
    if (open) {
      members.sort(function (a, b) { return a.address.localeCompare(b.address) })
      members.forEach(function (row) {
        row.showAddress = true
        rows.push(row)
      })
    }
  })
  return rows
}

function rowKey(row) {
  return row ? (row.groupKey || String(row.address || "").toLowerCase()) : ""
}

function cloneMap(map) {
  var next = ({})
  for (var key in map || {}) next[key] = map[key]
  return next
}

function pendingAction(actions, address) {
  return address && actions && actions[address] ? actions[address] : ""
}

function withPendingAction(actions, address, action) {
  var next = cloneMap(actions)
  if (!address) return next
  if (action) next[address] = action
  else delete next[address]
  return next
}

function visibleSections(lists, discovering) {
  var sections = []
  if (lists && lists.connected && lists.connected.length > 0) sections.push("connected")
  if (lists && lists.known && lists.known.length > 0) sections.push("known")
  if (discovering && lists && lists.discovered && lists.discovered.length > 0) sections.push("discovered")
  return sections
}

function sectionDevices(lists, section) {
  if (!lists) return []
  if (section === "connected") return lists.connected || []
  if (section === "known") return lists.known || []
  if (section === "discovered") return lists.discovered || []
  return []
}

if (typeof module !== "undefined") {
  module.exports = {
    deviceLabel: deviceLabel,
    toArray: toArray,
    isUuidLike: isUuidLike,
    isAddressLike: isAddressLike,
    normalizedAddress: normalizedAddress,
    isHumanLabel: isHumanLabel,
    hasHumanName: hasHumanName,
    nodeProps: nodeProps,
    nodeText: nodeText,
    bluetoothSinkMatchesDevice: bluetoothSinkMatchesDevice,
    bluetoothSinkFor: bluetoothSinkFor,
    sortedByLabel: sortedByLabel,
    deviceRow: deviceRow,
    deviceLists: deviceLists,
    discoveryRows: discoveryRows,
    rowKey: rowKey,
    cloneMap: cloneMap,
    pendingAction: pendingAction,
    withPendingAction: withPendingAction,
    visibleSections: visibleSections,
    sectionDevices: sectionDevices
  }
}
