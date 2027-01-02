.pragma library

// Shared state and serialized job queue across every mounted omarchy.devices
// bar widget (one per monitor). Every monitor reads the same device list, and
// every backend call (scan / detail / set / action) runs on the leader's
// processes one at a time, so monitors never duplicate scans or touch hidraw
// concurrently.
//
// The leader widget implements:
//   execJob(job)  start the backend for `job` (job.args is the argv tail)
// and every registered widget implements:
//   syncFromStore(state)

var listeners = []
var leader = null
var queue = []
var current = null
var serial = 0

var state = {
  devices: [],
  summary: { connected: 0, paired: 0, lowBatteryCount: 0, lowestBattery: null },
  loading: false,
  busy: false,
  error: ""
}

// ---- Helpers --------------------------------------------------------------

function parseJson(text) {
  var s = String(text || "").trim()
  if (s === "") return null
  try {
    return JSON.parse(s)
  } catch (e) {
    return null
  }
}

// First meaningful stderr line only; a Python traceback collapses to its final
// exception line so raw tracebacks never reach the error banner.
function firstLine(text) {
  var lines = String(text || "").split("\n")
  var clean = []
  for (var i = 0; i < lines.length; i++) {
    var l = lines[i].trim()
    if (l !== "") clean.push(l)
  }
  if (clean.length === 0) return ""
  var line = clean[0]
  if (line.indexOf("Traceback") === 0) line = clean[clean.length - 1]
  return line.length > 200 ? line.slice(0, 200) + "…" : line
}

function sameValue(a, b) {
  return JSON.stringify(a) === JSON.stringify(b)
}

function devicesSignature(devices) {
  return JSON.stringify(devices || [])
}

function indexOfDevice(list, id) {
  for (var i = 0; i < list.length; i++) {
    if (list[i] && list[i].id === id) return i
  }
  return -1
}

function indexOfControl(dev, id) {
  var cs = dev && dev.controls
  if (!cs) return -1
  for (var i = 0; i < cs.length; i++) {
    if (cs[i] && cs[i].id === id) return i
  }
  return -1
}

function shallowCopy(o) {
  var c = {}
  for (var k in o) c[k] = o[k]
  return c
}

// Returns { list, found, changed, prev }. Only the touched device and control
// are re-created; every other object keeps its identity.
function withControlValue(list, devId, ctrlId, value) {
  var di = indexOfDevice(list, devId)
  if (di < 0) return { list: list, found: false, changed: false, prev: undefined }
  var dev = list[di]
  var ci = indexOfControl(dev, ctrlId)
  if (ci < 0) return { list: list, found: false, changed: false, prev: undefined }
  var ctrl = dev.controls[ci]
  var prev = ctrl.value
  if (sameValue(prev, value)) return { list: list, found: true, changed: false, prev: prev }
  var nc = shallowCopy(ctrl)
  nc.value = value
  var ncs = dev.controls.slice()
  ncs[ci] = nc
  var nd = shallowCopy(dev)
  nd.controls = ncs
  var nl = list.slice()
  nl[di] = nd
  return { list: nl, found: true, changed: true, prev: prev }
}

// Keep the previous object wherever the new one is identical, so unchanged
// devices and controls never rebuild their delegates.
function mergeDevice(od, nd) {
  var next = nd
  if (od) {
    // A cheap scan carries no vendor controls; keep what the last detail
    // fetched until the next detail replaces it.
    var cheap = nd.detailLoaded === false || !Array.isArray(nd.controls)
    if (cheap && od.detailLoaded === true && Array.isArray(od.controls)) {
      next = shallowCopy(nd)
      next.controls = od.controls
      next.detailLoaded = true
      if (od.info && !Array.isArray(nd.info)) next.info = od.info
    } else if (!Array.isArray(nd.controls) && Array.isArray(od.controls)) {
      next = shallowCopy(nd)
      next.controls = od.controls
      if (!Array.isArray(nd.info) && Array.isArray(od.info)) next.info = od.info
    }
    if (devicesSignature(od) === devicesSignature(next)) return od
    if (Array.isArray(next.controls) && Array.isArray(od.controls)) {
      var reused = false
      var cs = next.controls.map(function(c) {
        var oi = indexOfControl(od, c && c.id)
        if (oi >= 0 && sameValue(od.controls[oi], c)) { reused = true; return od.controls[oi] }
        return c
      })
      if (reused) {
        if (next === nd) next = shallowCopy(nd)
        next.controls = cs
      }
    }
  }
  return next
}

function mergeDevices(oldList, newList) {
  var out = []
  var same = oldList.length === newList.length
  for (var i = 0; i < newList.length; i++) {
    var nd = newList[i]
    if (!nd || typeof nd !== "object" || !nd.id) { same = false; continue }
    var oi = indexOfDevice(oldList, nd.id)
    var m = mergeDevice(oi >= 0 ? oldList[oi] : null, nd)
    if (oldList[out.length] !== m) same = false
    out.push(m)
  }
  if (out.length !== oldList.length) same = false
  return same ? oldList : out
}

function pendingSets() {
  var jobs = []
  if (current && current.kind === "set") jobs.push(current)
  for (var i = 0; i < queue.length; i++) if (queue[i].kind === "set") jobs.push(queue[i])
  return jobs
}

// A scan or detail that raced a write must not roll the optimistic value back.
function reapplyPending(list) {
  var jobs = pendingSets()
  for (var i = 0; i < jobs.length; i++) {
    list = withControlValue(list, jobs[i].devId, jobs[i].ctrlId, jobs[i].value).list
  }
  return list
}

// ---- Registration / leadership --------------------------------------------

function isLeader(panel) {
  return leader === panel
}

function register(panel) {
  if (listeners.indexOf(panel) < 0) listeners.push(panel)
  if (!leader) leader = panel
  panel.syncFromStore(state)
}

function unregister(panel) {
  listeners = listeners.filter(function(p) { return p !== panel })
  if (leader !== panel) return
  leader = listeners.length > 0 ? listeners[0] : null
  if (current) {
    // The dying leader took its process with it; run the job again.
    queue.unshift(current)
    current = null
    serial++
  }
  recompute()
  broadcast()
  drain()
}

function broadcast() {
  for (var i = 0; i < listeners.length; i++) listeners[i].syncFromStore(state)
}

function recompute() {
  var loading = false
  var busy = false
  var all = current ? [current].concat(queue) : queue
  for (var i = 0; i < all.length; i++) {
    var k = all[i].kind
    if (k === "scan" || k === "detail") loading = true
    else busy = true
  }
  state.loading = loading
  state.busy = busy
}

function setDevices(list) {
  if (list !== state.devices) state.devices = list
}

function setError(message) {
  state.error = message || ""
}

function clearError() {
  if (state.error === "") return
  state.error = ""
  broadcast()
}

// ---- Queue ----------------------------------------------------------------

function samejob(a, b) {
  if (a.kind !== b.kind) return false
  if (a.kind === "scan") return true
  if (a.kind === "detail") return a.devId === b.devId
  if (a.kind === "action") return a.devId === b.devId && a.actionId === b.actionId
  return false
}

function enqueue(job, runner) {
  if (!leader) leader = runner
  if (!leader) return
  if (current && samejob(current, job)) return
  for (var i = 0; i < queue.length; i++) {
    var q = queue[i]
    if (job.kind === "set" && q.kind === "set" && q.devId === job.devId && q.ctrlId === job.ctrlId) {
      // Latest value wins; the queued job keeps the oldest revert target.
      q.value = job.value
      q.args = job.args
      return
    }
    if (samejob(q, job)) return
  }
  queue.push(job)
  recompute()
  broadcast()
  drain()
}

function nextIndex() {
  var d = -1
  var s = -1
  for (var i = 0; i < queue.length; i++) {
    var k = queue[i].kind
    if (k === "set" || k === "action") return i
    if (k === "detail" && d < 0) d = i
    if (k === "scan" && s < 0) s = i
  }
  return d >= 0 ? d : s
}

function drain() {
  if (!leader || current || queue.length === 0) return
  var job = queue.splice(nextIndex(), 1)[0]
  serial++
  job.serial = serial
  current = job
  try {
    leader.execJob(job)
  } catch (e) {
    finishJob(job.serial, "", String(e), -1)
  }
}

function requestScan(runner) {
  enqueue({ kind: "scan", args: ["scan"] }, runner)
}

function requestDetail(devId, runner) {
  if (!devId) return
  enqueue({ kind: "detail", args: ["detail", devId], devId: devId }, runner)
}

function runAction(devId, actionId, runner) {
  enqueue({ kind: "action", args: ["action", devId, actionId], devId: devId, actionId: actionId }, runner)
}

// Apply the new value to every monitor at once, then queue the write.
function setControl(devId, ctrlId, value, runner) {
  var r = withControlValue(state.devices, devId, ctrlId, value)
  if (!r.found || !r.changed) return
  setDevices(r.list)
  enqueue({
    kind: "set",
    args: ["set", devId, ctrlId, JSON.stringify(value)],
    devId: devId, ctrlId: ctrlId, value: value, prev: r.prev
  }, runner)
  broadcast()
}

// ---- Results --------------------------------------------------------------

function applyDevice(dev) {
  if (!dev || typeof dev !== "object" || !dev.id) return
  var list = state.devices
  var i = indexOfDevice(list, dev.id)
  var next
  if (i < 0) {
    next = list.concat([dev])
  } else {
    var m = mergeDevice(list[i], dev)
    if (m === list[i]) return
    next = list.slice()
    next[i] = m
  }
  setDevices(reapplyPending(next))
}

function removeDevice(id) {
  var i = indexOfDevice(state.devices, id)
  queue = queue.filter(function(j) { return j.devId !== id })
  if (i < 0) return
  var next = state.devices.slice()
  next.splice(i, 1)
  setDevices(next)
}

function applyScan(res) {
  var data = Array.isArray(res.devices) ? res : (res.scan && Array.isArray(res.scan.devices) ? res.scan : null)
  if (!data) return false
  setDevices(reapplyPending(mergeDevices(state.devices, data.devices)))
  if (data.summary && devicesSignature(data.summary) !== devicesSignature(state.summary)) {
    state.summary = data.summary
  }
  return true
}

function revertSet(job) {
  for (var i = 0; i < queue.length; i++) {
    var q = queue[i]
    if (q.kind === "set" && q.devId === job.devId && q.ctrlId === job.ctrlId) {
      // A newer write is waiting; it owns the control now.
      q.prev = job.prev
      return
    }
  }
  var idx = indexOfDevice(state.devices, job.devId)
  if (idx < 0) return
  var ci = indexOfControl(state.devices[idx], job.ctrlId)
  if (ci < 0) return
  if (!sameValue(state.devices[idx].controls[ci].value, job.value)) return
  setDevices(withControlValue(state.devices, job.devId, job.ctrlId, job.prev).list)
}

function failMessage(res, errText, code, fallback) {
  if (res && res.ok === false && res.error) return firstLine(String(res.error))
  var e = firstLine(errText)
  if (e !== "") return e
  if (res === null) return code === 0 || code === undefined ? "Invalid response from backend" : fallback
  return fallback
}

// Called by the leader when the backend for `ser` exits.
function finishJob(ser, out, errText, code) {
  if (!current || current.serial !== ser) return
  var job = current
  current = null
  var res = parseJson(out)
  var ok = false

  if (job.kind === "scan") {
    ok = !!res && res.ok !== false && applyScan(res)
    if (ok) setError("")
    else setError(failMessage(res, errText, code, "Scan failed"))
  } else if (job.kind === "detail") {
    ok = !!res && res.ok !== false && !!res.device
    if (ok) {
      applyDevice(res.device)
      setError("")
    } else {
      setError(failMessage(res, errText, code, "Could not load device details"))
    }
  } else {
    ok = !!res && res.ok !== false
    if (ok) {
      if (res.removedId) removeDevice(String(res.removedId))
      if (res.device) applyDevice(res.device)
      else if (res.scan) applyScan(res)
      setError("")
    } else {
      if (job.kind === "set") revertSet(job)
      setError(failMessage(res, errText, code, "Operation failed"))
    }
    // Summary counts (connected / low battery) may have moved, or the device
    // vanished (device: null) and the list needs a fresh look.
    if (ok && leader && (job.kind === "action" || res.device === null)) {
      queue.push({ kind: "scan", args: ["scan"] })
    }
  }

  recompute()
  broadcast()
  drain()
}
