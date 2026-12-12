import QtQuick
import QtTest
import Quickshell
import Quickshell.Io
import qs.Commons as Commons
import "plugins/lock" as Lock

ShellRoot {
  Window {
    visible: true
    width: 800
    height: 600

    Lock.LockView {
      id: view
      anchors.fill: parent
      loadBackground: false
      onPasswordTextEdited: value => passwordText = value
      onSubmitPassword: value => result.setText(JSON.stringify({ ok: value === "X!" && passwordText === "" }))
    }

    FileView {
      id: result
      path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
      preload: false
      printErrors: false
      blockWrites: true
    }
    TestEvent { id: events }
    Timer {
      running: true
      repeat: true
      interval: 100
      property int step: 0
      readonly property var keys: ["⇧", "X", "y", "⌫", "#+=", "!", Commons.I18n.t("common.confirm")]

      function findKey(item, label) {
        if (!item.visible) return null
        if (item.text === label) return item
        for (const child of item.children) {
          const key = findKey(child, label)
          if (key) return key
        }
        return null
      }

      onTriggered: {
        const target = step === 0 ? view : findKey(view, keys[step - 1])
        if (!target) {
          result.setText(JSON.stringify({ ok: false, missingKey: keys[step - 1] }))
          stop()
          return
        }
        const tap = events.touchEvent(target)
        tap.press(0, target, target.width / 2, target.height / 2).commit()
        tap.release(0, target, target.width / 2, target.height / 2).commit()
        if (++step > keys.length) stop()
      }
    }
  }
}
