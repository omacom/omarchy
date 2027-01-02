import QtQuick

Canvas {
  id: dial

  required property string face
  required property date time
  required property color ink
  readonly property real minuteAngle: time.getMinutes() * 6
  readonly property real hourAngle: (time.getHours() % 12) * 30 + time.getMinutes() / 2

  // Draw at a fixed source resolution. BarIconButton centers and fits the
  // completed face to the same painted extent as a font glyph.
  width: 48
  height: 48
  layer.enabled: true
  layer.mipmap: true
  layer.smooth: true

  onFaceChanged: requestPaint()
  onInkChanged: requestPaint()
  onTimeChanged: requestPaint()
  onPaint: {
    const ctx = getContext("2d")
    ctx.reset()
    ctx.scale(width / 12, height / 12)
    ctx.translate(6, 6)
    ctx.fillStyle = ink
    ctx.strokeStyle = ink
    ctx.lineCap = "round"

    function arc(radius, weight, start, end) {
      ctx.beginPath()
      ctx.lineWidth = weight
      ctx.arc(0, 0, radius, start, end)
      ctx.stroke()
    }

    function disc(x, y, radius) {
      ctx.beginPath()
      ctx.arc(x, y, radius, 0, 2 * Math.PI)
      ctx.fill()
    }

    function mark(angle, from, to, weight) {
      ctx.save()
      ctx.rotate(angle * Math.PI / 180)
      ctx.lineWidth = weight
      ctx.beginPath()
      ctx.moveTo(0, -from)
      ctx.lineTo(0, -to)
      ctx.stroke()
      ctx.restore()
    }

    const filled = face === "silhouette" || face === "mundaine-solid" || face === "pinhole"
    if (filled) {
      disc(0, 0, face === "pinhole" ? 5.9 : 5.95)
      ctx.globalCompositeOperation = "destination-out"
      ctx.fillStyle = "black"
      ctx.strokeStyle = "black"
    }

    // Gideon Dagan's TimeSphere inspired Wanderer's floating dot.
    // Andy Wilx's The Silent Thief for Mr Jones Watches inspired Beadwork.
    if (face === "wanderer" || face === "pinhole" || face === "beadwork") {
      const minuteBead = face === "beadwork"
      const direction = ((minuteBead ? minuteAngle : hourAngle) - 90) * Math.PI / 180
      const orbit = minuteBead ? 4.87 : 3.45
      if (face !== "pinhole") {
        const gap = minuteBead ? 0.38 : 0.43
        ctx.save()
        ctx.lineCap = "butt"
        ctx.globalAlpha = minuteBead ? 0.79 : 1
        arc(minuteBead ? orbit : 5.45, minuteBead ? 0.85 : 0.9,
            direction + gap, direction + 2 * Math.PI - gap)
        ctx.restore()
      }
      if (minuteBead) mark(hourAngle, 0, 2.15, 1.25)
      disc(orbit * Math.cos(direction), orbit * Math.sin(direction), minuteBead ? 1.1 : 1.45)
      return
    }

    const indexed = face === "mundaine-outline" || face === "mundaine-solid"
    if (indexed) {
      ctx.lineCap = "butt"
      for (let i = 0; i < 12; i += filled ? 3 : 1) {
        const major = i % 3 === 0
        mark(i * 30, filled ? 4.6 : major ? 4.85 : 5.15, 5.92, major ? 1.35 : 0.9)
      }
    } else if (!filled) {
      // Two concentric fills keep the closed rim free of stroked arc end caps.
      disc(0, 0, 5.95)
      ctx.save()
      ctx.globalCompositeOperation = "destination-out"
      ctx.fillStyle = "black"
      disc(0, 0, 4.7)
      ctx.restore()
    }
    ctx.lineCap = "round"
    const handWidth = filled ? 1.5 : 1.25
    mark(hourAngle, 0, 3.05, handWidth)
    mark(minuteAngle, 0, indexed ? 4.65 : 4.7, handWidth)
  }
}
