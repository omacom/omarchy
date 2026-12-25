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
            parser: SplitParser {
                onRead: line => {
                    let message;
                    try {
                        message = JSON.parse(line);
                    } catch (e) {
                        return;
                    }
                    if (!movement.item)
                        return;
                    movement.item.client = browser;
                    movement.item.hear(message);
                }
            }
            onConnectedChanged: root.count(browser, connected)
            Component.onCompleted: root.count(browser, connected)
            Component.onDestruction: root.count(browser, false)
        }
    }

    function count(browser, connected) {
        const others = browsers.filter(one => one !== browser);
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
