import QtQuick
import Quickshell.Io

// Whether Caps Lock is on, for the login screen. Qt gives a Wayland client no
// caps-lock modifier, so this reads the kernel LEDs Hyprland updates. Polled
// only while `active`, which is while the password field is up.
QtObject {
  id: caps

  property bool on: false
  property bool active: false

  // QtObject has no default property. A bare Process or Timer is rejected
  // when this file loads, and greeter.qml creates it as the login screen opens.
  readonly property Process reader: Process {
    command: ["/usr/share/omarchy/default/splash/caps-lock"]
    onExited: exitCode => caps.on = exitCode === 0
  }

  readonly property Timer poll: Timer {
    interval: 200
    repeat: true
    running: caps.active
    triggeredOnStart: true
    onTriggered: caps.probe()
  }

  function probe() {
    if (!active || reader.running) return
    reader.running = true
  }
}
