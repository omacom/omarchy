// PipeWire also publishes screen sharing as Video/Source. Only a V4L2 camera
// with a capture node can be opened by the direct preview player.
function previewDevice(properties) {
  var devices = []
  for (var i = 0; i < properties.length; i++) {
    var props = properties[i] || {}
    var device = String(props["api.v4l2.path"] || "")
    if (props["media.class"] === "Video/Source" && props["device.api"] === "v4l2"
        && /^\/dev\/video[0-9]+$/.test(device)) devices.push(device)
  }
  devices.sort(function(a, b) { return Number(a.slice(10)) - Number(b.slice(10)) })
  return devices.length ? devices[0] : ""
}

if (typeof module !== "undefined") module.exports = { previewDevice: previewDevice }
