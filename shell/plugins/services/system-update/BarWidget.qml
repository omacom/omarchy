import QtQuick
import QtQuick.Shapes
import qs.Commons
import qs.Commons as Commons
import qs.Ui

BarWidget {
  id: root
  moduleName: "omarchy.system-update"

  readonly property var updateService: bar && bar.shell ? bar.shell.firstPartyServiceFor("omarchy.system-update") : null
  readonly property bool updateAvailable: !!(updateService && updateService.updateAvailable)
  readonly property string status: updateService && updateService.barStatus
    ? String(updateService.barStatus)
    : (updateAvailable ? "available" : "none")
  readonly property bool useVectorArrows: status === "available" || status === "running"

  readonly property string glyph: {
    if (status === "reboot") return "\uf01e"
    if (status === "failed") return "\uf071"
    if (status === "warnings") return "\uf071"
    if (status === "attention") return "\uf06a"
    return "\uf021"
  }

  readonly property color tint: {
    if (status === "failed") return Commons.Color.urgent
    if (status === "warnings") return Commons.Color.warning
    if (status === "running" || status === "attention" || status === "reboot") return Commons.Color.accent
    return bar ? bar.barForeground : Commons.Color.foreground
  }

  readonly property string tooltip: {
    if (status === "running") return Commons.I18n.t("update.barRunning")
    if (status === "attention") return Commons.I18n.t("update.barAttention")
    if (status === "reboot") return Commons.I18n.t("update.barReboot")
    if (status === "warnings") return Commons.I18n.t("update.barWarnings")
    if (status === "failed") return Commons.I18n.t("update.barFailed")
    return Commons.I18n.t("bar.pendingUpdates")
  }

  function openUpdatePanel() {
    if (root.bar && root.bar.shell && typeof root.bar.shell.summon === "function") {
      root.bar.shell.summon("omarchy.system-update", "{}")
    } else if (root.bar) {
      root.bar.run("omarchy-update-ui")
    }
  }

  visible: status !== "none"
  implicitWidth: button.implicitWidth
  implicitHeight: button.implicitHeight

  // Mathematically 180-degree symmetric dual-arrow icon centered on (12, 12)
  // inside a clipped 24x24 box so BarIconContent keeps a constant bounding box
  // and spins with zero wobble or scale jitter (unlike the asymmetric \uf021 glyph).
  Component {
    id: symmetricRefreshIcon

    Rectangle {
      width: 24
      height: 24
      color: "transparent"
      clip: true

      Shape {
        id: spinnerShape
        anchors.fill: parent
        transformOrigin: Item.Center
        preferredRendererType: Shape.CurveRenderer
        antialiasing: true

        RotationAnimation on rotation {
          from: 0
          to: 360
          duration: Style.duration(1400)
          loops: Animation.Infinite
          running: root.status === "running" && root.visible && !Style.reduceMotion
          onRunningChanged: if (!running) spinnerShape.rotation = 0
        }

        // Top arc (-158 deg -> -32 deg)
        ShapePath {
          fillColor: "transparent"
          strokeColor: root.tint
          strokeWidth: 2.15
          capStyle: ShapePath.RoundCap
          PathAngleArc {
            centerX: 12
            centerY: 12
            radiusX: 7.4
            radiusY: 7.4
            startAngle: -158
            sweepAngle: 126
          }
        }

        // Top-right arrowhead at -32 deg
        ShapePath {
          fillColor: root.tint
          strokeColor: "transparent"
          strokeWidth: 0
          startX: 19.34
          startY: 9.78
          PathLine { x: 19.53; y: 4.23 }
          PathLine { x: 14.27; y: 7.52 }
          PathLine { x: 19.34; y: 9.78 }
        }

        // Bottom arc (+22 deg -> +148 deg; exact 180-deg reflection)
        ShapePath {
          fillColor: "transparent"
          strokeColor: root.tint
          strokeWidth: 2.15
          capStyle: ShapePath.RoundCap
          PathAngleArc {
            centerX: 12
            centerY: 12
            radiusX: 7.4
            radiusY: 7.4
            startAngle: 22
            sweepAngle: 126
          }
        }

        // Bottom-left arrowhead at +148 deg (exact 180-deg reflection)
        ShapePath {
          fillColor: root.tint
          strokeColor: "transparent"
          strokeWidth: 0
          startX: 4.66
          startY: 14.22
          PathLine { x: 4.47; y: 19.77 }
          PathLine { x: 9.73; y: 16.48 }
          PathLine { x: 4.66; y: 14.22 }
        }
      }
    }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: root.useVectorArrows ? "" : root.glyph
    iconComponent: root.useVectorArrows ? symmetricRefreshIcon : null
    foreground: root.tint
    slotSize: Style.bar.statusSlot
    tooltipText: root.tooltip
    onPressed: root.openUpdatePanel()
  }
}
