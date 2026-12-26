import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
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
    readonly property int time: big ? 280 : 200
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
    property bool turned: false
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
    readonly property bool covering: t === 1 && full.width >= panel.width - 0.5 && full.height >= panel.height - 0.5 // the video is all there is to see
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
                    turned = true;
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
            ready = landing = shown = over = turned = false;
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
            where.put();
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
            away.put();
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
    // Asks Hyprland itself: starting hyprctl for it costs far more than the answer.
    component Question: Socket {
        id: question
        property string what
        property string got
        property bool asking: false
        signal answer(var is)
        function put() {
            if (!asking) {
                asking = true;
                got = "";
                connected = true;
            }
        }
        path: Hyprland.requestSocketPath
        parser: SplitParser {
            splitMarker: ""
            onRead: data => {
                question.got += data;
                let is;
                try {
                    is = JSON.parse(question.got);
                } catch (e) {
                    return;
                } // the rest is still to come
                question.asking = question.connected = false;
                question.answer(is);
            }
        }
        onConnectedChanged: if (connected) {
            write("j/" + what);
            flush();
        } else
            asking = false
    }
    Question {
        id: where
        what: "activewindow"
        onAnswer: is => {
            root.win = is;
            root.begin();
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
                check.put();
            } else if ((what === "workspace" && here) || (what === "activespecial" && data.endsWith("," + panel.screen.name)) || (what === "custom" && data === "expose.window-overview:shown:1"))
                root.giveWay(what);
            else if (["openwindow", "closewindow", "movewindow", "changefloatingmode"].includes(what))
                check.put();
        }
    }
    // The keyboard left the page. Not to a window: then to a menu or the like, which is under the cover.
    Question {
        id: away
        what: "activewindow"
        onAnswer: is => {
            if (is && is.address === root.owner)
                root.giveWay("menu");
        }
    }
    // The windows beside it may have changed meanwhile: then it does not land where it was, or not at all.
    Question {
        id: check
        what: "clients"
        onAnswer: all => {
            if (!all || !root.busy || !root.shown)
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
        easing.type: Easing.Bezier
        easing.bezierCurve: Commons.Style.easeOut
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
        duration: Commons.Style.duration(root.big ? 165 : 190)
        easing.type: Easing.OutCubic
        onFinished: {
            root.settle();
        }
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
        easing.type: Easing.OutCubic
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
        view.captureSource = null;
        if (!big && gone === 1)
            page.captureSource = null;
        unmap.restart();
        sweep.restart();
    }
    // The graphics driver keeps what was given back for the next time, until something is given back a while later: this is that.
    Timer {
        id: sweep
        interval: 2200
        onTriggered: {
            if (root.busy)
                return;
            if (view2.captureSource) {
                view2.captureSource = null;
                restart();
            } else
                view3.captureSource = null;
        }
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
        Item {
            visible: root.busy
            width: panel.width
            height: panel.height
            Film {
                id: view
            }
        }
        Item {
            visible: root.busy
            width: panel.width
            height: panel.height
            Film {
                id: view2
            }
        }
        Item {
            visible: root.busy
            width: panel.width
            height: panel.height
            Film {
                id: view3
            }
        }
        FrameAnimation {
            id: rota
            property int n: 0
            property int steady: 0 // for how many pictures all films have had the size the window ends with: none gets lost any more
            readonly property size end: Qt.size((root.big ? panel.width : root.homeWin.width) * root.sc, (root.big ? panel.height : root.homeWin.height) * root.sc)
            readonly property var films: [view, view2, view3]
            running: root.busy && !root.over
            onTriggered: {
                n = (n + 1) % 3;
                steady = root.isFull === root.big && films.every(film => film.hasContent && Math.abs(film.sourceSize.width - end.width) < 1.5 && Math.abs(film.sourceSize.height - end.height) < 1.5) ? steady + 1 : 0;
                for (const film of films)
                    film.look();
                if (films[n].hasContent)
                    films[n].captureFrame();
            }
        }
        Filmed {
            id: filmed
            film: view
        }
        Filmed {
            id: filmed2
            film: view2
        }
        Filmed {
            id: filmed3
            film: view3
        }
        Pick {
            id: memory
            visible: root.busy
            width: panel.width
            height: panel.height
        } // the last good picture, for when a film has none
        ShaderEffectSource {
            id: kept
            visible: false
            sourceItem: root.busy ? memory : null
            hideSource: true
            recursive: true
            live: !root.over && (!root.shown || rota.steady < 8)
            smooth: true
            textureSize: root.turned || !root.big ? Qt.size(panel.width * root.sc, panel.height * root.sc) : Qt.size(Math.ceil(root.r0.z), Math.ceil(root.r0.w))
        } // it is needed while the window changes, and then shows the video as it was before

        Item {
            anchors.fill: parent
            opacity: root.shown ? 1 - root.gone : root.warm ? 0.004 : 0
            layer.enabled: root.gone > 0
            // The picture of the screen, on black that it sinks into. Neither is drawn once it cannot be seen.
            Rectangle {
                anchors.fill: parent
                color: "black"
                visible: root.lift === 0 && !root.covering
            }
            ScreencopyView {
                id: page
                anchors.fill: parent
                paintCursor: false
                visible: root.dark < 1 && root.lift < 1
                opacity: (1 - root.dark) * (1 - root.lift)
                scale: 1 - root.depth * root.t
                onHasContentChanged: if (hasContent) {
                    root.log("page picture");
                    root.begin();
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
                visible: root.shown && root.t > 0 && root.dark < 1
                radius: vid.radius
                blur: 60
                offset.y: 14
                color: "black"
                opacity: 0.6 * Math.min(1, 6 * root.t) * (1 - root.dark)
            }
            Pick {
                id: vid
                visible: root.shown || root.warm
                still: root.over
                radius: root.fromFull ? root.radius * (1 - root.t) : root.radius * root.corners * width / Math.max(1, root.home.width)
                x: root.home.x + (root.full.x - root.home.x) * root.t
                y: root.home.y + (root.full.y - root.home.y) * root.t
                width: root.home.width + (root.full.width - root.home.width) * root.t
                height: root.home.height + (root.full.height - root.home.height) * root.t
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
    // As large as the screen all the time: a new one for each size the window has on its way costs memory.
    component Filmed: ShaderEffectSource {
        property Item film
        sourceItem: root.busy ? film.parent : null
        hideSource: true
        visible: false
        textureSize: Qt.size(panel.width * root.sc, panel.height * root.sc)
    }
    component Pick: ShaderEffect {
        blending: radius > 0 || !root.shown
        property real radius: 0
        property size size: Qt.size(width, height)
        property var filmA: root.busy ? filmed : null
        property var filmB: root.busy ? filmed2 : null
        property var filmC: root.busy ? filmed3 : null
        property real turn: (rota.n + 1) % 3 // asked two turns ago
        property var before: root.busy ? kept : null
        property bool still: false // only the picture before
        property real cell: 4 * (root.homeView ? root.homeView.dpr : 1)
        property real fallback: root.fallback
        property size sizeA: root.busy && !still && view.hasContent ? Qt.size(view.sourceSize.width, view.sourceSize.height) : Qt.size(0, 0)
        property size sizeB: root.busy && !still && view2.hasContent ? Qt.size(view2.sourceSize.width, view2.sourceSize.height) : Qt.size(0, 0)
        property size sizeC: root.busy && !still && view3.hasContent ? Qt.size(view3.sourceSize.width, view3.sourceSize.height) : Qt.size(0, 0)
        property size homeSize: Qt.size(root.homeWin.width * root.sc, root.homeWin.height * root.sc)
        property size fullSize: Qt.size(panel.width * root.sc, panel.height * root.sc)
        property vector4d r0: root.r0
        property vector4d r1: root.r1
        property vector4d r2: root.r2
        vertexShader: Qt.resolvedUrl("pick.vert.qsb")
        fragmentShader: Qt.resolvedUrl("pick.frag.qsb")
    }
}
