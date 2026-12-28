import QtQuick
import QtQuick.Effects
import qs.Commons
import qs.Commons as Commons

// Scrollable results list with wheel handling, search drilldown dividers,
// edge fade scrims / gradient masks, and the empty-state message.
Item {
  id: listContainer

  property var model: null
  property var menuHost: null
  property int rowSpacing: Style.spacing.xs
  property int rowPeek: 0
  property int dividerHeight: Style.space(17)
  property int cornerRadius: Style.cornerRadius
  property color background: Commons.Color.menu.background
  property color foreground: Commons.Color.menu.text
  property color selectedBackground: Commons.Color.menu.selectedBackground
  property color selectedText: Commons.Color.menu.selectedText
  property var selectedBorderSpec: Border.none()
  property real rowReservedBorderLeft: 0
  property real rowReservedBorderRight: 0
  property string fontFamily: Style.font.menuFamily
  property bool cursorActive: false
  property int selectedIndex: 0
  property int heldModifiers: 0
  property bool deleteConfirmOpen: false
  property var appLibrary: null
  property string filterText: ""
  property string mode: "menu"
  property bool keybindingsLoading: false

  signal pointerSelect(int rowIndex, Item rowItem, var mouse)
  signal rowClicked(int rowIndex, int modifiers, point globalPos)
  signal deleteRequested()

  // Contain alone parks the cursor row flush with the viewport edge, hiding
  // the neighbor entirely and losing the fold affordance. Keep the next
  // hidden row peeking past the cursor in the direction of travel.
  function revealCursor(targetIndex) {
    if (!listContainer.model || listContainer.model.count === 0) return
    resultList.positionViewAtIndex(targetIndex, ListView.Contain)

    var item = resultList.itemAtIndex(targetIndex)
    if (!item) return

    var reach = listContainer.rowPeek + listContainer.rowSpacing
    if (targetIndex < listContainer.model.count - 1) {
      var maxY = Math.max(resultList.originY, resultList.originY + resultList.contentHeight - resultList.height)
      var overhang = item.y + item.height + reach - (resultList.contentY + resultList.height)
      if (overhang > 0) resultList.contentY = Math.min(resultList.contentY + overhang, maxY)
    }
    if (targetIndex > 0) {
      var underhang = resultList.contentY - (item.y - reach)
      if (underhang > 0) resultList.contentY = Math.max(resultList.contentY - underhang, resultList.originY)
    }
  }

  function selectUnderPointer(point) {
    resultList.forceLayout()
    var at = resultList.contentItem.mapFromItem(null, point.x, point.y)
    var index = resultList.indexAt(at.x, at.y)
    var item = resultList.itemAtIndex(index)
    if (item) listContainer.pointerSelect(index, item, item.mapFromItem(null, point.x, point.y))
  }

  ListView {
    id: resultList
    anchors.fill: parent
    layer.enabled: scrollMask.active
    layer.effect: MultiEffect {
      maskEnabled: true
      maskSource: scrollMask
      maskThresholdMin: 0.5
      maskSpreadAtMin: 1.0
    }
    model: listContainer.model
    clip: true
    spacing: listContainer.rowSpacing
    boundsBehavior: Flickable.StopAtBounds

    WheelHandler {
      acceptedDevices: PointerDevice.Mouse | PointerDevice.TouchPad
      target: null
      onWheel: function(event) {
        var step = listContainer.menuHost ? listContainer.menuHost.rowHeightForDetail("", "") * 3 : Style.space(150)
        Util.wheelScroll(resultList, event, step)
      }
    }

    section.property: "section"
    section.criteria: ViewSection.FullString
    section.delegate: Item {
      required property string section

      width: ListView.view.width
      height: section === "drilldown" ? listContainer.dividerHeight : 0
      visible: section === "drilldown"

      Rectangle {
        anchors.left: parent.left
        anchors.leftMargin: Style.space(4)
        anchors.right: parent.right
        anchors.rightMargin: Style.space(4)
        anchors.verticalCenter: parent.verticalCenter
        height: Style.spacing.hairline
        color: Util.alpha(listContainer.foreground, 0.2)
      }
    }

    delegate: MenuRowDelegate {
      cursorActive: listContainer.cursorActive
      selectedIndex: listContainer.selectedIndex
      heldModifiers: listContainer.heldModifiers
      deleteConfirmOpen: listContainer.deleteConfirmOpen
      appLibrary: listContainer.appLibrary
      menuHost: listContainer.menuHost
      cornerRadius: listContainer.cornerRadius
      foreground: listContainer.foreground
      selectedBackground: listContainer.selectedBackground
      selectedText: listContainer.selectedText
      selectedBorderSpec: listContainer.selectedBorderSpec
      rowReservedBorderLeft: listContainer.rowReservedBorderLeft
      rowReservedBorderRight: listContainer.rowReservedBorderRight
      fontFamily: listContainer.fontFamily
      onPointerSelect: function(rowIndex, rowItem, mouse) {
        listContainer.pointerSelect(rowIndex, rowItem, mouse)
      }
      onRowClicked: function(rowIndex, modifiers, globalPos) {
        listContainer.rowClicked(rowIndex, modifiers, globalPos)
      }
      onDeleteRequested: listContainer.deleteRequested()
    }
  }

  // Scroll scrims. The clipped row already marks the fold at rest;
  // these keep both edges honest once the list has been scrolled,
  // when content hides above the card top as well as below. Strength
  // tracks the distance still hidden past each edge rather than
  // animating on a clock, so a programmatic jump — wrapping from the
  // last row back to the first — lands with the fade already applied.
  // No one color blends into a gradient card, so there the rows
  // themselves fade out instead of being covered.
  Rectangle {
    id: scrollMask
    readonly property bool active: (!!Commons.Color.menu.backgroundGradient || !!Border.texture("menu")) && resultList.contentHeight > resultList.height
    readonly property real fade: height > 0 ? topFade.height / height : 0
    anchors.fill: parent
    visible: false
    layer.enabled: active
    gradient: Gradient {
      GradientStop { position: 0; color: Qt.rgba(1, 1, 1, 1 - topFade.opacity) }
      GradientStop { position: scrollMask.fade; color: "white" }
      GradientStop { position: 1 - scrollMask.fade; color: "white" }
      GradientStop { position: 1; color: Qt.rgba(1, 1, 1, 1 - bottomFade.opacity) }
    }
  }

  Rectangle {
    id: topFade
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.top: parent.top
    height: Math.min(Style.space(28), parent.height / 2)
    visible: opacity > 0 && !scrollMask.active
    opacity: resultList.contentHeight > resultList.height
      ? Math.max(0, Math.min(1, (resultList.contentY - resultList.originY) / height))
      : 0
    gradient: Gradient {
      GradientStop { position: 0; color: listContainer.background }
      GradientStop { position: 1; color: Util.alpha(listContainer.background, 0) }
    }
  }

  Rectangle {
    id: bottomFade
    anchors.left: parent.left
    anchors.right: parent.right
    anchors.bottom: parent.bottom
    height: Math.min(Style.space(28), parent.height / 2)
    visible: opacity > 0 && !scrollMask.active
    opacity: resultList.contentHeight > resultList.height
      ? Math.max(0, Math.min(1, (resultList.originY + resultList.contentHeight - resultList.height - resultList.contentY) / height))
      : 0
    gradient: Gradient {
      GradientStop { position: 0; color: Util.alpha(listContainer.background, 0) }
      GradientStop { position: 1; color: listContainer.background }
    }
  }

  Column {
    anchors.centerIn: parent
    spacing: Style.space(8)
    visible: listContainer.model && listContainer.model.count === 0 && listContainer.mode !== "input" && !listContainer.keybindingsLoading

    Text {
      text: "󰈉"
      color: listContainer.selectedText
      opacity: 0.8
      font.family: listContainer.fontFamily
      font.pixelSize: Style.font.displayLarge
      horizontalAlignment: Text.AlignHCenter
      width: Style.space(320)
    }

    Text {
      textFormat: Text.PlainText
      text: listContainer.filterText ? Commons.I18n.t("common.noMatchesFor").arg(listContainer.filterText) : Commons.I18n.t("menu.nothingHere")
      color: listContainer.foreground
      opacity: 0.7
      font.family: listContainer.fontFamily
      font.pixelSize: Style.font.title
      horizontalAlignment: Text.AlignHCenter
      width: Style.space(320)
    }
  }
}
