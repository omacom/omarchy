import QtQuick
import QtQuick.Window

// Pipes growing through a room until it is full, then dissolved and begun
// again. The shader draws only the stretches being laid right now, over its own
// last frame, whose alpha holds how near each pixel is, so what is already there
// stays and hides what grows behind it. The one bit of script picks where each
// pipe turns next, about three times a second.
//
// The colors are the sixteen a VGA card had rather than the theme's: this one
// belongs to the Omarchy 95 makeover.
Rectangle {
  id: root

  // Chunky pixels, a whole number of real ones each.
  readonly property int pixel: Math.max(1, Math.round(Math.min(width, height) * Screen.devicePixelRatio / 480))
  readonly property size grid: Qt.size(Math.ceil(width * Screen.devicePixelRatio / pixel), Math.ceil(height * Screen.devicePixelRatio / pixel))

  // The room, in joints, in the shape of the display.
  readonly property int across: Math.round(11 * width / Math.min(width, height))
  readonly property int down: Math.round(11 * height / Math.min(width, height))
  readonly property int deep: 9

  readonly property int stepsPerRoom: 260
  property var taken: ({})
  property var pipes: []
  property int steps: 0
  property int hue: 0

  color: "black"

  function key(p) { return p.x + "," + p.y + "," + p.z }

  function free(p) {
    return p.x >= 0 && p.x < across && p.y >= 0 && p.y < down && p.z >= 0 && p.z < deep && !taken[key(p)]
  }

  // Joints are counted from a corner, and drawn around the middle of the room.
  function placed(p, w) {
    return Qt.vector4d(p.x - (across - 1) / 2, p.y - (down - 1) / 2, p.z, w)
  }

  function begin() {
    let start = Qt.vector3d(0, 0, 0)
    for (let i = 0; i < 40; i++) {
      start = Qt.vector3d(Math.floor(Math.random() * across), Math.floor(Math.random() * down), Math.floor(Math.random() * deep))
      if (free(start)) break
    }
    taken[key(start)] = true
    hue = (hue + 1) % 7
    return { from: start, at: start, to: start, way: -1, joint: 0.34, hue: hue, ended: false }
  }

  // On from where it got to: mostly straight, otherwise round a corner, and
  // done when it is boxed in.
  function advance(pipe) {
    if (pipe.ended) return begin()

    const ways = [[1, 0, 0], [-1, 0, 0], [0, 1, 0], [0, -1, 0], [0, 0, 1], [0, 0, -1]]
    const open = []
    for (let i = 0; i < 6; i++) {
      const next = Qt.vector3d(pipe.to.x + ways[i][0], pipe.to.y + ways[i][1], pipe.to.z + ways[i][2])
      if (free(next)) open.push({ way: i, to: next })
    }

    if (open.length === 0) return { from: pipe.at, at: pipe.to, to: pipe.to, way: pipe.way, joint: 0.34, hue: pipe.hue, ended: true }

    const straight = open.find(option => option.way === pipe.way)
    const pick = straight && Math.random() < 0.68 ? straight : open[Math.floor(Math.random() * open.length)]
    taken[key(pick.to)] = true
    // The first stretch keeps the ball the pipe came out of, and a corner is
    // plain or, now and then, a ball.
    const joint = pipe.way === -1 ? 0.34 : pick.way === pipe.way ? 0 : Math.random() < 0.3 ? 0.34 : 0.215
    return { from: pipe.at, at: pipe.to, to: pick.to, way: pick.way, joint: joint, hue: pipe.hue, ended: false }
  }

  function step() {
    if (steps >= stepsPerRoom) {
      dissolve.start()
      return
    }

    steps++
    pipes = pipes.map(advance)
    room.show()
    lay.start()
  }

  function clear() {
    taken = {}
    steps = 0
    pipes = [0, 1, 2, 3].map(begin)
    room.wipe = 0
    room.show()
    lay.start()
  }

  Component.onCompleted: clear()

  ShaderEffect {
    id: room

    property variant last: feedback
    property vector4d fromA; property vector4d atA; property vector4d toA
    property vector4d fromB; property vector4d atB; property vector4d toB
    property vector4d fromC; property vector4d atC; property vector4d toC
    property vector4d fromD; property vector4d atD; property vector4d toD
    property size grid: root.grid
    property real across: root.across
    property real down: root.down
    property real laid: 0
    property real wipe: 0

    function show() {
      laid = 0
      const p = root.pipes
      fromA = root.placed(p[0].from, 0); atA = root.placed(p[0].at, p[0].joint); toA = root.placed(p[0].to, p[0].hue)
      fromB = root.placed(p[1].from, 0); atB = root.placed(p[1].at, p[1].joint); toB = root.placed(p[1].to, p[1].hue)
      fromC = root.placed(p[2].from, 0); atC = root.placed(p[2].at, p[2].joint); toC = root.placed(p[2].to, p[2].hue)
      fromD = root.placed(p[3].from, 0); atD = root.placed(p[3].at, p[3].joint); toD = root.placed(p[3].to, p[3].hue)
    }

    width: root.grid.width
    height: root.grid.height
    blending: false
    fragmentShader: "pipes.frag.qsb"
  }

  ShaderEffectSource {
    id: feedback

    width: root.grid.width * root.pixel / Screen.devicePixelRatio
    height: root.grid.height * root.pixel / Screen.devicePixelRatio
    sourceItem: room
    textureSize: root.grid
    recursive: true
    hideSource: true
    smooth: false
  }

  UniformAnimator { id: lay; target: room; uniform: "laid"; from: 0; to: 1; duration: 320; onFinished: root.step() }
  UniformAnimator { id: dissolve; target: room; uniform: "wipe"; from: 0; to: 1; duration: 2600; onFinished: root.clear() }
}
