import QtQuick
import Quickshell.Io

Rectangle {
    id: wall
    color: "#06070b"

    property var frame: ({})
    // Moving the entire composition also moves the labels, dividers and frame.
    property int phase: 0
    property int deviceGroup: 0
    property bool secondHalf: false
    readonly property var pages: ["DEVICES", "OPERATIONS", "DEVICES", "ENGINEERING", "DEVICES", "POWER"]
    readonly property int pageIndex: phase % pages.length
    readonly property string page: pages[pageIndex]
    readonly property var groups: frame.device_pages || []
    readonly property var lines: page === "DEVICES" && groups.length
        ? groups[deviceGroup % groups.length]
        : (frame.pages && frame.pages[page] ? frame.pages[page] : ["Waiting for a telemetry sample…"])
    readonly property string stamp: (frame.page_stamps && frame.page_stamps[page])
        || frame.stamp || "TELEMETRY UNAVAILABLE"
    readonly property color accent: ({"DEVICES": "#92b4d4", "OPERATIONS": "#d897a7",
                                      "ENGINEERING": "#bca8dc", "POWER": "#e5a172"})[page]
    readonly property real unit: Math.min(width / 1090, height / Math.max(660, card.height + 56), 1.65)

    Timer {
        interval: 10000
        running: wall.visible
        repeat: true
        onTriggered: {
            if (wall.page === "DEVICES" && wall.groups.length)
                wall.deviceGroup = (wall.deviceGroup + 1) % wall.groups.length
            if (wall.secondHalf)
                wall.phase = (wall.phase + 1) % 24
            wall.secondHalf = !wall.secondHalf
        }
    }
    Process {
        id: sampler
        running: wall.visible && !restart.running
        command: ["/usr/bin/python3", "-u", "/usr/local/lib/touchpad-omarchy/lcars_status.py"]
        stdout: SplitParser {
            onRead: line => {
                try {
                    wall.frame = JSON.parse(line)
                } catch (error) {
                    wall.frame = {}
                }
            }
        }
        onExited: {
            wall.frame = {}
            if (wall.visible) restart.start()
        }
    }
    Timer {
        id: restart
        interval: 3000
    }

    Item {
        id: card
        width: 910
        height: content.implicitHeight + 44
        scale: wall.unit
        transformOrigin: Item.TopLeft
        // Shift the layout each visit, including later visits to the same card.
        readonly property int circuit: Math.floor(wall.phase / wall.pages.length)
        x: (wall.width - width * scale) * [0.12, 0.82, 0.34, 0.94][(wall.pageIndex + circuit) % 4]
        y: (wall.height - height * scale) * [0.18, 0.76, 0.32, 0.89][(wall.pageIndex + 3 * circuit) % 4]
        readonly property bool rightRail: wall.pageIndex % 2 === 1

        Canvas {
            anchors.fill: parent
            property color ink: wall.accent
            property bool mirror: card.rightRail
            onInkChanged: requestPaint()
            onMirrorChanged: requestPaint()
            onWidthChanged: requestPaint()
            onHeightChanged: requestPaint()
            onPaint: {
                const c = getContext("2d")
                c.reset()
                c.clearRect(0, 0, width, height)
                if (mirror) { c.translate(width, 0); c.scale(-1, 1) }
                const h = height
                c.fillStyle = ink
                c.beginPath()
                c.moveTo(0, 76); c.lineTo(0, 33)
                c.quadraticCurveTo(0, 0, 41, 0)
                c.lineTo(315, 0); c.lineTo(315, 10); c.lineTo(63, 10)
                c.quadraticCurveTo(35, 10, 35, 33)
                c.lineTo(35, 76); c.closePath(); c.fill()
                c.fillRect(0, 82, 35, 26)
                c.fillStyle = "#6b667d"
                c.fillRect(322, 0, 55, 10)
                c.fillRect(0, 114, 35, Math.max(10, h - 160))
                c.fillStyle = "#947a72"
                c.fillRect(384, 0, 28, 10)
                c.fillRect(0, h - 40, 35, 26)
                c.fillStyle = ink
                c.fillRect(0, h - 8, 120, 8)
            }
        }
        Column {
            id: content
            x: card.rightRail ? 0 : 54
            y: 22
            width: card.width - 58
            spacing: 12
            Item {
                width: content.width
                height: 100
                Item {
                    id: instrument
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    width: 168
                    height: 98
                    clip: true
                    property int step: 0
                    readonly property bool fresh: !!(wall.frame.page_fresh && wall.frame.page_fresh[wall.page])
                    Timer {
                        interval: 250
                        running: wall.visible && instrument.fresh
                        repeat: true
                        onTriggered: instrument.step = (instrument.step + 1) % 12
                    }
                    Image {
                        width: instrument.width * 12
                        height: instrument.height
                        x: -instrument.width * (instrument.fresh ? instrument.step : 0)
                        source: "file:///usr/local/share/touchpad-omarchy/lcars/" + wall.page.toLowerCase() + ".png"
                    }
                }
                Row {
                    anchors.verticalCenter: parent.verticalCenter
                    spacing: 16
                    Text {
                        anchors.baseline: heading.baseline
                        text: "LCARS"
                        color: wall.accent
                        font { family: "Liberation Sans"; pixelSize: 22; bold: true; letterSpacing: 2 }
                    }
                    Text {
                        id: heading
                        text: wall.page
                        color: "#e0d7cc"
                        font { family: "Liberation Sans"; pixelSize: 46; bold: true }
                    }
                }
            }
            Repeater {
                model: wall.lines
                Text {
                    required property string modelData
                    width: content.width
                    text: modelData
                    textFormat: Text.PlainText
                    wrapMode: Text.Wrap
                    color: "#c8c3be"
                    font { family: "Liberation Sans"; pixelSize: 23 }
                }
            }
            Rectangle { height: 2; width: content.width; color: "#49424c" }
            Text {
                width: content.width
                text: wall.stamp.replace(/\s+/g, " ")
                textFormat: Text.PlainText
                wrapMode: Text.Wrap
                color: wall.accent
                font { family: "Liberation Mono"; pixelSize: 16 }
            }
        }
    }
}
