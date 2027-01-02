import QtQuick
import QtQuick.Controls
import QtTest
import Quickshell
import Quickshell.Io
import qs.Ui as Ui

// Verifies that Ui.Button, Ui.PanelActionButton, Ui.HeroButton, and raw
// PanelToolTip dismiss on press (for buttons) and never swallow clicks even
// when a tooltip overlaps its own control in a compact window.
ShellRoot {
  id: root

  property var failures: []
  property int uiBtnClicks: 0
  property int actionBtnClicks: 0
  property int heroBtnClicks: 0
  property int rawClicks: 0
  property int outsideClicks: 0
  property int pinnedParentClicks: 0
  property bool showWrapProbe: false
  property bool pinnedVisible: false
  property int pinnedClosePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutsideParent | Popup.CloseOnReleaseOutsideParent
  property int readyTries: 0
  property var steps: []
  property int step: 0

  function check(cond, msg) {
    if (!cond) failures.push(String(msg))
  }

  function findToolTip(item) {
    if (!item || !item.data) return null
    for (var i = 0; i < item.data.length; i++) {
      var child = item.data[i]
      if (child && typeof child.opened === "boolean" && typeof child.implicitContentWidth === "number") {
        return child
      }
    }
    return null
  }

  function finish() {
    readyPoll.stop()
    stepper.stop()
    result.setText(JSON.stringify({ ok: failures.length === 0, failures: failures }))
  }

  TestCase {
    id: tc
    name: "tooltip-click-passthrough"
    when: false
  }

  FileView {
    id: result
    path: Quickshell.env("OMARCHY_QML_TEST_RESULT")
    atomicWrites: true
  }

  PanelWindow {
    id: win
    visible: true
    implicitWidth: 460
    implicitHeight: 52
    exclusiveZone: 0
    anchors {
      top: true
      left: true
    }
    color: "#1a1b26"

    Row {
      id: controlsRow
      x: 16
      anchors.verticalCenter: parent.verticalCenter
      spacing: 12

      Ui.Button {
        id: uiBtn
        anchors.verticalCenter: parent.verticalCenter
        text: "Save"
        tooltipText: "Save current changes"
        onClicked: root.uiBtnClicks++
      }

      Ui.PanelActionButton {
        id: actionBtn
        anchors.verticalCenter: parent.verticalCenter
        iconText: "x"
        tooltipText: "Remove item"
        onClicked: root.actionBtnClicks++
      }

      Ui.HeroButton {
        id: heroBtn
        anchors.verticalCenter: parent.verticalCenter
        glyph: "+"
        tooltip: "Add entry"
        onClicked: root.heroBtnClicks++
      }

      Rectangle {
        id: rawTarget
        anchors.verticalCenter: parent.verticalCenter
        width: 34
        height: 28
        color: "#334455"

        MouseArea {
          id: rawMouse
          anchors.fill: parent
          hoverEnabled: true
          onClicked: root.rawClicks++
        }

        Ui.PanelToolTip {
          id: rawTip
          visible: rawMouse.containsMouse
          text: "Raw mouse tooltip"
        }
      }
    }

    Row {
      id: siblingRow
      x: 240
      anchors.verticalCenter: parent.verticalCenter
      spacing: 10

      Rectangle {
        id: leftSibling
        width: 20
        height: 20
        color: "steelblue"
      }

      Ui.PanelToolTip {
        id: rowTip
        text: "Row tooltip"
      }

      Rectangle {
        id: rightSibling
        width: 20
        height: 20
        color: "coral"
      }
    }

    Item {
      id: wrapHost
      x: 330
      y: 20
      width: 10
      height: 10

      Ui.PanelToolTip {
        id: singleLineTip
        visible: root.showWrapProbe
        delay: 0
        text: "Short"
      }

      Ui.PanelToolTip {
        id: wrappedTip
        visible: root.showWrapProbe
        delay: 0
        implicitWidth: Math.min(implicitContentWidth + leftPadding + rightPadding, 100)
        text: "This is a long tooltip message that should wrap cleanly across multiple lines"
      }
    }

    Rectangle {
      id: outsideTarget
      x: 358
      y: 14
      width: 28
      height: 24
      color: "#445566"

      MouseArea {
        anchors.fill: parent
        onClicked: root.outsideClicks++
      }
    }

    Rectangle {
      id: pinnedTarget
      x: 418
      y: 14
      width: 24
      height: 24
      color: "#556677"

      MouseArea {
        anchors.fill: parent
        onClicked: root.pinnedParentClicks++
      }

      Ui.PanelToolTip {
        id: pinnedTip
        // Keep both click targets clear so only the parent check can spare the inside press.
        x: outsideTarget.x - pinnedTarget.x - width - 10
        visible: root.pinnedVisible
        delay: 0
        closePolicy: root.pinnedClosePolicy
        text: "Pin"
      }
    }
  }

  Component.onCompleted: {
    steps = [
      // (a) Ui.Button: hover -> opens -> press dismisses -> release clicks
      [function() {
        tc.mouseMove(win.contentItem, 2, 2)
        tc.mouseMove(uiBtn, uiBtn.width / 2, uiBtn.height / 2)
      }, 550],
      [function() {
        var tip = root.findToolTip(uiBtn)
        root.check(tip !== null, "Ui.Button exposes internal PanelToolTip")
        if (!tip) return
        root.check(tip.opened === true, "Ui.Button tooltip opens after hover delay")
        tc.mousePress(uiBtn, uiBtn.width / 2, uiBtn.height / 2, Qt.LeftButton)
        root.check(tip.opened === false, "Ui.Button tooltip dismisses immediately on press")
        tc.mouseRelease(uiBtn, uiBtn.width / 2, uiBtn.height / 2, Qt.LeftButton)
        root.check(root.uiBtnClicks === 1, "Ui.Button click succeeds after tooltip dismiss: " + root.uiBtnClicks)
        tc.mouseMove(uiBtn, uiBtn.width / 2 + 1, uiBtn.height / 2)
      }, 550],
      [function() {
        var tip = root.findToolTip(uiBtn)
        root.check(tip && tip.opened === true, "Ui.Button tooltip reopens on re-hover")
        tc.mouseMove(win.contentItem, 2, 2)
        root.check(tip && tip.opened === false, "Ui.Button tooltip closes when pointer leaves")
        tc.mousePress(uiBtn, uiBtn.width / 2, uiBtn.height / 2, Qt.LeftButton)
      }, 550],
      [function() {
        var tip = root.findToolTip(uiBtn)
        root.check(tip && tip.opened === false, "Ui.Button tooltip stays closed during press and hold")
        tc.mouseRelease(uiBtn, uiBtn.width / 2, uiBtn.height / 2, Qt.LeftButton)
        root.check(root.uiBtnClicks === 2, "Ui.Button press-and-hold click succeeds: " + root.uiBtnClicks)
        tc.mouseMove(win.contentItem, 2, 2)

        // (b) Ui.PanelActionButton: hover -> opens -> press dismisses -> click succeeds
        tc.mouseMove(actionBtn, actionBtn.width / 2, actionBtn.height / 2)
      }, 550],
      [function() {
        var tip = root.findToolTip(actionBtn)
        root.check(tip !== null, "Ui.PanelActionButton exposes internal PanelToolTip")
        if (tip) {
          root.check(tip.opened === true, "Ui.PanelActionButton tooltip opens after hover delay")
          tc.mousePress(actionBtn, actionBtn.width / 2, actionBtn.height / 2, Qt.LeftButton)
          root.check(tip.opened === false, "Ui.PanelActionButton tooltip dismisses immediately on press")
          tc.mouseRelease(actionBtn, actionBtn.width / 2, actionBtn.height / 2, Qt.LeftButton)
          root.check(root.actionBtnClicks === 1, "Ui.PanelActionButton click succeeds: " + root.actionBtnClicks)
        }
        tc.mouseMove(win.contentItem, 2, 2)

        // (c) Ui.HeroButton: hover -> opens -> press dismisses -> click succeeds
        tc.mouseMove(heroBtn, heroBtn.width / 2, heroBtn.height / 2)
      }, 550],
      [function() {
        var tip = root.findToolTip(heroBtn)
        root.check(tip !== null, "Ui.HeroButton exposes internal PanelToolTip")
        if (tip) {
          root.check(tip.opened === true, "Ui.HeroButton tooltip opens after hover delay")
          tc.mousePress(heroBtn, heroBtn.width / 2, heroBtn.height / 2, Qt.LeftButton)
          root.check(tip.opened === false, "Ui.HeroButton tooltip dismisses immediately on press")
          tc.mouseRelease(heroBtn, heroBtn.width / 2, heroBtn.height / 2, Qt.LeftButton)
          root.check(root.heroBtnClicks === 1, "Ui.HeroButton click succeeds: " + root.heroBtnClicks)
        }
        tc.mouseMove(win.contentItem, 2, 2)

        // (d) Raw MouseArea + PanelToolTip without !pressed: overlapping tooltip never swallows clicks
        tc.mouseMove(rawTarget, rawTarget.width / 2, rawTarget.height / 2)
      }, 550],
      [function() {
        root.check(rawTip.opened === true, "raw PanelToolTip opens after hover delay")
        var overlay = rawTarget.Overlay.overlay
        var surface = rawTip._surface
        var center = overlay ? rawTarget.mapToItem(overlay, rawTarget.width / 2, rawTarget.height / 2) : null
        var overlaps = !!(overlay && surface && surface.visible
          && center.x >= surface.x && center.x <= surface.x + surface.width
          && center.y >= surface.y && center.y <= surface.y + surface.height)
        root.check(overlaps, "raw PanelToolTip overlaps rawTarget center before click: center="
          + (center ? center.x + "," + center.y : "null")
          + " surface=" + (surface ? surface.x + "," + surface.y + " " + surface.width + "x" + surface.height : "null"))
        tc.mouseClick(rawTarget, rawTarget.width / 2, rawTarget.height / 2, Qt.LeftButton)
        root.check(root.rawClicks === 1, "raw MouseArea click succeeds through open overlapping tooltip: " + root.rawClicks)
        tc.mouseMove(win.contentItem, 2, 2)

        // (e) Capped implicitWidth wraps cleanly without binding loops
        root.showWrapProbe = true
      }, 50],
      [function() {
        root.check(singleLineTip.opened === true && wrappedTip.opened === true, "wrap probe tooltips open immediately with delay 0")
        root.check(wrappedTip.width > 0 && wrappedTip.width <= 100, "wrapped PanelToolTip respects capped width <= 100: " + wrappedTip.width)
        root.check(singleLineTip.height > 0 && wrappedTip.height > singleLineTip.height, "wrapped PanelToolTip grows taller than single line: " + wrappedTip.height + " vs " + singleLineTip.height)

        // (f) PanelToolTip inside a Row adds zero width or spacing offset
        root.check(leftSibling.x === 0, "left Row sibling starts at x=0: " + leftSibling.x)
        root.check(rightSibling.x === leftSibling.width + siblingRow.spacing, "PanelToolTip inside Row adds zero spacing offset: " + rightSibling.x)
        root.check(siblingRow.implicitWidth === leftSibling.width + siblingRow.spacing + rightSibling.width, "PanelToolTip inside Row adds zero implicitWidth: " + siblingRow.implicitWidth)

        // (g) Pinned tooltip (visible stays true): closePolicy outside press/release and NoAutoClose
        root.showWrapProbe = false
        root.pinnedClosePolicy = Popup.CloseOnPressOutsideParent
        root.pinnedVisible = true
      }, 20],
      [function() {
        root.check(pinnedTip.opened === true, "pinned PanelToolTip opens immediately with delay 0")

        // Click inside declaring parent does not dismiss CloseOnPressOutsideParent and still clicks parent
        tc.mousePress(pinnedTarget, pinnedTarget.width / 2, pinnedTarget.height / 2, Qt.LeftButton)
        root.check(pinnedTip.opened === true, "CloseOnPressOutsideParent stays open on press inside parent")
        tc.mouseRelease(pinnedTarget, pinnedTarget.width / 2, pinnedTarget.height / 2, Qt.LeftButton)
        root.check(pinnedTip.opened === true, "CloseOnPressOutsideParent stays open on release inside parent")
        root.check(root.pinnedParentClicks === 1, "parent click succeeds while pinned tooltip is open: " + root.pinnedParentClicks)

        // Outside press dismisses CloseOnPressOutsideParent while visible stays true, and click reaches target
        tc.mousePress(outsideTarget, outsideTarget.width / 2, outsideTarget.height / 2, Qt.LeftButton)
        root.check(root.pinnedVisible === true, "pinned visible binding remains true on outside press")
        root.check(pinnedTip.opened === false, "CloseOnPressOutsideParent dismisses immediately on outside press")
        tc.mouseRelease(outsideTarget, outsideTarget.width / 2, outsideTarget.height / 2, Qt.LeftButton)
        root.check(root.outsideClicks === 1, "outside target click succeeds after CloseOnPressOutsideParent dismiss: " + root.outsideClicks)

        // CloseOnReleaseOutsideParent stays open on outside press, dismisses on outside release, and click reaches target
        root.pinnedVisible = false
        root.pinnedClosePolicy = Popup.CloseOnReleaseOutsideParent
        root.pinnedVisible = true
        root.check(pinnedTip.opened === true, "pinned PanelToolTip reopens for CloseOnReleaseOutsideParent")
        tc.mousePress(outsideTarget, outsideTarget.width / 2, outsideTarget.height / 2, Qt.LeftButton)
        root.check(pinnedTip.opened === true, "CloseOnReleaseOutsideParent stays open on outside press")
        tc.mouseRelease(outsideTarget, outsideTarget.width / 2, outsideTarget.height / 2, Qt.LeftButton)
        root.check(pinnedTip.opened === false, "CloseOnReleaseOutsideParent dismisses on outside release")
        root.check(root.outsideClicks === 2, "outside target click succeeds with CloseOnReleaseOutsideParent: " + root.outsideClicks)

        // Blank-space click outside dismisses CloseOnReleaseOutsideParent on release
        root.pinnedVisible = false
        root.pinnedVisible = true
        root.check(pinnedTip.opened === true, "pinned PanelToolTip reopens for blank-space outside click")
        tc.mousePress(win.contentItem, 2, 2, Qt.LeftButton)
        root.check(pinnedTip.opened === true, "CloseOnReleaseOutsideParent stays open on blank-space press")
        tc.mouseRelease(win.contentItem, 2, 2, Qt.LeftButton)
        root.check(pinnedTip.opened === false, "CloseOnReleaseOutsideParent dismisses on blank-space release")

        // NoAutoClose stays open on outside clicks while outside target still receives clicks
        root.pinnedVisible = false
        root.pinnedClosePolicy = Popup.NoAutoClose
        root.pinnedVisible = true
        root.check(pinnedTip.opened === true, "pinned PanelToolTip opens with NoAutoClose")
        tc.mouseClick(outsideTarget, outsideTarget.width / 2, outsideTarget.height / 2, Qt.LeftButton)
        root.check(pinnedTip.opened === true, "NoAutoClose stays open on outside target click")
        root.check(root.outsideClicks === 3, "outside target click succeeds with NoAutoClose: " + root.outsideClicks)
        tc.mouseClick(win.contentItem, 2, 2, Qt.LeftButton)
        root.check(pinnedTip.opened === true, "NoAutoClose stays open on blank-space click")
      }, 10]
    ]
    readyPoll.start()
  }

  Timer {
    id: readyPoll
    interval: 50
    repeat: true
    onTriggered: {
      if (win.visible && win.width === 460 && win.height === 52 && uiBtn.Overlay.overlay !== null && uiBtn.width > 0 && actionBtn.width > 0 && heroBtn.width > 0) {
        readyPoll.stop()
        stepper.start()
        return
      }
      if (++root.readyTries >= 60) {
        root.check(false, "test window and controls ready")
        root.finish()
      }
    }
  }

  Timer {
    id: stepper
    interval: 100
    onTriggered: {
      if (root.step >= root.steps.length) {
        root.finish()
        return
      }
      var current = root.steps[root.step++]
      try {
        current[0]()
      } catch (e) {
        root.check(false, "step " + root.step + " threw: " + e)
      }
      interval = current[1]
      restart()
    }
  }
}
