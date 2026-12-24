import QtQuick
import QtQuick.Controls
import Quickshell
import Quickshell.Io
import qs.Commons
import qs.Commons as Commons
import qs.Ui

Panel {
  id: root
  moduleName: "omarchy.camera"
  ipcTarget: "omarchy.camera"

  readonly property bool previewMode: moduleName === "preview"
  readonly property string homeDir: Quickshell.env("HOME") || ""
  readonly property string configHome: Quickshell.env("XDG_CONFIG_HOME") || (homeDir + "/.config")
  readonly property string envFilePath: configHome + "/omarchy/camera-relay.env"

  // Items inside the panel's lazily built content, null until it first opens.
  readonly property Item panelFlick: panel.loadedContent ? panel.loadedContent.panelFlick : null
  readonly property Item panelColumn: panel.loadedContent ? panel.loadedContent.panelColumn : null
  readonly property bool anyDragging: panel.loadedContent ? panel.loadedContent.anyDragging : false

  readonly property color foreground: bar ? bar.foreground : Commons.Color.popups.text
  readonly property color accent: Commons.Color.accent
  readonly property color dim: Qt.darker(foreground, 1.4)
  readonly property string fontFamily: bar ? bar.fontFamily : Style.font.family
  readonly property real rowInset: Style.space(6)

  property bool tuningInstalled: false
  property bool cameraActive: false
  property bool saving: false
  property bool pendingSave: false
  property bool pendingReset: false
  property string pendingResolution: ""
  property bool pendingStatusRefresh: false

  property bool cursorActive: false
  property string cursorRow: "resolution"
  readonly property var cursorRows: ["resolution", "brightness", "gamma", "contrast", "saturation", "warmth", "tint"]
  readonly property var resolutionOptions: ["720p", "1080p"]
  readonly property var sliderSpecs: ({
    brightness: { valueProp: "brightnessValue", savedProp: "savedBrightness", defaultProp: "defaultBrightness", min: -0.50, max: 0.50, step: 0.05 },
    gamma:      { valueProp: "gammaValue",      savedProp: "savedGamma",      defaultProp: "defaultGamma",      min:  1.00, max: 2.40, step: 0.05 },
    contrast:   { valueProp: "contrastValue",   savedProp: "savedContrast",   defaultProp: "defaultContrast",   min:  0.50, max: 2.00, step: 0.05 },
    saturation: { valueProp: "saturationValue", savedProp: "savedSaturation", defaultProp: "defaultSaturation", min:  0.00, max: 2.00, step: 0.05 },
    warmth:     { valueProp: "warmthValue",     savedProp: "savedWarmth",     defaultProp: "defaultWarmth",     min: -1.00, max: 1.00, step: 0.05 },
    tint:       { valueProp: "tintValue",       savedProp: "savedTint",       defaultProp: "defaultTint",       min: -1.00, max: 1.00, step: 0.05 }
  })

  property string cameraLabel: Commons.I18n.t("camera.title")
  property string resolutionBadge: previewMode ? "1080p" : ""
  property string resolutionValue: previewMode ? "1080p" : ""

  property real brightnessValue: 0.00
  property real gammaValue: 1.50
  property real contrastValue: 1.05
  property real saturationValue: 1.40
  property real warmthValue: 0.00
  property real tintValue: 0.00

  // Raw values as saved by `omarchy-camera status --json` (unclamped), so CLI
  // overrides outside slider bounds stay visible to isModified and are never
  // clobbered when the user adjusts a different slider.
  property real savedBrightness: 0.00
  property real savedGamma: 1.50
  property real savedContrast: 1.05
  property real savedSaturation: 1.40
  property real savedWarmth: 0.00
  property real savedTint: 0.00

  property real defaultBrightness: 0.00
  property real defaultGamma: 1.50
  property real defaultContrast: 1.05
  property real defaultSaturation: 1.40
  property real defaultWarmth: 0.00
  property real defaultTint: 0.00

  property var dirtyKeys: ({})
  property double lastLiveSentMs: 0

  readonly property bool isModified:
    Math.abs(savedBrightness - defaultBrightness) > 0.005
    || Math.abs(savedGamma - defaultGamma) > 0.005
    || Math.abs(savedContrast - defaultContrast) > 0.005
    || Math.abs(savedSaturation - defaultSaturation) > 0.005
    || Math.abs(savedWarmth - defaultWarmth) > 0.005
    || Math.abs(savedTint - defaultTint) > 0.005

  // Visible only while the camera is actively streaming (or while the user
  // still has this popup open), plus in `omarchy agent look plugin` preview.
  visible: previewMode || (tuningInstalled && (cameraActive || opened))
  implicitWidth: visible ? button.implicitWidth : 0
  implicitHeight: visible ? button.implicitHeight : 0

  component SliderRow: CursorSurface {
    id: rowRoot

    property string rowKey: ""
    property string label: ""
    property real minimum: 0.00
    property real maximum: 1.00
    property real step: 0.05
    property real value: 0.00
    property bool signed: false
    readonly property alias dragging: slider.dragging

    signal moved(real value)
    signal committed(real value)
    signal resetRequested()

    width: parent ? parent.width : Style.space(280)
    implicitHeight: rowColumn.implicitHeight + Style.space(8)
    foreground: root.foreground
    accent: root.accent
    hasCursor: root.cursorActive && root.cursorRow === rowKey
    onHasCursorChanged: if (hasCursor) root.ensureCursorVisible(rowRoot)

    Column {
      id: rowColumn
      anchors.left: parent.left
      anchors.right: parent.right
      anchors.leftMargin: root.rowInset
      anchors.rightMargin: root.rowInset
      anchors.verticalCenter: parent.verticalCenter
      spacing: Style.space(4)

      Item {
        width: parent.width
        height: rowLabel.implicitHeight

        Text {
          id: rowLabel
          textFormat: Text.PlainText
          anchors.left: parent.left
          anchors.verticalCenter: parent.verticalCenter
          text: rowRoot.label
          color: root.foreground
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
          font.bold: true
        }

        Text {
          textFormat: Text.PlainText
          anchors.right: parent.right
          anchors.verticalCenter: parent.verticalCenter
          text: root.formatDisplay(slider.liveValue, rowRoot.signed)
          color: (slider.dragging || rowRoot.hasCursor) ? root.foreground : root.dim
          font.family: root.fontFamily
          font.pixelSize: Style.font.bodySmall
        }
      }

      PanelSlider {
        id: slider
        width: parent.width
        bar: root.bar
        minimum: rowRoot.minimum
        maximum: rowRoot.maximum
        step: rowRoot.step
        value: rowRoot.value
        onMoved: function(v) { rowRoot.moved(v) }
        onReleased: function(v) { rowRoot.committed(root.snapStep(v, minimum, maximum, step)) }
        onRightClicked: rowRoot.resetRequested()
      }
    }

    HoverHandler {
      onHoveredChanged: if (hovered) root.setCursor(rowRoot.rowKey)
    }
  }

  function open() {
    if (root.tuningInstalled || root.previewMode) controller.show()
  }

  onOpenedChanged: {
    if (opened) {
      cursorActive = false
      cursorRow = "resolution"
      if (panelFlick) panelFlick.contentY = 0
      refreshStatus()
    }
  }

  function setCursor(key) {
    cursorActive = true
    cursorRow = key
  }

  function moveCursor(dy) {
    var i = cursorRows.indexOf(cursorRow)
    if (i < 0) i = 0
    cursorRow = cursorRows[Math.max(0, Math.min(cursorRows.length - 1, i + dy))]
  }

  function commitControl(key, val) {
    var spec = sliderSpecs[key]
    if (!spec) return
    var snapped = snapStep(val, spec.min, spec.max, spec.step)
    root[spec.valueProp] = snapped
    root[spec.savedProp] = snapped
    root.sendLiveKey(key, snapped, true)
    root.queuePersist(key)
  }

  function setResolution(preset) {
    if (preset !== "720p" && preset !== "1080p") return
    if (preset === root.resolutionValue) return
    root.resolutionValue = preset
    root.resolutionBadge = preset
    if (root.previewMode) return
    root.pendingResolution = preset
    root.flushPersist()
  }

  function adjustCursor(dx) {
    if (cursorRow === "resolution") {
      setResolution(dx < 0 ? "720p" : "1080p")
      return
    }
    var spec = sliderSpecs[cursorRow]
    if (!spec) return
    commitControl(cursorRow, root[spec.valueProp] + dx * spec.step)
  }

  function activateCursor() {
    if (cursorRow === "resolution") {
      setResolution(root.resolutionValue === "720p" ? "1080p" : "720p")
      return
    }
    resetControl(cursorRow)
  }

  function resetControl(key) {
    var spec = sliderSpecs[key]
    if (!spec) return
    var defVal = root[spec.defaultProp]
    root[spec.savedProp] = defVal
    root[spec.valueProp] = snapStep(defVal, spec.min, spec.max, spec.step)
    root.sendLiveKey(key, defVal, true)
    root.queuePersist(key)
  }

  function ensureCursorVisible(item) {
    if (!item || !panelFlick || !panelColumn) return
    var maxY = Math.max(0, panelFlick.contentHeight - panelFlick.height)
    if (maxY <= 0) return
    var margin = Style.space(6)
    var top = item.mapToItem(panelColumn, 0, 0).y
    var bottom = top + item.height
    if (top < panelFlick.contentY + margin) panelFlick.contentY = Math.max(0, Math.min(maxY, top - margin))
    else if (bottom > panelFlick.contentY + panelFlick.height - margin)
      panelFlick.contentY = Math.max(0, Math.min(maxY, bottom + margin - panelFlick.height))
  }

  function snapStep(value, minVal, maxVal, stepVal) {
    var clamped = Math.max(minVal, Math.min(maxVal, Number(value)))
    var snapped = Math.round(clamped / stepVal) * stepVal
    return Math.abs(snapped) < 0.0001 ? 0 : snapped
  }

  function formatArg(value) {
    var num = Math.abs(Number(value)) < 0.0001 ? 0 : Number(value)
    return num.toFixed(2)
  }

  function formatDisplay(value, isSigned) {
    var rounded = Math.round(Number(value) * 100) / 100
    if (Math.abs(rounded) < 0.005) rounded = 0
    var formatted = Commons.I18n.formatNumber(rounded, 2)
    return isSigned && rounded > 0 ? ("+" + formatted) : formatted
  }

  function applyStatusJson(raw) {
    var data
    try {
      data = JSON.parse(String(raw || ""))
    } catch (e) {
      return
    }
    if (!data || !data.installed) {
      root.tuningInstalled = false
      return
    }

    root.tuningInstalled = true
    if (data.label) root.cameraLabel = String(data.label)
    if (!root.saving && root.pendingResolution === "") {
      var res = data.height ? (String(data.height) + "p") : ""
      root.resolutionBadge = res
      root.resolutionValue = res
    }

    if (data.defaults) {
      if (data.defaults.brightness !== undefined) root.defaultBrightness = Number(data.defaults.brightness)
      if (data.defaults.gamma !== undefined) root.defaultGamma = Number(data.defaults.gamma)
      if (data.defaults.contrast !== undefined) root.defaultContrast = Number(data.defaults.contrast)
      if (data.defaults.saturation !== undefined) root.defaultSaturation = Number(data.defaults.saturation)
      if (data.defaults.warmth !== undefined) root.defaultWarmth = Number(data.defaults.warmth)
      if (data.defaults.tint !== undefined) root.defaultTint = Number(data.defaults.tint)
    }

    if (data.values && !root.saving && !root.pendingSave && !root.pendingReset && !root.hasDirtyKeys() && !root.anyDragging) {
      if (data.values.brightness !== undefined) {
        root.savedBrightness = Number(data.values.brightness)
        root.brightnessValue = snapStep(root.savedBrightness, -0.50, 0.50, 0.05)
      }
      if (data.values.gamma !== undefined) {
        root.savedGamma = Number(data.values.gamma)
        root.gammaValue = snapStep(root.savedGamma, 1.00, 2.40, 0.05)
      }
      if (data.values.contrast !== undefined) {
        root.savedContrast = Number(data.values.contrast)
        root.contrastValue = snapStep(root.savedContrast, 0.50, 2.00, 0.05)
      }
      if (data.values.saturation !== undefined) {
        root.savedSaturation = Number(data.values.saturation)
        root.saturationValue = snapStep(root.savedSaturation, 0.00, 2.00, 0.05)
      }
      if (data.values.warmth !== undefined) {
        root.savedWarmth = Number(data.values.warmth)
        root.warmthValue = snapStep(root.savedWarmth, -1.00, 1.00, 0.05)
      }
      if (data.values.tint !== undefined) {
        root.savedTint = Number(data.values.tint)
        root.tintValue = snapStep(root.savedTint, -1.00, 1.00, 0.05)
      }
    }
  }

  function refreshStatus() {
    if (root.previewMode) return
    if (statusProc.running) {
      root.pendingStatusRefresh = true
      return
    }
    root.pendingStatusRefresh = false
    statusProc.outputBuffer = ""
    statusProc.running = true
  }

  // Send 0ms live updates through `omarchy-camera watch` stdin while dragging.
  function sendLiveKey(key, value, force) {
    if (root.previewMode || !watcherProc.running) return
    var now = Date.now()
    if (!force && (now - root.lastLiveSentMs) < 33) return
    root.lastLiveSentMs = now
    watcherProc.write(key + " " + formatArg(value) + "\n")
  }

  function markDirty(key) {
    var next = {}
    for (var k in root.dirtyKeys) next[k] = root.dirtyKeys[k]
    next[key] = true
    root.dirtyKeys = next
  }

  function hasDirtyKeys() {
    for (var k in root.dirtyKeys) {
      if (root.dirtyKeys[k]) return true
    }
    return false
  }

  function queuePersist(key) {
    if (root.previewMode) return
    root.markDirty(key)
    persistDebounceTimer.restart()
  }

  function flushPersist() {
    if (root.previewMode) return
    if (saveProc.running) {
      root.pendingSave = true
      return
    }
    persistDebounceTimer.stop()
    root.pendingSave = false
    if (root.pendingReset) {
      root.pendingReset = false
      root.saving = true
      saveProc.outputBuffer = ""
      saveProc.command = ["omarchy-camera", "--json", "reset"]
      saveProc.running = true
      return
    }
    if (root.pendingResolution !== "") {
      var res = root.pendingResolution
      root.pendingResolution = ""
      root.saving = true
      saveProc.outputBuffer = ""
      saveProc.command = ["omarchy-camera", "--json", "resolution", res]
      saveProc.running = true
      return
    }

    var args = ["omarchy-camera", "--json", "set"]
    if (root.dirtyKeys.brightness) args.push("brightness=" + formatArg(root.savedBrightness))
    if (root.dirtyKeys.gamma) args.push("gamma=" + formatArg(root.savedGamma))
    if (root.dirtyKeys.contrast) args.push("contrast=" + formatArg(root.savedContrast))
    if (root.dirtyKeys.saturation) args.push("saturation=" + formatArg(root.savedSaturation))
    if (root.dirtyKeys.warmth) args.push("warmth=" + formatArg(root.savedWarmth))
    if (root.dirtyKeys.tint) args.push("tint=" + formatArg(root.savedTint))
    if (args.length <= 3) {
      root.saving = false
      root.refreshStatus()
      return
    }

    root.dirtyKeys = ({})
    root.saving = true
    saveProc.outputBuffer = ""
    saveProc.command = args
    saveProc.running = true
  }

  function resetAll() {
    if (root.previewMode) return
    persistDebounceTimer.stop()
    root.savedBrightness = root.defaultBrightness
    root.savedGamma = root.defaultGamma
    root.savedContrast = root.defaultContrast
    root.savedSaturation = root.defaultSaturation
    root.savedWarmth = root.defaultWarmth
    root.savedTint = root.defaultTint
    root.brightnessValue = snapStep(root.defaultBrightness, -0.50, 0.50, 0.05)
    root.gammaValue = snapStep(root.defaultGamma, 1.00, 2.40, 0.05)
    root.contrastValue = snapStep(root.defaultContrast, 0.50, 2.00, 0.05)
    root.saturationValue = snapStep(root.defaultSaturation, 0.00, 2.00, 0.05)
    root.warmthValue = snapStep(root.defaultWarmth, -1.00, 1.00, 0.05)
    root.tintValue = snapStep(root.defaultTint, -1.00, 1.00, 0.05)
    root.dirtyKeys = ({})
    if (watcherProc.running) {
      root.lastLiveSentMs = Date.now()
      watcherProc.write("reset\n")
    }
    root.pendingReset = true
    root.flushPersist()
  }

  // Gate all CLI invocations on camera-relay.env existing so machines without
  // camera tuning spawn zero processes.
  FileView {
    id: envFile
    path: root.envFilePath
    watchChanges: true
    printErrors: false
    onLoaded: {
      if (String(text() || "").trim() === "") {
        root.tuningInstalled = false
      } else {
        root.tuningInstalled = true
        root.refreshStatus()
      }
    }
    onLoadFailed: root.tuningInstalled = false
    onFileChanged: reload()
  }

  // Brief grace period only when hiding, so a mode switch never flickers the
  // bar icon. Showing is always immediate (0 ms).
  Timer {
    id: hideDelayTimer
    interval: 1000
    repeat: false
    onTriggered: root.cameraActive = false
  }

  // Self-heal if the watcher ever exits (e.g. loopback device wasn't ready
  // yet at early login).
  Timer {
    id: watcherRetryTimer
    interval: 5000
    repeat: false
    onTriggered: {
      if (!root.previewMode && root.tuningInstalled && !watcherProc.running) {
        watcherProc.running = true
      }
    }
  }

  // Coalesce persistent CLI writes after slider release.
  Timer {
    id: persistDebounceTimer
    interval: 350
    repeat: false
    onTriggered: root.flushPersist()
  }

  Process {
    id: statusProc
    property string outputBuffer: ""
    command: ["omarchy-camera", "status", "--json"]
    stdout: SplitParser {
      onRead: function(line) { statusProc.outputBuffer += line }
    }
    onExited: function(code) {
      if (code === 0 && statusProc.outputBuffer !== "") {
        root.applyStatusJson(statusProc.outputBuffer)
      }
      if (root.pendingStatusRefresh) {
        root.pendingStatusRefresh = false
        root.refreshStatus()
      }
    }
  }

  Process {
    id: watcherProc
    running: !root.previewMode && root.tuningInstalled
    stdinEnabled: true
    command: ["omarchy-camera", "watch"]
    stdout: SplitParser {
      onRead: function(line) {
        var status = String(line || "").trim()
        if (status === "active") {
          hideDelayTimer.stop()
          root.cameraActive = true
        } else if (status === "inactive") {
          if (root.cameraActive) hideDelayTimer.restart()
        }
      }
    }
    onExited: {
      if (!root.previewMode && root.tuningInstalled) {
        watcherRetryTimer.restart()
      }
    }
  }

  Process {
    id: saveProc
    property string outputBuffer: ""
    stdout: SplitParser {
      onRead: function(line) { saveProc.outputBuffer += line }
    }
    onExited: function(code) {
      if (root.pendingSave || root.pendingReset || root.pendingResolution !== "" || root.hasDirtyKeys()) {
        root.pendingSave = false
        root.flushPersist()
        return
      }
      root.saving = false
      if (code === 0 && saveProc.outputBuffer !== "") {
        root.applyStatusJson(saveProc.outputBuffer)
      } else {
        root.refreshStatus()
      }
    }
  }

  Connections {
    target: root.bar
    ignoreUnknownSignals: true
    function onActivePopoutChanged() {
      if (root.opened && root.bar && root.bar.activePopout !== root) {
        root.closeForPopoutSwitch()
      }
    }
  }

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: "󰄀"
    tooltipText: Commons.I18n.t("camera.tooltipActive")
    onPressed: function(btn) {
      if (btn === Qt.LeftButton) {
        root.toggle()
      }
    }
  }

  KeyboardPanel {
    id: panel
    anchorItem: button
    owner: root
    bar: root.bar
    open: root.opened
    focusTarget: panel.loadedContent
    contentWidth: panel.fittedContentWidth(Style.space(320))
    contentHeight: panel.fittedContentHeight(panel.loadedContentHeight)

    content: PanelKeyCatcher {
      id: keyCatcher
      property alias panelFlick: contentFlick
      property alias panelColumn: contentColumn
      readonly property bool anyDragging:
        brightnessRow.dragging
        || gammaRow.dragging
        || contrastRow.dragging
        || saturationRow.dragging
        || warmthRow.dragging
        || tintRow.dragging
      implicitHeight: contentColumn.implicitHeight
      anchors.fill: parent

      onMoveRequested: function(dx, dy) {
        if (!root.cursorActive) { root.cursorActive = true; return }
        if (dy !== 0) root.moveCursor(dy)
        else if (dx !== 0) root.adjustCursor(dx)
      }
      onActivateRequested: if (root.cursorActive) root.activateCursor()
      onDeleteRequested: if (root.cursorActive && root.cursorRow !== "resolution") root.resetControl(root.cursorRow)
      onCloseRequested: root.close()
      onTabRequested: function(direction) { root.switchPanel(direction) }
      onTextKey: function(t) {
        if ((t === "r" || t === "R") && root.isModified) root.resetAll()
      }

      Flickable {
        id: contentFlick
        anchors.fill: parent
        contentWidth: width
        contentHeight: contentColumn.implicitHeight
        clip: true
        boundsBehavior: Flickable.StopAtBounds
        flickableDirection: Flickable.VerticalFlick
        interactive: contentHeight > height && !keyCatcher.anyDragging
        ScrollBar.vertical: ScrollBar { policy: ScrollBar.AsNeeded }

        Column {
          id: contentColumn
          width: contentFlick.width
          spacing: Style.space(12)

          PanelHero {
            width: parent.width
            title: root.cameraLabel
            meta: {
              var status = Commons.I18n.t("camera.liveMeta")
              return root.resolutionBadge !== "" ? (status + " · " + root.resolutionBadge) : status
            }
            foreground: root.foreground
            fontFamily: root.fontFamily

            iconComponent: Component {
              Text {
                textFormat: Text.PlainText
                text: "󰄀"
                color: root.foreground
                font.family: root.fontFamily
                font.pixelSize: Style.font.display
              }
            }

            trailingControl: Component {
              PanelActionButton {
                iconText: "󰑐"
                tooltipText: Commons.I18n.t("camera.resetTooltip")
                foreground: root.foreground
                fontFamily: root.fontFamily
                bordered: true
                enabled: root.isModified
                onClicked: root.resetAll()
              }
            }
          }

          PanelSeparator {
            foreground: root.foreground
          }

          CursorSurface {
            id: resolutionRow
            width: parent.width
            implicitHeight: Math.max(resolutionLabel.implicitHeight, resolutionGroup.implicitHeight) + Style.space(8)
            foreground: root.foreground
            accent: root.accent
            hasCursor: root.cursorActive && root.cursorRow === "resolution"
            onHasCursorChanged: if (hasCursor) root.ensureCursorVisible(resolutionRow)

            Text {
              id: resolutionLabel
              textFormat: Text.PlainText
              anchors.left: parent.left
              anchors.leftMargin: root.rowInset
              anchors.verticalCenter: parent.verticalCenter
              text: Commons.I18n.t("camera.resolution")
              color: root.foreground
              font.family: root.fontFamily
              font.pixelSize: Style.font.bodySmall
              font.bold: true
            }

            ButtonGroup {
              id: resolutionGroup
              anchors.right: parent.right
              anchors.rightMargin: root.rowInset
              anchors.verticalCenter: parent.verticalCenter
              options: root.resolutionOptions
              value: root.resolutionValue
              focusable: false
              foreground: root.foreground
              accent: root.accent
              fontFamily: root.fontFamily
              fontSize: Style.font.bodySmall
              cursorIndex: (root.cursorActive && root.cursorRow === "resolution")
                ? root.resolutionOptions.indexOf(root.resolutionValue)
                : -1
              onChanged: function(v) { root.setResolution(v) }
              onHovered: function(index, isHovered) { if (isHovered) root.setCursor("resolution") }
            }

            HoverHandler {
              onHoveredChanged: if (hovered) root.setCursor("resolution")
            }
          }

          PanelSeparator {
            foreground: root.foreground
          }

          Column {
            width: parent.width
            spacing: Style.space(4)

            SliderRow {
              id: brightnessRow
              rowKey: "brightness"
              label: Commons.I18n.t("camera.brightness")
              minimum: -0.50
              maximum: 0.50
              step: 0.05
              value: root.brightnessValue
              signed: true
              onMoved: function(v) { root.sendLiveKey("brightness", v, false) }
              onCommitted: function(v) { root.commitControl("brightness", v) }
              onResetRequested: root.resetControl("brightness")
            }

            SliderRow {
              id: gammaRow
              rowKey: "gamma"
              label: Commons.I18n.t("camera.gamma")
              minimum: 1.00
              maximum: 2.40
              step: 0.05
              value: root.gammaValue
              onMoved: function(v) { root.sendLiveKey("gamma", v, false) }
              onCommitted: function(v) { root.commitControl("gamma", v) }
              onResetRequested: root.resetControl("gamma")
            }

            SliderRow {
              id: contrastRow
              rowKey: "contrast"
              label: Commons.I18n.t("camera.contrast")
              minimum: 0.50
              maximum: 2.00
              step: 0.05
              value: root.contrastValue
              onMoved: function(v) { root.sendLiveKey("contrast", v, false) }
              onCommitted: function(v) { root.commitControl("contrast", v) }
              onResetRequested: root.resetControl("contrast")
            }
          }

          PanelSeparator {
            foreground: root.foreground
          }

          Column {
            width: parent.width
            spacing: Style.space(4)

            SliderRow {
              id: saturationRow
              rowKey: "saturation"
              label: Commons.I18n.t("camera.saturation")
              minimum: 0.00
              maximum: 2.00
              step: 0.05
              value: root.saturationValue
              onMoved: function(v) { root.sendLiveKey("saturation", v, false) }
              onCommitted: function(v) { root.commitControl("saturation", v) }
              onResetRequested: root.resetControl("saturation")
            }

            SliderRow {
              id: warmthRow
              rowKey: "warmth"
              label: Commons.I18n.t("camera.warmth")
              minimum: -1.00
              maximum: 1.00
              step: 0.05
              value: root.warmthValue
              signed: true
              onMoved: function(v) { root.sendLiveKey("warmth", v, false) }
              onCommitted: function(v) { root.commitControl("warmth", v) }
              onResetRequested: root.resetControl("warmth")
            }

            SliderRow {
              id: tintRow
              rowKey: "tint"
              label: Commons.I18n.t("camera.tint")
              minimum: -1.00
              maximum: 1.00
              step: 0.05
              value: root.tintValue
              signed: true
              onMoved: function(v) { root.sendLiveKey("tint", v, false) }
              onCommitted: function(v) { root.commitControl("tint", v) }
              onResetRequested: root.resetControl("tint")
            }
          }
        }
      }
    }
  }
}
