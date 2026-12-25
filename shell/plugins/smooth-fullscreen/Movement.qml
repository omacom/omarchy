import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Widgets
import qs.Commons as Commons

// A browser's video grows to fullscreen and back in one even movement, and plays on.
//
// The browser's extension says where the video is (through omarchy-chromium-smooth-fullscreen-host) and lifts it out of its
// page, so that it has one of three places in the browser's window and nothing over it. This
// films the window, whatever size it has just now, cuts the video out of the film (pick.frag)
// and moves it above everything, over a picture of the screen. Underneath, browser and website
// switch. Then the cover goes.
Item {
    id: root
    readonly property int time: 300
    readonly property real depth: 0.035
    property var client: null
    readonly property var browserClass: /^((google-)?chrom(e|ium)|brave-(browser|origin)|microsoft-edge|vivaldi-stable|helium)/i // as o.chromium_browsers
    readonly property bool debug: Quickshell.env("OMARCHY_SMOOTH_FULLSCREEN_LOG") === "1"
    property bool busy: false
    property bool mapped: false  // a moment longer: the effects must let go of the window before it is taken down, or the shell crashes
    property bool shown: false
    property bool warm: false   // drawn, but not to be seen: the film starts
    property bool big: false
    property bool ready: false
    property bool landing: false
    property bool isFull: false
    property bool fromFull: false
    property var ask: null
    property var win: null
    property rect home: Qt.rect(0, 0, 0, 0)
    property rect homeWin: Qt.rect(0, 0, 0, 0)
    property var homeView: null
    property rect full: Qt.rect(0, 0, 0, 0)
    property vector4d r0
    property vector4d r1
    property vector4d r2   // where it can be in the film, in pixels
    property real fallback: -1
    property real radius: 0
    property real t: 0
    property real dark: 0
    property real corners: 1
    property real gone: 0
    property real lift: 0
    property real sc: 1                  // of the screen it is on
    property string owner: ""            // the window the video went in from
    property string spotIn: ""           // and the screen and desktop it was on
    property var filming: null           // the same window, to film
    property bool over: false            // something came between: the cover goes at once
    function say(op) {
        log("> " + op);
        if (client) {
            client.write(JSON.stringify({
                op: op,
                px: [Math.round(panel.width * root.sc), Math.round(panel.height * root.sc)]
            }) + "\n");
            client.flush();
        }
    }
    function log(what) {
        if (debug)
            console.info("DESK", Date.now(), what);
    }
    function hear(m) {
        if (m.op !== "hello")
            log("< " + m.op);
        if (m.op === "enter" || m.op === "leave") {
            const grow = m.op === "enter";
            if (busy && !m.turn && out.running && !over) {
                gone = 1;
                close();
            } // the last one is as good as done
            if (busy) {
                guard.restart();
                if (over)
                    return;
                if (shown && m.turn) {
                    log("turn");
                    ready = landing = false;
                    out.stop();
                    rise.stop();
                    gone = lift = 0;
                    big = grow;
                    go();
                } else if (!m.turn)
                    say("no");
                return;
            }
            if (m.turn)
                return;
            if (Commons.Style.reduceMotion)
                return say("no");
            // A page may ask at any time: only ever film a browser, and only one in front.
            if (!browserClass.test(ToplevelManager.activeToplevel?.appId ?? ""))
                return say("no");
            if (!m.box || !(m.box.width > 20 && m.box.height > 20) || (!grow && !homeView))
                return say("no");
            // A player in a frame of the page may be scrolled out of the window: nothing to film there.
            const [wide, high] = m.inner ?? [0, 0];
            if (grow && !(m.box.x > -2 && m.box.y > -2 && m.box.x + m.box.width < wide + 2 && m.box.y + m.box.height < high + 2))
                return say("no");
            ask = m;
            big = grow;
            fromFull = isFull = !grow;
            ready = landing = shown = over = false;
            gone = lift = 0;
            corners = 1;
            win = null;
            filming = ToplevelManager.activeToplevel;
            fallback = grow ? 0 : 2;
            panel.screen = Quickshell.screens.find(s => s.name === Hyprland.focusedMonitor?.name) ?? Quickshell.screens[0];
            sc = Hyprland.focusedMonitor?.scale ?? 1;
            mapped = true;
            busy = true;
            if (grow) {
                page.captureSource = null;
                page.captureSource = panel.screen;
            }
            view.start();
            view2.start();
            view3.start();
            guard.restart();
            where.running = true;
            return;
        }
        if (!busy)
            return;
        guard.restart();
        if (over)
            return;
        if (m.op === "cancel")
            giveWay("cancel");
        else if (m.op === "away")
            away.running = true;
        else if (m.op === "track")
            fallback = -1;
        else if (m.op === "ready") {
            ready = true;
            settle();
        } else if (m.op === "clean" && !out.running) {
            say("done");
            gone = 1;
            close();
        } // at once: a fade would show two moments of the video in one
    }
    Process {
        id: where
        command: ["hyprctl", "activewindow", "-j"]
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    root.win = JSON.parse(text);
                } catch (e) {
                    root.win = null;
                }
                root.begin();
            }
        }
    }
    function begin() {
        if (!busy || shown || warm || !ask || !win || !view.hasContent || (big && !page.hasContent))
            return;
        const W = panel.width, H = panel.height, p = ask.box, sc = root.sc, on = win.monitor + " " + win.workspace?.id;
        if (!win.at || (!big && (owner !== win.address || spotIn !== on)))
            return close(); // not the video that went in, or it was moved elsewhere since
        if (big) {
            owner = win.address;
            spotIn = on;
            homeWin = Qt.rect(win.at[0] - panel.screen.x, win.at[1] - panel.screen.y, win.size[0], win.size[1]);
            homeView = {
                inner: ask.inner,
                dpr: ask.dpr
            };
            radius = (Number(ask.radius) || 0) * ask.dpr / sc;
            const d = ask.dpr, side = Math.max(0, (homeWin.width * sc - ask.inner[0] * d) / 2), top = homeWin.height * sc - side - ask.inner[1] * d;
            r0 = Qt.vector4d(side + p.x * d, top + p.y * d, p.width * d, p.height * d);
            r1 = Qt.vector4d(p.x * d, p.y * d, p.width * d, p.height * d);
            const w = W * sc, h = H * sc, s = Math.min(w / p.width, h / p.height), fw = p.width * s, fh = p.height * s;
            r2 = Qt.vector4d((w - fw) / 2, (h - fh) / 2, fw, fh);
            home = Qt.rect(homeWin.x + r0.x / sc, homeWin.y + r0.y / sc, r0.z / sc, r0.w / sc);
            full = Qt.rect(r2.x / sc, r2.y / sc, r2.z / sc, r2.w / sc);
        }
        still(true);
        t = dark = big ? 0 : 1;
        warm = true;
        warming.n = 0;
        warming.running = true;
    }
    // Whatever the user does meanwhile comes first: the cover goes, and shows it.
    function giveWay(why) {
        if (!busy || over)
            return;
        log("gives way: " + why);
        if (!shown)
            return close();
        over = landing = true;
        say("moved");
        if (!out.running)
            out.start();
    }
    Connections {
        target: Hyprland
        function onRawEvent(event) {
            if (!root.busy)
                return;
            const what = event.name, data = event.data, here = Hyprland.focusedMonitor?.name === panel.screen.name;
            if (what === "fullscreen") {
                root.isFull = data === "1";
                root.log("window " + (root.isFull ? "full" : "home"));
                root.reveal();
                check.running = true;
            } else if ((what === "workspace" && here) || (what === "activespecial" && data.endsWith("," + panel.screen.name)) || (what === "custom" && data === "expose.window-overview:shown:1"))
                root.giveWay(what);
            else if (["openwindow", "closewindow", "movewindow", "changefloatingmode"].includes(what))
                check.running = true;
        }
    }
    // The keyboard left the page. Not to a window: then to a menu or the like, which is under the cover.
    Process {
        id: away
        command: where.command
        stdout: StdioCollector {
            onStreamFinished: {
                let w;
                try {
                    w = JSON.parse(text);
                } catch (e) {
                    return;
                }
                if (w.address === root.owner)
                    root.giveWay("menu");
            }
        }
    }
    // The windows beside it may have changed meanwhile: then it does not land where it was, or not at all.
    Process {
        id: check
        command: ["hyprctl", "clients", "-j"]
        stdout: StdioCollector {
            onStreamFinished: {
                let all;
                try {
                    all = JSON.parse(text);
                } catch (e) {
                    return;
                }
                if (!root.busy || !root.shown)
                    return;
                const w = all.find(c => c.address === root.owner), on = root.homeWin;
                if (!w)
                    return root.giveWay("closed");
                if (w.monitor + " " + w.workspace?.id !== root.spotIn)
                    return root.giveWay("elsewhere");
                if (all.some(c => c !== w && c.fullscreen && c.workspace?.id === w.workspace.id))
                    return root.giveWay("another in front");
                if (root.big || w.fullscreen)
                    return;
                if (![w.at[0] - panel.screen.x - on.x, w.at[1] - panel.screen.y - on.y, w.size[0] - on.width, w.size[1] - on.height].every(d => Math.abs(d) < 2))
                    root.giveWay("new place");
            }
        }
    }
    FrameAnimation {
        id: warming
        property int n: 0
        running: false
        property int all: 0
        onRunningChanged: all = 0
        onTriggered: if ((n = frameTime > 0.035 && ++all < 6 ? 0 : n + 1) >= 2) {
            running = false;
            if (!root.busy)
                return; // after a slow frame, as the very first is, the film must catch up first
            root.warm = false;
            root.shown = true;
            root.go();
            tellWhen.wait();
        }
    }
    FrameAnimation {
        id: tellWhen
        property int n: 0
        function wait() {
            n = 0;
            running = true;
        }
        running: false
        onTriggered: if (++n >= 2) {
            running = false;
            root.say("covered");
        }
    }
    function go() {
        run.restart();
        shade.restart();
        if (big)
            square.restart();
    }
    NumberAnimation {
        id: run
        target: root
        property: "t"
        to: root.big ? 1 : 0
        duration: Commons.Style.duration(root.time)
        easing.type: Easing.BezierSpline
        easing.bezierCurve: [0.25, 0, 0, 1, 1, 1]
        onFinished: {
            root.reveal();
            root.settle();
        }
    }
    NumberAnimation {
        id: shade
        target: root
        property: "dark"
        to: root.big ? 1 : 0
        duration: Commons.Style.duration(root.big ? 165 : 230)
        easing.type: Easing.InOutQuad
        onFinished: root.settle()
    }
    NumberAnimation {
        id: square
        target: root
        property: "corners"
        to: 0
        duration: Commons.Style.duration(80)
    }
    NumberAnimation {
        id: out
        target: root
        property: "gone"
        to: 1
        duration: Commons.Style.duration(80)
        easing.type: Easing.InOutQuad
        onFinished: root.close()
    }
    NumberAnimation {
        id: rise
        target: root
        property: "lift"
        to: 1
        duration: Commons.Style.duration(80)
    }
    function reveal() {
        if (busy && shown && !big && fromFull && !isFull && !run.running && lift === 0) {
            log("reveal");
            rise.start();
        }
    }
    function settle() {
        if (!busy || over || !shown || !ready || landing || run.running || shade.running)
            return;
        landing = true;
        fallback = big ? 2 : 0;
        say("locked");
    }
    // Hyprland's own animation would move only the window's edges: the page in it changes size
    // at once. So it stays out of this one, and of no other.
    property string stilled: ""
    function still(on) {
        if (on)
            stilled = win.address;
        if (stilled)
            Hyprland.dispatch(`hl.dsp.window.set_prop({ prop = "no_anim", value = "${on ? "1" : "unset"}", window = "address:${stilled}" })`);
        if (!on)
            stilled = "";
    }
    function close() {
        log("close");
        still(false);
        guard.stop();
        run.stop();
        shade.stop();
        square.stop();
        rise.stop();
        out.stop();
        warming.running = tellWhen.running = false;
        if (busy && gone < 1)
            say("no");
        busy = shown = landing = warm = false;
        view.captureSource = view2.captureSource = view3.captureSource = null;
        unmap.restart();
    }
    Timer {
        id: unmap
        interval: 50
        onTriggered: if (!root.busy)
            root.mapped = false
    }
    Timer {
        id: guard
        interval: 2700
        onTriggered: root.close()
    }

    PanelWindow {
        id: panel
        visible: root.mapped
        anchors {
            top: true
            bottom: true
            left: true
            right: true
        }
        exclusionMode: ExclusionMode.Ignore
        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.namespace: "omarchy-smooth-fullscreen"
        color: "transparent"
        mask: Region {}
        Film {
            id: view
        }
        Film {
            id: view2
        }
        Film {
            id: view3
        }
        FrameAnimation {
            id: rota
            property int n: 0
            readonly property var films: [view, view2, view3]
            running: root.busy && !root.over
            onTriggered: {
                n = (n + 1) % 3;
                for (const film of films)
                    film.look();
                if (films[n].hasContent)
                    films[n].captureFrame();
            }
        }
        ShaderEffectSource {
            id: filmed
            sourceItem: root.busy ? view : null
            hideSource: true
            textureSize: view.sourceSize
            visible: false
        }
        ShaderEffectSource {
            id: filmed2
            sourceItem: root.busy ? view2 : null
            hideSource: true
            textureSize: view2.sourceSize
            visible: false
        }
        ShaderEffectSource {
            id: filmed3
            sourceItem: root.busy ? view3 : null
            hideSource: true
            textureSize: view3.sourceSize
            visible: false
        }
        Pick {
            id: memory
            width: panel.width
            height: panel.height
        } // the last good picture, for when a film has none

        Item {
            anchors.fill: parent
            opacity: root.shown ? 1 - root.gone : root.warm ? 0.004 : 0
            layer.enabled: root.gone > 0
            Item {
                anchors.fill: parent
                opacity: 1 - root.lift
                layer.enabled: root.lift > 0 // as one, or it gets darker halfway
                Rectangle {
                    anchors.fill: parent
                    color: "black"
                }
                ScreencopyView {
                    id: page
                    anchors.fill: parent
                    paintCursor: false
                    scale: 1 - root.depth * root.t
                    onHasContentChanged: if (hasContent) {
                        root.log("page picture");
                        root.begin();
                    }
                }
                Rectangle {
                    anchors.fill: parent
                    color: "black"
                    opacity: root.dark
                }
            }
            ShaderEffectSource {
                visible: root.lift > 0
                x: root.homeWin.x
                y: root.homeWin.y
                width: root.homeWin.width
                height: root.homeWin.height
                sourceItem: page
                sourceRect: root.homeWin
            }
            RectangularShadow {
                anchors.fill: vid
                visible: root.shown
                radius: vid.radius
                blur: 60
                offset.y: 14
                color: "black"
                opacity: 0.6 * Math.min(1, 6 * root.t) * (1 - root.dark)
            }
            ClippingRectangle {
                id: vid
                visible: root.shown || root.warm
                color: "black"
                radius: root.fromFull ? root.radius * (1 - root.t) : root.radius * root.corners * width / Math.max(1, root.home.width)
                x: root.home.x + (root.full.x - root.home.x) * root.t
                y: root.home.y + (root.full.y - root.home.y) * root.t
                width: root.home.width + (root.full.width - root.home.width) * root.t
                height: root.home.height + (root.full.height - root.home.height) * root.t
                ShaderEffectSource {
                    id: kept
                    anchors.fill: parent
                    sourceItem: root.busy ? memory : null
                    hideSource: true
                    recursive: true
                    live: !root.over
                    smooth: true
                }
                Pick {
                    anchors.fill: parent
                    visible: !root.over
                }
            }
        }
    }
    // The browser's window, its video cut out of it. A film asks for its next picture only when
    // it has drawn the last, and so gets every other one: three take turns, see pick.frag.
    component Film: ScreencopyView {
        function start() {
            captureSource = null;
            captureSource = root.filming;
        }
        live: false
        paintCursor: false
        width: Math.max(1, sourceSize.width) / root.sc
        height: Math.max(1, sourceSize.height) / root.sc
        onHasContentChanged: {
            root.log(hasContent ? "film " + sourceSize.width + "x" + sourceSize.height : "lost");
            if (hasContent)
                root.begin();
        }
        // A window that changes its size ends the film: ask again until there is one.
        property int blank: 0
        function look() {
            if (hasContent)
                blank = 0;
            else if (++blank >= 3) {
                blank = 0;
                start();
            }
        }
    }
    component Pick: ShaderEffect {
        blending: false
        property var filmA: root.busy ? filmed : null
        property var filmB: root.busy ? filmed2 : null
        property var filmC: root.busy ? filmed3 : null
        property real turn: (rota.n + 1) % 3 // asked two turns ago
        property var before: root.busy ? kept : null
        property real cell: 4 * (root.homeView ? root.homeView.dpr : 1)
        property real fallback: root.fallback
        property size sizeA: root.busy && view.hasContent ? Qt.size(view.sourceSize.width, view.sourceSize.height) : Qt.size(0, 0)
        property size sizeB: root.busy && view2.hasContent ? Qt.size(view2.sourceSize.width, view2.sourceSize.height) : Qt.size(0, 0)
        property size sizeC: root.busy && view3.hasContent ? Qt.size(view3.sourceSize.width, view3.sourceSize.height) : Qt.size(0, 0)
        property size homeSize: Qt.size(root.homeWin.width * root.sc, root.homeWin.height * root.sc)
        property size fullSize: Qt.size(panel.width * root.sc, panel.height * root.sc)
        property vector4d r0: root.r0
        property vector4d r1: root.r1
        property vector4d r2: root.r2
        fragmentShader: Qt.resolvedUrl("pick.frag.qsb")
    }
}
