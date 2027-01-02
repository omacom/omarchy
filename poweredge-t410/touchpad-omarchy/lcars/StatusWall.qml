import QtQuick
import Quickshell.Io

Rectangle {
    id: wall
    color: "#070810"

    property var frame: ({})
    property var cpuHistory: []
    readonly property real panelScale: Math.min(width / 1090, height / 810)

    readonly property var stations: frame.stations && frame.stations.length ? frame.stations
        : ["DEVICES", "OPERATIONS", "LIGHTS", "SOLAR", "POWER", "ENGINEERING"]
    property int stationIndex: 0
    property int circuit: 0
    readonly property string station: String(stations[stationIndex % stations.length]).toUpperCase()
    onStationChanged: if (display) display.requestPaint()

    Timer {
        interval: Math.max(1, wall.frame.station_seconds || 15) * 1000
        running: wall.visible
        repeat: true
        onTriggered: {
            wall.stationIndex = (wall.stationIndex + 1) % wall.stations.length
            if (wall.stationIndex === 0) wall.circuit++
        }
    }

    function updateFrame(next) {
        frame = next
        const sample = next.console || {}
        const cpu = parseFloat(sample.cpu)
        cpuHistory = cpuHistory.concat([isFinite(cpu) ? cpu : null]).slice(-30)
        display.requestPaint()
    }

    Process {
        running: wall.visible && !restart.running
        command: ["/usr/bin/python3", "-u", "/usr/local/lib/touchpad-omarchy/lcars_status.py"]
        stdout: SplitParser {
            onRead: line => {
                try {
                    wall.updateFrame(JSON.parse(line))
                } catch (error) {
                    wall.updateFrame({})
                }
            }
        }
        onExited: {
            wall.updateFrame({})
            if (wall.visible) restart.start()
        }
    }

    Timer {
        id: restart
        interval: 3000
    }

    Canvas {
        id: display
        anchors.fill: parent
        onWidthChanged: requestPaint()
        onHeightChanged: requestPaint()

        onPaint: {
            const c = getContext("2d")
            c.reset()
            const bg = "#070810", orange = "#ffab57", peach = "#ffce9a"
            const violet = "#b8a9ef", mauve = "#db94af", blue = "#839fd1"
            const white = "#f3e6d3", dim = "#b4acbc", grid = "#343044"
            const s = wall.frame.console || {}
            const devices = s.devices || []
            const hasInventory = typeof s.ha_sample === "number"
            const mark = {reported: peach, unavailable: "#ee8292", unknown: violet, disabled: "#827e90"}

            function rect(x, y, w, h, color) {
                c.fillStyle = color
                c.fillRect(x, y, w, h)
            }
            function text(value, x, y, size, color, align, maxWidth, bold) {
                c.save()
                c.translate(x, y)
                c.scale(0.8, 1)
                c.font = (bold === false ? "" : "bold ") + size + 'px "Liberation Sans"'
                c.textAlign = align || "left"
                c.fillStyle = color
                let label = String(value)
                if (maxWidth && c.measureText(label).width * 0.8 > maxWidth) {
                    while (label && c.measureText(label + "…").width * 0.8 > maxWidth)
                        label = label.slice(0, -1)
                    label += "…"
                }
                c.fillText(label, 0, 0)
                c.restore()
            }
            function cap(x, y, w, h, color) {
                c.fillStyle = color
                c.beginPath()
                c.arc(x + h/2, y + h/2, h/2, Math.PI/2, Math.PI*1.5)
                c.arc(x + w - h/2, y + h/2, h/2, -Math.PI/2, Math.PI/2)
                c.closePath()
                c.fill()
            }
            function elbow(x, y, w, h, railWidth, thickness, color) {
                c.beginPath()
                c.moveTo(x, y + h)
                c.lineTo(x, y + 40)
                c.quadraticCurveTo(x, y, x + 46, y)
                c.lineTo(x + w, y)
                c.lineTo(x + w, y + thickness)
                c.lineTo(x + railWidth + 23, y + thickness)
                c.quadraticCurveTo(x + railWidth, y + thickness, x + railWidth, y + thickness + 23)
                c.lineTo(x + railWidth, y + h)
                c.closePath()
                c.fillStyle = color
                c.fill()
            }
            function rail(y, h, label, color) {
                rect(25, y, 125, h, color)
                text(label, 139, y + h - 9, 16, bg, "right")
            }
            function metric(x, label, value, color) {
                text(label, x, 145, 16, color)
                text(hasInventory ? value : "—", x - 1, 188, 47, white)
            }
            function sourceTime(epoch) {
                if (typeof epoch !== "number") return "—"
                return Qt.formatTime(new Date(epoch * 1000), "HH:mm:ss")
            }
            function readingLabel(device) {
                const r = device.readings && device.readings[0]
                if (!r) return device.availability.toUpperCase()
                const unit = r.unit || ""
                const value = String(r.value).toUpperCase() + (unit && unit !== "%" ? " " : "") + unit
                if (r.kind === "Playback" || r.kind === "Weather") return value
                return r.kind.toUpperCase() + " " + value
            }
            function readingAge(reading) {
                if (!reading) return ""
                const now = typeof s.now === "number" ? s.now : Date.now() / 1000
                const age = now - reading.updated_at
                if (!Number.isFinite(age) || age < 0 || reading.updated_at <= 0) return "—"
                if (age < 60) return "<1m"
                if (age < 3600) return Math.floor(age / 60) + "m"
                if (age < 86400) return Math.floor(age / 3600) + "h"
                return Math.floor(age / 86400) + "d"
            }
            function numberWithUnit(value, unit) {
                return typeof value === "number" ? value + unit : "—"
            }

            rect(0, 0, width, height, bg)
            const scale = wall.panelScale
            c.translate((width - 1090 * scale)/2, (height - 810 * scale)/2)
            c.scale(scale, scale)

            // The rails and all instrument origins are fixed in console coordinates.
            elbow(25, 20, 477, 93, 125, 13, peach)
            rect(508, 20, 79, 13, violet)
            rect(593, 20, 60, 13, mauve)
            cap(960, 20, 105, 13, orange)
            text("LCARS  /  OPERATIONS", 945, 34, 23, orange, "right")
            text("OPS", 139, 101, 17, bg, "right")
            rail(119, 80, "REGISTRY", orange)
            rail(205, 56, "PROCESSOR", mauve)
            c.save()
            c.translate(0, 305)
            c.scale(1, -1)
            elbow(25, 0, 695, 38, 125, 10, violet)
            c.restore()
            rect(727, 295, 104, 10, blue)
            cap(838, 295, 227, 10, peach)

            text("HOME ASSISTANT", 180, 67, 17, violet)
            const titles = {DEVICES: "SYSTEM STATUS", OPERATIONS: "OPERATIONS", LIGHTS: "LIGHTING",
                            SOLAR: "SOLAR POWER", POWER: "CHASSIS POWER", ENGINEERING: "ENGINEERING"}
            text(titles[wall.station] || wall.station, 177, 110, 49, peach)
            text(s.clock || "—", 1064, 90, 41, white, "right")
            text((s.ha_status || "NO SAMPLE") + "   " + sourceTime(s.ha_sample), 1064, 111, 17,
                 s.ha_status === "SAMPLED" ? violet : mark.unavailable, "right")
            rect(180, 122, 885, 1, grid)

            const counts = {reported: 0, unavailable: 0, disabled: 0, unknown: 0}
            for (const device of devices) counts[device.availability]++
            metric(181, "REGISTERED DEVICES", devices.length, orange)
            metric(493, "LAST REPORTED", counts.reported, violet)
            metric(795, "LAST UNAVAILABLE", counts.unavailable, mauve)

            const graphX = 181, graphY = 226, graphW = 883, graphH = 50
            text("SERVER CPU HISTORY", graphX, 215, 15, orange)
            text((s.cpu || "—") + "     /     LAST 60 SEC", 1064, 215, 15, dim, "right")
            for (let i = 0; i <= 3; i++)
                rect(graphX, graphY + graphH * i/3, graphW, 1, grid)
            for (let i = 0; i <= 12; i++)
                rect(graphX + graphW * i/12, graphY, 1, graphH, grid)
            c.beginPath()
            let connected = false
            const samples = wall.cpuHistory
            for (let i = 0; i < samples.length; i++) {
                const point = samples[i]
                if (point === null) { connected = false; continue }
                const x = graphX + (30 - samples.length + i) * graphW/29
                const y = graphY + graphH * (1 - Math.max(0, Math.min(100, point))/100)
                if (connected) c.lineTo(x, y)
                else c.moveTo(x, y)
                connected = true
                rect(x - 1, y - 1, 3, 3, peach)
            }
            c.strokeStyle = orange
            c.lineWidth = 2
            c.stroke()

            elbow(25, 319, 330, 86, 125, 12, orange)
            rect(362, 319, 50, 12, mauve)
            rect(419, 319, 32, 12, blue)
            const sectionTitles = {DEVICES: "DEVICE TELEMETRY", OPERATIONS: "OPERATIONS",
                                   LIGHTS: "LIGHTING CONTROL", SOLAR: "SOLAR POWER FLOW",
                                   POWER: "CHASSIS POWER", ENGINEERING: "ENGINEERING"}
            text(sectionTitles[wall.station] || wall.station, 466, 333, 22, peach, "left", 216)
            rect(689, 319, 223, 12, violet)
            cap(919, 319, 146, 12, orange)
            text(wall.station, 139, 393, 16, bg, "right")
            rail(411, 112, "STATUS", blue)
            rail(529, 125, "READINGS", violet)
            rail(660, 56, "SENSORS", mauve)

            function drawDevices() {
                const columnCount = devices.length > 40 ? 3 : 2
                const rows = Math.min(21, Math.max(13, Math.ceil(devices.length / columnCount)))
                const colsX = 180, colsW = 885, gutter = 19
                const columnWidth = (colsW - (columnCount - 1) * gutter) / columnCount
                const nameWidth = columnWidth * 0.44
                const ageWidth = columnCount === 2 ? 37 : 32
                const rowHeight = 342 / rows
                const rowFont = Math.min(19, rowHeight * 0.86)
                const capacity = columnCount * rows
                const batches = Math.max(1, Math.ceil(devices.length / capacity))
                const batch = wall.circuit % batches

                for (let col = 0; col < columnCount; col++) {
                    const x = colsX + col * (columnWidth + gutter)
                    text(batches > 1 ? "DEVICE   " + (batch + 1) + " / " + batches : "DEVICE", x, 363, 15, blue)
                    text("LAST READING", x + columnWidth - ageWidth, 363, 15, mauve, "right")
                    text("AGE", x + columnWidth, 363, 14, dim, "right")
                    rect(x, 370, columnWidth, 1, grid)
                    for (let row = 0; row < rows; row++) {
                        const index = batch * capacity + col * rows + row
                        const device = devices[index]
                        if (!device) break
                        const y = 371 + row * rowHeight
                        cap(x, y + rowHeight/2 - 2, 8, 4, mark[device.availability] || dim)
                        text(device.label, x + 14, y + rowHeight - 5, rowFont, white, "left", nameWidth - 15)
                        text(readingLabel(device), x + columnWidth - ageWidth, y + rowHeight - 5, rowFont - 1,
                             mark[device.availability] || dim, "right", columnWidth - nameWidth - ageWidth - 4)
                        text(readingAge(device.readings && device.readings[0]), x + columnWidth, y + rowHeight - 5,
                             rowFont - 3, dim, "right", ageWidth - 3, false)
                        rect(x, y + rowHeight - 1, columnWidth, 1, grid)
                    }
                }
                if (!devices.length) {
                    text(hasInventory ? "NO REGISTERED DEVICES" : "WAITING FOR HOME ASSISTANT",
                         colsX, 405, 22, dim)
                }
            }

            function drawLights() {
                const lights = s.lights
                if (!lights || !lights.length) {
                    text(lights ? "NO REGISTERED LIGHTS" : "LIGHT INVENTORY UNAVAILABLE", 181, 418, 25, peach)
                    return
                }
                const capacity = 12, batchCount = Math.ceil(lights.length/capacity)
                const first = wall.circuit % batchCount * capacity
                text("HOME ASSISTANT   /   LAMP STATUS", 181, 363, 16, blue)
                text((first + 1) + "–" + Math.min(first + capacity, lights.length) + "  /  " + lights.length,
                     1064, 363, 16, mauve, "right")
                for (let slot = 0; slot < Math.min(capacity, lights.length-first); slot++) {
                    const lamp = lights[first + slot]
                    const x = 181 + (slot % 3) * 299
                    const y = 380 + Math.floor(slot / 3) * 83
                    const lit = lamp.state === "on"
                    const known = lit || lamp.state === "off"
                    const tone = known ? (lit ? peach : blue) : mark.unknown
                    const active = lit && s.ha_status === "SAMPLED"
                    rect(x, y + 65, 280, 1, grid)
                    c.strokeStyle = tone
                    c.lineWidth = 2
                    c.beginPath()
                    c.arc(x + 18, y + 27, 11, 0, Math.PI*2)
                    if (active) { c.fillStyle = peach; c.fill() }
                    c.stroke()
                    rect(x+11,y+40,14,3,tone)
                    rect(x+14,y+45,8,2,tone)
                    if (active) {
                        for (let ray=0;ray<5;ray++) {
                            const a = Math.PI*(1+ray/4)
                            c.beginPath()
                            c.moveTo(x+18+Math.cos(a)*16,y+27+Math.sin(a)*16)
                            c.lineTo(x+18+Math.cos(a)*20,y+27+Math.sin(a)*20)
                            c.stroke()
                        }
                    }
                    text(lamp.label, x+47, y+25, 21, white, "left", 229)
                    text(String(lamp.state || "unknown").toUpperCase(), x+47, y+50, 20, tone)
                    text(readingAge(lamp), x+275, y+50, 16, dim, "right")
                }
            }
            function drawReadouts() {
                const lines = wall.frame.pages && wall.frame.pages[wall.station]
                              || ["Waiting for telemetry…"]
                const size = Math.min(26, Math.max(16, 295/Math.max(lines.length,1) - 4))
                const step = Math.min(49, 323/Math.max(1, lines.length))
                for (let i = 0; i < lines.length; i++) {
                    const y = 374 + i*step
                    cap(181, y-4, 13, 5, i === 0 ? orange : blue)
                    text(lines[i].replace(/\s+/g, " "), 211, y+4, size,
                         i === 0 ? peach : white, "left", 842)
                    rect(181, y + step*0.47, 884, 1, grid)
                }
            }
            if (wall.station === "DEVICES") drawDevices()
            else if (wall.station === "LIGHTS") drawLights()
            else if (wall.station !== "SOLAR") drawReadouts()

            rail(722, 66, "ENGINEERING", peach)
            text("POWEREDGE  /  " + (s.server_status || "NO SAMPLE"), 181, 741, 15, violet)
            text(numberWithUnit(s.watts, " W"), 181, 769, 26, white)
            text("CHASSIS INPUT   " + sourceTime(s.server_sample), 181, 788, 14, dim)

            text("MEMORY IN USE", 432, 741, 15, mauve)
            const gib = typeof s.memory_used_gib === "number" && typeof s.memory_total_gib === "number"
                ? s.memory_used_gib.toFixed(1) + " / " + s.memory_total_gib.toFixed(1) + " GiB" : "—"
            text(gib, 432, 769, 24, white)
            const disk = typeof s.disk_used_pct === "number" ? s.disk_used_pct.toFixed(0) + "%" : "—"
            text("FILESYSTEM   " + disk, 432, 788, 14, dim)

            text("ENVIRONMENT", 669, 741, 15, blue)
            text(numberWithUnit(s.ambient_c, " °C"), 669, 769, 26, white)
            text("HOTTEST DISK   " + numberWithUnit(s.max_disk_c, " °C"), 669, 788, 14, dim)

            text("STORAGE ARRAY", 868, 741, 15, violet)
            const smart = typeof s.healthy_disks === "number" && typeof s.total_disks === "number"
                ? s.healthy_disks + " / " + s.total_disks : "—"
            text(smart + "  SMART OK", 868, 769, 23, white)
            text("HEALTH   " + sourceTime(s.health_sample), 868, 788, 14, dim)
        }
    }

    SolarFlow {
        visible: wall.station === "SOLAR"
        x: (wall.width - 1090 * wall.panelScale)/2 + 180 * wall.panelScale
        y: (wall.height - 810 * wall.panelScale)/2 + 357 * wall.panelScale
        width: 885 * wall.panelScale
        height: 354 * wall.panelScale
        metrics: (wall.frame.console && wall.frame.console.solar) || ({})
        sampled: !!(wall.frame.console && wall.frame.console.ha_status === "SAMPLED")
    }

    // The ship remains at its station; propulsion lights cycle within the schematic.
    Item {
        id: ship
        readonly property real unit: wall.panelScale
        x: (wall.width - 1090 * unit)/2 + 677 * unit
        y: (wall.height - 810 * unit)/2 + 39 * unit
        width: 130 * unit
        height: 76 * unit
        clip: true
        property int step: 0
        readonly property bool fresh: !!(wall.frame.page_fresh && wall.frame.page_fresh.OPERATIONS)
        Timer {
            interval: 250
            running: wall.visible && ship.fresh
            repeat: true
            onTriggered: ship.step = (ship.step + 1) % 12
        }
        Image {
            width: ship.width * 12
            height: ship.height
            x: -ship.width * (ship.fresh ? ship.step : 0)
            source: "file:///usr/local/share/touchpad-omarchy/lcars/engineering.png"
        }
    }
}
