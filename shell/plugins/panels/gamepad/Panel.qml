import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Services.UPower
import qs.Commons
import qs.Commons as Commons
import qs.Ui
import "Model.js" as Model

BarWidget {
  id: root
  moduleName: "omarchy.gamepad"

  readonly property bool previewMode: moduleName === "preview"
  readonly property string runtimeDir: Quickshell.env("XDG_RUNTIME_DIR") || ""
  readonly property string statePath: runtimeDir ? runtimeDir + "/omarchy-gamepad.json" : ""

  readonly property color foreground: bar ? bar.foreground : Commons.Color.popups.text
  readonly property color urgent: bar ? bar.urgent : Commons.Color.urgent
  readonly property color dim: Qt.darker(foreground, 1.4)
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family

  property bool opened: false
  property var previewControllers: [
    {
      id: "preview-0",
      name: "Steam Controller",
      transport: "usb",
      battery: 85,
      batteryStatus: "Discharging"
    }
  ]

  WatchedFile {
    id: stateFile
    path: root.statePath
  }

  readonly property var daemonControllers: Model.parseDaemonState(stateFile.text, Commons.I18n.t)
  readonly property var upowerDevices: UPower.devices ? UPower.devices.values : []
  readonly property var upowerControllers: Model.upowerGamingControllers(
    upowerDevices,
    UPowerDeviceType.GamingInput,
    UPowerDeviceState.Charging,
    Commons.I18n.t
  )
  readonly property var controllers: previewMode
    ? previewControllers
    : Model.mergeControllers(daemonControllers, upowerControllers)

  readonly property bool lowBattery: Model.hasLowBattery(controllers, 15)

  // Stay completely invisible and zero-width when no controller is connected.
  visible: controllers.length > 0
  implicitWidth: visible ? button.implicitWidth : 0
  implicitHeight: visible ? button.implicitHeight : 0

  onVisibleChanged: {
    if (!visible && opened) opened = false
  }

  function open() {
    if (root.controllers.length > 0) root.opened = true
  }

  function close() {
    root.opened = false
  }

  function toggle() {
    if (root.opened) root.close()
    else root.open()
  }

  function transportLabel(transport) {
    if (transport === "usb") return Commons.I18n.t("gamepad.transportUsb")
    if (transport === "bluetooth") return Commons.I18n.t("gamepad.transportBluetooth")
    return Commons.I18n.t("gamepad.transportOther")
  }

  function controllerTooltip() {
    if (root.controllers.length === 0) return ""
    var lines = []
    for (var i = 0; i < root.controllers.length; i++) {
      var c = root.controllers[i]
      if (c.battery !== null && c.battery !== undefined) {
        lines.push(Commons.I18n.t("gamepad.tooltip")
          .arg(c.name)
          .arg(Commons.I18n.formatNumber(c.battery)))
      } else {
        lines.push(Commons.I18n.t("gamepad.tooltipSimple").arg(c.name))
      }
    }
    return lines.join("\n")
  }

  function batteryMeta(controller) {
    var parts = [transportLabel(controller.transport)]
    if (controller.battery !== null && controller.battery !== undefined) {
      var pct = Commons.I18n.formatNumber(controller.battery) + "%"
      if (String(controller.batteryStatus || "").toLowerCase() === "charging") {
        parts.push(pct + " · " + Commons.I18n.t("gamepad.charging"))
      } else if (controller.battery <= 15) {
        parts.push(pct + " · " + Commons.I18n.t("gamepad.lowBattery"))
      } else {
        parts.push(pct)
      }
    }
    return parts.join(" · ")
  }

  function launchBigPicture() {
    root.close()
    if (root.bar && typeof root.bar.run === "function") {
      root.bar.run("uwsm-app -- gtk-launch steam steam://open/bigpicture")
    }
  }

  Connections {
    target: root.bar
    ignoreUnknownSignals: true
    function onActivePopoutChanged() {
      if (root.opened && root.bar && root.bar.activePopout !== root) {
        root.opened = false
      }
    }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󰊗"
    active: root.lowBattery
    activeColor: root.urgent
    useActiveColor: root.lowBattery
    tooltipText: root.controllerTooltip()
    onPressed: function(btn) {
      if (btn === Qt.LeftButton) {
        root.toggle()
      }
    }
  }

  PopupCard {
    id: card
    anchorItem: button
    bar: root.bar
    owner: root
    open: root.opened
    contentWidth: card.fittedContentWidth(Style.space(280))
    contentHeight: card.fittedContentHeight(contentColumn.implicitHeight)

    Flickable {
      id: contentFlick
      anchors.fill: parent
      contentWidth: width
      contentHeight: contentColumn.implicitHeight
      clip: true
      boundsBehavior: Flickable.StopAtBounds
      flickableDirection: Flickable.VerticalFlick
      interactive: contentHeight > height
      ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

      Column {
        id: contentColumn
        width: contentFlick.width
        spacing: Style.space(10)

        PanelHero {
          width: parent.width
          title: Commons.I18n.t("gamepad.title")
          meta: Commons.I18n.tn("gamepad.connectedCount", root.controllers.length)
            .arg(Commons.I18n.formatNumber(root.controllers.length))
          foreground: root.foreground
          fontFamily: root.fontFamily

          iconComponent: Component {
            Text {
              textFormat: Text.PlainText
              text: "󰊗"
              color: root.lowBattery ? root.urgent : root.foreground
              font.family: root.fontFamily
              font.pixelSize: Style.font.display
            }
          }
        }

        PanelSeparator {
          foreground: root.foreground
        }

        Repeater {
          model: root.controllers

          delegate: Column {
            required property var modelData
            width: contentColumn.width
            spacing: Style.space(2)

            Text {
              width: parent.width
              textFormat: Text.PlainText
              elide: Text.ElideRight
              text: modelData.name
              color: root.foreground
              font.family: root.fontFamily
              font.pixelSize: Style.font.body
              font.bold: true
            }

            Text {
              width: parent.width
              textFormat: Text.PlainText
              elide: Text.ElideRight
              text: root.batteryMeta(modelData)
              color: (modelData.battery !== null && modelData.battery !== undefined && modelData.battery <= 15 && String(modelData.batteryStatus || "").toLowerCase() !== "charging")
                ? root.urgent
                : root.dim
              font.family: root.fontFamily
              font.pixelSize: Style.font.caption
            }
          }
        }

        PanelSeparator {
          foreground: root.foreground
        }

        WidgetButton {
          width: parent.width
          bar: root.bar
          text: Commons.I18n.t("gamepad.launchBigPicture")
          onPressed: function(btn) {
            if (btn === Qt.LeftButton) root.launchBigPicture()
          }
        }
      }
    }
  }
}
