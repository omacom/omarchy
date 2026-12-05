#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# default/splash/ui/SplashContent.qml and TouchKeyboard.qml provide an opt-in
# US QWERTY ASCII touch keyboard for the boot unlock prompt without changing
# physical keyboard input or instantiating the keyboard on the login screen.

# /usr/bin/qmltestrunner is the Qt 5 binary, which exits 0 having run nothing.
qml_test_runner=/usr/lib/qt6/bin/qmltestrunner
if [[ ! -x $qml_test_runner ]]; then
  skip "qt6 qmltestrunner not found; skipping the splash's touch keyboard"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

cat >"$test_tmp/tst_touch_keyboard.qml" <<QML
import QtQuick
import QtTest
import "file://$ROOT/default/splash/ui"

Item {
  id: harness

  width: 960
  height: 540

  QtObject {
    id: mockShell

    property string phase: "password"
    property real progress: 0
    property string message: ""
    property var colors: ({
      background: "#1a1b26",
      foreground: "#c0caf5",
      accent: "#7aa2f7",
      error: "#f7768e"
    })
    property int submits: 0
    property int dismisses: 0
    property int pointerShows: 0
    property string submittedText: ""

    readonly property Password password: Password {
      editable: mockShell.phase === "password"
    }

    readonly property Layouts layouts: Layouts {
      layout: "dk,us"
    }

    function submit() {
      if (phase !== "password") return
      submittedText = password.take()
      submits++
      phase = "progress"
    }

    function dismiss() {
      dismisses++
    }

    function showPointer() {
      pointerShows++
    }
  }

  SplashContent {
    id: splash
    anchors.fill: parent
    shell: mockShell
    bootTouchKeyboard: true
  }

  TestCase {
    name: "SplashTouchKeyboard"
    when: windowShown

    function find(name) {
      const item = findChild(splash, name)
      verify(item !== null, name + " exists")
      return item
    }

    function tapItem(item) {
      const touch = touchEvent(item)
      touch.press(0, item, item.width / 2, item.height / 2).commit()
      touch.release(0, item, item.width / 2, item.height / 2).commit()
      wait(30)
    }

    function tapKey(value) {
      const kb = find("boot-touch-keyboard")
      const item = findChild(kb, "key-" + value)
      verify(item !== null, "key-" + value + " exists")
      tapItem(item)
    }

    function openKeyboardByTouch() {
      tapItem(find("boot-touch-keyboard-field-tap"))
      verify(splash.touchKeyboardOpen, "touch opens keyboard")
      verify(find("boot-touch-keyboard-loader").item !== null, "loader instantiates keyboard")
    }

    function rectFor(item) {
      const p = item.mapToItem(splash, 0, 0)
      return { x: p.x, y: p.y, r: p.x + item.width, b: p.y + item.height, w: item.width, h: item.height }
    }

    function verifyInBounds(rect, label, w, h) {
      verify(rect.x >= 0, label + " x >= 0 (" + rect.x + ")")
      verify(rect.y >= 0, label + " y >= 0 (" + rect.y + ")")
      verify(rect.r <= w, label + " right <= " + w + " (" + rect.r + ")")
      verify(rect.b <= h, label + " bottom <= " + h + " (" + rect.b + ")")
    }

    // Every label fits its key, and a narrow key doesn't shrink a
    // one-character label: only the key's height and the 22 px cap do.
    function verifyKeyLabels(kb, rows, tag) {
      for (let r = 0; r < rows.length; r++) {
        for (let k = 0; k < rows[r].length; k++) {
          const name = "key-" + rows[r][k]
          const cap = findChild(kb, name)
          verify(cap !== null, tag + " " + name + " exists")
          const label = findChild(cap, "key-label")
          verify(label !== null, tag + " " + name + " has a label")
          verify(label.contentWidth <= cap.width, tag + " " + name + " label fits its key's width (" + label.contentWidth + " in " + cap.width + ")")
          verify(label.contentHeight <= cap.height, tag + " " + name + " label fits its key's height")
          if (label.text.length === 1) {
            const expected = Math.min(22, cap.height * 0.49)
            verify(label.font.pixelSize >= Math.floor(expected) - 1, tag + " " + name + " label is not shrunk by the key's width (" + label.font.pixelSize + " px, expected " + expected + ")")
          }
        }
      }
    }

    function verifyNoOverlap(a, nameA, b, nameB) {
      const separated = a.r <= b.x || b.r <= a.x || a.b <= b.y || b.b <= a.y
      verify(separated, nameA + " and " + nameB + " do not overlap")
    }

    function init() {
      harness.width = 960
      harness.height = 540
      splash.bootTouchKeyboard = true
      splash.touchKeyboardOpen = false
      mockShell.phase = "password"
      mockShell.progress = 0
      mockShell.message = ""
      mockShell.submits = 0
      mockShell.dismisses = 0
      mockShell.submittedText = ""
      mockShell.password.clear()
      mockShell.password.failed = false
      mockShell.password.revealed = false
      mockShell.password.revealHeld = false
      mockShell.layouts.layout = "dk,us"
      mockShell.layouts.index = 0
      find("splash-input").forceActiveFocus()
      wait(30)
    }

    function test_touch_opens_and_mouse_does_not() {
      const fieldTap = find("boot-touch-keyboard-field-tap")
      const loader = find("boot-touch-keyboard-loader")
      const eye = find("splash-eye")

      verify(!loader.active && loader.item === null, "keyboard not instantiated initially")

      mouseClick(fieldTap, fieldTap.width / 2, fieldTap.height / 2)
      wait(30)
      verify(!splash.touchKeyboardOpen, "mouse click does not open keyboard")
      verify(!loader.active && loader.item === null, "mouse click does not instantiate keyboard")

      tapItem(eye)
      verify(mockShell.password.revealed, "tapping eye toggles reveal")
      verify(!splash.touchKeyboardOpen, "tapping eye does not open keyboard")

      openKeyboardByTouch()
      verify(!mockShell.password.revealed, "opening keyboard hides revealed password")
    }

    function test_close_key_and_phase_exit_close_keyboard() {
      const loader = find("boot-touch-keyboard-loader")
      openKeyboardByTouch()

      tapKey("@close")
      verify(!splash.touchKeyboardOpen, "Hide key closes keyboard")
      verify(!loader.active && loader.item === null, "Loader unloads keyboard on Hide")

      openKeyboardByTouch()
      mockShell.phase = "progress"
      wait(30)
      verify(!splash.touchKeyboardOpen, "leaving password phase closes keyboard")
      verify(!loader.active && loader.item === null, "Loader unloads keyboard in progress phase")
    }

    function test_reopen_and_type_after_failed_password() {
      const loader = find("boot-touch-keyboard-loader")
      openKeyboardByTouch()

      tapKey("b")
      tapKey("a")
      tapKey("d")
      tapKey("@enter")
      compare(mockShell.submits, 1)
      compare(mockShell.submittedText, "bad")
      compare(mockShell.phase, "progress")
      verify(!loader.active && loader.item === null)

      mockShell.password.failed = true
      mockShell.phase = "password"
      wait(30)
      verify(!splash.touchKeyboardOpen, "stays closed after failed attempt until tapped")

      openKeyboardByTouch()
      tapKey("g")
      tapKey("o")
      tapKey("o")
      tapKey("d")
      tapKey("@enter")
      compare(mockShell.submits, 2)
      compare(mockShell.submittedText, "good")
    }

    function test_greeter_never_instantiates_keyboard() {
      splash.bootTouchKeyboard = false
      const loader = find("boot-touch-keyboard-loader")
      const fieldTap = find("boot-touch-keyboard-field-tap")

      tapItem(fieldTap)
      verify(!splash.touchKeyboardOpen)
      verify(!loader.active && loader.item === null)
    }

    function test_keys_shift_space_symbols_backspace_and_submit() {
      openKeyboardByTouch()
      const kb = find("boot-touch-keyboard")

      compare(kb.labelFor("@back"), "Del")
      compare(kb.labelFor("@close"), "Hide")

      tapKey("a")
      tapKey("@shift")
      verify(kb.shifted)
      tapKey("b")
      verify(!kb.shifted, "shift resets after a letter")

      tapKey("@shift")
      verify(kb.shifted)
      tapKey("@space")
      verify(!kb.shifted, "shift resets after Space")

      tapKey("@shift")
      tapKey("1")
      tapKey("@symbols")
      verify(kb.symbols)
      tapKey("#")
      tapKey("@symbols")
      verify(!kb.symbols)
      tapKey("@space")
      tapKey("z")
      tapKey("@back")
      compare(mockShell.password.text, "aB !# ")

      tapKey("@enter")
      compare(mockShell.submits, 1)
      compare(mockShell.submittedText, "aB !# ")
      compare(mockShell.password.text, "")
    }

    function test_physical_keyboard_with_touch_keyboard_open() {
      openKeyboardByTouch()
      const input = find("splash-input")
      verify(input.activeFocus)

      keyClick(Qt.Key_X)
      tapKey("y")
      keyClick(Qt.Key_Backspace)
      compare(mockShell.password.text, "x")

      keyClick(Qt.Key_Tab)
      verify(mockShell.password.revealed, "Tab still toggles visibility")
      keyClick(Qt.Key_Backtab, Qt.ShiftModifier)
      compare(mockShell.layouts.label, "US", "Shift+Tab still switches layout")
      keyClick(Qt.Key_Escape)
      compare(mockShell.dismisses, 1, "Escape still dismisses splash")
    }

    function test_geometry_no_overlap_and_in_bounds() {
      const sizes = [
        [960, 540],
        [1920, 1080],
        [640, 360],
        [480, 300],
        [480, 800],
        [360, 640]
      ]

      for (let i = 0; i < sizes.length; i++) {
        const w = sizes[i][0]
        const h = sizes[i][1]
        harness.width = w
        harness.height = h
        splash.touchKeyboardOpen = false
        mockShell.message = "Restoring snapshot..."
        mockShell.layouts.layout = "dk,us"
        wait(30)

        const logo = find("splash-logo")
        const field = find("splash-field")
        const message = find("splash-message")
        const layoutInd = find("splash-layout-indicator")
        const loader = find("boot-touch-keyboard-loader")

        verify(loader.item === null, w + "x" + h + " closed has no keyboard instance")
        verify(Math.abs((logo.y + logo.height / 2) - h / 2) < 1, w + "x" + h + " closed logo is centered")

        openKeyboardByTouch()
        verify(layoutInd.visible, w + "x" + h + " layout indicator remains visible")

        const rLogo = rectFor(logo)
        const rField = rectFor(field)
        const rMsg = rectFor(message)
        const rKb = rectFor(loader)
        const rLayout = rectFor(layoutInd)

        const tag = w + "x" + h
        const kb = loader.item
        verifyKeyLabels(kb, kb.alphabet, tag)
        tapKey("@symbols")
        verifyKeyLabels(kb, kb.symbolLayout, tag + " symbols")
        tapKey("@symbols")
        verifyInBounds(rLogo, tag + " logo", w, h)
        verifyInBounds(rField, tag + " field", w, h)
        verifyInBounds(rMsg, tag + " message", w, h)
        verifyInBounds(rKb, tag + " keyboard", w, h)
        verifyInBounds(rLayout, tag + " layout", w, h)

        const items = [
          [rLogo, "logo"],
          [rField, "field"],
          [rMsg, "message"],
          [rKb, "keyboard"],
          [rLayout, "layout"]
        ]
        for (let a = 0; a < items.length; a++) {
          for (let b = a + 1; b < items.length; b++) {
            verifyNoOverlap(items[a][0], tag + " " + items[a][1], items[b][0], tag + " " + items[b][1])
          }
        }
      }
    }
  }
}
QML

output=$(QT_QPA_PLATFORM=offscreen "$qml_test_runner" -input "$test_tmp/tst_touch_keyboard.qml" -o -,txt 2>&1) ||
  fail "the splash's touch keyboard edits, submits, stays opt-in, and preserves physical input" "$output"
pass "the splash's touch keyboard edits, submits, stays opt-in, and preserves physical input"
