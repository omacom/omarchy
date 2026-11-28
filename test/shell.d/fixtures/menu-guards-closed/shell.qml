import QtQuick
import Quickshell
import Quickshell.Io

// Verifies that Menu.qml defers guard evaluation while the menu is closed (or
// showing dmenu/keybindings) instead of spawning external guard processes on
// startup or when watched menu sources change on disk, and evaluates them once
// the menu opens.
ShellRoot {
  id: root

  property string defaultPath: Quickshell.env("OMARCHY_TEST_DEFAULT_MENU")
  property string userPath: Quickshell.env("OMARCHY_TEST_USER_MENU")
  property string probeLogPath: Quickshell.env("OMARCHY_GUARD_PROBE_LOG")
  property var failures: []
  property var menu: null
  property string phase: "wait-settled"
  property int tries: 0
  property int probeCountAfterOpen: 0

  function check(cond, msg) {
    if (!cond) failures.push(String(msg))
  }

  function readProbeLines() {
    probeLogView.reload()
    probeLogView.waitForJob()
    var raw = String(probeLogView.text() || "").trim()
    return raw ? raw.split("\n") : []
  }

  function writeDefaultMenu(extraIds) {
    var items = {
      probe: { label: "Probe" },
      "probe.item": { label: "Item 1", when: "menu-guard-probe", action: "true" }
    }
    for (var i = 0; i < extraIds.length; i++) {
      items[extraIds[i]] = { label: "Extra " + i, when: "menu-guard-probe", action: "true" }
    }
    defaultMenuWriter.setText(JSON.stringify({ items: items }, null, 2) + "\n")
  }

  function finish() {
    poll.stop()
    settleTimer.stop()
    if (menu) menu.close()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  FileView {
    id: probeLogView
    path: root.probeLogPath
    blockLoading: true
    printErrors: false
  }

  FileView {
    id: defaultMenuWriter
    path: root.defaultPath
    atomicWrites: true
  }

  Component.onCompleted: {
    var omarchyPath = Quickshell.env("OMARCHY_PATH")
    var comp = Qt.createComponent("file://" + omarchyPath + "/shell/plugins/menu/Menu.qml")
    if (comp.status !== Component.Ready) {
      check(false, "Menu.qml loads: " + comp.errorString())
      finish()
      return
    }
    menu = comp.createObject(root, {
      omarchyPath: omarchyPath,
      defaultMenuPath: root.defaultPath,
      userMenuPath: root.userPath
    })
    poll.start()
  }

  Timer {
    id: settleTimer
    interval: 350
    repeat: false
    onTriggered: {
      if (root.phase === "check-startup") {
        var startupLines = root.readProbeLines()
        root.check(startupLines.length === 0, "no guard batch runs at startup while menu is closed; got " + startupLines.length)
        root.check(root.menu.guardsDirty === true, "guards marked dirty after startup load while closed")
        root.writeDefaultMenu(["probe.item2"])
        root.phase = "wait-reload-1"
        root.tries = 0
        poll.start()
      } else if (root.phase === "check-reload-1") {
        var reload1Lines = root.readProbeLines()
        root.check(reload1Lines.length === 0, "no guard batch runs when default menu reloads while closed; got " + reload1Lines.length)
        root.check(root.menu.guardsDirty === true, "guards stay dirty after file-watch reload while closed")
        root.menu.open('{"menu":"root"}')
        root.phase = "wait-open"
        root.tries = 0
        poll.start()
      } else if (root.phase === "check-reload-2") {
        var reload2Lines = root.readProbeLines()
        root.check(reload2Lines.length === root.probeCountAfterOpen, "no guard batch runs on reload after closing menu; expected " + root.probeCountAfterOpen + ", got " + reload2Lines.length)
        root.check(root.menu.guardsDirty === true, "guards marked dirty on reload after closing menu")
        root.menu.open('{"mode":"select","prompt":"Pick","options":["One"]}')
        root.writeDefaultMenu(["probe.item2", "probe.item3", "probe.item4"])
        root.phase = "wait-reload-dmenu"
        root.tries = 0
        poll.start()
      } else if (root.phase === "check-reload-dmenu") {
        var dmenuLines = root.readProbeLines()
        root.check(dmenuLines.length === root.probeCountAfterOpen, "no guard batch runs on reload while dmenu is open; expected " + root.probeCountAfterOpen + ", got " + dmenuLines.length)
        root.check(root.menu.guardsDirty === true, "guards marked dirty on reload while dmenu is open")
        root.finish()
      }
    }
  }

  Timer {
    id: poll
    interval: 50
    repeat: true
    onTriggered: {
      root.tries++
      if (root.phase === "wait-settled") {
        if (root.menu && root.menu.defaultMenuSettled && root.menu.userMenuSettled && root.menu.rowsLoaded) {
          poll.stop()
          root.phase = "check-startup"
          settleTimer.start()
          return
        }
      } else if (root.phase === "wait-reload-1") {
        if (root.menu.items && root.menu.items["probe.item2"]) {
          poll.stop()
          root.phase = "check-reload-1"
          settleTimer.start()
          return
        }
      } else if (root.phase === "wait-open") {
        if (root.menu.whenResults && root.menu.whenResults["probe.item"] === true && root.menu.whenResults["probe.item2"] === true) {
          poll.stop()
          var openLines = root.readProbeLines()
          root.check(openLines.length > 0, "guard batch runs when menu opens")
          root.check(root.menu.guardsDirty === false, "guardsDirty clears when menu opens and evaluates guards")
          root.probeCountAfterOpen = openLines.length
          root.menu.close()
          root.writeDefaultMenu(["probe.item2", "probe.item3"])
          root.phase = "wait-reload-2"
          root.tries = 0
          poll.start()
          return
        }
      } else if (root.phase === "wait-reload-2") {
        if (root.menu.items && root.menu.items["probe.item3"]) {
          poll.stop()
          root.phase = "check-reload-2"
          settleTimer.start()
          return
        }
      } else if (root.phase === "wait-reload-dmenu") {
        if (root.menu.items && root.menu.items["probe.item4"]) {
          poll.stop()
          root.phase = "check-reload-dmenu"
          settleTimer.start()
          return
        }
      }

      if (root.tries >= 80) {
        root.check(false, "timed out in phase " + root.phase)
        root.finish()
      }
    }
  }
}
