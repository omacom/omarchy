import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io

// Off by default, and then this is all there is. Once `omarchy toggle smooth-fullscreen` has
// turned it on it listens for a browser, and only while one has a YouTube or Twitch video to
// talk about is Movement.qml there: its window keeps a few hundred MB of pictures in the GPU.
Item {
  id: root
  property bool switchedOn: false

  FileView {
    id: flag
    path: Quickshell.env("HOME") + "/.local/state/omarchy/toggles/hypr/smooth-fullscreen.lua"
    printErrors: false
    onLoaded: root.switchedOn = true
    onLoadFailed: root.switchedOn = false
  }

  // The toggle ends by reloading Hyprland.
  Connections {
    target: Hyprland
    function onRawEvent(event) {
      if (event.name === "configreloaded")
        flag.reload();
    }
  }

  // One connection for each browser: see omarchy-chromium-smooth-fullscreen-host.
  property var browsers: []

  SocketServer {
    active: root.switchedOn
    path: Quickshell.env("XDG_RUNTIME_DIR") + "/omarchy-smooth-fullscreen.sock"
    handler: Socket {
      id: browser
      property int pid: 0 // of the browser at the other end
      property string rest: ""
      // Everything is small and plain ASCII (see the host). Pieces as they come: a parser that
      // waits for the end of a line would keep all of one that has none.
      parser: SplitParser {
        splitMarker: ""
        onRead: data => {
          if (!browser.connected)
            return;
          const lines = (browser.rest + data).split("\n");
          browser.rest = lines.pop();
          if (browser.rest.length > root.longest || lines.some(line => line.length > root.longest)) {
            browser.rest = "";
            browser.connected = false;
            return;
          }
          for (const line of lines)
            root.hear(browser, line);
        }
      }
      onConnectedChanged: root.count(browser, connected)
      Component.onCompleted: root.count(browser, connected)
      Component.onDestruction: root.count(browser, false)
    }
  }

  readonly property int longest: 2048
  readonly property int most: 8 // browsers at a time

  function hear(browser, line) {
    let message;
    try {
      message = JSON.parse(line);
    } catch (e) {
      return;
    }
    if (typeof message !== "object" || message === null)
      return;
    if (!browser.pid)
      browser.pid = Number.isInteger(message.browser) ? message.browser : -1;
    else
      movement.item?.hear(message, browser);
  }

  function count(browser, connected) {
    const others = browsers.filter(one => one !== browser);
    if (connected && others.length >= most) {
      browser.connected = false;
      return;
    }
    browsers = connected ? [...others, browser] : others;
    if (!connected && movement.item?.client === browser)
      movement.item.client = null;
    load();
  }

  // A movement under way finishes first: taking its window down in the middle crashes the shell.
  function load() {
    movement.active = (switchedOn && browsers.length > 0) || (movement.item?.mapped ?? false);
  }
  onSwitchedOnChanged: load()

  Loader {
    id: movement
    active: false
    source: "Movement.qml"
  }
  Connections {
    target: movement.item
    function onMappedChanged() {
      Qt.callLater(root.load);
    }
  }
}
