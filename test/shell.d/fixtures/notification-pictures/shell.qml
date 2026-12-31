import QtQuick
import Quickshell
import Quickshell.Io

// Sends one card with a picture file and one with in-memory pixels, restarts
// the service with the file gone, and expects both cards to keep their
// pictures, on screen and in history, until history forgets them.
ShellRoot {
  id: root

  readonly property string rootPath: Quickshell.env("OMARCHY_PATH")
  readonly property string pictures: Quickshell.env("HOME") + "/.local/state/omarchy/notifications/images"
  readonly property string sent: Quickshell.env("OMARCHY_NOTIFICATION_TEST_IMAGE")
  property var svc: null
  property string stashedPicture: ""
  property int step: 0
  property int ticks: 0

  FileView { id: result; path: Quickshell.env("OMARCHY_QML_TEST_RESULT"); atomicWrites: true }
  function finish(failure) {
    clock.stop()
    result.setText(JSON.stringify({ ok: !failure, failures: failure ? [failure] : [] }))
  }

  QtObject {
    id: mockShell
    property var bar: null
    property var appLibrary: null
    property var bootIntro: QtObject { property bool startupPending: false }
  }

  function pictured(entries) { return entries.filter(function(entry) { return entry.pictured }).length }

  // The keeper reads the .src file. Only the replayed card loads the saved PNG.
  function showsPicture(item) {
    if (item instanceof Image && item.status === Image.Ready && String(item.source) === "file://" + stashedPicture) return true
    for (var child of item.children || []) if (showsPicture(child)) return true
    return false
  }

  function replayHasPicture() {
    for (var part of svc.data) {
      if (!(part instanceof Variants)) continue
      for (var surface of part.instances)
        if (surface.visible && showsPicture(surface.contentItem)) return true
    }
    return false
  }

  function start() {
    var comp = Qt.createComponent("file://" + rootPath + "/shell/plugins/notifications/Service.qml")
    if (comp.status !== Component.Ready) { finish(comp.errorString()); return }
    svc = comp.createObject(root, { shell: mockShell })
  }

  // The images directory as "name size" lines, asked for on every tick.
  property string listing: ""
  Process {
    id: list
    command: ["bash", "-c", "cd \"$1\" 2>/dev/null && for f in *; do [[ -e $f ]] && echo \"$f $(file -b \"$f\")\"; done; true", "list", root.pictures]
    stdout: StdioCollector { onStreamFinished: root.listing = text.trim() }
  }

  Process {
    id: send
    command: ["bash", "-c",
      "notify() { gdbus call --session --dest org.freedesktop.Notifications --object-path /org/freedesktop/Notifications --method org.freedesktop.Notifications.Notify \"$1\" 0 '' \"$2\" 'A body' '[]' \"$3\" 0; }\n" +
      "notify Files 'From a file' \"{'urgency': <byte 2>, 'image-path': <'$1'>}\" &&\n" +
      "notify Pixels 'From pixels' \"{'urgency': <byte 2>, 'image-data': <(2, 2, 6, false, 8, 3, [byte 255,0,0, 255,0,0, 255,0,0, 255,0,0])>}\"",
      "send", root.sent]
    onExited: function(code) { if (code !== 0) root.finish("the notifications were not sent") }
  }
  Process {
    id: silenced
    command: ["bash", "-c",
      "printf '<svg xmlns=\"http://www.w3.org/2000/svg\" width=\"64\" height=\"64\"><rect width=\"64\" height=\"64\"/></svg>' >\"$1\"\n" +
      // The bus takes a monitor's name away once it is listening. Done when it
      // has deleted the file.
      "exec 3< <(exec timeout 10 dbus-monitor --session type=signal,member=NotificationClosed)\n" +
      "monitor=$!\n" +
      "while read -r line <&3; do\n" +
      "  if [[ $line == *member=NameLost* ]]; then\n" +
      "    gdbus call --session --dest org.freedesktop.Notifications --object-path /org/freedesktop/Notifications --method org.freedesktop.Notifications.Notify Files 0 '' Silenced 'A body' '[]' \"{'image-path': <'$1'>}\" 0\n" +
      "  elif [[ $line == *member=NotificationClosed* ]]; then\n" +
      "    rm -f \"$1\"\n" +
      "    break\n" +
      "  fi\n" +
      "done\n" +
      "kill $monitor\n" +
      "[[ ! -e $1 ]]",
      "silenced", root.sent]
    onExited: function(code) { if (code !== 0) root.finish("the sender was never told of the close") }
  }
  Process {
    id: pixels
    command: ["gdbus", "call", "--session", "--dest", "org.freedesktop.Notifications", "--object-path", "/org/freedesktop/Notifications",
      "--method", "org.freedesktop.Notifications.Notify", "Pixels", "0", "", "Silenced pixels", "A body", "[]",
      "{'image-data': <(2, 2, 6, false, 8, 3, [byte 0,0,255, 0,0,255, 0,0,255, 0,0,255])>}", "0"]
  }
  FloatingWindow { id: game; visible: false; fullscreen: true }
  Process { id: forget; command: ["rm", "-f", root.sent] }
  Process {
    id: checkPicture
    command: ["magick", root.stashedPicture, "-format", "%[fx:p{w/2,h/2}.a>0]", "info:"]
    stdout: StdioCollector { id: opaque; waitForEnd: true }
    onExited: function(code) {
      if (code !== 0 || opaque.text !== "1") { root.finish("the recovered picture was blank"); return }
      root.svc.clearAll("dismissed", true)
      root.svc.historyEntries = []
      root.svc.saveSoon("history")
      root.step = 14
    }
  }

  Timer {
    id: clock
    interval: 100; repeat: true; running: true
    onTriggered: {
      root.ticks += 1
      if (root.ticks > 130) { root.finish("step " + root.step + " never finished; images: " + root.listing
        + "; live: " + (root.svc ? JSON.stringify(root.svc.liveEntries) : "") + "; history: " + (root.svc ? JSON.stringify(root.svc.historyEntries) : "")); return }
      list.running = true
      var svc = root.svc
      if (root.step === 0) {
        root.step = 1
        root.start()
      } else if (root.step === 1 && svc.liveLoaded) {
        root.step = 2
        send.running = true
      } else if (root.step === 2 && svc.liveEntries.length === 2 && svc.liveEntries.every(function(entry) { return entry.pictured })
                 && !svc.unsaved.live && root.listing.split("\n").length === 2) {
        // 512x256 is drawn down to fit, and tiny pixels are not blown up.
        if (!/256 x 128/.test(root.listing) || !/ 2 x 2/.test(root.listing)) { root.finish("sizes: " + root.listing); return }
        root.step = 3
        forget.running = true
        root.svc = null
        svc.destroy()
      } else if (root.step === 3 && !forget.running) {
        root.step = 4
        root.start()
      } else if (root.step === 4 && svc.liveLoaded && svc.liveEntries.length === 2) {
        if (!svc.liveEntries.every(function(entry) { return entry.pictured }) || root.listing.split("\n").length !== 2) {
          root.finish("a picture was lost in the restart: " + root.listing); return
        }
        root.step = 5
        svc.clearAll("dismissed", true)
      } else if (root.step === 5 && svc.liveEntries.length === 0 && root.pictured(svc.historyEntries) === 2) {
        // Closed, and history still has both. A silenced one joins them, though
        // its sender deletes the file as soon as it hears of the close.
        root.step = 6
        svc.setDoNotDisturb(true)
        silenced.running = true
      } else if (root.step === 6 && !silenced.running && root.pictured(svc.historyEntries) === 3
                 && root.listing.split("\n").length === 3) {
        root.step = 7
        svc.setDoNotDisturb(false)
        game.visible = true
      } else if (root.step === 7 && svc.pictureDisplay === "") {
        // Nothing can draw under a fullscreen window, so the file is copied.
        root.step = 8
        silenced.running = true
      } else if (root.step === 8 && /\.src /.test(root.listing) && svc.pictureHolds.length === 0 && !silenced.running && !svc.unsaved.history) {
        if (root.pictured(svc.historyEntries) !== 3) { root.finish("drawn under a fullscreen window"); return }
        // A restart before the copy is drawn, with the sender's file gone.
        root.stashedPicture = root.pictures + "/" + svc.historyEntries[0].key + ".png"
        root.step = 9
        forget.running = true
        root.svc = null
        svc.destroy()
      } else if (root.step === 9 && !forget.running) {
        root.step = 10
        root.start()
      } else if (root.step === 10 && svc.historyLoaded && svc.liveLoaded && svc.pictureDisplay === "") {
        // Pixels cannot be copied, so their sender is kept open.
        root.step = 11
        pixels.running = true
      } else if (root.step === 11 && svc.pictureHolds.length === 1) {
        // Opening history brings the surface back while the game is still fullscreen.
        root.step = 12
        svc.replayHistory()
      } else if (root.step === 12 && root.pictured(svc.historyEntries) === 5 && svc.pictureHolds.length === 0
                 && !/\.src /.test(root.listing) && root.replayHasPicture()) {
        root.step = 13
        checkPicture.running = true
      } else if (root.step === 14 && root.listing === "") {
        root.finish("")
      }
    }
  }
}
