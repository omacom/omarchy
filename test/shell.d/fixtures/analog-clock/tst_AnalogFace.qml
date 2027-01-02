import QtQuick
import QtTest
import "../../../../shell/plugins/panels/clock" as Clock

TestCase {
  name: "AnalogFace"

  width: 21
  height: 26
  visible: true
  when: windowShown

  Rectangle {
    id: slot
    anchors.fill: parent
    color: "black"

    Clock.AnalogFace {
      id: dial
      anchors.centerIn: parent
      scale: 12 / width
      face: "outline"
      ink: "white"
      time: new Date(2026, 0, 1)
    }
  }

  function test_paintedSize_data() {
    return ["outline", "silhouette", "mundaine-outline", "mundaine-solid", "beadwork", "wanderer", "pinhole"].map(face => ({tag: face, face: face}))
  }

  function test_paintedSize(data) {
    dial.face = data.face
    dial.time = new Date(2026, 0, 1, 3, 0)
    dial.requestPaint()
    waitForRendering(slot)
    const image = grabImage(slot)
    let minX = image.width, minY = image.height, maxX = -1, maxY = -1
    for (let y = 0; y < image.height; y++) {
      for (let x = 0; x < image.width; x++) {
        // Count antialiased edge pixels, including the translucent Beadwork track.
        if (image.red(x, y) < 64) continue
        minX = Math.min(minX, x)
        maxX = Math.max(maxX, x)
        minY = Math.min(minY, y)
        maxY = Math.max(maxY, y)
      }
    }
    // Beadwork has an inset track with the bead at noon.
    const expectedWidth = data.face === "beadwork" ? 10.6 : 12
    verify(Math.abs(maxX - minX + 1 - expectedWidth) <= 1, "painted width: " + (maxX - minX + 1))
    verify(Math.abs(maxY - minY + 1 - 12) <= 1)
    // At 03:00 hour-only dots lie to the right. Beadwork places its minute bead at noon.
    if (data.face === "pinhole" || data.face === "wanderer") {
      const contrast = image.red(14, 13) - image.red(7, 13)
      verify(data.face === "pinhole" ? contrast < -55 : contrast > 55, "three o’clock hour dot")
    } else {
      const filled = data.face === "silhouette" || data.face === "mundaine-solid"
      const points = data.face === "beadwork" ? [[10, 8], [12, 13]] : [[10, 10], [12, 13]]
      for (const [x, y] of points) {
        const contrast = image.red(x, y) - image.red(8, 15)
        verify(filled ? contrast < -55 : contrast > 55, "hour and minute markers contrast with the dial")
      }
    }
  }

  function test_handPositions_data() {
    return [
      {tag: "noon", hour: 12, minute: 0, shortAngle: 0, longAngle: 0},
      {tag: "half past three", hour: 3, minute: 30, shortAngle: 105, longAngle: 180},
      {tag: "before midnight", hour: 23, minute: 59, shortAngle: 359.5, longAngle: 354},
      {tag: "midnight", hour: 0, minute: 0, shortAngle: 0, longAngle: 0}
    ]
  }

  function test_handPositions(data) {
    dial.time = new Date(2026, 0, 1, data.hour, data.minute)
    compare(dial.hourAngle, data.shortAngle)
    compare(dial.minuteAngle, data.longAngle)
  }
}
