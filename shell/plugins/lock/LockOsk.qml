import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons

// In-process on-screen keyboard for Omarchy's WlSessionLock screen.
// Shown ONLY when no real typing keyboard is connected (detected via
// Commons.InputDevices + `hyprctl -j devices`), or if detection repeatedly
// fails/stalls so a keyboardless tablet is never locked out. Types directly
// into LockView with no ydotool or /dev/uinput involvement.
Item {
  id: root

  // Keep the fixed physical-key order left-to-right even in RTL locales.
  LayoutMirroring.enabled: false
  LayoutMirroring.childrenInherit: true

  property bool lockActive: false
  // Default true until the probe finishes so the OSK never flashes when a
  // physical keyboard is already attached.
  property bool hasPhysicalKeyboard: true
  property bool probeFailed: false
  property bool probePending: false
  property int probeRetries: 0
  property string _probeStdout: ""
  property bool oskOpen: false
  property bool accentsMode: false
  property bool shiftActive: false
  property bool capsActive: false

  readonly property bool upper: shiftActive !== capsActive
  readonly property bool available: !hasPhysicalKeyboard || probeFailed
  readonly property bool active: available && oskOpen
  readonly property int panelHeight: Math.min(320, Math.max(240, Math.round(height * 0.36)))
  readonly property int keyRadius: Math.max(6, Style.cornerRadius > 0 ? Style.cornerRadius : 8)
  readonly property color bgColor: Commons.Color.lock.background
  readonly property color fgColor: Commons.Color.lock.text
  readonly property color accentColor: Commons.Color.accent
  readonly property color errorColor: Commons.Color.lock.textError
  readonly property color borderColor: Commons.Color.lock.borderActive
  readonly property color keyBg: Qt.rgba(fgColor.r, fgColor.g, fgColor.b, 0.10)
  readonly property color keyBgPressed: Qt.rgba(accentColor.r, accentColor.g, accentColor.b, 0.35)
  readonly property color modBg: Qt.rgba(fgColor.r, fgColor.g, fgColor.b, 0.18)
  readonly property color keyBorder: Qt.rgba(fgColor.r, fgColor.g, fgColor.b, 0.16)
  readonly property string uiFont: Style.font.family || "monospace"

  signal typeText(string ch)
  signal backspace()
  signal clearAll()
  signal submit()

  // Filter out virtual injectors, hardware buttons, vendor hotkey blocks, and
  // HID/Bluetooth consumer-control endpoints that Hyprland lists as keyboards.
  readonly property var nonKeyboardPattern: /^(hl-virtual-keyboard|ydotoold-virtual-device|intel-hid-events|gpio-keys|pm8941_pwrkey|pm8941_resin|power-button|sleep-button|lid-switch|video-bus|wireless-radio-control)|(-headset-jack|-consumer-control|-headset|-wmi-hotkeys|-wireless-radio-control)(-\d+)?$|\(avrcp\)$/i

  function isRealKeyboardName(name) {
    var s = String(name || "")
    if (!s) return false
    if (nonKeyboardPattern.test(s)) return false
    if (/virtual-keyboard|ydotool|consumer-control|avrcp/i.test(s)) return false
    return true
  }

  function probeKeyboards() {
    if (keyboardProbeProc.running) {
      root.probePending = true
      return
    }
    root.probePending = false
    root._probeStdout = ""
    keyboardProbeProc.running = true
    probeTimeoutTimer.restart()
  }

  function scheduleProbeRetry() {
    if (!root.lockActive) return
    if (root.probeRetries >= 5) {
      root.probeFailed = true
      return
    }
    probeRetryTimer.interval = Math.min(4000, 1000 * Math.pow(2, root.probeRetries))
    root.probeRetries++
    probeRetryTimer.restart()
  }

  function applyKeyboardList(raw) {
    var trimmed = String(raw || "").trim()
    if (!trimmed) return false
    var data
    try { data = JSON.parse(trimmed) } catch (e) { return false }
    if (!data || !Array.isArray(data.keyboards)) return false

    probeRetryTimer.stop()
    root.probeRetries = 0
    root.probeFailed = false

    var kbs = data.keyboards
    var foundReal = false
    for (var i = 0; i < kbs.length; i++) {
      if (isRealKeyboardName(kbs[i] && kbs[i].name)) {
        foundReal = true
        break
      }
    }
    var wasAvailable = !root.hasPhysicalKeyboard
    root.hasPhysicalKeyboard = foundReal
    if (foundReal) {
      root.oskOpen = false
      root.stopRepeat()
    } else if (!wasAvailable && root.lockActive) {
      root.oskOpen = true
    }
    return true
  }

  onLockActiveChanged: {
    if (lockActive) {
      root.probeKeyboards()
    } else {
      root.stopRepeat()
      probeRetryTimer.stop()
      root.shiftActive = false
    }
  }

  onActiveChanged: {
    if (!active) root.stopRepeat()
  }

  Connections {
    target: Commons.InputDevices
    function onChanged() {
      if (root.lockActive) root.probeKeyboards()
    }
  }

  Process {
    id: keyboardProbeProc
    command: ["hyprctl", "-j", "devices"]
    stdout: StdioCollector {
      waitForEnd: true
      onStreamFinished: root._probeStdout = text
    }
    onExited: function(exitCode) {
      probeTimeoutTimer.stop()
      var ok = exitCode === 0 && root.applyKeyboardList(root._probeStdout)
      root._probeStdout = ""
      if (!ok) {
        root.scheduleProbeRetry()
      }
      if (root.probePending && root.lockActive) {
        root.probePending = false
        Qt.callLater(root.probeKeyboards)
      }
    }
  }

  Timer {
    id: probeTimeoutTimer
    interval: 2000
    repeat: false
    onTriggered: {
      if (keyboardProbeProc.running) {
        keyboardProbeProc.running = false
        root.scheduleProbeRetry()
      }
    }
  }

  Timer {
    id: probeRetryTimer
    interval: 1000
    repeat: false
    onTriggered: if (root.lockActive) root.probeKeyboards()
  }

  property var repeatDef: null

  Timer {
    id: repeatDelayTimer
    interval: 360
    repeat: false
    onTriggered: {
      if (root.repeatDef && root.active) {
        root.pressKey(root.repeatDef)
        repeatTimer.start()
      }
    }
  }

  Timer {
    id: repeatTimer
    interval: 55
    repeat: false
    onTriggered: {
      if (root.repeatDef && root.active) {
        root.pressKey(root.repeatDef)
        repeatTimer.restart()
      }
    }
  }

  function startRepeat(def) {
    root.stopRepeat()
    if (!root.lockActive || !def || !def.repeat) return
    root.repeatDef = def
    repeatDelayTimer.start()
  }

  function stopRepeat() {
    repeatDelayTimer.stop()
    repeatTimer.stop()
    root.repeatDef = null
  }

  Component.onCompleted: if (root.lockActive) root.probeKeyboards()
  Component.onDestruction: {
    root.stopRepeat()
    probeTimeoutTimer.stop()
    probeRetryTimer.stop()
  }

  function keyLabel(def) {
    if (def.type === "char") {
      if (def.sym) return root.shiftActive ? def.upper : def.lower
      return root.upper ? def.upper : def.lower
    }
    if (def.type === "page") return root.accentsMode ? "ABC" : "ÀÉ" // i18n: ignore
    if (def.labelKey) {
      var translated = Commons.I18n.t(def.labelKey)
      return def.prefix ? def.prefix + translated : translated
    }
    return def.label || ""
  }

  function isModActive(def) {
    if (def.type === "page") return root.accentsMode
    if (def.type !== "mod") return false
    if (def.mod === "shift") return root.shiftActive
    if (def.mod === "caps") return root.capsActive
    return false
  }

  function pressKey(def) {
    if (!def) return
    if (def.type === "close") {
      root.oskOpen = false
      root.stopRepeat()
      return
    }
    if (!root.lockActive) return
    if (def.type === "page") {
      root.accentsMode = !root.accentsMode
      root.shiftActive = false
      return
    }
    if (def.type === "mod") {
      if (def.mod === "shift") root.shiftActive = !root.shiftActive
      else if (def.mod === "caps") root.capsActive = !root.capsActive
      return
    }
    if (def.type === "backspace") {
      root.backspace()
      return
    }
    if (def.type === "clear") {
      root.clearAll()
      root.shiftActive = false
      return
    }
    if (def.type === "enter") {
      root.shiftActive = false
      root.stopRepeat()
      root.submit()
      return
    }
    if (def.type === "space") {
      root.typeText(" ")
      root.shiftActive = false
      return
    }
    if (def.type === "char") {
      var ch = def.sym ? (root.shiftActive ? def.upper : def.lower) : (root.upper ? def.upper : def.lower)
      root.typeText(ch)
      root.shiftActive = false
    }
  }

  readonly property var rows: [
    [
      { lower: "`", upper: "~", type: "char", sym: true, w: 1.0 },
      { lower: "1", upper: "!", type: "char", sym: true, w: 1.0 },
      { lower: "2", upper: "@", type: "char", sym: true, w: 1.0 },
      { lower: "3", upper: "#", type: "char", sym: true, w: 1.0 },
      { lower: "4", upper: "$", type: "char", sym: true, w: 1.0 },
      { lower: "5", upper: "%", type: "char", sym: true, w: 1.0 },
      { lower: "6", upper: "^", type: "char", sym: true, w: 1.0 },
      { lower: "7", upper: "&", type: "char", sym: true, w: 1.0 },
      { lower: "8", upper: "*", type: "char", sym: true, w: 1.0 },
      { lower: "9", upper: "(", type: "char", sym: true, w: 1.0 },
      { lower: "0", upper: ")", type: "char", sym: true, w: 1.0 },
      { lower: "-", upper: "_", type: "char", sym: true, w: 1.0 },
      { lower: "=", upper: "+", type: "char", sym: true, w: 1.0 },
      { label: "⌫", type: "backspace", w: 1.8, modStyle: true, repeat: true } // i18n: ignore
    ],
    [
      { labelKey: "lock.oskClear", type: "clear", w: 1.4, modStyle: true },
      { lower: "q", upper: "Q", type: "char", w: 1.0 },
      { lower: "w", upper: "W", type: "char", w: 1.0 },
      { lower: "e", upper: "E", type: "char", w: 1.0 },
      { lower: "r", upper: "R", type: "char", w: 1.0 },
      { lower: "t", upper: "T", type: "char", w: 1.0 },
      { lower: "y", upper: "Y", type: "char", w: 1.0 },
      { lower: "u", upper: "U", type: "char", w: 1.0 },
      { lower: "i", upper: "I", type: "char", w: 1.0 },
      { lower: "o", upper: "O", type: "char", w: 1.0 },
      { lower: "p", upper: "P", type: "char", w: 1.0 },
      { lower: "[", upper: "{", type: "char", sym: true, w: 1.0 },
      { lower: "]", upper: "}", type: "char", sym: true, w: 1.0 },
      { lower: "\\", upper: "|", type: "char", sym: true, w: 1.4 }
    ],
    [
      { labelKey: "lock.oskCaps", type: "mod", mod: "caps", w: 1.7, modStyle: true },
      { lower: "a", upper: "A", type: "char", w: 1.0 },
      { lower: "s", upper: "S", type: "char", w: 1.0 },
      { lower: "d", upper: "D", type: "char", w: 1.0 },
      { lower: "f", upper: "F", type: "char", w: 1.0 },
      { lower: "g", upper: "G", type: "char", w: 1.0 },
      { lower: "h", upper: "H", type: "char", w: 1.0 },
      { lower: "j", upper: "J", type: "char", w: 1.0 },
      { lower: "k", upper: "K", type: "char", w: 1.0 },
      { lower: "l", upper: "L", type: "char", w: 1.0 },
      { lower: ";", upper: ":", type: "char", sym: true, w: 1.0 },
      { lower: "'", upper: "\"", type: "char", sym: true, w: 1.0 },
      { labelKey: "lock.oskEnter", type: "enter", w: 2.1, modStyle: true }
    ],
    [
      { labelKey: "lock.oskShift", prefix: "⇧ ", type: "mod", mod: "shift", w: 2.2, modStyle: true },
      { lower: "z", upper: "Z", type: "char", w: 1.0 },
      { lower: "x", upper: "X", type: "char", w: 1.0 },
      { lower: "c", upper: "C", type: "char", w: 1.0 },
      { lower: "v", upper: "V", type: "char", w: 1.0 },
      { lower: "b", upper: "B", type: "char", w: 1.0 },
      { lower: "n", upper: "N", type: "char", w: 1.0 },
      { lower: "m", upper: "M", type: "char", w: 1.0 },
      { lower: ",", upper: "<", type: "char", sym: true, w: 1.0 },
      { lower: ".", upper: ">", type: "char", sym: true, w: 1.0 },
      { lower: "/", upper: "?", type: "char", sym: true, w: 1.0 },
      { label: "⇧", type: "mod", mod: "shift", w: 1.6, modStyle: true } // i18n: ignore
    ],
    [
      { type: "page", w: 1.4, modStyle: true },
      { labelKey: "lock.oskSpace", type: "space", w: 7.6, repeat: true },
      { label: "✕", type: "close", w: 1.4, closeStyle: true } // i18n: ignore
    ]
  ]

  // Extended Latin & currency page so non-US passwords (e.g. French é,
  // German ü/ß, Spanish ñ, Nordic ø/å, Polish ł) can be entered without a
  // physical keyboard.
  readonly property var accentRows: [
    [
      { lower: "é", upper: "É", type: "char", w: 1.0 },
      { lower: "è", upper: "È", type: "char", w: 1.0 },
      { lower: "ê", upper: "Ê", type: "char", w: 1.0 },
      { lower: "ë", upper: "Ë", type: "char", w: 1.0 },
      { lower: "á", upper: "Á", type: "char", w: 1.0 },
      { lower: "à", upper: "À", type: "char", w: 1.0 },
      { lower: "â", upper: "Â", type: "char", w: 1.0 },
      { lower: "ä", upper: "Ä", type: "char", w: 1.0 },
      { lower: "ã", upper: "Ã", type: "char", w: 1.0 },
      { lower: "å", upper: "Å", type: "char", w: 1.0 },
      { label: "⌫", type: "backspace", w: 1.6, modStyle: true, repeat: true } // i18n: ignore
    ],
    [
      { labelKey: "lock.oskClear", type: "clear", w: 1.4, modStyle: true },
      { lower: "í", upper: "Í", type: "char", w: 1.0 },
      { lower: "ì", upper: "Ì", type: "char", w: 1.0 },
      { lower: "î", upper: "Î", type: "char", w: 1.0 },
      { lower: "ï", upper: "Ï", type: "char", w: 1.0 },
      { lower: "ó", upper: "Ó", type: "char", w: 1.0 },
      { lower: "ò", upper: "Ò", type: "char", w: 1.0 },
      { lower: "ô", upper: "Ô", type: "char", w: 1.0 },
      { lower: "ö", upper: "Ö", type: "char", w: 1.0 },
      { lower: "õ", upper: "Õ", type: "char", w: 1.0 },
      { lower: "ø", upper: "Ø", type: "char", w: 1.0 }
    ],
    [
      { labelKey: "lock.oskCaps", type: "mod", mod: "caps", w: 1.5, modStyle: true },
      { lower: "ú", upper: "Ú", type: "char", w: 1.0 },
      { lower: "ù", upper: "Ù", type: "char", w: 1.0 },
      { lower: "û", upper: "Û", type: "char", w: 1.0 },
      { lower: "ü", upper: "Ü", type: "char", w: 1.0 },
      { lower: "ç", upper: "Ç", type: "char", w: 1.0 },
      { lower: "ñ", upper: "Ñ", type: "char", w: 1.0 },
      { lower: "ß", upper: "ẞ", type: "char", w: 1.0 },
      { lower: "ý", upper: "Ý", type: "char", w: 1.0 },
      { labelKey: "lock.oskEnter", type: "enter", w: 1.9, modStyle: true }
    ],
    [
      { labelKey: "lock.oskShift", prefix: "⇧ ", type: "mod", mod: "shift", w: 1.8, modStyle: true },
      { lower: "æ", upper: "Æ", type: "char", w: 1.0 },
      { lower: "œ", upper: "Œ", type: "char", w: 1.0 },
      { lower: "ł", upper: "Ł", type: "char", w: 1.0 },
      { lower: "š", upper: "Š", type: "char", w: 1.0 },
      { lower: "ž", upper: "Ž", type: "char", w: 1.0 },
      { lower: "ć", upper: "Ć", type: "char", w: 1.0 },
      { lower: "č", upper: "Č", type: "char", w: 1.0 },
      { lower: "€", upper: "£", type: "char", sym: true, w: 1.0 },
      { lower: "°", upper: "±", type: "char", sym: true, w: 1.0 }
    ],
    [
      { type: "page", w: 1.4, modStyle: true },
      { labelKey: "lock.oskSpace", type: "space", w: 7.6, repeat: true },
      { label: "✕", type: "close", w: 1.4, closeStyle: true } // i18n: ignore
    ]
  ]

  readonly property var activeRows: accentsMode ? accentRows : rows

  // Subtle toggle button shown only when no physical keyboard is connected (or
  // detection repeatedly fails) and the lockscreen OSK is closed.
  Rectangle {
    objectName: "lockOskToggle"
    visible: root.available && !root.oskOpen
    width: 52
    height: 52
    radius: width / 2
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.margins: 24
    color: toggleMouse.pressed ? root.accentColor : Qt.rgba(root.bgColor.r, root.bgColor.g, root.bgColor.b, 0.90)
    border.width: 1.5
    border.color: root.borderColor

    Text {
      anchors.centerIn: parent
      textFormat: Text.PlainText
      text: "󰌌"
      font.family: root.uiFont
      font.pixelSize: 22
      color: toggleMouse.pressed ? root.bgColor : root.fgColor
    }

    MouseArea {
      id: toggleMouse
      anchors.fill: parent
      onClicked: root.oskOpen = true
    }
  }

  // On-screen keyboard docked to the bottom of the lock screen surface.
  Rectangle {
    id: panel
    objectName: "lockOskPanel"
    visible: root.active
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    anchors.leftMargin: 10
    anchors.rightMargin: 10
    anchors.bottomMargin: 10
    height: root.panelHeight
    radius: Math.max(10, root.keyRadius + 4)
    color: Qt.rgba(root.bgColor.r, root.bgColor.g, root.bgColor.b, 0.96)
    border.width: 1.5
    border.color: Qt.rgba(root.borderColor.r, root.borderColor.g, root.borderColor.b, 0.75)

    // Absorb taps in the padding/gaps between keys so they don't fall through
    // to the lock screen background.
    MouseArea {
      anchors.fill: parent
    }

    ColumnLayout {
      anchors.fill: parent
      anchors.margins: 10
      spacing: 7

      Repeater {
        model: root.activeRows

        RowLayout {
          id: keyRow
          required property var modelData
          Layout.fillWidth: true
          Layout.fillHeight: true
          spacing: 6

          Repeater {
            model: keyRow.modelData

            Rectangle {
              id: keyRect
              required property var modelData
              readonly property bool isModOn: root.isModActive(modelData)
              readonly property bool isClose: modelData.closeStyle === true
              readonly property bool isMod: modelData.modStyle === true

              Layout.fillWidth: true
              Layout.fillHeight: true
              Layout.preferredWidth: Math.round((modelData.w || 1.0) * 100)
              radius: root.keyRadius

              color: keyMouse.pressed
                ? root.keyBgPressed
                : (isModOn
                    ? root.accentColor
                    : (isClose
                        ? Qt.rgba(root.errorColor.r, root.errorColor.g, root.errorColor.b, 0.25)
                        : (isMod ? root.modBg : root.keyBg)))

              border.width: 1
              border.color: isModOn
                ? root.accentColor
                : (isClose
                    ? Qt.rgba(root.errorColor.r, root.errorColor.g, root.errorColor.b, 0.65)
                    : root.keyBorder)

              Text {
                anchors.centerIn: parent
                textFormat: Text.PlainText
                text: root.keyLabel(keyRect.modelData)
                font.family: root.uiFont
                font.pixelSize: keyRect.modelData.type === "char" ? 18 : 14
                font.bold: keyRect.isModOn || keyRect.isClose
                color: keyRect.isModOn
                  ? root.bgColor
                  : (keyRect.isClose ? root.errorColor : root.fgColor)
              }

              MouseArea {
                id: keyMouse
                anchors.fill: parent
                enabled: root.lockActive || keyRect.isClose
                preventStealing: true
                onPressed: {
                  root.pressKey(keyRect.modelData)
                  root.startRepeat(keyRect.modelData)
                }
                onReleased: root.stopRepeat()
                onCanceled: root.stopRepeat()
              }
            }
          }
        }
      }
    }
  }
}
