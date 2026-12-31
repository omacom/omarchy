import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Hyprland
import Quickshell.Networking
import qs.Commons
import qs.Commons as Commons
import qs.Ui as OmarchyUi
import "ui"
import "lib/Engine.js" as Engine
import "lib/Drills.js" as Drills
import "lib/Ui.js" as Ui
import "lib/Copy.js" as Copy

// The onboarding overlay. It owns the flow while open: loads the state file,
// shows the welcome checklist, runs the tutorial's drills against Hyprland's
// events, and saves every change. The logic lives in lib/; the views in ui/.
//
// Two windows, never both: a centered card that takes the keyboard (the
// welcome checklist, the Super key, finish, the closing card, and dialogs),
// and a corner card for the drills that leaves the keyboard to Hyprland. When
// the checklist hands over to a panel, a terminal or the keybindings list, it
// steps aside to the corner until that's done.
//
// Payload (summon): {"state": path, "step": id, "onlySkipped": bool, "record": path,
//                    "dryRun": bool, "facts": {...}}
//   state        state file instead of ~/.local/state/omarchy/onboarding.json
//   step         replay one lesson (omarchy-onboarding --step)
//   onlySkipped  when re-running, pass over steps already done
//   record       also save every observation, for replay tests
//   dryRun       log the Omarchy update instead of running it
//   facts        pin facts, for testing: {"online": false} keeps the checklist
//                offline whatever the network says, {"update": "available"}
//                pins the update check, {"agent": ""} shows the agent row
//                with none chosen and {"agent": "claude"} with one;
//                {"online": true, "ssid": "Home"} names the network
//
// Calls (omarchy-shell shell call <id> <fn> <arg>): from the CLI,
// startTutorial, closeWelcome, connect, update, pickAgent, showKeybindings, pressed, comeBack,
// next, skip, back, redoOpen, dismiss, doIt, info; key, from the tutorial's
// Hyprland binds (binds.sh); pastedInTerminal, from the clipboard
// step's terminal (clipboard-sample.sh).
Item {
  id: root

  property string omarchyPath: ""
  property var shell: null
  property var manifest: null

  readonly property string pluginId: manifest && manifest.id ? manifest.id : "omarchy.onboarding"
  readonly property string pluginDir: decodeURIComponent(Qt.resolvedUrl(".").toString().replace(/^file:\/\//, ""))
  readonly property string defaultStatePath: Quickshell.env("HOME") + "/.local/state/omarchy/onboarding.json"

  property bool opened: false
  // steps.json as read, and with its copy in the current language: the
  // manifest everything else reads. A binding, so a language switch re-renders.
  property var stepsData: null
  readonly property var steps: stepsData ? Copy.localize(stepsData, tr) : null
  // The catalog lookup the plain-JS helpers take.
  function tr(key, english) { return I18n.t(key, english); }
  readonly property string clipboardSample: Ui.clipboardSample(tr)
  property string statePath: defaultStatePath
  // The engine state. `state` itself belongs to Item.
  property var flow: null
  property var facts: ({ online: null })
  property string defaultBrowser: ""
  // Where Omarchy's bar is (shell.json), for the workspaces card.
  property string barPosition: "top"
  // `omarchy dock visibility`: with the dock off, Super + M does nothing
  // and the layouts step asks for no minimize.
  property string dock: ""
  property string error: ""
  property var pendingPayload: null

  property var drill: null
  property var ticked: ({})
  // The tiling drill's terminal and browser, kept for the later drills and
  // "Do it for me", which only ever act on these.
  property var drillWindows: ({})
  // Every window the tutorial had the user open (the tiling drill's terminal
  // and browser), closed once the workspaces step is over, or when onboarding
  // closes, so the desktop is left clean.
  property var tutorialWindows: []
  // The workspace the tutorial began on, focused again at the end.
  property int tutorialHome: 0
  // The workspace a drill began on: "Do it for me" comes back to it.
  property int drillHome: 1
  // Whether that check is done, so the layouts drill's first reading is
  // the layout it really begins in.
  property bool layoutReady: false
  // The workspace that check was for.
  property int lessonWorkspace: 0
  property string lastLayout: ""
  property double startedAt: 0

  // Esc or ✕ shows the pause dialog over whatever step is current.
  property bool pausing: false
  // A pending "are you sure?" for a system change: {title, question, note, confirmText, run}.
  property var confirm: null
  property bool dryRun: false
  property var factsOverride: ({})
  property bool markedDone: false

  // The welcome checklist.
  property string ssid: ""
  property string updateStatus: ""
  property bool updating: false
  // The default coding agent: its id, "" when none is chosen, null when
  // this Omarchy has none to choose; and its name.
  property var agent: null
  readonly property string agentName: Ui.agentName(agent, tr)
  // Omarchy's version and the agent's, for their rows; "" until read.
  property string omarchyVersion: ""
  property string agentVersion: ""
  onAgentChanged: readVersions()
  // While the checklist is away for the agent row: the picker is still
  // open, the terminal that installs the agent and then starts it is up,
  // and whether it ever was.
  property bool agentMenuOpen: false
  property bool agentBusy: false
  property bool agentWasBusy: false
  // A panel the checklist stepped aside for has closed; the next reading
  // of the facts says whether to come back.
  property bool panelClosed: false
  // What the checklist stepped aside for: "", "wifi", "update", "agent",
  // "keys", "menu" or "panel"; and the finish screen, for "manual".
  property string away: ""
  readonly property var checklist: Ui.welcomeChecklist({
    online: facts.online === true,
    ssid: ssid,
    update: updating ? "updating" : updateStatus,
    agent: agent,
    agentName: agentName,
    version: omarchyVersion,
    agentVersion: agentVersion
  }, tr)
  readonly property var aside: Ui.awayCard({ away: away, agent: agent, agentName: agentName,
                       menuOpen: agentMenuOpen, busy: agentBusy }, tr)

  // The closing card (ui/CardView.qml): what card.sh read of
  // the machine, null until then. The name and the pattern's seed are kept
  // in the state, so the card is still theirs after a restart.
  property var card: null
  readonly property bool carding: opened && step !== null && step.id === Engine.CARD
  readonly property string cardName: flow && flow.card ? flow.card.name : card ? Ui.shownName(card.name, "").slice(0, Ui.NAME_MAX).trim() : ""
  readonly property int cardSeed: flow && flow.card ? flow.card.seed : 1
  // Its facts, the first day written as the user's region does.
  readonly property var cardLines: Ui.cardFacts(card, agentName, card && card.since
    ? new Date(card.since * 1000).toLocaleDateString(Qt.locale(I18n.formatLocale), I18n.t("onboarding.cardDate")) : "")
  // A picture was saved or copied ("save", "copy"), or couldn't be.
  signal shotKept(string how, bool ok)

  // The tutorial's action steps. The theme step watches the current theme
  // against what it was when the step began.
  property string themeBaseline: ""
  property var monitors: []
  // The last scales read, to tell scaling up from scaling down.
  property var lastScales: null
  // The night light sub-task's progress (Ui.nightLightStep).
  property var nightLight: null
  property string preparedStep: ""

  // Idle tracking for the 40 s and one-minute hints.
  property double lastProgress: 0
  property double clock: 0
  readonly property int hint: opened && step ? Ui.hintLevel(clock - lastProgress) : 0

  property var doItQueue: []

  // Observations wait here while a menu-layer open is told apart (the menu,
  // or the keybindings list), so the answer reaches the drills before the
  // layer event it belongs to.
  property var queue: []
  property bool probing: false
  // The keybindings list is the menu's own layer and starts no process, so
  // it is known by its key: a second, non-consuming bind on it
  // (binds.sh watch) calls pressed(). The press and the layer
  // event arrive in either order, a moment apart.
  property double keybindingsPressedAt: 0
  readonly property int keybindingsWindow: 1000
  function keybindingsJustPressed() {
    var recent = Date.now() - keybindingsPressedAt < keybindingsWindow;
    keybindingsPressedAt = 0;
    return recent;
  }
  function pressed(what) {
    if (String(what) !== "keybindings") return "unknown";
    keybindingsPressedAt = Date.now();
    if (keybindingsWait.running) {
      keybindingsWait.stop();
      keybindingsWait.triggered();
    }
    if (welcomeMenuWait.running) {
      welcomeMenuWait.stop();
      welcomeMenuWait.triggered();
    }
    return "ok";
  }
  readonly property bool watchWanted: opened && flow !== null
  onWatchWantedChanged: setWatch()
  function setWatch() {
    Quickshell.execDetached([pluginDir + "/binds.sh", "watch", watchWanted ? "on" : "off"]);
  }
  property var lastClients: null

  property string recordPath: ""
  property var recordLines: []
  property var logLines: []

  readonly property var step: flow && steps ? Engine.currentStep(steps, flow) : null
  readonly property bool centered: away === "" && (pausing || confirm !== null || error !== ""
                          || (step !== null && Ui.isCentered(step.id)))
  // The tutorial cards' buttons as keys. They're Hyprland binds
  // (binds.sh), because the corner card never takes the
  // keyboard; each calls key(), which acts only while its button is shown.
  // tutorialKeys has the label of each one bound: none for a combo the user
  // has bound to something else.
  // Each is Ctrl + the key, and a button's chip says the whole chord
  // (Ui.tutorialChord). Where the layout types . only with Shift, the bind
  // is on the key in that place and the script names what it types.
  // Enter is the highlighted button on every card, Esc leaves it, and the
  // arrows go back and skip.
  readonly property var tutorialKeyLabels: ({ skip: "\u2192", primary: "\u21b5", doit: ".", pause: "Esc", back: "\u2190" })
  readonly property bool tutorialKeysWanted: opened && flow !== null && step !== null
                       && (away === "manual" || (away === "" && step.id !== "welcome"
                                    && step.id !== "finish" && step.id !== "card"))
                       && !pausing && confirm === null && error === ""
  property var tutorialKeys: ({})
  onTutorialKeysWantedChanged: setTutorialKeys()
  // A shell restart mid-tutorial leaves the binds behind.
  Component.onCompleted: setTutorialKeys()

  // Removing runs detached: hiding the overlay unloads the plugin, which
  // would kill a process of its own halfway and leave binds behind.
  function setTutorialKeys() {
    binder.running = false;
    if (!tutorialKeysWanted) {
      tutorialKeys = {};
      Quickshell.execDetached([pluginDir + "/binds.sh", "off"]);
      return;
    }
    binder.command = [pluginDir + "/binds.sh", "on"];
    binder.running = true;
  }
  Component.onDestruction: {
    Quickshell.execDetached([pluginDir + "/binds.sh", "off"]);
    Quickshell.execDetached([pluginDir + "/binds.sh", "watch", "off"]);
  }

  // "Do it for me" is offered after a minute without progress, where a step has one.
  readonly property bool canDoIt: !!step && hint > 1 && (step.id === "super-key"
    || Ui.doItPlan(step.id, { ticked: ticked, windows: drillWindows }) !== null)

  // A tutorial key: the same as clicking its button, and only while it's shown.
  function key(action) {
    if (!tutorialKeysWanted || advancing !== "") return "not now";
    // Beside the manual there is only the way on.
    if (away === "manual") return String(action) === "primary" ? next() : "not now";
    switch (String(action)) {
    case "skip": return skip();
    case "primary":
      // "Do it for me" is the highlighted one where it's the only one.
      if (primaryText === "") return canDoIt ? doIt() : "no button";
      primaryAction();
      return "ok";
    case "doit": return canDoIt ? doIt() : "not offered yet";
    case "pause": askPause(); return "ok";
    case "back": return canBack ? back() : "nothing to go back to";
    default: return "unknown key " + action;
    }
  }

  // What Omi says in place of the step's line while the user is stalled (Ui.omiHint).
  readonly property string omiHint: step ? Ui.omiHint(step.id, hint, canDoIt, tr) : ""

  // Omi on every card but the welcome page (which follows its checklist).
  readonly property string omiMode: Ui.cardOmi({
    stepId: step ? step.id : "",
    hint: hint,
    doingIt: doItQueue.length > 0,
    pausing: pausing,
    confirm: confirm !== null,
    error: error,
    away: away
  })
  // Where the corner card sits (Ui.coachPlacement), and where Omi looks from
  // it: toward what the step is about (Ui.cardOmiLook).
  readonly property string cornerPlace: away !== "" ? "bottom-right"
    : Ui.coachPlacement(step ? step.id : "", ticked, barPosition)
  readonly property var omiLook: away !== "" || pausing || confirm !== null || error !== "" || !step
    ? [0, 0] : Ui.cardOmiLook(step.id, cornerPlace, ticked, hint)
  // Whichever Omi is on screen plays this on top of omiMode for a moment.
  signal omiReacted(string mode)
  function omiReact(mode) { omiReacted(mode); }

  // The corner card's main button for the tutorial's action steps.
  readonly property string primaryText: !step ? "" : step.id === "theme" ? I18n.t("onboarding.keepTheme")
                    : step.id === "display" ? I18n.t("onboarding.looksRight") : ""
  // How far along the tutorial is: {at, of} (Engine.along).
  readonly property var along: flow && steps ? Engine.along(steps, flow, facts) : null

  // Back goes to the step before this one; the finish screen offers the
  // steps still to do (Engine.openSteps).
  readonly property bool canBack: flow !== null && steps !== null && Engine.previousStep(steps, flow) !== null
  readonly property var openSteps: flow && steps ? Engine.openSteps(steps, flow) : []

  onStepChanged: stepEntered()

  // ------------------------------------------------------------ lifecycle

  function open(payloadJson) {
    var payload = {};
    try { payload = payloadJson ? JSON.parse(payloadJson) : {}; } catch (e) { payload = {}; }
    if (!payload || typeof payload !== "object") payload = {};
    // Asked again while still opening, as a slow start invites: it's coming.
    if (opened && pendingPayload) return "ok";

    error = "";
    pausing = false;
    away = "";
    preparedStep = "";
    drillWindows = {};
    tutorialWindows = [];
    tutorialHome = 0;
    statePath = payload.state ? String(payload.state) : defaultStatePath;
    recordPath = payload.record ? String(payload.record) : "";
    dryRun = !!payload.dryRun;
    factsOverride = payload.facts && typeof payload.facts === "object" ? payload.facts : {};
    confirm = null;
    updateStatus = "";
    updating = false;
    agent = null;
    card = null;
    agentMenuOpen = false;
    agentBusy = false;
    recordLines = [];
    logLines = [];
    startedAt = Date.now();
    opened = true;
    keepCornerCardOnTop();

    flow = null;
    try {
      var parsed = JSON.parse(stepsFile.text());
      Engine.validateManifest(Copy.localize(parsed));
      stepsData = parsed;
    } catch (e) {
      fault(e.message);
      return "error: " + e.message;
    }
    // Load the state, then the log, then probe the facts, then begin.
    pendingPayload = payload;
    stateReader.command = [pluginDir + "/read.sh", statePath];
    stateReader.running = true;
    return "ok";
  }

  function stateLoaded(exitCode, text) {
    // 3: no state file yet. Anything else but 0 is a failed read, and a
    // fresh state must never be saved over a file that couldn't be read.
    if (exitCode !== 0 && exitCode !== 3) {
      fault("cannot read the state file " + statePath);
      return;
    }
    try {
      flow = Engine.parseState(exitCode === 3 ? "" : text, now());
    } catch (e) {
      fault(e.message);
      return;
    }
    logReader.command = [pluginDir + "/read.sh", logFile.path];
    logReader.running = true;
  }

  function logLoaded(exitCode, text) {
    var lines = exitCode === 0 ? String(text).split("\n").filter(function (l) { return l !== ""; }) : [];
    logLines = lines.slice(Math.max(0, lines.length - 2000));
    readVersions();
    factsProbe.running = true;
  }

  // The corner card shares Hyprland's overlay level with Omarchy's menus,
  // whose full-screen dimming would otherwise cover it. Within a level
  // Hyprland draws higher `order` first, so a negative order keeps the card
  // on top. It's a runtime rule (a config reload clears it), so it's set on
  // every open; the name makes Hyprland reuse it rather than add another.
  function keepCornerCardOnTop() {
    Quickshell.execDetached(["hyprctl", "eval",
      'hl.layer_rule({ name = "omarchy-onboarding-coach", match = { namespace = "^omarchy-onboarding-coach$" }, order = -10 })']);
  }

  // Idempotent: dismissOverlay() calls it and then shell.hide(), which calls it again.
  function close() {
    if (opened) cleanUp();
    opened = false;
    pausing = false;
    away = "";
    drill = null;
    ticked = {};
    queue = [];
    doItQueue = [];
    pendingPayload = null;
  }

  // Leaves the desktop as the user had it: closes the clipboard terminal and
  // the windows the tutorial had them open, by address, and goes back to the
  // workspace the tutorial began on. Only ever windows onboarding knows, and
  // never a terminal with something running in it (close-windows.sh,
  // which logs what it did; it runs detached since the plugin is unloading).
  function cleanUp() {
    closeSample();
    closeTutorialWindows();
    restoreLayouts();
    if (tutorialHome && Hyprland.focusedWorkspace && Hyprland.focusedWorkspace.id !== tutorialHome)
      Quickshell.execDetached(["hyprctl", "dispatch", "hl.dsp.focus({ workspace = '" + tutorialHome + "' })"]);
    tutorialHome = 0;
  }

  // The tiling drill's terminal and browser, through
  // close-windows.sh.
  function closeTutorialWindows() {
    if (!tutorialWindows.length) return;
    log("closing the tutorial's windows: " + tutorialWindows.join(", "));
    Quickshell.execDetached([pluginDir + "/close-windows.sh", "--log", logFile.path].concat(tutorialWindows));
    tutorialWindows = [];
    drillWindows = {};
  }

  // Before the tiling and layouts lessons: the focused workspace becomes a
  // tiling one if it isn't (workspace-layout.sh). The layout it had is noted in
  // the state (Engine.noteLayout), to put back when onboarding closes.
  function ensureTiling() {
    layoutReady = false;
    lastLayout = "";
    var ws = Hyprland.focusedWorkspace ? Hyprland.focusedWorkspace.id : 0;
    if (!(ws >= 1)) {
      layoutReady = true;
      return;
    }
    lessonWorkspace = ws;
    layoutCheck.workspace = ws;
    layoutCheck.command = [pluginDir + "/workspace-layout.sh", String(ws)];
    layoutCheck.running = true;
  }

  function setLayout(workspace, mode) {
    log("workspace " + workspace + " back to " + mode);
    Quickshell.execDetached([pluginDir + "/workspace-layout.sh", String(workspace), mode]);
  }

  function restoreLayouts() {
    if (!flow || !flow.layouts) return;
    Object.keys(flow.layouts).forEach(function (ws) { setLayout(ws, flow.layouts[ws]); });
    flow = Engine.forgetLayouts(flow);
    save();
  }

  Process {
    id: layoutCheck
    property int workspace: 0
    stdout: StdioCollector {
      onStreamFinished: {
        var mode = String(text || "").trim();
        // One that tiles already is only at stake in the layouts lesson.
        if (mode && root.flow && (mode !== "dwindle" || (root.step && root.step.id === "layouts"))) {
          root.flow = Engine.noteLayout(root.flow, layoutCheck.workspace, mode);
          root.save();
        }
        if (!mode || mode === "dwindle") {
          root.layoutReady = true;
          return;
        }
        root.log("workspace " + layoutCheck.workspace + " is " + mode + "; tiling it for the lesson");
        layoutSetter.command = [root.pluginDir + "/workspace-layout.sh", String(layoutCheck.workspace), "dwindle"];
        layoutSetter.running = true;
      }
    }
  }

  Process {
    id: layoutSetter
    onExited: root.layoutReady = true
  }

  // Opens the clipboard step's terminal unless one is already up (say, after
  // a shell restart mid-step).
  Process {
    id: sampleCheck
    command: ["hyprctl", "-j", "clients"]
    stdout: StdioCollector {
      onStreamFinished: {
        var open = false;
        try {
          open = JSON.parse(text).some(function (c) { return c.class === Ui.SAMPLE_APP_ID; });
        } catch (e) {}
        if (!root.step || root.step.id !== "clipboard") return;
        if (open) {
          root.log("clipboard: its terminal is already open");
          return;
        }
        Quickshell.execDetached(["omarchy-launch-terminal", "--app-id=" + Ui.SAMPLE_APP_ID,
          root.pluginDir + "/clipboard-sample.sh", root.clipboardSample]);
        root.log("clipboard: opened a terminal to paste into");
      }
    }
  }

  // The clipboard step's terminal, by its own window class.
  function closeSample() {
    Quickshell.execDetached(["hyprctl", "dispatch", "hl.dsp.window.close({ window = 'class:^" + Ui.SAMPLE_APP_ID + "$' })"]);
  }

  function dismissOverlay() {
    close();
    if (shell && typeof shell.hide === "function") shell.hide(pluginId);
  }

  // Runs once the facts are in: start, resume, re-run or replay.
  function begin(payload) {
    var before = flow ? Object.assign({}, flow.steps) : {};
    try {
      if (payload.step) flow = Engine.replay(steps, flow, String(payload.step), now());
      else if (flow.status === "completed" || flow.status === "dismissed")
        flow = Engine.rerun(flow, !!payload.onlySkipped, now());
      else flow = Engine.start(steps, flow, facts, now());
    } catch (e) {
      fault(e.message);
      return;
    }
    log("open status=" + flow.status + " current=" + (step ? step.id : "none") + (dryRun ? " (dry run)" : ""));
    if (updateSeen && step && step.id === Engine.WELCOME) {
      updating = true;
      away = "update";
    }
    logSkips(before);
    save();
    syncDrill();
  }

  // One log line per step the rules passed over, with the reason.
  function logSkips(before) {
    Object.keys(flow.steps).forEach(function (id) {
      var r = flow.steps[id], was = before[id];
      if ((r.outcome === "auto-skipped" || r.outcome === "deferred")
          && (!was || was.outcome !== r.outcome || was.at !== r.at))
        log("auto " + r.outcome.replace("auto-", "") + " " + id + ": " + (r.reason || ""));
    });
  }

  // ------------------------------------------------------------ flow

  function next() { return change(function () { return Engine.complete(steps, flow, facts, now()); }, "done"); }
  function skip() { return change(function () { return Engine.skip(steps, flow, facts, now()); }, "skip"); }
  function back() { return change(function () { return Engine.back(steps, flow, now()); }, "back"); }
  function redoOpen() { return change(function () { return Engine.redoOpen(steps, flow, facts, now()); }, "redo"); }
  function dismiss() {
    if (!flow || !flow.replay) return change(function () { return Engine.dismiss(flow, now()); }, "dismiss");
    // One lesson on its own: close, without showing the run it interrupted.
    // `flow` keeps the lesson until then, or that run's step would begin.
    log("quit the lesson " + flow.replay);
    cleanUp();
    stateFile.setText(Engine.serialize(Engine.dismiss(flow, now())));
    flow = null;
    dismissOverlay();
    return "ok";
  }

  // The current step's link (the manual, on the finish screen): opened as a
  // web app, the way Omarchy's menu opens it. The finish card covers the
  // screen, so it steps aside to the corner until they carry on.
  function openLink() {
    var link = step && step.link;
    if (!link || !link.url) return "no link";
    log("open " + (link.command || link.url));
    // The link's own command (the manual opens in the user's language), else
    // its page as a web app.
    Quickshell.execDetached(link.command ? [link.command] : ["omarchy-launch-webapp", link.url]);
    if (step.id === "finish") away = "manual";
    return "ok";
  }

  // The welcome checklist's two ways out.
  function startTutorial() { return change(function () { return Engine.complete(steps, flow, facts, now()); }, "start tutorial"); }
  function closeWelcome() { return change(function () { return Engine.finishNow(flow, now()); }, "close welcome"); }
  // Esc on the finish screen: done, without the card.
  function closeFinish() {
    if (flow && flow.replay) return next();
    return change(function () { return Engine.finishNow(flow, now()); }, "close finish");
  }

  function askPause() {
    pausing = true;
    log("pause dialog");
  }

  function resume() {
    pausing = false;
    resetIdle();
  }

  // `info` rather than `state`, which Item already has.
  function info() {
    return JSON.stringify({
      opened: opened,
      status: flow ? flow.status : null,
      step: step ? step.id : null,
      card: card && carding ? { name: cardName, seed: cardSeed, facts: cardLines.map(function (f) { return f.text; }) } : null,
      drill: drill ? drill.step : null,
      ticked: Object.keys(ticked).filter(function (k) { return k !== "__step"; }),
      windows: drillWindows,
      centered: centered,
      away: away,
      pausing: pausing,
      hint: hint,
      confirm: confirm ? confirm.question : null,
      dryRun: dryRun,
      checklist: checklist.map(function (r) { return r.id + ":" + (r.done ? "done" : r.action || "-"); }),
      ssid: ssid,
      updateStatus: updateStatus,
      updating: updating,
      agent: agent,
      agentBusy: agentBusy,
      themeBaseline: themeBaseline,
      layout: lastLayout,
      layouts: flow && flow.layouts ? flow.layouts : {},
      monitors: monitors,
      openSteps: openSteps.map(function (s) { return s.id; }),
      facts: facts,
      error: error
    });
  }

  function change(fn, label) {
    if (!flow) return "not open";
    var beforeSteps = Object.assign({}, flow.steps);
    try {
      flow = fn();
    } catch (e) {
      log(label + " refused: " + e.message);
      return e.message;
    }
    pausing = false;
    away = "";
    log(label + " -> status=" + flow.status + " current=" + (step ? step.id : "none"));
    record({ kind: "flow", action: label, status: flow.status, current: step ? step.id : null });
    logSkips(beforeSteps);
    save();
    markDone();
    syncDrill();
    if (!step) dismissOverlay();
    return "ok";
  }

  // The `onboarding` omarchy-done marker once finished or dismissed, only for
  // the real state file so test runs never mark the real account.
  function markDone() {
    if (statePath !== defaultStatePath || markedDone) return;
    if (flow.status !== "completed" && flow.status !== "dismissed") return;
    markedDone = true;
    Quickshell.execDetached(["omarchy-done", "mark", "onboarding"]);
    log("omarchy-done mark onboarding");
  }

  // ------------------------------------------------------------ welcome checklist

  // Wi-Fi: the network panel does the work; the checklist steps aside and
  // comes back once the machine is online.
  function connect() {
    openPanel("omarchy.network");
    // Already online, it is a panel like any other: back when it closes.
    away = facts.online === true ? "panel" : "wifi";
    return "ok";
  }

  // The one safe way to update, in a terminal. The checklist steps aside
  // until that terminal closes.
  function update() {
    if (facts.online !== true || updating) return "not now";
    askConfirm({ title: I18n.t("onboarding.updateTitle"), question: I18n.t("onboarding.updateQuestion"), confirmText: I18n.t("onboarding.updateButton"),
          note: I18n.t("onboarding.updateNote") }, function () {
      var argv = ["omarchy-launch-floating-terminal-with-presentation", "omarchy-update"];
      if (dryRun) {
        log("dry-run: would run " + argv.join(" "));
        checkForUpdate();
        return;
      }
      updating = true;
      away = "update";
      updateSeen = false;
      updateLaunched = Date.now();
      log("run " + argv.join(" "));
      Quickshell.execDetached(argv);
    });
    return "ok";
  }

  // The update restarts the shell before its terminal is done, so the terminal
  // is no child of the shell, which would take it down half way: it is told by
  // its process (facts.sh), here and in the shell that comes back, where
  // omarchy-restart-shell opens onboarding again. One that never shows up
  // counts as closed after a while.
  property bool updateSeen: false
  property double updateLaunched: 0
  function updateRead(line) {
    if (!updating) return;
    if (String(line || "").trim() === "updating") {
      updateSeen = true;
      return;
    }
    if (!updateSeen && Date.now() - updateLaunched < 15000) return;
    updating = false;
    log("update terminal closed");
    if (away === "update") away = "";
    readVersions();
    checkForUpdate();
  }

  function checkForUpdate() {
    // Tests pin the result, e.g. {"update": "available"}.
    if (factsOverride.update) {
      updateStatus = factsOverride.update;
      return;
    }
    if (facts.online !== true || updateCheck.running) return;
    updateStatus = "checking";
    updateCheck.running = true;
  }

  // The coding agent: Omarchy's Agents panel does the work (the same one
  // its first-run invitation and Super + Ctrl + X open). With no agent yet
  // it opens on its setup: a subscription to sign in to, a key, or a local
  // model, and the first one set up becomes the default. A sign-in can
  // outlive the panel (the browser takes focus), and some open a terminal,
  // so the checklist stays aside until that is over.
  function pickAgent() {
    if (agent === null || facts.online !== true) return "not now";
    agentPanel.running = true;
    away = "agent";
    agentMenuOpen = true;
    agentBusy = false;
    agentWasBusy = false;
    log("pick agent");
    return "ok";
  }

  // The versions the rows show, read again whenever the agent changes
  // (an update ends in a new shell, so Omarchy's is read then too).
  function readVersions() {
    agentVersion = "";
    versionsProbe.running = false;
    versionsProbe.command = [pluginDir + "/versions.sh", agent || ""];
    versionsProbe.running = true;
  }

  // The facts' agent lines, read when the default agent changes, and again and
  // again once the panel has closed.
  function agentRead(idLine, doingLine) {
    var doing = String(doingLine || "").trim();
    if (factsOverride.agent === undefined) {
      var id = Drills.parseAgent(idLine);
      if (id !== agent) log("agent: " + (id === null ? "not offered" : id || "none"));
      agent = id;
    }
    // A panel opened by its key may have been the Agents panel, and a
    // sign-in started there goes on after it closes.
    if (away === "panel" && panelClosed) {
      panelClosed = false;
      if (doing !== "installing") return comeBack();
      away = "agent";
      agentMenuOpen = false;
    }
    if (away !== "agent" || agentMenuOpen) return;
    agentBusy = doing === "installing";
    if (agentBusy) agentWasBusy = true;
    // Back by itself once the panel has closed and nothing is still
    // setting an agent up. Not while a default is being set.
    else if (doing === "") comeBack();
  }

  function showKeybindings() {
    Quickshell.execDetached(["omarchy-menu-keybindings"]);
    away = "keys";
    log("show keybindings");
    return "ok";
  }

  // The welcome card takes the keyboard, so whatever the user opens from it
  // by key needs it to step aside, as its buttons do: the network panel
  // (Super + Ctrl + N) or another shell panel, the keybindings list
  // (Super + K) or the menu. It comes back when that closes.
  readonly property string panelLayer: "omarchy-keyboard-panel"
  function welcomeLayer(name, data) {
    if (away === "" && !centeredBusy()) {
      if (name === "openlayer" && data === panelLayer) {
        away = facts.online === true ? "panel" : "wifi";
        log("stepped aside for a panel");
      } else if (name === "openlayer" && data === Drills.MENU_LAYER) {
        // The list and the menu share a layer; the key tells them apart.
        if (keybindingsJustPressed()) welcomeAside(true);
        else welcomeMenuWait.restart();
      }
    } else if (away === "wifi" && name === "closelayer" && data === panelLayer) {
      comeBack();
    } else if (away === "panel" && name === "closelayer" && data === panelLayer) {
      // Back once the facts say no agent is being set up.
      panelClosed = true;
      connectionProbe.running = true;
    } else if ((away === "keys" || away === "menu") && name === "closelayer" && data === Drills.MENU_LAYER) {
      comeBack();
    } else if (away === "agent" && name === "closelayer" && data === panelLayer) {
      // What was set up, if anything, shows in the next readings.
      agentMenuOpen = false;
    }
  }
  function welcomeAside(keybindings) {
    if (!step || step.id !== "welcome" || away !== "") return;
    away = keybindings ? "keys" : "menu";
    log("stepped aside for the " + (keybindings ? "keybindings list" : "menu"));
  }
  // A dialog over the welcome card (an update confirmation) keeps it.
  function centeredBusy() { return confirm !== null || pausing || error !== ""; }

  // The corner card's "Back to the checklist".
  function comeBack() {
    away = "";
    panelClosed = false;
    agentMenuOpen = false;
    agentBusy = false;
    resetIdle();
    return "ok";
  }

  // A checklist row's button.
  function checklistAction(id) {
    if (id === "wifi") return connect();
    if (id === "update") return updateStatus === "unknown" ? checkForUpdate() : update();
    if (id === "agent") return pickAgent();
    if (id === "keys") return showKeybindings();
    return "no such row";
  }

  // ------------------------------------------------------------ the closing card

  // Read as its step begins, and again if the theme changes.
  function readCard() {
    if (cardProbe.running) cardAgain = true;
    else cardProbe.running = true;
  }
  property bool cardAgain: false
  Process {
    id: cardProbe
    command: [root.pluginDir + "/card.sh", "read"]
    stdout: StdioCollector { id: cardText; waitForEnd: true }
    onExited: {
      // With nothing read there is still a card, with a name to fill in.
      root.card = Ui.parseCard(cardText.text) || root.card || { name: "", colors: {} };
      if (root.flow && !root.flow.card) root.keepCard(root.cardName, Math.floor(Math.random() * 1e9) + 1);
      if (root.cardAgain) {
        root.cardAgain = false;
        Qt.callLater(root.readCard);
      }
    }
  }
  readonly property color themeAccent: Commons.Color.accent
  onThemeAccentChanged: if (carding) cardSettle.restart()
  Timer { id: cardSettle; interval: 500; onTriggered: root.readCard() }
  function keepCard(name, seed) {
    if (!flow || (flow.card && flow.card.name === name && flow.card.seed === seed)) return;
    flow = Object.assign({}, flow, { card: { name: name, seed: seed } });
    save();
  }

  // The picture is drawn into a file of ours first, then moved to Pictures
  // or handed to the clipboard.
  property int shotCount: 0
  function shotFile() {
    return (Quickshell.env("XDG_RUNTIME_DIR") || "/tmp") + "/omarchy-onboarding-card-" + startedAt + "-" + (++shotCount) + ".png";
  }
  function keepShot(how, file, name, shape) {
    if (!file) {
      log("card: couldn't draw the picture");
      return shotKept(how, false);
    }
    shotKeeper.how = how;
    shotKeeper.command = [pluginDir + "/card.sh", how, file, shape.w + "x" + shape.h].concat(how === "save" ? [name] : []);
    shotKeeper.running = true;
  }
  Process {
    id: shotKeeper
    property string how: ""
    stdout: StdioCollector { id: shotText; waitForEnd: true }
    onExited: function (exitCode) {
      root.log("card: " + how + (exitCode === 0 ? " " + shotText.text.trim() : " failed (" + exitCode + ")"));
      root.shotKept(how, exitCode === 0);
    }
  }

  // ------------------------------------------------------------ do it for me

  // Runs what the step's keys would, on the drill's own windows.
  function doIt() {
    if (!step) return "not open";
    var plan = Ui.doItPlan(step.id, {
      ticked: ticked,
      windows: drillWindows,
      workspace: Hyprland.focusedWorkspace ? Hyprland.focusedWorkspace.id : 1,
      home: drillHome,
      sample: clipboardSample,
      layout: drill && drill.layouts ? Object.assign({ dock: dock !== "off" }, drill.layouts()) : null
    });
    if (!plan) return "nothing to do";
    log("do it for me: " + step.id + " " + JSON.stringify(plan));
    resetIdle();
    if (plan.special === "complete") {
      omiReact("success");
      advanceSoon();
      return "ok";
    }
    if (plan.special === "skip") return skip();

    doItQueue = plan.run.slice();
    runDoIt();
    return "ok";
  }

  // Detached: launchers such as omarchy-launch-terminal live as long as the
  // window they open, so nothing waits for them to exit.
  function runDoIt() {
    if (!doItQueue.length || doItWait.running) return;
    var q = doItQueue.slice();
    var item = q.shift();
    doItQueue = q;
    Quickshell.execDetached(item.argv);
    doItWait.interval = Math.max(1, item.wait || 0);
    doItWait.start();
  }

  // ------------------------------------------------------------ system changes

  function askConfirm(ask, run) {
    confirm = Object.assign({ run: run }, ask);
    log("confirm? " + ask.question);
  }

  function answerConfirm(yes) {
    var c = confirm;
    confirm = null;
    resetIdle();
    log("confirm " + (yes ? "yes" : "no"));
    if (yes && c) c.run();
  }

  function openPanel(id) {
    Quickshell.execDetached(["omarchy-shell", "shell", "toggle", id]);
    log("open panel " + id);
  }

  // ------------------------------------------------------------ tutorial action steps

  // Looks right, Keep my theme: done, so Omi confirms it like a
  // step that finished by itself.
  function primaryAction() {
    if (!step) return;
    omiReact("success");
    advanceSoon();
  }

  // Ticks a sub-task of a step without a drill tracker.
  function tick(id) {
    if (ticked[id]) return;
    var t = Object.assign({}, ticked);
    t[id] = true;
    ticked = t;
    resetIdle();
    log("step " + (step ? step.id : "?") + "/" + id + " ticked");
    omiReact("success");
    // Copied from the card: the keyboard goes to the terminal for the paste.
    if (step && step.id === "clipboard" && id === "copy" && !t.paste) focusSample();
    // A new theme: the restyle lands while Omi celebrates.
    if (step && step.id === "theme" && id === "apply") advanceSoon();
    if (step && step.id === "clipboard" && t.copy && t.paste) {
      log("drill clipboard complete");
      advanceSoon();
    }
  }

  // The clipboard step's terminal calls this once the line is pasted into
  // it (clipboard-sample.sh).
  function pastedInTerminal() {
    if (!step || step.id !== "clipboard") return "not now";
    tick("paste");
    return "ok";
  }

  // The clipboard step's terminal, focused for the paste.
  function focusSample() {
    Quickshell.execDetached(["hyprctl", "dispatch", "hl.dsp.focus({ window = 'class:^" + Ui.SAMPLE_APP_ID + "$' })"]);
  }

  // ------------------------------------------------------------ steps and drills

  function stepEntered() {
    resetIdle();
    if (!step || step.id === preparedStep) return;
    // The clipboard step is over: its terminal goes.
    if (preparedStep === "clipboard") closeSample();
    // The workspaces step is the last to use the tiling drill's windows.
    if (preparedStep === "workspaces") closeTutorialWindows();
    var before = preparedStep;
    preparedStep = step.id;
    cheering = "";
    // A layouts step skipped halfway leaves its workspace floating or
    // scrolling; the lessons after it go on in tiling.
    if (before === "layouts") {
      setLayout(lessonWorkspace, "dwindle");
      flow = Engine.settleLayout(flow, lessonWorkspace);
      save();
    }
    if (!tutorialHome && step.id !== "welcome")
      tutorialHome = Hyprland.focusedWorkspace ? Hyprland.focusedWorkspace.id : 0;
    if (step.id === "welcome") {
      checkForUpdate();
    } else if (step.id === "theme") {
      themeBaseline = "";
      themeProbe.read();
    } else if (step.id === "display") {
      lastScales = null;
      nightLight = null;
      monitorsProbe.read();
      sunsetProbe.running = true;
      if (nightLightService) nightLightService.refresh();
    } else if (step.id === "tiling" || step.id === "layouts") {
      ensureTiling();
    } else if (step.id === "clipboard") {
      // Spec: the app opens a terminal with a sample line to copy, on
      // every visit (re-runs and replays too), unless one is still open.
      sampleCheck.running = true;
    } else if (step.id === "card") {
      readCard();
    }
  }

  function resetIdle() {
    lastProgress = Date.now();
    clock = lastProgress;
  }

  function syncDrill() {
    var id = step ? step.id : "";
    if (Drills.DRILL_STEPS.indexOf(id) < 0) {
      if (drill || !step || ticked.__step !== id) {
        drill = null;
        ticked = { __step: id };
      }
      return;
    }
    if (drill && drill.step === id) return;
    drill = Drills.create(id, { defaultBrowser: defaultBrowser, browser: drillWindows.browser || null,
                  dock: dock !== "off" });
    drillHome = Hyprland.focusedWorkspace ? Hyprland.focusedWorkspace.id : 1;
    ticked = {};
    lastClients = null;
    log("drill " + id + " started");
  }

  function enqueue(obs) {
    var q = queue.slice();
    if (obs.kind === "hypr" && obs.line === "openlayer>>" + Drills.MENU_LAYER) q.push({ probe: true });
    q.push(obs);
    queue = q;
    drain();
  }

  function drain() {
    while (queue.length && !probing) {
      var q = queue.slice();
      var item = q.shift();
      queue = q;
      if (item.probe) {
        if (keybindingsJustPressed()) {
          observe({ kind: "keybindings", open: true });
          continue;
        }
        probing = true;
        keybindingsWait.restart();
        return;
      }
      observe(item);
    }
  }

  // With --record: one JSON line per observation and per flow change, for
  // the tests to replay (test/shell.d/fixtures/onboarding/*.jsonl).
  function record(obs) {
    if (!recordPath) return;
    var line = JSON.stringify(Object.assign({ t: Math.round(Date.now() - startedAt) }, obs));
    recordLines = recordLines.concat([line]);
    recordFile.setText(recordLines.join("\n") + "\n");
  }

  function observe(obs) {
    record(obs);
    if (!drill) return;
    var changes = drill.observe(obs);
    if (drill.windows) {
      drillWindows = drill.windows();
      [drillWindows.terminal, drillWindows.browser].forEach(function (addr) {
        if (addr && tutorialWindows.indexOf(addr) < 0) tutorialWindows = tutorialWindows.concat([addr]);
      });
    }
    if (changes.length) {
      var t = Object.assign({}, ticked);
      changes.forEach(function (c) {
        if (c.ticked) t[c.subtask] = true;
        else delete t[c.subtask];
        log("drill " + drill.step + "/" + c.subtask + (c.ticked ? " ticked" : " reset"));
      });
      ticked = t;
      resetIdle();
      if (changes.some(function (c) { return c.ticked; })) omiReact("success");
    }
    if (drill.complete() && advancing !== drill.step) {
      log("drill " + drill.step + " complete");
      advanceSoon();
    }
  }

  // ------------------------------------------------------------ files

  function save() {
    if (flow) stateFile.setText(Engine.serialize(flow));
  }

  function log(message) {
    var line = Math.floor(Date.now() / 1000) + " " + message;
    console.log("onboarding: " + message);
    var lines = logLines.concat([line]);
    if (lines.length > 2000) lines = lines.slice(lines.length - 2000);
    logLines = lines;
    logFile.setText(lines.join("\n") + "\n");
  }

  function fault(message) {
    pendingPayload = null;
    error = message;
    log("error: " + message);
  }

  function now() {
    return Math.floor(Date.now() / 1000);
  }

  FileView {
    id: stepsFile
    path: root.pluginDir + "/steps.json"
    blockLoading: true
    watchChanges: false
  }

  // Write-only: reads go through read.sh (see stateLoaded).
  FileView {
    id: stateFile
    path: root.statePath
    preload: false
    atomicWrites: true
    watchChanges: false
    printErrors: false
  }

  FileView {
    id: logFile
    // The log sits next to the state file: onboarding.json -> onboarding.log.
    path: root.statePath.replace(/\.json$/, "") + ".log"
    preload: false
    atomicWrites: true
    watchChanges: false
    printErrors: false
  }

  FileView {
    id: recordFile
    path: root.recordPath
    preload: false
    atomicWrites: true
    watchChanges: false
    printErrors: false
  }

  // ------------------------------------------------------------ probes and timers

  Process {
    id: stateReader
    stdout: StdioCollector { id: stateText; waitForEnd: true }
    onExited: function (exitCode) { root.stateLoaded(exitCode, stateText.text); }
  }

  Process {
    id: logReader
    stdout: StdioCollector { id: logText; waitForEnd: true }
    onExited: function (exitCode) { root.logLoaded(exitCode, logText.text); }
  }

  // How long a menu-layer open waits for the keybindings key's call before
  // it counts as the menu.
  Timer {
    id: welcomeMenuWait
    interval: 250
    onTriggered: root.welcomeAside(root.keybindingsJustPressed())
  }

  Timer {
    id: keybindingsWait
    interval: 250
    onTriggered: {
      root.probing = false;
      root.observe({ kind: "keybindings", open: root.keybindingsJustPressed() });
      root.drain();
    }
  }

  // Opens the Agents panel. It has no panel to open when its widget is
  // off the bar (omarchy plugin disable omarchy.agents).
  Process {
    id: agentPanel
    command: ["omarchy-shell", "omarchy.agents", "open"]
    onExited: function (exitCode) {
      if (exitCode === 0 || root.away !== "agent") return;
      root.log("the Agents panel didn't open (" + exitCode + ")");
      root.comeBack();
    }
  }

  Process {
    id: binder
    stdout: StdioCollector {
      onStreamFinished: {
        var keys = {};
        if (root.tutorialKeysWanted) {
          String(text).split("\n").forEach(function (line) {
            var parts = line.split("\t"), a = parts[0];
            if (root.tutorialKeyLabels[a]) keys[a] = parts[1] || root.tutorialKeyLabels[a];
          });
          Object.keys(root.tutorialKeyLabels).forEach(function (a) {
            if (!keys[a]) root.log("key not bound: Ctrl + " + root.tutorialKeyLabels[a] + " is taken");
          });
        }
        root.tutorialKeys = keys;
      }
    }
  }

  Process {
    id: factsProbe
    command: [root.pluginDir + "/facts.sh"]
    stdout: StdioCollector {
      onStreamFinished: {
        var lines = String(text || "").split("\n");
        root.facts = Object.assign({ online: Drills.parseConnectivity(lines[0]) }, root.factsOverride);
        root.defaultBrowser = String(lines[1] || "").trim();
        root.ssid = root.factsOverride.ssid !== undefined ? String(root.factsOverride.ssid) : String(lines[2] || "").trim();
        root.barPosition = String(lines[3] || "top").trim();
        root.dock = String(lines[6] || "").trim();
        root.updateSeen = String(lines[7] || "").trim() === "updating";
        root.agent = root.factsOverride.agent !== undefined ? String(root.factsOverride.agent)
                                  : Drills.parseAgent(lines[4]);
        if (root.pendingPayload) {
          var payload = root.pendingPayload;
          root.pendingPayload = null;
          root.begin(payload);
        }
      }
    }
  }

  // The checklist's Wi-Fi and agent rows, live on the welcome screen: read
  // again when the connection or the default agent changes.
  readonly property bool welcoming: opened && step !== null && step.id === "welcome"
  property bool probeAgain: false
  function readLive() {
    if (!welcoming) return;
    if (connectionProbe.running) probeAgain = true;
    else connectionProbe.running = true;
  }

  // One may have changed while onboarding was opening, or on another step.
  onWelcomingChanged: readLive()

  Connections {
    target: Networking
    function onConnectivityChanged() { root.readLive(); }
  }

  FileView {
    path: root.welcoming ? Quickshell.env("HOME") + "/.config/omarchy/defaults/agent" : ""
    watchChanges: true
    printErrors: false
    // Reloading moves the watch to the new file when it was replaced.
    onFileChanged: { reload(); root.readLive(); }
  }

  // Nothing signals the end of an update's terminal or an agent's sign-in, so
  // those are polled, while one is going on.
  Timer {
    interval: root.away === "agent" ? 700 : 2000
    repeat: true
    running: root.welcoming && (root.updating || (root.away === "agent" && !root.agentMenuOpen))
    onTriggered: if (!connectionProbe.running) connectionProbe.running = true
  }

  Process {
    id: connectionProbe
    command: [root.pluginDir + "/facts.sh", "live"]
    onExited: {
      if (!root.probeAgain) return;
      root.probeAgain = false;
      Qt.callLater(root.readLive);
    }
    stdout: StdioCollector {
      onStreamFinished: {
        var lines = String(text || "").split("\n");
        root.agentRead(lines[4], lines[5]);
        root.updateRead(lines[7]);
        // Tests pin the connection, e.g. {"online": false}, or only
        // the network's name.
        if (root.factsOverride.online !== undefined) return;
        var online = Drills.parseConnectivity(lines[0]);
        var wasOnline = root.facts.online === true;
        if (root.factsOverride.ssid === undefined) root.ssid = String(lines[2] || "").trim();
        if (online === root.facts.online) return;
        root.facts = Object.assign({}, root.facts, { online: online });
        root.log("connection: " + (online ? "online" + (root.ssid ? " (" + root.ssid + ")" : "") : "offline"));
        if (online && !wasOnline) {
          if (root.away === "wifi") root.away = "";
          root.checkForUpdate();
        }
      }
    }
  }

  Process {
    id: versionsProbe
    stdout: StdioCollector {
      onStreamFinished: {
        var lines = String(text || "").split("\n");
        root.omarchyVersion = String(lines[0] || "").trim();
        root.agentVersion = String(lines[1] || "").trim();
      }
    }
  }

  // `omarchy update available` exits 0 when there is one. Network-bound.
  Process {
    id: updateCheck
    command: ["omarchy", "update", "available"]
    onExited: function (exitCode) {
      root.updateStatus = exitCode === 0 ? "available" : exitCode === 1 ? "current" : "unknown";
      root.log("update check: " + root.updateStatus);
    }
  }

  // Theme: Omarchy's picker applies the theme itself; the step sees it in
  // `omarchy theme current`, read again when the theme's name is written.
  FileView {
    path: root.opened && root.step !== null && root.step.id === "theme" && !root.ticked.apply
      ? Quickshell.env("HOME") + "/.local/state/omarchy/current/theme.name" : ""
    watchChanges: true
    printErrors: false
    // Reloading moves the watch to the new file when it was replaced.
    onFileChanged: { reload(); themeProbe.read(); }
  }

  Process {
    id: themeProbe
    property bool again: false
    function read() { if (running) again = true; else running = true; }
    onExited: if (again) { again = false; Qt.callLater(read); }
    command: ["omarchy", "theme", "current"]
    stdout: StdioCollector {
      onStreamFinished: {
        var name = String(text || "").trim();
        if (!name) return;
        if (!root.themeBaseline) root.themeBaseline = name;
        else if (name !== root.themeBaseline) {
          root.log("theme changed to " + name);
          root.tick("apply");
        }
      }
    }
  }

  // A step that finished by itself moves on after Omi's success has played,
  // and only if the user is still on it (they may have skipped meanwhile).
  property string advancing: ""
  // What Omi says meanwhile (the step's cheer).
  property string cheering: ""
  function advanceSoon() {
    if (!step || advancing === step.id) return;
    advancing = step.id;
    cheering = step.cheer || "";
    log("step " + step.id + " finished; moving on after Omi's success");
    advanceTimer.restart();
  }
  Timer {
    id: advanceTimer
    interval: Ui.CELEBRATE_MS
    onTriggered: {
      var id = root.advancing;
      root.advancing = "";
      root.cheering = "";
      if (root.step && root.step.id === id) root.next();
    }
  }

  // Display: the scale, as Hyprland reports it, and the night light. A new
  // scale changes the size a screen has for windows.
  readonly property bool displaying: opened && step !== null && step.id === "display"
  readonly property string screenSizes: displaying
    ? Quickshell.screens.map(function (s) { return s.name + " " + s.width + "x" + s.height; }).join(", ") : ""
  onScreenSizesChanged: if (displaying) monitorsProbe.read()

  Process {
    id: monitorsProbe
    property bool again: false
    function read() { if (running) again = true; else running = true; }
    onExited: if (again) { again = false; Qt.callLater(read); }
    command: ["hyprctl", "-j", "monitors"]
    stdout: StdioCollector {
      onStreamFinished: {
        var list;
        try { list = JSON.parse(text); } catch (e) { return; }
        root.monitors = list.map(function (m) { return { name: m.name, width: m.width, height: m.height, scale: m.scale }; });
        var scales = root.monitors.map(function (m) { return m.scale; });
        var change = Ui.scaleChange(root.lastScales, scales);
        root.lastScales = scales;
        if (change === "up") root.tick("up");
        else if (change === "down" && root.ticked.up) root.tick("down");
      }
    }
  }

  function nightLightRead(on) {
    if (!displaying) return;
    nightLight = Ui.nightLightStep(nightLight, on);
    if (nightLight.done) tick("nightlight");
  }

  // Every way to switch the night light tells this service. It has no
  // temperature when hyprsunset can't be asked, which says nothing new.
  readonly property var nightLightService: shell ? shell.firstPartyServiceFor("omarchy.nightlight") : null
  Connections {
    target: root.displaying ? root.nightLightService : null
    function onEnabledChanged() {
      if (root.nightLightService.temperature !== null) root.nightLightRead(root.nightLightService.enabled);
    }
  }

  // How the light is when the step begins. hyprsunset only runs once it has
  // been used, so "can't connect" is a reading too.
  Process {
    id: sunsetProbe
    command: ["hyprctl", "hyprsunset", "temperature"]
    stdout: StdioCollector {
      onStreamFinished: if (root.nightLight === null) root.nightLightRead(Ui.nightLightOn(text))
    }
  }

  // Super + J sends no event, so the tiling and window-controls drills watch
  // window positions (and --record logs them).
  Timer {
    interval: 400
    repeat: true
    running: root.opened && ((root.drill && (root.drill.step === "tiling" || root.drill.step === "window-controls")) || root.recordPath !== "")
    onTriggered: if (!clientsProbe.running) clientsProbe.running = true
  }

  Process {
    id: clientsProbe
    command: ["hyprctl", "-j", "clients"]
    stdout: StdioCollector {
      onStreamFinished: {
        var windows = Drills.parseClients(text);
        if (!windows || Drills.sameClients(windows, root.lastClients)) return;
        root.lastClients = windows;
        root.enqueue({ kind: "clients", windows: windows });
      }
    }
  }

  // Layouts: Super + L sends no event, so the drill workspace's layout is
  // read, and passed on when it changes.
  Timer {
    interval: 500
    repeat: true
    running: root.opened && root.layoutReady && root.drill !== null && root.drill.step === "layouts"
    triggeredOnStart: true
    onTriggered: if (!layoutProbe.running) layoutProbe.running = true
  }

  Process {
    id: layoutProbe
    command: [root.pluginDir + "/workspace-layout.sh", String(root.drillHome)]
    stdout: StdioCollector {
      onStreamFinished: {
        var mode = String(text || "").trim();
        if (!mode || mode === root.lastLayout || !root.drill || root.drill.step !== "layouts") return;
        root.lastLayout = mode;
        root.enqueue({ kind: "layout", mode: mode });
      }
    }
  }

  // Clipboard: the copy is seen when the sample line reaches the clipboard.
  Process {
    running: root.opened && root.step !== null && root.step.id === "clipboard" && !root.ticked.copy
    command: ["setpriv", "--pdeathsig", "TERM", "wl-paste", "--type", "text", "--watch",
      "sh", "-c", 'grep -qF -- "$1" && echo copied', "sh", root.clipboardSample]
    stdout: SplitParser { onRead: root.tick("copy") }
  }

  Timer {
    id: doItWait
    onTriggered: root.runDoIt()
  }

  // Drives the idle hints.
  Timer {
    interval: 1000
    repeat: true
    running: root.opened && !root.pausing
    onTriggered: root.clock = Date.now()
  }

  Connections {
    target: Hyprland
    enabled: root.opened && (root.drill !== null || root.recordPath !== ""
                || (root.step !== null && (root.step.id === "theme" || root.step.id === "welcome")))
    function onRawEvent(event) {
      var name = String(event.name), data = String(event.data);
      // The theme step ticks when Omarchy's picker opens.
      if (root.step && root.step.id === "theme" && !root.drill) {
        if (name === "openlayer" && data === "omarchy-image-selector") root.tick("open");
        return;
      }
      if (root.step && root.step.id === "welcome") {
        root.welcomeLayer(name, data);
        return;
      }
      if (name === "closelayer" && data === Drills.MENU_LAYER) root.keybindingsPressedAt = 0;
      root.enqueue({ kind: "hypr", line: String(event.name) + ">>" + String(event.data) });
    }
  }

  // A config reload (a theme change does one) clears runtime layer rules
  // and binds, so both are set again. Reloads come in bursts (a workspace
  // turning floating sends several), so they're set once the burst is over:
  // setting the binds again mid-run would cut the last run short.
  Connections {
    target: Hyprland
    enabled: root.opened
    function onRawEvent(event) {
      if (String(event.name) === "configreloaded") reloadSettle.restart();
    }
  }

  Timer {
    id: reloadSettle
    interval: 400
    onTriggered: {
      root.keepCornerCardOnTop();
      if (root.tutorialKeysWanted) root.setTutorialKeys();
      if (root.watchWanted) root.setWatch();
    }
  }

  // ------------------------------------------------------------ view

  // Centered: takes the keyboard so it can catch Super and Esc. Omarchy's
  // OverlayWindow opens it on the focused monitor and shows it only once it
  // has that monitor's scale, so the first frame isn't blurry; it is on the
  // overlay layer with the keyboard by default.
  OmarchyUi.OverlayWindow {
    id: centeredWindow
    shown: root.opened && root.flow !== null && root.centered
    WlrLayershell.namespace: "omarchy-onboarding"

    // Dim the desktop so the card is the one thing to look at.
    Rectangle {
      anchors.fill: parent
      color: Commons.Color.background
      opacity: 0.78
    }

    Loader {
      id: centerView
      // The closing card has the whole screen.
      readonly property bool whole: root.carding && !root.error && !root.pausing
      anchors.centerIn: parent
      width: whole ? parent.width : item ? item.implicitWidth : 0
      height: whole ? parent.height : item ? item.implicitHeight : 0
      focus: true
      sourceComponent: root.error ? errorView
             : root.confirm ? confirmView
             : root.pausing ? pauseView
             : !root.step ? null
             : root.step.id === "welcome" ? welcomeView
             : root.step.id === "super-key" ? superKeyView
             : root.step.id === "card" ? cardView
             : finishView
    }
  }

  // Corner: the drills, and the checklist while it has stepped aside. The
  // window spans the screen (inside the bar and the margins) and takes input
  // only on the card, so the card can slide from one placement to the next
  // instead of jumping.
  PanelWindow {
    id: cornerWindow
    visible: root.opened && root.flow !== null && !root.centered && (root.step !== null || root.away !== "")
    color: "transparent"
    anchors { top: true; bottom: true; left: true; right: true }
    // qmllint disable unresolved-type
    margins {
      top: Style.gapsOut * 4
      bottom: Style.gapsOut * 4
      left: Style.gapsOut * 4
      right: Style.gapsOut * 4
    }
    // qmllint enable unresolved-type
    mask: Region { item: coach }
    // Respect the bar's reserved space, so a top card sits under it.
    exclusionMode: ExclusionMode.Normal
    WlrLayershell.layer: WlrLayer.Overlay
    WlrLayershell.namespace: "omarchy-onboarding-coach"
    // The clipboard step: the card has the keyboard until its line is
    // copied, so Super + C copies it; then the terminal gets it for the
    // paste. Every other step leaves the keyboard to Hyprland.
    WlrLayershell.keyboardFocus: root.away === "" && root.step && root.step.id === "clipboard" && !root.ticked.copy
                  ? WlrKeyboardFocus.Exclusive : WlrKeyboardFocus.None

    // Where the card is drawn: root.cornerPlace, but set here only after
    // `moving` is, so the move animates. A card that has just appeared
    // takes its place at once, rather than flying in from a corner.
    property string place: ""
    Component.onCompleted: place = root.cornerPlace
    property bool settled: false
    property bool moving: false
    Connections {
      target: root
      function onCornerPlaceChanged() {
        if (cornerWindow.settled) {
          cornerWindow.moving = true;
          moveDone.restart();
        }
        cornerWindow.place = root.cornerPlace;
      }
    }
    onVisibleChanged: {
      settled = false;
      moving = false;
      if (visible) settleTimer.restart();
    }
    Timer { id: settleTimer; interval: 150; onTriggered: cornerWindow.settled = true }
    Timer { id: moveDone; interval: 320; onTriggered: cornerWindow.moving = false }

    Loader {
      id: coach
      width: item ? item.implicitWidth : 0
      height: item ? item.implicitHeight : 0
      x: /-left$/.test(cornerWindow.place) ? 0
       : /-right$/.test(cornerWindow.place) || cornerWindow.place === "right-center" ? cornerWindow.width - width
       : (cornerWindow.width - width) / 2
      y: cornerWindow.place.indexOf("top") === 0 ? 0
       : cornerWindow.place.indexOf("bottom") === 0 ? cornerWindow.height - height
       : (cornerWindow.height - height) / 2
      Behavior on x { enabled: cornerWindow.moving; NumberAnimation { duration: Style.duration(280); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
      Behavior on y { enabled: cornerWindow.moving; NumberAnimation { duration: Style.duration(280); easing.type: Easing.Bezier; easing.bezierCurve: Style.easeOut } }
      sourceComponent: root.away !== "" ? awayCard : coachCard
    }
  }

  Component {
    id: coachCard
    CoachCard { host: root; step: root.step; subtasks: Ui.stepSubtasks(root.step, root.dock); ticked: root.ticked; hint: root.hint }
  }

  Component {
    id: awayCard
    AwayCard { host: root; about: root.aside }
  }

  Component {
    id: welcomeView
    WelcomeView {
      host: root
      step: root.step
      logoPath: root.omarchyPath + "/logo.svg"
      rows: root.checklist
      omiStatus: ({ online: root.facts.online === true, update: root.updating ? "updating" : root.updateStatus,
             agent: root.agent })
    }
  }

  Component {
    id: superKeyView
    SuperKeyView { host: root; step: root.step }
  }

  Component {
    id: confirmView
    ConfirmView { host: root; ask: root.confirm }
  }

  Component {
    id: pauseView
    PauseView { host: root }
  }

  Component {
    id: finishView
    FinishView {
      host: root
      step: root.step
      openSteps: root.openSteps.map(function (s) {
        var r = root.flow.steps[s.id];
        return { title: s.title, reason: r && r.outcome === "deferred" ? I18n.t("onboarding.needsInternet") : "" };
      })
    }
  }

  Component {
    id: cardView
    CardView { host: root; step: root.step; shown: centeredWindow.contentRevealed }
  }

  Component {
    id: errorView
    Panel {
      id: trouble
      host: root
      title: I18n.t("onboarding.errorTitle")
      says: I18n.t("onboarding.errorSays")
      note: root.error
      crossed: false
      Keys.onEscapePressed: root.dismissOverlay()
      Component.onCompleted: Qt.callLater(function () { closeButton.forceActiveFocus(); })
      after: TextButton { id: closeButton; keyed: true; tones: trouble.tones; text: I18n.t("onboarding.close"); key: "Esc"; filled: true; onClicked: root.dismissOverlay() }
    }
  }
}
