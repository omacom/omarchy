"""Render production background logic on two isolated, differently shaped Items.

Only desktop integration is replaced (screen surfaces, IPC, theme styling).
The production catalog, selection, capture, mask, images, and maybeFinishTransition
run unchanged. A delayed HTTP image exercises real Image.Loading at handoff.
"""

from functools import partial
from http.server import SimpleHTTPRequestHandler, ThreadingHTTPServer
import os
from pathlib import Path
import shutil
import subprocess
import sys
import threading
import time
from urllib.parse import urlsplit


root, work = map(Path, sys.argv[1:3])
scenario = sys.argv[3] if len(sys.argv) > 3 else "handoff"
config = work / "config"
images = work / "images"
runtime = work / "runtime"
for directory in (config, images, runtime, config / "Commons", config / "Ui"):
  directory.mkdir(parents=True, exist_ok=True)
runtime.chmod(0o700)
for marker in ("waiting", "release"):
  (work / marker).unlink(missing_ok=True)


def replace_once(text, old, new):
  assert text.count(old) == 1, f"fixture boundary changed: {old}"
  return text.replace(old, new)


def image(name, size, color):
  path = images / name
  path.parent.mkdir(parents=True, exist_ok=True)
  subprocess.run(["magick", "-size", size, f"xc:{color}", str(path)], check=True)


image("old.png", "100x100", "white")
image("old/wide.png", "160x90", "red")
image("old/portrait.png", "90x160", "blue")
image("new.png", "100x100", "green")
image("new/wide.png", "160x90", "yellow")
image("new/portrait.png", "90x160", "cyan")
image("decoy.png", "100x100", "magenta")

# A failed default must resolve the real saved selection, then choose variants.
state = work / ".local/state/omarchy/current"
state.mkdir(parents=True, exist_ok=True)
(state / "background").unlink(missing_ok=True)
(state / "background").symlink_to(images / "old.png")


class DelayedImage(SimpleHTTPRequestHandler):
  def log_message(self, *args):
    pass

  def do_GET(self):
    request = urlsplit(self.path)
    if request.path == "/new/portrait.png" and (scenario != "handoff" or request.query == "v=2"):
      # Hold the displayed frame alone, or both the incoming and displayed
      # frames. The latter reproduces a slow output missing the shared reveal.
      (work / "waiting").touch()
      deadline = time.monotonic() + 15
      while not (work / "release").exists() and time.monotonic() < deadline:
        time.sleep(0.02)
    if request.path == "/new/wide.png" and not (images / "new/wide.png").exists():
      # A broken file can take several frames to fail, as a large one does.
      time.sleep(0.3)
    try:
      super().do_GET()
    except (BrokenPipeError, ConnectionResetError):
      # Qt may cancel a replaced image's in-flight request.
      pass


server = ThreadingHTTPServer(("127.0.0.1", 0), partial(DelayedImage, directory=str(images)))
threading.Thread(target=server.serve_forever, daemon=True).start()
port = server.server_port

# Keep the real visual subtree and transition functions; replace only the
# Wayland-only surface with an Item in an OpenGL-backed QQuickWindow.
background = (root / "shell/plugins/background/Background.qml").read_text()
background = replace_once(background, "import Quickshell.Wayland\n", "")
background = replace_once(background, "  id: root\n", """  id: root
  property alias testPanels: backgrounds
  function testPause() { revealAnimation.pause(); revealProgress = 0 }
  function testFinish() { revealAnimation.complete() }
""")
background = replace_once(background, "  Component.onCompleted: refreshBackground()", "")
if scenario != "handoff":
  background = replace_once(background, "return Util.fileUrl(path)",
    f'return "http://127.0.0.1:{port}/" + path.slice({len(str(images)) + 1})')
# The transparent click-only layer is desktop integration, not image rendering.
click_layer = background.index("  // OWE's video layer takes no clicks,")
click_component = background.index("  // Inline components do not see this file's ids,")
background = background[:click_layer] + background[click_component:]
background = replace_once(background, "model: Quickshell.screens", "model: [{width: 160, height: 90, x: 0}, {width: 90, height: 160, x: 180}]")
background = replace_once(background, "    PanelWindow {\n      id: panel", """    Item {
      id: panel
      parent: root
      width: modelData.width
      height: modelData.height
      x: modelData.x
      property real devicePixelRatio: 1
      property alias testBase: base
      property alias testIncoming: incomingFrame""")
for boundary in (
  "      screen: modelData\n",
  "      anchors { top: true; bottom: true; left: true; right: true }\n",
  '      color: "transparent"\n      // Keep render updates enabled. The background layer has been observed to\n',
  "      updatesEnabled: true\n",
  '      WlrLayershell.namespace: "omarchy-background"\n',
  "      WlrLayershell.layer: WlrLayer.Background\n",
  "      WlrLayershell.keyboardFocus: WlrKeyboardFocus.None\n",
  "      exclusionMode: ExclusionMode.Ignore\n",
):
  background = replace_once(background, boundary, "")
(config / "BackgroundUnderTest.qml").write_text(background)
for name in ("BackgroundVariantCatalog.qml", "BackgroundVariants.js", "variant-images.py"):
  shutil.copy(root / "shell/plugins/background" / name, config / name)

# Serve displayed frames over HTTP to control an actual asynchronous decode.
media = (root / "shell/Ui/BackgroundMedia.qml").read_text()
media = replace_once(media, "Util.fileUrl(path)", f'("http://127.0.0.1:{port}/" + path.slice({len(str(images)) + 1}))')
(config / "Ui/BackgroundMedia.qml").write_text(media)
(config / "Ui/ScreenMoveRemap.qml").write_text("import QtQuick\nItem { property var window; property bool remapping: false }\n")
shutil.copy(root / "shell/Commons/Util.qml", config / "Commons/Util.qml")
(config / "Commons/Style.qml").write_text("""pragma Singleton
import QtQuick
import Quickshell
QtObject {
  readonly property var bar: ({ frame: 0 })
  function duration(ms) { return Quickshell.env("VARIANT_RENDER_SCENARIO") === "reduced-motion" ? 0 : 1000000 }
  function scheduleRefresh() {}
}
""")
(config / "Commons/Color.qml").write_text("""pragma Singleton
import QtQuick
QtObject {
  property string loadedColors: ""
  readonly property var bar: ({ background: "black" })
  function loadColors(raw) { loadedColors = raw }
  function loadShell(raw) {}
}
""")
(config / "Commons/ShellIpc.qml").write_text("import QtQuick\nQtObject { property string target }\n")
(config / "Commons/qmldir").write_text("singleton Util 1.0 Util.qml\nsingleton Style 1.0 Style.qml\nsingleton Color 1.0 Color.qml\nShellIpc 1.0 ShellIpc.qml\n")
shutil.copy(Path(__file__).with_name("shell.qml"), config / "shell.qml")

try:
  result = subprocess.run(
    ["quickshell", "-p", str(config), "--no-color"],
    env=dict(os.environ, XDG_RUNTIME_DIR=str(runtime), XDG_CACHE_HOME=str(work / "cache"),
             HOME=str(work), VARIANT_RENDER_DIR=str(work), VARIANT_RENDER_SCENARIO=scenario),
    stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, timeout=25,
  )
  (work / "runtime.log").write_text(result.stdout)
  assert result.returncode == 0 and "PASS rendered transition" in result.stdout and "FAIL" not in result.stdout, result.stdout
  assert not any(error in result.stdout for error in ("Binding loop", "ReferenceError", "TypeError")), result.stdout
  assert (work / "waiting").exists(), "portrait frame never exercised Image.Loading"

  # Sample the center and edges of both outputs: old pixels must be the
  # authored variants (red/blue), not the white default or magenta live base.
  stages = (("initial", (b"\xff\0\0", b"\0\0\xff")),
            ("finished", (b"\xff\xff\0", b"\0\xff\xff")))
  if scenario == "handoff":
    stages += (("captured", (b"\xff\0\0", b"\0\0\xff")),
               ("held", (b"\xff\xff\0", b"\0\xff\xff")),
               ("reloaded", (b"\xff\0\xff", b"\xff\0\0")),
               ("variant-fallback", (b"\0\x80\0", b"\xff\0\0")),
               ("fallback-outgoing", (b"\0\x80\0", b"\xff\0\0")),
               ("fallback-finished", (b"\xff\0\0", b"\0\0\xff")),
               ("recovered", (b"\xff\0\0", b"\0\0\xff")))
  else:
    stages += (("slow-incoming", (b"\xff\xff\0", b"\0\0\xff")),)
  for stage, colors in stages:
    for points, color in ((("5,5", "80,45", "155,85"), colors[0]),
                          (("185,5", "225,80", "265,155"), colors[1])):
      for point in points:
        actual = subprocess.check_output(["magick", str(work / f"{stage}.png"),
          "-crop", "1x1+" + point.replace(",", "+"), "+repage", "-depth", "8", "rgb:-"])
        assert actual == color, f"{stage} at {point}: expected {color!r}, got {actual!r}"
    print(f"ok - rendered {stage} pixels match both output variants")

  if scenario == "handoff":
    # A change made mid-reveal waits for it, so the frame stays as it was.
    for stage in ("reveal", "interrupted"):
      for point, color in (("5,5", b"\xff\0\0"), ("80,45", b"\xff\xff\0"),
                           ("155,85", b"\xff\0\0"), ("185,5", b"\0\0\xff"),
                           ("225,80", b"\0\xff\xff"), ("265,155", b"\0\0\xff")):
        actual = subprocess.check_output(["magick", str(work / f"{stage}.png"),
          "-crop", "1x1+" + point.replace(",", "+"), "+repage", "-depth", "8", "rgb:-"])
        assert actual == color, f"{stage} at {point}: expected {color!r}, got {actual!r}"
    print("ok - rendered reveal mask shows incoming centers and captured outgoing edges, also under a queued change")
finally:
  server.shutdown()
