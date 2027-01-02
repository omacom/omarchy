import QtQuick
import Quickshell
import qs.Commons as Commons
import qs.Commons
import qs.Ui

// Instantiates the real omarchy.usb BarWidget and drives its public slots, so
// the write-completion guard and the status translation are tested through the
// code the shell actually runs, not a re-implementation.
ShellRoot {
  id: root

  readonly property string resultPath: Quickshell.env("OMARCHY_QML_TEST_RESULT")
  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  property var failures: []

  function fail(message) { failures.push(String(message)) }
  function assertTrue(condition, message) { if (!condition) fail(message) }
  function assertEqual(actual, expected, message) {
    if (actual !== expected) fail(message + " expected=" + JSON.stringify(expected) + " actual=" + JSON.stringify(actual))
  }

  function shellQuote(value) {
    return "'" + String(value).replace(/'/g, "'\\''") + "'"
  }

  // The expected drive label for a model/size/device triple: the live catalog
  // template with its holes filled in one pass. Derived from the template
  // itself, so an English wording edit — reordered holes, different
  // punctuation — cannot break the assertions below. Written independently
  // of WriteStateModel.fillPlaces (which usb-panel-test.sh pins against fixed
  // templates with literal output) so this stays an oracle for the widget's
  // wiring; chained .arg() calls cannot compute it, since each one rescans a
  // value that itself contains %N.
  function expectedDriveLabel(model, size, device) {
    var values = [model, size, device]
    return Commons.I18n.t("usb.driveLabel").replace(/%([1-9])/g, function(match, digit) {
      var value = values[Number(digit) - 1]
      return value === undefined || value === null ? match : String(value)
    })
  }

  // Write the result and stay alive: run_qml_fixture reads the result file
  // while this process is still running, then reaps it on exit. Quitting here
  // right after execDetached would race the detached writer — on a loaded
  // worker Quickshell can exit before bash lands the file, and the harness
  // reports "exited before writing a result". Every other fixture follows
  // this same write-and-stay-alive pattern.
  function writeResult() {
    var payload = JSON.stringify({ ok: failures.length === 0, failures: failures })
    if (resultPath) {
      Quickshell.execDetached(["bash", "-lc", "printf '%s' " + shellQuote(payload) + " > " + shellQuote(resultPath)])
    }
  }

  QtObject {
    id: mockShell
    property var bar: fakeBar
    function firstPartyServiceFor(id) { return null }
    function serviceFor(id) { return null }
  }

  QtObject {
    id: fakeBar
    property bool vertical: false
    property bool barHidden: false
    property bool sessionLocked: false
    property int barSize: 26
    property string position: "top"
    property string omarchyPath: root.rootPath
    property string fontFamily: "monospace"
    property color foreground: "white"
    property color barForeground: "white"
    property bool foregroundAnimationEnabled: true
    property color background: "black"
    property color urgent: "red"
    property var activePopout: null
    property var shell: mockShell
    function run(command) {}
    function showTooltip(target, text) {}
    function hideTooltip(target) {}
    function requestPopout(owner) {}
    function releasePopout(owner) {}
    function registerClickTarget(target) {}
    function unregisterClickTarget(target) {}
  }

  Timer {
    interval: 1
    running: true
    repeat: false
    onTriggered: {
      var url = "file://" + root.rootPath + "/shell/plugins/panels/usb/BarWidget.qml"
      var component = Qt.createComponent(url, Component.PreferSynchronous)
      if (component.status !== Component.Ready) {
        root.fail("omarchy.usb failed to load: " + component.errorString())
        root.writeResult()
        return
      }
      var item = component.createObject(null, { moduleName: "omarchy.usb", settings: {} })
      if (!item) {
        root.fail("omarchy.usb failed to instantiate: " + component.errorString())
        root.writeResult()
        return
      }
      item.bar = fakeBar

      Qt.callLater(function() { root.runChecks(item) })
    }
  }

  function runChecks(item) {
    // Panel contract: shell.summon/hide/toggle route through these members.
    root.assertTrue(typeof item.open === "function", "omarchy.usb exposes open()")
    root.assertTrue(typeof item.close === "function", "omarchy.usb exposes close()")
    root.assertTrue(item.opened !== undefined, "omarchy.usb exposes opened")
    root.assertEqual(item.opened, false, "omarchy.usb starts closed")
    root.assertEqual(item.panelAvailable, item.occupied, "omarchy.usb panelAvailable tracks occupied")
    item.open()
    root.assertEqual(item.opened, true, "omarchy.usb open() opens the panel")
    item.close()
    root.assertEqual(item.opened, false, "omarchy.usb close() closes the panel")

    // Status is translated at display time from a stable id, so a language
    // switch re-renders it and the helper's reason reaches the user.
    item.statusKey = "writeDone"
    item.statusArg = ""
    root.assertEqual(item.statusMessage, Commons.I18n.t("usb.writeDone"), "omarchy.usb translates a status id at display")
    item.statusKey = "busyMount"
    item.statusArg = "/run/media/u/My USB"
    root.assertEqual(item.statusMessage, Commons.I18n.t("usb.failBusyMount").arg("/run/media/u/My USB"), "omarchy.usb fills the status detail placeholder")
    item.statusKey = ""
    root.assertEqual(item.statusMessage, "", "omarchy.usb shows no status when idle")

    // The drive label fills the template's holes in one pass: a model that
    // itself contains %1 keeps it literally instead of having the next
    // substitution eat it, and an empty model falls back to the translated
    // unknown-drive name. Expectations come from the live template (see
    // expectedDriveLabel), not from hardcoded order and punctuation.
    root.assertEqual(item.driveLabelText({ model: "Reader %1", size: "32G", device: "/dev/sdb" }), root.expectedDriveLabel("Reader %1", "32G", "/dev/sdb"), "omarchy.usb keeps a model's own %1 in the drive label")
    root.assertEqual(item.driveLabelText({ model: "Samsung", size: "32G", device: "/dev/sdb" }), root.expectedDriveLabel("Samsung", "32G", "/dev/sdb"), "omarchy.usb fills the drive label holes")
    root.assertEqual(item.driveLabelText({ model: "", size: "32G", device: "/dev/sdb" }), root.expectedDriveLabel(Commons.I18n.t("usb.unknownDrive"), "32G", "/dev/sdb"), "omarchy.usb falls back to the unknown-drive name")

    // The write-completion guard, through the real finishWrite: a completion
    // for a different drive must not clear this widget's form.
    item.writingTo = "/dev/sdb"
    item.writeTarget = "/dev/sdb"
    item.writeTargetSerial = "SERIALB"
    item.finishWrite("/dev/sdc", true, "OK abc123", 0)
    root.assertEqual(item.writingTo, "/dev/sdb", "omarchy.usb ignores another drive's completion")
    root.assertEqual(item.writeTarget, "/dev/sdb", "omarchy.usb keeps the form for another drive's completion")

    // A completion for this widget's drive clears the form and shows the result.
    item.finishWrite("/dev/sdb", true, "OK abc123", 0)
    root.assertEqual(item.writingTo, "", "omarchy.usb clears writingTo on its own completion")
    root.assertEqual(item.writeTarget, "", "omarchy.usb clears writeTarget on its own completion")
    root.assertEqual(item.statusKey, "writeDone", "omarchy.usb shows success on a verified write")

    // A failed write surfaces the helper's reason, and a dismissed prompt is
    // reported as cancelled rather than as a failure.
    item.writingTo = "/dev/sdb"
    item.writeTarget = "/dev/sdb"
    item.finishWrite("/dev/sdb", false, "FAIL busy-mount /run/media/u/Stick", 1)
    root.assertEqual(item.statusKey, "busyMount", "omarchy.usb maps the helper's busy-mount reason")
    root.assertEqual(item.statusArg, "/run/media/u/Stick", "omarchy.usb keeps the busy mountpoint as the detail")

    item.writingTo = "/dev/sdb"
    item.writeTarget = "/dev/sdb"
    item.finishWrite("/dev/sdb", false, "", 126)
    root.assertEqual(item.statusKey, "cancelled", "omarchy.usb reports a dismissed prompt as cancelled")

    // A verified write is success even when a locked mapping printed first.
    item.writingTo = "/dev/sdb"
    item.writeTarget = "/dev/sdb"
    item.finishWrite("/dev/sdb", true, "Locked /dev/sdb1.\nOK abc123", 0)
    root.assertEqual(item.statusKey, "writeDone", "omarchy.usb accepts an OK line after mapping chatter")

    item.destroy()
    root.writeResult()
  }
}
