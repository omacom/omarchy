pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import "TimeZoneModel.js" as Model

// Shared IANA timezone offset and abbreviation cache for widgets that format
// non-local zones. Probes only when a live widget requests IANA zones,
// coalesces multi-monitor calls into one probe, tracks per-owner registrations
// so removed zones stop scheduling work, and re-probes only on resync or when
// a tracked zone's next DST transition arrives — never polling while idle.
Singleton {
  id: root

  // Map of IANA zone id -> current offset in minutes east of UTC, or null when
  // probed and not found in /usr/share/zoneinfo. Missing key means pending.
  property var offsets: ({})
  // Map of IANA zone id -> current zone abbreviation (e.g. "EST", "EDT", "JST").
  property var abbreviations: ({})
  property double nextTransitionMs: Infinity

  property var _owners: ({})
  property var _trackedZones: []
  property var _transitions: ({})
  property bool _probeScheduled: false
  property bool _pendingProbe: false
  property string _lastOutput: ""

  function setZones(ownerId, zones) {
    var key = String(ownerId)
    var valid = []
    if (zones && zones.length > 0) {
      for (var i = 0; i < zones.length; i++) {
        var z = String(zones[i])
        if (Model.isIanaZoneName(z) && valid.indexOf(z) === -1) valid.push(z)
      }
    }

    var nextOwners = {}
    for (var k in _owners) if (k !== key) nextOwners[k] = _owners[k]
    if (valid.length > 0) nextOwners[key] = valid
    _owners = nextOwners

    var reconciled = Model.reconcileTrackedZones(
      _trackedZones,
      nextOwners,
      offsets,
      probeProc.running ? probeProc.probedZones : []
    )
    _trackedZones = reconciled.tracked
    nextTransitionMs = Model.earliestTransition(_trackedZones, _transitions)

    if (_trackedZones.length === 0) return
    if (reconciled.needsProbe) _scheduleProbe()
  }

  function checkTransitions(nowMs) {
    if (_trackedZones.length === 0 || probeProc.running) return
    if (nowMs >= nextTransitionMs) _scheduleProbe()
  }

  function refresh() {
    if (_trackedZones.length === 0) return
    _scheduleProbe()
  }

  function _scheduleProbe() {
    if (_trackedZones.length === 0) return
    if (probeProc.running) {
      _pendingProbe = true
      return
    }
    if (_probeScheduled) return
    _probeScheduled = true
    Qt.callLater(_flushProbe)
  }

  function _flushProbe() {
    _probeScheduled = false
    if (_trackedZones.length === 0) return
    if (probeProc.running) {
      _pendingProbe = true
      return
    }
    _pendingProbe = false
    var zones = _trackedZones.slice()
    _lastOutput = ""
    probeProc.probedZones = zones
    probeProc.sampleMs = Date.now()
    probeProc.command = Model.probeCommand(zones, new Date(probeProc.sampleMs).getUTCFullYear())
    probeProc.running = true
  }

  Process {
    id: probeProc
    property var probedZones: []
    property double sampleMs: 0

    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root._lastOutput = text
    }

    onExited: function(exitCode) {
      var probed = probeProc.probedZones
      var sample = probeProc.sampleMs
      var output = root._lastOutput
      probeProc.probedZones = []
      root._lastOutput = ""

      if (exitCode === 0) {
        var parsed = Model.parseProbeOutput(output, sample)
        var mergedOffsets = {}
        for (var k in root.offsets) mergedOffsets[k] = root.offsets[k]
        for (var i = 0; i < probed.length; i++) {
          var z = probed[i]
          mergedOffsets[z] = Object.prototype.hasOwnProperty.call(parsed.offsets, z)
            ? parsed.offsets[z]
            : null
        }

        var mergedAbbrs = {}
        for (var ak in root.abbreviations) mergedAbbrs[ak] = root.abbreviations[ak]
        for (var az in parsed.abbreviations) mergedAbbrs[az] = parsed.abbreviations[az]

        var mergedTransitions = {}
        for (var tk in root._transitions) mergedTransitions[tk] = root._transitions[tk]
        for (var j = 0; j < probed.length; j++) {
          var tzName = probed[j]
          mergedTransitions[tzName] = Object.prototype.hasOwnProperty.call(parsed.transitions, tzName)
            ? parsed.transitions[tzName]
            : Infinity
        }

        root._transitions = mergedTransitions
        root.nextTransitionMs = Model.earliestTransition(root._trackedZones, mergedTransitions)
        root.abbreviations = mergedAbbrs
        root.offsets = mergedOffsets

        // If a transition happened between probe launch and completion, re-probe once.
        if (root.nextTransitionMs <= Date.now() && root._trackedZones.length > 0) {
          root._pendingProbe = true
        }
      } else {
        // Avoid retrying on every WallClock tick if the probe ever fails;
        // resync() / refresh() can still trigger a fresh probe later.
        root.nextTransitionMs = Infinity
      }

      if (root._pendingProbe) {
        root._pendingProbe = false
        root._scheduleProbe()
      }
    }
  }
}
