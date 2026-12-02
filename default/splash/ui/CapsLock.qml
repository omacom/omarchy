import QtQuick
import Quickshell.Io

// Whether Caps Lock is on, for the login screen. Qt gives a Wayland client no
// caps-lock modifier, so this reads the kernel LEDs Hyprland updates. Polled
// only while `active`, which is while the password field is up.
QtObject {
  id: caps

  property bool on: false
  property bool active: false

  function probe() {
    if (!active || reader.running) return
    reader.running = true
  }

  Process {
    id: reader
    command: ["/usr/share/omarchy/default/splash/caps-lock"]
    onExited: exitCode => caps.on = exitCode === 0
  }

  Timer {
    interval: 200
    repeat: true
    running: caps.active
    triggeredOnStart: true
    onTriggered: caps.probe()
  }
}
