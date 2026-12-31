// Unit tests for the onboarding plugin's lib/*.js, run by onboarding-test.sh.
// The libraries are QML `.pragma library` files, so they are evaluated in a
// bare VM context rather than required as modules.
"use strict";
const fs = require("fs");
const path = require("path");
const vm = require("vm");

const REPO = path.join(__dirname, "..", "..", "..", "..");
const ROOT = path.join(REPO, "shell", "plugins", "onboarding");

function lib(name) {
  const file = path.join(ROOT, "lib", name);
  const src = fs.readFileSync(file, "utf8").replace(/^\.pragma library\s*/, "");
  const ctx = vm.createContext({ Math, JSON, Object, Array, String, Number, RegExp, Error });
  vm.runInContext(src, ctx, { filename: file });
  return ctx;
}

const E = lib("Engine.js");
const D = lib("Drills.js");
const U = lib("Ui.js");
const C = lib("Copy.js");
// steps.json with its English copy, as the overlay builds it.
const STEPS_JSON = JSON.parse(fs.readFileSync(path.join(ROOT, "steps.json"), "utf8"));
const MANIFEST = C.localize(STEPS_JSON);

let passed = 0, failed = 0;
function test(name, fn) {
  try { fn(); passed++; }
  catch (e) { failed++; console.log("FAIL  " + name + "\n      " + String(e.stack || e).split("\n").slice(0, 3).join("\n      ")); }
}
function eq(actual, expected, what) {
  if (JSON.stringify(actual) !== JSON.stringify(expected))
    throw new Error((what || "value") + ": expected " + JSON.stringify(expected) + ", got " + JSON.stringify(actual));
}
function ok(cond, what) { if (!cond) throw new Error(what || "expected truthy"); }
function throws(fn, fragment) {
  try { fn(); } catch (e) {
    if (!String(e.message).includes(fragment)) throw new Error("error '" + e.message + "' lacks '" + fragment + "'");
    return;
  }
  throw new Error("expected an error containing '" + fragment + "'");
}
function copy(x) { return JSON.parse(JSON.stringify(x)); }

// ================================================================ manifest

const NOW = 1000;
const ONLINE = { online: true };
const OFFLINE = { online: false };

const MINIMAL = {
  phases: [{ number: 0, title: "Start" }],
  steps: [
    { id: "welcome", number: 0, phase: 0, title: "Welcome", done_when: "tutorial or close" },
    { id: "finish", number: 1, phase: 0, title: "Done", done_when: "Next pressed" },
    { id: "card", number: 2, phase: 0, title: "Card", done_when: "Done pressed" }
  ]
};

const TUTORIAL = ["super-key", "menu", "tiling", "layouts", "window-controls", "workspaces", "clipboard", "shortcuts",
         "theme", "display"];

test("the real manifest is valid: welcome, the tutorial, finish, the card", () => {
  E.validateManifest(MANIFEST);
  eq(MANIFEST.steps.map(s => s.id), ["welcome"].concat(TUTORIAL, ["finish", "card"]));
  eq(E.tutorialSteps(MANIFEST).map(s => s.id), TUTORIAL);
});

test("a minimal manifest is valid", () => { E.validateManifest(copy(MINIMAL)); });

test("unknown keys are rejected", () => {
  const m = copy(MINIMAL); m.steps[1].skip_iff = [];
  throws(() => E.validateManifest(m), "unknown key 'skip_iff'");
  const t = copy(MINIMAL); t.steps[1].hide_tracks = ["mac"];
  throws(() => E.validateManifest(t), "unknown key 'hide_tracks'");
});

test("unknown facts are rejected", () => {
  const m = copy(MINIMAL);
  m.steps.splice(1, 0, { id: "x", number: 1, phase: 0, title: "X", done_when: "y", skip_if: ["onlin"] });
  m.steps[2].number = 2;
  m.steps[3].number = 3;
  throws(() => E.validateManifest(m), "unknown fact 'onlin'");
});

test("welcome must come first, then finish and the card last", () => {
  const swapped = copy(MINIMAL); swapped.steps.splice(1, 1); swapped.steps[1].number = 1;
  throws(() => E.validateManifest(swapped), "before the card must be 'finish'");
  const bare = copy(MINIMAL); bare.steps.pop();
  throws(() => E.validateManifest(bare), "last step must be 'card'");
  const m = copy(MINIMAL); m.steps[0].id = "hello";
  throws(() => E.validateManifest(m), "first step must be 'welcome'");
});

test("step numbers must be sequential", () => {
  const m = copy(MINIMAL); m.steps[1].number = 5;
  throws(() => E.validateManifest(m), "expected 1");
});

test("welcome, finish and the card cannot have skip rules", () => {
  [0, 1, 2].forEach(i => {
    const m = copy(MINIMAL); m.steps[i].skip_if = ["online"];
    throws(() => E.validateManifest(m), "cannot have skip rules");
  });
});

test("requires must be a list of commands", () => {
  const m = copy(MINIMAL);
  m.steps.splice(1, 0, { id: "x", number: 1, phase: 0, title: "X", done_when: "y", requires: "nmcli" });
  m.steps[2].number = 2;
  m.steps[3].number = 3;
  throws(() => E.validateManifest(m), "requires must be a list");
});

// ================================================================ state

test("empty state text is a fresh state", () => {
  eq(E.parseState("", 5).status, "not-started");
  eq(E.parseState("  \n", 5).created_at, 5);
});

test("state round-trips through text", () => {
  const s = E.start(MANIFEST, E.newState(1), ONLINE, 2);
  eq(E.parseState(E.serialize(s), 3), s);
});

test("corrupt or newer state is refused", () => {
  throws(() => E.parseState("{ nope", 1), "state file is corrupt");
  throws(() => E.parseState(JSON.stringify({ version: 99 }), 1), "has version 99");
});

test("older state gains missing keys and keeps old ones harmlessly", () => {
  const s = E.parseState(JSON.stringify({ version: 1, status: "paused", pause_notified: false, track: "mac", steps: {} }), 7);
  eq(s.mode, "full");
  eq(s.pause_notified, undefined);
});

// ================================================================ lifecycle

// A small driver over the pure functions, like the overlay uses them.
function run(facts) {
  const r = { m: MANIFEST, s: E.newState(NOW), facts: facts || ONLINE };
  r.current = () => { const st = E.currentStep(r.m, r.s); return st ? st.id : null; };
  r.start = () => { r.s = E.start(r.m, r.s, r.facts, NOW); return r; };
  r.done = () => { r.s = E.complete(r.m, r.s, r.facts, NOW); return r; };
  r.skip = () => { r.s = E.skip(r.m, r.s, r.facts, NOW); return r; };
  r.walk = () => {
    const shown = [];
    while (r.s.status === "in-progress") { shown.push(r.current()); r.done(); }
    return shown;
  };
  return r;
}

// Started, with the tutorial chosen on the welcome screen.
function started(facts) {
  return run(facts).start().done();
}

test("not started autostarts at login", () => {
  const r = run();
  eq(E.login(r.s).action, "start");
  eq(r.current(), null);
});

test("starting opens the welcome checklist", () => {
  const r = run().start();
  eq(r.s.status, "in-progress");
  eq(r.current(), "welcome");
});

test("Start the tutorial walks every tutorial step, then finish and the card", () => {
  const r = run().start();
  eq(r.walk(), ["welcome"].concat(TUTORIAL, ["finish", "card"]));
  eq(r.s.status, "completed");
});

test("Close on the welcome checklist finishes without the tutorial", () => {
  const r = run().start();
  r.s = E.finishNow(r.s, NOW);
  eq(r.s.status, "completed");
  eq(r.s.current, null);
  eq(r.s.steps.welcome.outcome, "done");
  eq(Object.keys(r.s.steps), ["welcome"], "tutorial steps untouched");
  eq(E.login(r.s).action, "nothing");
});

test("closing the finish screen finishes without the card", () => {
  const r = started(ONLINE);
  while (r.current() !== "finish") r.skip();
  r.s = E.finishNow(r.s, NOW);
  eq([r.s.status, r.s.current, r.s.steps.finish.outcome, r.s.steps.card], ["completed", null, "done", undefined]);
});

test("a tutorial step can't be closed that way", () => {
  const r = started(ONLINE);
  throws(() => E.finishNow(r.s, NOW), "only the welcome and finish screens");
  throws(() => E.finishNow(E.newState(NOW), NOW), "while onboarding is not-started");
});

test("in progress resumes at the current step after a reboot", () => {
  const r = started(ONLINE).done(); // super-key
  eq(r.current(), "menu");
  const saved = E.parseState(E.serialize(r.s), NOW);
  eq(E.login(saved), { action: "resume", step: "menu" });
  eq(E.currentStep(MANIFEST, E.start(MANIFEST, saved, ONLINE, NOW)).id, "menu");
});

test("functions never mutate their input", () => {
  const r = started(ONLINE);
  const before = copy(r.s);
  E.complete(MANIFEST, r.s, ONLINE, NOW);
  E.login(r.s);
  eq(r.s, before);
});

// Older builds had "Remind me later", which left the state paused.
function pausedByOldBuild(s) {
  return Object.assign(copy(s), { status: "paused", pause_notified: false });
}

test("a paused state from an older build stays quiet at login and resumes by hand", () => {
  const r = started(ONLINE);
  const step = r.current();
  r.s = pausedByOldBuild(r.s);
  eq(r.current(), null);
  eq(E.login(r.s).action, "nothing");
  throws(() => r.done(), "while onboarding is paused");
  r.start();
  eq(r.current(), step);
});

test("finishing completes and never autostarts again", () => {
  const r = started(ONLINE);
  r.walk();
  eq(r.s.status, "completed");
  eq(E.login(r.s).action, "nothing");
  throws(() => r.start(), "while onboarding is completed");
});

test("every step is skippable", () => {
  const r = run(OFFLINE).start();
  while (r.s.status === "in-progress") r.skip();
  eq(r.s.status, "completed");
});

test("dismiss is reachable from every step", () => {
  const reference = run().start().walk();
  reference.forEach((expected, stopAt) => {
    const r = run().start();
    for (let i = 0; i < stopAt; i++) r.done();
    eq(r.current(), expected);
    r.s = E.dismiss(r.s, NOW);
    eq(r.s.status, "dismissed");
    eq(E.login(r.s).action, "nothing");
  });
});

test("dismiss works before starting and while paused, not after completing", () => {
  eq(E.dismiss(E.newState(NOW), NOW).status, "dismissed");
  const r = started(ONLINE);
  eq(E.dismiss(pausedByOldBuild(r.s), NOW).status, "dismissed");
  r.walk();
  throws(() => E.dismiss(r.s, NOW), "while onboarding is completed");
});

test("quitting a lesson run by itself ends only that lesson", () => {
  const finished = started(ONLINE);
  finished.walk();
  const midway = started(ONLINE);
  midway.done();
  for (const s of [finished.s, midway.s]) {
    const quit = E.dismiss(E.replay(MANIFEST, s, "menu", NOW), NOW);
    eq([quit.status, quit.current, quit.replay], [s.status, s.current, null]);
  }
});

test("the layout a workspace had first survives a restart mid-lesson", () => {
  let s = E.noteLayout(started(ONLINE).s, 1, "dwindle");
  s = E.noteLayout(E.parseState(E.serialize(s), NOW), 1, "floating");
  eq(s.layouts, { 1: "dwindle" });
  eq(E.forgetLayouts(s).layouts, undefined);
});

test("after the layouts lesson only a workspace that didn't tile is put back", () => {
  let s = E.noteLayout(started(ONLINE).s, 1, "dwindle");
  s = E.noteLayout(s, 2, "scrolling");
  s = E.settleLayout(E.settleLayout(s, 1), 2);
  eq(s.layouts, { 2: "scrolling" });
});

test("a missing command auto-skips its step and names it", () => {
  const r = started({ online: true, missing: ["omarchy theme set"] });
  const shown = r.walk();
  ok(!shown.includes("theme"), shown.join(","));
  eq(r.s.steps.theme, { outcome: "auto-skipped", at: NOW, reason: "command 'omarchy theme set' is missing" });
});

test("every requirement is collected once", () => {
  const all = E.allRequirements(MANIFEST);
  ok(all.includes("omarchy theme set"));
  ok(all.includes("omarchy-hyprland-workspace-layout-toggle"), "the layouts step, new in Omarchy 4.5");
  eq(all.length, new Set(all).size);
});

test("skipped steps are still to do", () => {
  const r = started(ONLINE);
  const step = r.current();
  r.skip();
  eq(E.openSteps(MANIFEST, r.s).map(s => s.id), [step]);
});

test("Back returns to the step before, forgetting its result", () => {
  const r = started(ONLINE);
  eq(E.previousStep(MANIFEST, r.s), "welcome", "the first lesson goes back to the welcome page");
  r.done(); // super-key
  r.skip(); // menu
  eq(r.current(), "tiling");
  eq(E.previousStep(MANIFEST, r.s), "menu");
  r.s = E.back(MANIFEST, r.s, NOW);
  eq(r.current(), "menu");
  eq(r.s.steps.menu, undefined, "forgotten");
  eq(r.s.steps["super-key"].outcome, "done", "the rest is kept");
  r.s = E.back(MANIFEST, r.s, NOW);
  eq(r.current(), "super-key");
  r.s = E.back(MANIFEST, r.s, NOW);
  eq(r.current(), "welcome");
  throws(() => E.back(MANIFEST, r.s, NOW), "nothing to go back to");
  r.done();
  eq(r.current(), "super-key", "Teach me again");
});

test("Back passes over steps the user never saw", () => {
  const r = started(ONLINE);
  r.done(); // super-key
  r.skip(); // menu
  const facts = { online: true, missing: ["omarchy theme set"] };
  while (r.current() !== "display") r.s = E.complete(MANIFEST, r.s, facts, NOW);
  eq(r.s.steps.theme.outcome, "auto-skipped");
  eq(E.previousStep(MANIFEST, r.s), "shortcuts", "theme was never shown");
  r.s = E.replay(MANIFEST, r.s, "menu", NOW);
  eq(E.previousStep(MANIFEST, r.s), null, "no Back in a replay");
});

test("the finish screen does the steps still to do", () => {
  const r = started(ONLINE);
  r.done(); // super-key
  r.skip(); // menu
  r.done(); // tiling
  r.done(); // layouts
  r.skip(); // window-controls
  while (r.current() !== "finish") r.done();
  throws(() => E.redoOpen(MANIFEST, started(ONLINE).s, ONLINE, NOW), "finish screen");
  eq(E.openSteps(MANIFEST, r.s).map(s => s.id), ["menu", "window-controls"]);
  r.s = E.redoOpen(MANIFEST, r.s, ONLINE, NOW);
  eq(r.current(), "menu");
  eq(r.s.mode, "only-skipped");
  r.done();
  eq(r.current(), "window-controls", "tiling and layouts were done");
  r.done();
  eq(r.current(), "finish");
  eq(E.openSteps(MANIFEST, r.s), []);
  throws(() => E.redoOpen(MANIFEST, r.s, ONLINE, NOW), "nothing left");
  r.done();
  eq(r.current(), "card");
  r.done();
  eq(r.s.status, "completed");
  eq(r.s.mode, "full");
});

test("re-run starts at the welcome checklist and keeps results", () => {
  const r = started(ONLINE);
  r.walk();
  const before = copy(r.s.steps);
  r.s = E.rerun(r.s, false, NOW);
  eq(r.s.status, "in-progress");
  eq(r.current(), "welcome");
  eq(r.s.steps, before);
});

test("re-run after Close offers the tutorial again", () => {
  const r = run().start();
  r.s = E.rerun(E.finishNow(r.s, NOW), false, NOW);
  eq(r.current(), "welcome");
  r.done();
  eq(r.current(), "super-key");
});

test("re-run of only skipped steps passes over done ones", () => {
  const r = started(ONLINE);
  r.done(); // super-key
  while (r.s.status === "in-progress") r.skip();
  r.s = E.rerun(r.s, true, NOW);
  eq(r.s.mode, "only-skipped");
  r.start();
  eq(r.current(), "welcome", "welcome stays even though it is done");
  r.done();
  eq(r.current(), "menu", "super-key was done");
  const shown = r.walk();
  eq(shown.slice(-2), ["finish", "card"]);
  eq(r.s.mode, "full", "completion resets the mode");
});

test("re-run needs a finished or dismissed run", () => {
  throws(() => E.rerun(started(ONLINE).s, false, NOW), "while onboarding is in-progress");
  const r = started(ONLINE);
  r.s = E.rerun(E.dismiss(r.s, NOW), false, NOW);
  eq(r.current(), "welcome");
});

test("replay shows one step without moving the flow", () => {
  const r = started(ONLINE);
  r.walk();
  r.s = E.replay(MANIFEST, r.s, "theme", NOW);
  eq(r.current(), "theme");
  r.done();
  eq(r.s.status, "completed");
  eq(r.current(), null);
  eq(r.s.steps.theme.outcome, "done");
});

test("replay during a run returns to the current step", () => {
  const r = started(ONLINE);
  const step = r.current();
  r.s = E.replay(MANIFEST, r.s, "clipboard", NOW);
  eq(r.current(), "clipboard");
  r.skip();
  eq(r.current(), step);
});

test("replay rejects unknown steps", () => {
  throws(() => E.replay(MANIFEST, E.newState(NOW), "nope", NOW), "unknown step 'nope'");
});

// ================================================================ events

test("parses the events seen live", () => {
  eq(D.parseEvent("openwindow>>62d9b7711630,1,foot,foot"),
   { name: "openwindow", addr: "62d9b7711630", workspace: "1", cls: "foot", title: "foot" });
  eq(D.parseEvent("changefloatingmode>>62d9b7711630,1"), { name: "changefloatingmode", addr: "62d9b7711630", floating: true });
  eq(D.parseEvent("fullscreen>>0"), { name: "fullscreen", on: false });
  eq(D.parseEvent("closelayer>>omarchy-menu"), { name: "closelayer", namespace: "omarchy-menu" });
  eq(D.parseEvent("movewindowv2>>abc,2,2"), { name: "movewindowv2", addr: "abc", workspace: "2" });
  eq(D.parseEvent("workspacev2>>2,2"), { name: "workspacev2", id: "2", workspace: "2" });
});

test("titles keep their commas", () => {
  eq(D.parseEvent("openwindow>>abc,2,chromium,New Tab, Chromium").title, "New Tab, Chromium");
});

test("empty active window and ignored lines", () => {
  eq(D.parseEvent("activewindowv2>>").addr, null);
  eq(D.parseEvent("activewindowv2>>,").addr, null);
  eq(D.parseEvent("activelayout>>kb,English (US)"), null);
  eq(D.parseEvent("garbage"), null);
  eq(D.parseEvent("workspacev2>>2"), null);
  eq(D.parseEvent("fullscreen>>1\n"), { name: "fullscreen", on: true });
});

test("probe output parsers", () => {
  eq([D.parseConnectivity("full\n"), D.parseConnectivity("portal"), D.parseConnectivity("weird")], [true, false, null]);
  eq(D.parseClients('[{"address":"0xabc","class":"foot","workspace":{"id":1,"name":"1"},"at":[10,20],"size":[300,400],"mapped":true},' +
           '{"address":"0xdef","workspace":{"name":"2"},"at":[0,0],"size":[1,1],"mapped":false}]'),
   [{ addr: "abc", cls: "foot", workspace: "1", x: 10, y: 20, width: 300, height: 400 }]);
  eq(D.parseClients("not json"), null);
});

test("terminal and browser classes", () => {
  ["foot", "kitty", "Alacritty", "org.omarchy.btop", "TUI.float"].forEach(c => ok(D.isTerminal(c), c));
  ok(!D.isTerminal("chromium") && !D.isTerminal("footclient-ish"));
  ok(D.isBrowser("chromium") && D.isBrowser("helium", "helium.desktop"));
  ok(!D.isBrowser("chrome-app.hey.com__-Default", "chromium"));
});

// ================================================================ drills

const hypr = line => ({ kind: "hypr", line });
function feed(d, list) { return list.reduce((out, o) => out.concat(d.observe(o)), []); }
const ticks = ids => ids.map(subtask => ({ subtask, ticked: true }));
const client = (addr, x, y, w, h, ws) => ({ addr, workspace: ws || "1", x, y, width: w, height: h });

test("menu opens and closes", () => {
  const d = D.create("menu");
  eq(feed(d, [{ kind: "keybindings", open: false }, hypr("openlayer>>omarchy-menu"), hypr("closelayer>>omarchy-menu")]),
   ticks(["open", "close"]));
  ok(d.complete());
});

test("menu ignores the keybindings list and other layers", () => {
  const d = D.create("menu");
  eq(feed(d, [{ kind: "keybindings", open: true }, hypr("openlayer>>omarchy-menu"), hypr("closelayer>>omarchy-menu"),
        hypr("openlayer>>omarchy-image-selector")]), []);
});

test("shortcuts need the keybindings list", () => {
  const d = D.create("shortcuts");
  eq(feed(d, [{ kind: "keybindings", open: false }, hypr("openlayer>>omarchy-menu")]), []);
  eq(feed(d, [{ kind: "keybindings", open: true }, hypr("openlayer>>omarchy-menu")]), ticks(["open"]));
});

test("layouts: floating, a window minimized and back, scrolling, then tiling again", () => {
  const d = D.create("layouts");
  const layout = mode => ({ kind: "layout", mode });
  eq(feed(d, [layout("dwindle")]), [], "where it began");
  eq(feed(d, [layout("floating")]), ticks(["floating"]));
  eq(feed(d, [hypr("movewindowv2>>t1,-98,special:minimized")]), [], "minimized");
  eq(feed(d, [hypr("movewindowv2>>t1,1,1")]), ticks(["minimize"]), "back from the dock");
  eq(feed(d, [layout("scrolling")]), ticks(["scrolling"]));
  ok(!d.complete());
  eq(feed(d, [layout("dwindle")]), ticks(["back"]));
  ok(d.complete());
  eq(d.layouts(), { start: "dwindle", mode: "dwindle" });
});

test("layouts: no minimize to ask for when the dock is off", () => {
  const d = D.create("layouts", { dock: false });
  const layout = mode => ({ kind: "layout", mode });
  feed(d, [layout("dwindle"), layout("floating"), layout("scrolling")]);
  ok(!d.complete());
  feed(d, [layout("dwindle")]);
  ok(d.complete(), "floating, scrolling and back are the whole step");
  const step = MANIFEST.steps.find(s => s.id === "layouts");
  eq(U.stepSubtasks(step, "off").map(t => t.id), ["floating", "scrolling", "back"]);
  eq(U.stepSubtasks(step, "hidden").map(t => t.id), ["floating", "minimize", "scrolling", "back"]);
  eq(argvs(U.doItPlan("layouts", { ticked: { floating: true }, home: 7, layout: { start: "dwindle", mode: "floating", dock: false } })).length,
   2, "straight on to scrolling");
});

test("layouts: leaving the starting layout again undoes back", () => {
  const d = D.create("layouts");
  const layout = mode => ({ kind: "layout", mode });
  feed(d, [layout("dwindle"), layout("floating"), layout("dwindle")]);
  eq(feed(d, [layout("scrolling")]), ticks(["scrolling"]).concat([{ subtask: "back", ticked: false }]));
  eq(feed(d, [hypr("movewindowv2>>t1,2,2")]), [], "a plain move is not a minimize");
});

const OPEN_PAIR = [hypr("openwindow>>t1,1,foot,foot"), hypr("activewindowv2>>t1"),
         hypr("openwindow>>b1,1,chromium,New Tab"), hypr("activewindowv2>>b1")];

test("tiling: full walk", () => {
  const d = D.create("tiling", { defaultBrowser: "chromium" });
  const changes = feed(d, OPEN_PAIR.concat([
    { kind: "clients", windows: [client("t1", 0, 0, 100, 100), client("b1", 100, 0, 100, 100)] },
    { kind: "clients", windows: [client("t1", 0, 0, 200, 50), client("b1", 0, 50, 200, 50)] },
    hypr("activewindowv2>>t1")]));
  eq(changes, ticks(["terminal", "browser", "split", "focus"]));
  ok(d.complete());
});

test("tiling: focusing a new window is not moving focus", () => {
  eq(feed(D.create("tiling"), OPEN_PAIR), ticks(["terminal", "browser"]));
});

test("tiling: focus from an unrelated window does not count", () => {
  const d = D.create("tiling");
  const changes = feed(d, OPEN_PAIR.concat([hypr("activewindowv2>>other"), hypr("activewindowv2>>t1")]));
  ok(!changes.some(c => c.subtask === "focus"));
});

test("tiling: closing a drill window resets only its sub-task", () => {
  const d = D.create("tiling");
  feed(d, OPEN_PAIR.concat([hypr("activewindowv2>>t1")]));
  eq(feed(d, [hypr("closewindow>>b1")]), [{ subtask: "browser", ticked: false }]);
  ok(d.ticked.focus);
  eq(feed(d, [hypr("openwindow>>b2,1,chromium,x")]), ticks(["browser"]));
});

test("tiling: both windows must share a workspace", () => {
  const d = D.create("tiling");
  feed(d, [hypr("openwindow>>t1,1,foot,foot"), hypr("activewindowv2>>t1"), hypr("openwindow>>b1,2,chromium,x"),
      hypr("activewindowv2>>b1"), hypr("activewindowv2>>t1")]);
  ok(!d.complete());
  eq(feed(d, [{ kind: "clients", windows: [client("t1", 0, 0, 100, 100), client("b1", 0, 0, 1, 1, "2")] }]), []);
});

test("window controls need the round trip", () => {
  const d = D.create("window-controls", { browser: "b" });
  eq(feed(d, [hypr("changefloatingmode>>a,1"), hypr("fullscreen>>1")]), []);
  eq(feed(d, [hypr("changefloatingmode>>a,0"), hypr("fullscreen>>0"), hypr("closewindow>>b")]),
   ticks(["float", "fullscreen", "close"]));
  ok(d.complete());
  eq(feed(D.create("window-controls"), [hypr("changefloatingmode>>a,0"), hypr("fullscreen>>0")]), []);
});

test("window controls: only closing the browser counts", () => {
  eq(feed(D.create("window-controls", { browser: "b" }), [hypr("closewindow>>t")]), [], "the terminal");
  eq(feed(D.create("window-controls", { browser: "b" }), [hypr("closewindow>>b")]), ticks(["close"]), "the tiling drill's browser");
  // Tiling skipped: no address, so any browser window, by class.
  const d = D.create("window-controls", { defaultBrowser: "chromium" });
  eq(feed(d, [{ kind: "clients", windows: [{ addr: "t", cls: "foot" }, { addr: "c", cls: "chromium" }] }]), []);
  eq(feed(d, [hypr("closewindow>>t")]), [], "a terminal, by class");
  eq(feed(d, [hypr("closewindow>>c")]), ticks(["close"]), "a browser, by class");
  eq(feed(D.create("window-controls"), [hypr("openwindow>>n,1,firefox,Firefox"), hypr("closewindow>>n")]),
   ticks(["close"]), "a browser opened meanwhile");
});

test("workspaces: switch, back and move", () => {
  eq(feed(D.create("workspaces"), [hypr("workspacev2>>2,2"), hypr("workspacev2>>1,1"), hypr("movewindowv2>>a,2,2")]),
   ticks(["switch", "back", "move"]));
  eq(feed(D.create("workspaces"), [hypr("workspacev2>>5,5"), hypr("workspacev2>>3,3")]),
   ticks(["switch", "back"]), "anywhere and back counts");
});

test("every drill matches the manifest's sub-tasks", () => {
  D.DRILL_STEPS.forEach(step => {
    const want = MANIFEST.steps.find(s => s.id === step).subtasks.map(t => t.id);
    eq(D.create(step).subtasks, want, step);
  });
  eq(D.create("theme"), null);
});

// ================================================================ ui

test("key caps", () => {
  eq(U.keyCaps("Super + Shift + Return"), ["Super", "Shift", "Return"]);
  eq(U.keyCaps("Super + Arrows"), ["Super", "←", "↑", "↓", "→"]);
  eq(U.keyCaps("Esc"), ["Esc"]);
  eq(U.keyCaps(""), []);
});

test("a plus between keys, but not between arrows", () => {
  eq(U.keyCapItems("Super + J").map(c => c.plus), [false, true]);
  eq(U.keyCapItems("Super + Arrows").map(c => c.label + (c.plus ? "+" : "")), ["Super", "←+", "↑", "↓", "→"]);
  eq(U.keyCapItems("← + → then Enter").map(c => (c.then ? "then " : c.plus ? "+ " : "") + c.label), ["←", "→", "then Enter"],
   "a sequence, not Enter held with the arrows");
  eq(U.keyCapItems("Super + K").some(c => c.then), false);
  eq([U.tutorialChord("→"), U.tutorialChord(""), U.tutorialChord(undefined)], ["Ctrl + →", "", ""]);
});

test("every drill sub-task names its keys", () => {
  D.DRILL_STEPS.concat(["clipboard"]).forEach(id => {
    MANIFEST.steps.find(s => s.id === id).subtasks.forEach(t => ok(U.keyCaps(t.keys).length > 0, id + "/" + t.id));
  });
});

test("idle hints at 40 s and a minute", () => {
  eq([0, 39999, 40000, 59999, 60000, 90000].map(U.hintLevel), [0, 0, 1, 1, 2, 2]);
});

test("centered steps take the keyboard; drills and panel steps stay in the corner", () => {
  ["welcome", "super-key", "finish", "card"].forEach(id => ok(U.isCentered(id), id));
  D.DRILL_STEPS.concat(["clipboard", "theme", "display"]).forEach(id => ok(!U.isCentered(id), id));
});

test("Omi on the cards: the step's mode, unless something more pressing", () => {
  eq(U.cardOmi({ stepId: "super-key" }), "listening");
  eq(U.cardOmi({ stepId: "tiling" }), "tiling");
  eq(U.cardOmi({ stepId: "clipboard" }), "typing");
  eq(U.cardOmi({ stepId: "theme" }), "excited");
  eq(U.cardOmi({ stepId: "finish" }), "party");
  ["menu", "window-controls", "workspaces", "shortcuts", "display"].forEach(id => eq(U.cardOmi({ stepId: id }), "idle", id));
  eq(U.cardOmi({ stepId: "tiling", hint: 1 }), "tiling", "no fuss at 40 s");
  eq(U.cardOmi({ stepId: "tiling", hint: 2 }), "confused", "stuck at a minute");
  ["finish", "card"].forEach(id => eq(U.cardOmi({ stepId: id, hint: 2 }), "party", "nothing to be stuck on"));
  eq(U.cardOmi({ stepId: "tiling", hint: 2, doingIt: true }), "working", "doing it for you");
  eq(U.cardOmi({ stepId: "tiling", pausing: true, doingIt: true }), "sleeping");
  eq(U.cardOmi({ stepId: "tiling", pausing: true, confirm: true }), "sudo");
  eq(U.cardOmi({ confirm: true, error: "x" }), "error");
  eq(U.cardOmi({ away: "wifi" }), "sleeping", "waits while you pick a network");
  eq(U.cardOmi({ away: "update" }), "updating");
  eq(U.cardOmi({ away: "keys" }), "peek");
  eq(U.cardOmi({}), "idle");
});

test("Omi sizes round up to even ones", () => {
  eq(U.evenOmiSize(48, 1.6), 55, "88 device pixels, 4 per cell");
  eq(U.evenOmiSize(76, 1.6), 82.5, "132 device pixels");
  eq(U.evenOmiSize(96, 1.6), 96.25, "154 device pixels");
  eq(U.evenOmiSize(44, 1), 44, "already even");
  eq(U.evenOmiSize(48, 2), 55, "110 device pixels");
});

test("Omi looks at what each card is about", () => {
  eq(U.cardOmiLook("workspaces", "top-left"), [0, -1], "up, under a top bar");
  eq(U.cardOmiLook("workspaces", "bottom-left"), [0, 1], "down, above a bottom bar");
  eq(U.cardOmiLook("super-key", "center"), [0, 1], "the key caps below");
  eq(U.cardOmiLook("theme", "bottom-center"), [0, -1], "the picker above");
  eq(U.cardOmiLook("clipboard", "bottom-right", {}), [0, 1], "the line to copy");
  eq(U.cardOmiLook("clipboard", "bottom-right", { copy: true }), [-1, -1], "then the terminal");
  ["menu", "window-controls", "shortcuts"].forEach(id => eq(U.cardOmiLook(id, "bottom-right"), [-1, -1], id));
  ["tiling", "display", "finish"].forEach(id => eq(U.cardOmiLook(id, "bottom-right"), [0, 0], id));
  // Stalled: at the key caps, which sit below and to the right of Omi.
  eq(U.cardOmiLook("menu", "bottom-right", {}, 1), [1, 1], "40 s idle: the caps");
  eq(U.cardOmiLook("super-key", "center", {}, 1), [0, 1], "the Super key card's caps are below");
  eq(U.cardOmiLook("menu", "bottom-right", {}, 2), [-1, -1], "a minute: confused has no eyes, back to the menu");
});

test("Omi nudges in place of the title when the user stalls", () => {
  eq(U.omiHint("menu", 0, true), "");
  eq(U.omiHint("menu", 1, true), "No rush. The keys are right here.");
  eq(U.omiHint("menu", 2, true), "Stuck? I can do it.");
  eq(U.omiHint("menu", 2, false), "No rush. The keys are right here.", "no Do it for me: the nudge stays");
  eq(U.omiHint("super-key", 1, true), "Bottom row, right next to Alt.");
  eq(U.omiHint("super-key", 2, true), "Stuck? I can do it.");
});

test("the progress line counts only the lessons this user gets", () => {
  let s = E.start(MANIFEST, E.newState(1), ONLINE, 2);
  eq(E.along(MANIFEST, s, ONLINE), null, "none on the welcome page");
  s = E.complete(MANIFEST, s, ONLINE, 3);
  TUTORIAL.forEach((id, i) => {
    eq([s.current, E.along(MANIFEST, s, ONLINE)], [id, { at: i + 1, of: TUTORIAL.length }]);
    s = E.skip(MANIFEST, s, ONLINE, 4);
  });
  eq(E.along(MANIFEST, s, ONLINE), { at: 1, of: 1 }, "all of it at the finish");
  eq(E.along(MANIFEST, E.replay(MANIFEST, s, "menu", 5), ONLINE), null);
  eq(E.along(MANIFEST, E.complete(MANIFEST, s, ONLINE, 5), ONLINE), null, "none on the card");
  s = E.complete(MANIFEST, E.start(MANIFEST, E.newState(1), ONLINE, 2), ONLINE, 3);
  eq(E.along(MANIFEST, s, { online: true, missing: ["omarchy theme set"] }).of, TUTORIAL.length - 1, "a step that will be passed over");
});

test("Omi has a short line for each step and each time onboarding steps aside", () => {
  // The welcome card is wider than the others.
  const short = (line, what) => ok(line.length > 0 && line.length <= (what === "welcome" ? 60 : 40), what + ": " + line);
  MANIFEST.steps.forEach(s => short(U.omiLine(s, "ask"), s.id));
  ["saved", "copied", "failed"].forEach(m => short(U.omiLine(MANIFEST.steps[MANIFEST.steps.length - 1], m), m));
  MANIFEST.steps.filter(s => s.cheer).forEach(s => short(s.cheer, s.id + "'s cheer"));
  ["wifi", "update", "keys", "menu", "panel", "manual", "agent"].forEach(away => short(U.awayCard({ away }).says, away));
  eq([U.omiLine({ id: "x" }, "ask"), U.omiLine(null, "ask"), U.awayCard({}).says], ["", "", ""]);
});

test("the closing card can be come back to, and its name and pattern stay in the state", () => {
  const r = started(ONLINE);
  while (r.current() !== "card") r.done();
  r.s.card = { name: "Mia", seed: 7 };
  const saved = E.parseState(E.serialize(r.s), NOW);
  eq(E.login(saved), { action: "resume", step: "card" });
  r.done();
  eq(E.rerun(r.s, false, NOW).card, { name: "Mia", seed: 7 });
  r.s = E.replay(MANIFEST, r.s, "card", NOW);
  eq(r.current(), "card");
  r.done();
  eq(r.s.status, "completed");
});


test("displays read as people see them", () => {
  const laptop = { name: "eDP-1", width: 3840, height: 2160, scale: 1.6 };
  const external = { name: "DP-1", width: 2560, height: 1440, scale: 1 };
  eq(U.monitorLine(laptop, 1), "Built-in display, 160% scale");
  eq(U.monitorLine(external, 1), "Display, 100% scale");
  eq(U.monitorLine(laptop, 2), "Built-in display · 3840×2160 · 160%");
  eq(U.monitorLine(external, 2), "DP-1 · 2560×1440 · 100%");
});

test("welcome Omi follows the checklist", () => {
  eq(U.welcomeOmi({ online: false }), "idle", "offline is plain idle");
  eq(U.welcomeOmi({ online: false, update: "current" }), "idle");
  eq(U.welcomeOmi({ online: true }), "thinking", "the check hasn't landed");
  eq(U.welcomeOmi({ online: true, update: "checking" }), "thinking");
  eq(U.welcomeOmi({ online: true, update: "current" }), "idle");
  eq(U.welcomeOmi({ online: true, update: "available" }), "idle");
  eq(U.welcomeOmi({ online: true, update: "updating" }), "updating");
  eq(U.welcomeOmi({ online: true, update: "unknown" }), "confused");
  eq(U.welcomeOmiReaction({ online: false }, { online: true }), "success", "came online");
  eq(U.welcomeOmiReaction({ online: false, update: "current" }, { online: true, update: "current" }), "success", "online again, nothing else new");
  eq(U.welcomeOmiReaction({ online: true, update: "updating" }, { online: true, update: "current" }), "success", "update finished");
  eq(U.welcomeOmiReaction({ online: true, update: "updating" }, { online: true, update: "unknown" }), "", "update failed");
  eq(U.welcomeOmiReaction({ online: true, update: "checking" }, { online: true, update: "current" }), "", "a check landing isn't news");
  eq(U.welcomeOmiReaction({ online: true }, { online: false }), "", "going offline");
  eq(U.welcomeOmiReaction({ online: true, update: "current" }, { online: true, update: "current" }), "");
});

test("the corner card moves out of the way while tiling", () => {
  eq(U.coachPlacement("menu", {}), "bottom-right");
  eq(U.coachPlacement("theme", {}), "bottom-center", "under the theme picker");
  eq(U.coachPlacement("workspaces", {}, "top"), "top-left", "next to the bar's workspaces");
  eq(U.coachPlacement("workspaces", {}, "bottom"), "bottom-left");
  eq(U.coachPlacement("workspaces", {}), "top-left", "the bar defaults to the top");
  ["clipboard", "shortcuts", "window-controls", "display"].forEach(id => eq(U.coachPlacement(id, {}), "bottom-right", id));
  eq(U.coachPlacement("tiling", {}), "bottom-right");
  eq(U.coachPlacement("tiling", { terminal: true }), "bottom-center");
  eq(U.coachPlacement("tiling", { terminal: true, browser: true }), "right-center");
  eq(U.coachPlacement("tiling", { terminal: true, browser: true, split: true }), "right-center");
  eq(U.coachPlacement("tiling", { browser: true }), "bottom-right", "terminal closed again");
  eq(U.coachPlacement("layouts", {}), "right-center", "clear of the floating windows and the dock");
});

function rows(status) { return U.welcomeChecklist(status); }
function row(status, id) { return rows(status).find(r => r.id === id); }

test("welcome checklist: Wi-Fi, update, keybindings, in that order", () => {
  eq(rows({ online: true, ssid: "Home", update: "current" }).map(r => r.id), ["wifi", "update", "keys"]);
});

test("welcome checklist: Wi-Fi", () => {
  eq(row({ online: true, ssid: "Home" }, "wifi"),
   { id: "wifi", done: true, icon: "\u{F05A9}", iconFont: "", title: "Connected to Home", detail: "", action: "",
    clickable: true, keys: "Super + Ctrl + N" }, "the row opens the network panel, and shows Omarchy's key for it");
  eq(row({ online: true }, "wifi").title, "Connected to the internet", "wired has no SSID");
  const off = row({ online: false }, "wifi");
  ok(!off.done && off.action === "Connect" && off.keys === "Super + Ctrl + N");
  eq(off.detail, "", "the keys and the button say it all");
});

test("welcome checklist: the update row only appears online", () => {
  eq(rows({ online: false, update: "available" }).map(r => r.id), ["wifi", "keys"]);
  eq(row({ online: true }, "update").title, "Checking for updates…");
  const offer = row({ online: true, update: "available" }, "update");
  eq([offer.action, offer.clickable, offer.key, offer.keys], ["", true, "U", "U"], "the whole row updates, and so does U");
  ok(row({ online: true, update: "current" }, "update").done);
  const again = row({ online: true, update: "unknown" }, "update");
  eq([again.action, again.hint, again.clickable, again.keys], ["", "Try again", true, "U"]);
  eq(row({ online: true, update: "updating" }, "update").action, "");
});

test("welcome checklist: each row has its icon; the update row uses Omarchy's logo", () => {
  const r = rows({ online: true, update: "current" });
  ok(r.every(x => x.icon), "every row has an icon");
  eq([row({ online: true }, "update").icon, row({ online: true }, "update").iconFont], ["\ue900", "omarchy"]);
  eq(row({ online: false }, "wifi").icon, "\u{F05AA}", "Wi-Fi off when offline");
});

test("welcome checklist: the agent row offers the picker once online", () => {
  const base = { online: true, ssid: "Home", update: "current" };
  eq(rows(Object.assign({ agent: "" }, base)).map(r => r.id), ["wifi", "update", "agent", "keys"]);
  const pick = row(Object.assign({ agent: "" }, base), "agent");
  eq([pick.done, pick.title, pick.detail], [false, "Pick your coding agent", ""]);
  eq([pick.action, pick.clickable, pick.key, pick.keys], ["", true, undefined, "Super + Ctrl + X"],
   "the whole row opens the panel, and shows Omarchy's key for it");
  eq(rows({ online: false, agent: "" }).map(r => r.id), ["wifi", "keys"], "choosing installs, so it waits for the network");
  eq(rows(Object.assign({ agent: null }, base)).map(r => r.id), ["wifi", "update", "keys"], "an Omarchy without agents");
  eq(rows(base).map(r => r.id), ["wifi", "update", "keys"], "not read yet");
});

test("welcome checklist: a chosen agent shows by name, online or not", () => {
  const set = row({ online: false, agent: "claude", agentName: "Claude" }, "agent");
  eq([set.done, set.action, set.title], [true, "", "Your coding agent is Claude"], "no changing it offline");
  const online = row({ online: true, agent: "claude", agentName: "Claude", agentVersion: "2.1.3" }, "agent");
  eq([online.done, online.action, online.clickable, online.key, online.keys, online.version],
   [true, "", true, undefined, "Super + Ctrl + X", "v2.1.3"], "the whole row opens the panel again");
  eq([set.clickable, set.keys], [false, ""]);
  eq(set.version, "", "no version until it is read");
  eq(row({ online: true, agent: "pi" }, "agent").title, "Your coding agent is pi", "the id when the name is unknown");
});

test("welcome checklist: the up-to-date row shows Omarchy's version", () => {
  eq(row({ online: true, update: "current", version: "4.6.0" }, "update").version, "v4.6.0");
  eq(row({ online: true, update: "current", version: "dev (abc1234)" }, "update").version, "dev (abc1234)");
  eq(row({ online: true, update: "current" }, "update").version, "");
  eq(row({ online: true, update: "available", version: "4.6.0" }, "update").version, undefined);
});

test("welcome checklist: a row's key presses its button", () => {
  eq(row({ online: true, update: "available" }, "update").key, "U");
  eq(row({ online: true, update: "unknown" }, "update").key, "U", "Try again");
  eq(row({ online: true, update: "current" }, "update").key, undefined, "nothing to do, no key");
});

test("Omi cheers a chosen agent", () => {
  eq(U.welcomeOmiReaction({ online: true, agent: "" }, { online: true, agent: "claude" }), "success");
  eq(U.welcomeOmiReaction({ online: true, agent: null }, { online: true, agent: "claude" }), "", "the first reading isn't news");
  eq(U.welcomeOmiReaction({ online: true, agent: "claude" }, { online: true, agent: "claude" }), "");
});

test("the agent's stepped-aside line follows the pick", () => {
  const aside = ctx => U.awayCard(Object.assign({ away: "agent" }, ctx));
  eq(aside({ agent: "", menuOpen: true }).says, "Add the agent you'd like.");
  eq(aside({ agent: "claude", menuOpen: true }).says, "Pick the agent you'd like.", "changing it");
  eq(aside({ agent: "", busy: true }).note, "Your agent is on its way. I'll be back when it's done.");
  eq(aside({ agent: "claude", agentName: "Claude Code", busy: true }).note, "Claude Code is on its way. I'll be back when it's done.");
  eq(aside({ agent: "claude", agentName: "Claude Code" }).note, "Claude Code is your agent now.");
  eq([U.agentName("claude"), U.agentName("local"), U.agentName("brand-new"), U.agentName("")],
   ["Claude Code", "a local model", "brand-new", ""], "by name, or the id for one it doesn't know");
  eq(U.cardOmi({ away: "agent" }), "peek");
});

test("the facts' agent line", () => {
  eq([D.parseAgent("claude\n"), D.parseAgent("none"), D.parseAgent(""), D.parseAgent(undefined)], ["claude", "", null, null]);
});

test("welcome checklist: keybindings", () => {
  const k = row({}, "keys");
  eq([k.action, k.keys, k.clickable], ["", "Super + K", true], "the whole row opens the list");
});

const rgb = hex => ({ r: parseInt(hex.slice(1, 3), 16) / 255, g: parseInt(hex.slice(3, 5), 16) / 255, b: parseInt(hex.slice(5, 7), 16) / 255 });
test("an accent too close to the background is lifted until it reads, in its own hue", () => {
  // Omarchy's themes with the least contrast, and two of a user's own.
  [["#862020", "#121212"], ["#ad2222", "#181a1f"], ["#78824b", "#222222"], ["#56949f", "#faf4ed"], ["#000000", "#000000"], ["#ffffff", "#ffffff"]].forEach(([a, b]) => {
    const c = U.legible(rgb(a), rgb(b));
    ok(U.contrast(c, rgb(b)) >= U.CLEAR, a + " on " + b);
    ok(U.contrast(c, rgb(b)) < U.CLEAR + 0.4, a + " on " + b + " no more than needed");
  });
  const red = U.legible(rgb("#862020"), rgb("#121212"));
  ok(red.r > 1.8 * red.g && Math.abs(red.g - red.b) < 0.001, "still that red");
  eq(U.legible(rgb("#7aa2f7"), rgb("#1a1b26")), rgb("#7aa2f7"), "tokyo-night's is left alone");
});

// ================================================================ the card

const sizes = f => [Math.round(f.size * 100) / 100, f.lines.map(l => l.text)];

test("a name fills the card on one line or two", () => {
  eq(sizes(U.fitName("Mia", 4)), [3.8, ["Mia"]]);
  eq(sizes(U.fitName("Mia Laurent", 4)), [3.8, ["Mia", "Laurent"]]);
  eq(sizes(U.fitName("Jo Li", 4)), [3.8, ["Jo Li"]]);
  eq(sizes(U.fitName("Bartholomew", 4)), [2.44, ["Bartholomew"]]);
  eq(sizes(U.fitName("\u5c71\u7530\u592a\u90ce", 4)), [3.8, ["\u5c71\u7530\u592a\u90ce"]]);
  eq(U.fitName("", 4).lines, [{ text: "", from: 0, y: U.fitName("Mia", 4).lines[0].y }]);
});

test("any name stays on the card, clear of the wordmark and the facts", () => {
  ["W".repeat(28), "W W W W W W W W W W W W W W", "Alexandria Montgomery-Smith", "\u5c71".repeat(28), "a ", " a", "  "].forEach(name => {
    [0, 1, 4].forEach(facts => {
      const f = U.fitName(name, facts);
      ok(f.lines.length <= 2, name);
      f.lines.forEach(l => {
        ok(U.columns(l.text) * U.CARD.advance * f.size <= U.CARD.room + 0.02, "too wide: " + name);
        eq(name.slice(l.from, l.from + l.text.length), l.text, "the caret's place");
        ok(l.y > 3.7, "on the wordmark: " + name);
      });
    });
  });
});

test("the facts are all one size", () => {
  const size = (...texts) => Math.round(U.factSize(texts.map(text => ({ text }))) * 100) / 100;
  eq([size(), size("Nord"), size("Nord", "ThinkPad X1 Carbon Gen 10 (1.0)"), size("x".repeat(60))], [0.8, 0.8, 0.73, 0.64]);
});

const PALETTE = { accent: "#7aa2f7", background: "#1a1b26", color1: "#f7768e", color2: "#9ece6a", color3: "#e0af68",
         color4: "#7aa2f7", color5: "#ad8ee6", color6: "#449dab" };

test("the pattern is the same for a name and seed, mirrored, and never dull", () => {
  const p = U.pattern("Mia", 1, PALETTE);
  eq(U.pattern("Mia", 1, PALETTE), p);
  ok(JSON.stringify(U.pattern("Mia", 2, PALETTE)) !== JSON.stringify(p));
  for (let seed = 0; seed < 200; seed++) {
    const q = U.pattern("Mia", seed, PALETTE);
    eq(q.length, 13 * 19);
    ok(U.lively(q, 2), "seed " + seed);
    ok(!q.includes(4), "the accent again");
    for (let y = 0; y < 19; y++) for (let x = 0; x < 7; x++) eq(q[y * 13 + x], q[y * 13 + 12 - x]);
  }
});

test("a theme of one colour, or none, still has a pattern", () => {
  const grey = { accent: "#ffffff", background: "#000000" };
  [1, 2, 3, 4, 5, 6].forEach(n => { grey["color" + n] = "#fafafa"; });
  eq(U.distinctColors(grey), []);
  [grey, {}, undefined].forEach(c => ok(U.lively(U.pattern("Mia", 3, c), 0)));
});

test("the card's name is in capitals, letter for letter", () => {
  eq(["Taha Nejad", "Zo\u00eb", "Stra\u00dfe", "\u5c71\u7530 \ud83d\ude42", ""].map(n => U.capitals(n)), ["TAHA NEJAD", "ZO\u00cb", "STRA\u00dfE", "\u5c71\u7530 \ud83d\ude42", ""]);
});

test("the card draws a laptop or a desktop", () => {
  eq([U.isLaptop({ chassis: "10", product: "XPS" }), U.isLaptop({ chassis: "9", product: "iMac18,3" }), U.isLaptop({ chassis: "3" }), U.isLaptop(null)], [true, false, false, false]);
});

test("the card has only the lines that are known", () => {
  const card = { since: 1798112400, theme: "Nord", machine: { model: "XPS 13 9340 (1.0)", product: "XPS 13 9340", chassis: "10" } };
  eq(U.cardFacts(card, "Codex", "24 December 2026").map(f => f.icon + ":" + f.text), ["calendar:24 December 2026", "laptop:XPS 13 9340 (1.0)", "theme:Nord", "agent:Codex"]);
  eq(U.cardFacts(card, "", "").map(f => f.icon), ["laptop", "theme"]);
  eq(U.cardFacts({ since: 0, theme: "", machine: null }, "", "").length, 0);
  eq(U.cardFacts(null, "Codex", ""), []);
  eq([U.parseCard(""), U.parseCard("null"), U.parseCard('{"name":"Mia"}').name], [null, null, "Mia"]);
});

test("the pixel icons are 11 by 9", () => {
  Object.keys(U.PIXELS).forEach(name => {
    const rows = U.PIXELS[name].split("|");
    eq([rows.length, rows.every(r => r.length === 11)], [9, true], name);
    eq(U.iconRuns(name).reduce((n, r) => n + r[2], 0), U.PIXELS[name].split("#").length - 1, name);
  });
});

test("the card fits in each picture, and the picture's name is safe", () => {
  U.SHOTS.forEach(s => ok(s.cell * 31 <= s.w && s.cell * 19 <= s.h, s.id));
  eq([U.shotName("Mia Laurent"), U.shotName("../../etc/x"), U.shotName(""), U.shotName("\u5c71\u7530")],
   ["omarchy-card-mia-laurent.png", "omarchy-card-etc-x.png", "omarchy-card.png", "omarchy-card-\u5c71\u7530.png"]);
});

test("the card is whole pixels to a cell, and leaves room for the pictures around it", () => {
  [[2400, 1180, 1, 1.6], [1440, 740, 1, 2], [1366, 600, 1, 1], [1280, 650, 1.2, 1.5]].forEach(a => {
    const cell = U.cardCell.apply(null, a);
    ok(Math.abs(cell * a[3] - Math.round(cell * a[3])) < 1e-9);
    ok(cell * 1080 / 31 < a[1] && cell * 48 < a[0], "fits " + a);
  });
});

function argvs(plan) { return plan.run.map(s => s.argv.join(" ")); }

test("do it for me: menu opens then closes", () => {
  eq(argvs(U.doItPlan("menu", { ticked: {} })), ["omarchy-menu toggle", "omarchy-menu toggle"]);
  eq(argvs(U.doItPlan("menu", { ticked: { open: true } })), ["omarchy-menu toggle"]);
});

test("do it for me: tiling works through its sub-tasks in order", () => {
  const w = { terminal: "t1", browser: "b1", active: "b1" };
  eq(argvs(U.doItPlan("tiling", { ticked: {}, windows: {} })), ["omarchy-launch-terminal"]);
  eq(argvs(U.doItPlan("tiling", { ticked: { terminal: true }, windows: {} })), ["omarchy-launch-browser"]);
  eq(argvs(U.doItPlan("tiling", { ticked: { terminal: true, browser: true }, windows: w })),
   ["hyprctl dispatch hl.dsp.focus({ window = 'address:0xt1' })", 'hyprctl dispatch hl.dsp.layout("togglesplit")']);
  eq(argvs(U.doItPlan("tiling", { ticked: { terminal: true, browser: true, split: true }, windows: w })),
   ["hyprctl dispatch hl.dsp.focus({ window = 'address:0xt1' })"]);
});

test("do it for me never touches windows it doesn't know", () => {
  eq(U.doItPlan("tiling", { ticked: { terminal: true, browser: true }, windows: {} }), { special: "skip" });
  eq(U.doItPlan("window-controls", { ticked: {}, windows: {} }), { special: "skip" });
  eq(U.doItPlan("window-controls", { ticked: { float: true, fullscreen: true }, windows: { terminal: "t1" } }), { special: "skip" });
  eq(U.doItPlan("workspaces", { ticked: { switch: true, back: true }, windows: {} }), { special: "skip" });
});

test("do it for me: window controls and workspaces", () => {
  const w = { terminal: "t1", browser: "b1" };
  eq(argvs(U.doItPlan("window-controls", { ticked: {}, windows: w })).length, 3);
  eq(argvs(U.doItPlan("window-controls", { ticked: { float: true, fullscreen: true }, windows: w })),
   ["hyprctl dispatch hl.dsp.window.close({ window = 'address:0xb1' })"]);
  eq(argvs(U.doItPlan("workspaces", { ticked: {}, workspace: 3 })),
   ["hyprctl dispatch hl.dsp.focus({ workspace = '4' })", "hyprctl dispatch hl.dsp.focus({ workspace = '3' })"]);
  eq(argvs(U.doItPlan("workspaces", { ticked: { switch: true }, workspace: 4, home: 3 })),
   ["hyprctl dispatch hl.dsp.focus({ workspace = '3' })"], "back to where the step began");
  eq(argvs(U.doItPlan("workspaces", { ticked: { switch: true, back: true }, windows: w, workspace: 9 }))[1],
   "hyprctl dispatch hl.dsp.window.move({ workspace = '8' })");
  // Omarchy 4.5 gives each monitor workspaces 1-10: the second's are 11-20.
  eq(argvs(U.doItPlan("workspaces", { ticked: {}, workspace: 12 }))[0],
   "hyprctl dispatch hl.dsp.focus({ workspace = '13' })", "the second monitor's workspace 2");
  eq(argvs(U.doItPlan("workspaces", { ticked: {}, workspace: 19 }))[0],
   "hyprctl dispatch hl.dsp.focus({ workspace = '18' })", "the second monitor's workspace 9 stays in its block");
});

test("do it for me: layouts cycles, minimizes, and comes back", () => {
  const focus = "hyprctl dispatch hl.dsp.focus({ workspace = '7' })";
  const toggle = "omarchy-hyprland-workspace-layout-toggle";
  eq(argvs(U.doItPlan("layouts", { ticked: {}, home: 7, layout: { start: "dwindle", mode: "dwindle" } })), [focus, toggle]);
  eq(argvs(U.doItPlan("layouts", { ticked: { floating: true, minimize: true }, home: 7, layout: { start: "dwindle", mode: "dwindle" } })),
   [focus, toggle, toggle], "scrolling is two presses from tiling");
  eq(argvs(U.doItPlan("layouts", { ticked: { floating: true }, windows: { terminal: "t1" }, home: 7,
                   layout: { start: "dwindle", mode: "floating" } })),
   [focus, "omarchy-hyprland-window-minimize 0xt1",
    "hyprctl dispatch hl.dsp.window.move({ workspace = '7', window = 'address:0xt1' })",
    "hyprctl dispatch hl.dsp.focus({ window = 'address:0xt1' })"], "minimized and brought back, as the dock does");
  eq(U.doItPlan("layouts", { ticked: { floating: true }, windows: {} }), { special: "skip" });
  eq(argvs(U.doItPlan("layouts", { ticked: { scrolling: true, floating: true, minimize: true }, home: 7,
                   layout: { start: "dwindle", mode: "scrolling" } })), [focus, toggle], "back to tiling");
  ok(U.doItPlan("layouts", {}) !== null, "offered before the layout is known");
});

test("do it for me: display", () => {
  eq(argvs(U.doItPlan("display", { ticked: {} })), ["omarchy-hyprland-monitor-scaling up", "omarchy-hyprland-monitor-scaling down"]);
  eq(argvs(U.doItPlan("display", { ticked: { up: true } })), ["omarchy-hyprland-monitor-scaling down"]);
  eq(argvs(U.doItPlan("display", { ticked: { up: true, down: true } })), ["omarchy-toggle-nightlight", "omarchy-toggle-nightlight"]);
});

test("night light: on, then off again", () => {
  ok(!U.nightLightOn("6500"), "Omarchy's off");
  ok(U.nightLightOn("4000"), "Omarchy's on");
  ok(!U.nightLightOn("Couldn't connect to /run/user/1000/hypr/11cbc6_1798_1859/.hyprsunset.sock. (3)"), "not running is off");
  const run = (readings) => {
    let t = null, done = false;
    readings.forEach(r => { t = U.nightLightStep(t, U.nightLightOn(r)); done = done || t.done; });
    return done;
  };
  ok(!run(["6500", "4000"]), "turning it on isn't enough");
  ok(run(["6500", "4000", "6500"]), "on, then off again");
  ok(run(["Couldn't connect", "4000", "6500"]), "from not running");
  ok(run(["4000", "6500", "4000"]), "already on: off, then back on");
  ok(!run(["6500", "6500", "6500"]), "nothing happened");
});

test("scaling up and down", () => {
  eq(U.scaleChange([1.6], [1.75]), "up");
  eq(U.scaleChange([1.75], [1.6]), "down");
  eq(U.scaleChange([1.6], [1.6]), "");
  eq(U.scaleChange(null, [1.6]), "", "the first reading");
  eq(U.scaleChange([1, 2], [1, 1.5]), "down", "the second display");
});

test("do it for me: specials and steps without one", () => {
  eq(U.doItPlan("super-key", {}), { special: "complete" });
  eq(argvs(U.doItPlan("clipboard", {})), ["wl-copy " + U.clipboardSample()], "copies the line");
  eq(argvs(U.doItPlan("clipboard", { ticked: { copy: true } })),
   ["hyprctl dispatch hl.dsp.focus({ window = 'class:^org.omarchy.onboarding-sample$' })",
    "hyprctl dispatch hl.dsp.send_key_state({ mods = 'CTRL SHIFT', key = 'V', state = 'down' })",
    "hyprctl dispatch hl.dsp.send_key_state({ mods = 'CTRL SHIFT', key = 'V', state = 'up' })"],
   "then pastes it in the terminal, as Super + V does there");
  eq(argvs(U.doItPlan("theme", {})), ["omarchy-menu toggle theme"], "opens Omarchy's own picker");
  eq(U.doItPlan("welcome", {}), null);
});

test("the tiling drill reports its own windows", () => {
  const d = D.create("tiling");
  feed(d, OPEN_PAIR);
  eq(d.windows(), { terminal: "t1", browser: "b1", active: "b1" });
});

// ================================================================ login hook

const { execFileSync } = require("child_process");
const os = require("os");
const CLI = path.join(REPO, "bin", "omarchy-onboarding");

function tmpdir() { return fs.mkdtempSync(path.join(os.tmpdir(), "onboarding-test-")); }

function cli(args, env) {
  return execFileSync(CLI, args, { env: Object.assign({}, process.env, { OMARCHY_PATH: REPO }, env || {}), encoding: "utf8" }).trim();
}

function decide(state) {
  const dir = tmpdir(), file = path.join(dir, "state.json");
  if (state !== undefined) fs.writeFileSync(file, typeof state === "string" ? state : E.serialize(state));
  try { return cli(["--state", file, "login", "--decide"]); } finally { fs.rmSync(dir, { recursive: true }); }
}

test("the bash login hook decides like Engine.login", () => {
  const fresh = E.newState(NOW);
  const running = started(ONLINE).done().s;                       // in progress at menu
  const paused = pausedByOldBuild(running);
  const done = (() => { const r = started(ONLINE); r.walk(); return r.s; })();
  const dismissed = E.dismiss(running, NOW);
  [fresh, running, paused, done, dismissed].forEach(s => {
    const l = E.login(s);
    eq(decide(s), l.action + (l.action === "resume" ? " " + l.step : ""), s.status);
  });
  eq(decide(undefined), "start", "no state file");
});

test("the login hook flags a corrupt or newer state", () => {
  eq(decide("{ nope"), "corrupt");
  eq(decide(JSON.stringify({ version: 99, status: "in-progress" })), "corrupt");
});

// ================================================================ recordings

// Recordings made before Omarchy 4.5 have no layouts step.
const BEFORE_LAYOUTS = D.DRILL_STEPS.filter(s => s !== "layouts");

// Runs the drills in flow order, from `from` (a drill step id, default the
// first), moving on as each completes. `drills` is the flow's drills, all of
// them by default. feed(obs) returns what happened:
// [{type: "tick", step, subtask, ticked}] and {type: "complete", step};
// after the last drill, done() is true.
function walker(options, from, drills) {
  drills = drills || D.DRILL_STEPS;
  var start = from ? drills.indexOf(from) : 0;
  if (start < 0) throw new Error("'" + from + "' is not a drill (expected one of: " + drills.join(", ") + ")");
  var w = { index: start, drill: D.create(drills[start], options) };
  w.done = function () { return w.drill === null; };
  w.feed = function (obs) {
    var out = [];
    if (!w.drill) return out;
    w.drill.observe(obs).forEach(function (c) {
      out.push({ type: "tick", step: w.drill.step, subtask: c.subtask, ticked: c.ticked });
    });
    if (w.drill.complete()) {
      out.push({ type: "complete", step: w.drill.step });
      // The tiling drill's windows carry over, as in the overlay.
      if (w.drill.windows) options = Object.assign({}, options, { browser: w.drill.windows().browser });
      w.index++;
      w.drill = w.index < drills.length ? D.create(drills[w.index], options) : null;
    }
    return out;
  };
  return w;
}

function recording(name) {
  return fs.readFileSync(path.join(__dirname, name), "utf8").split("\n")
    .map(l => l.trim()).filter(l => l && !l.startsWith("#")).map(l => JSON.parse(l));
}

function replay(name, from, drills) {
  const w = walker({ defaultBrowser: "chromium" }, from, drills);
  const events = [];
  recording(name).forEach(obs => { events.push(...w.feed(obs)); });
  return { w, events };
}

// From a live walkthrough through the plugin: every drill sub-task ticks, in
// order, with no resets.
test("live walkthrough ticks every drill sub-task", () => {
  const { w, events } = replay("walkthrough-live.jsonl", null, BEFORE_LAYOUTS);
  ok(w.done(), "all drills complete");
  BEFORE_LAYOUTS.forEach(step => {
    MANIFEST.steps.find(s => s.id === step).subtasks.forEach(t => {
      ok(events.some(e => e.type === "tick" && e.step === step && e.subtask === t.id && e.ticked), step + "/" + t.id);
    });
  });
  ok(!events.some(e => e.type === "tick" && !e.ticked), "no resets");
  eq(events.filter(e => e.type === "complete").map(e => e.step), BEFORE_LAYOUTS);
});

// A whole tutorial recorded through the plugin, flow changes included
// ({kind: "flow"} lines from Overlay.change): Back from the menu step and
// forward again, the drills, two skips, and Do them now from the finish
// screen through the skipped steps to completion. The engine is
// driven by the same actions and must land where the plugin did.
test("live walkthrough: Back and Do them now, through to completion", () => {
  const lines = recording("walkthrough-flow.jsonl");
  const r = run(ONLINE).start(); // the welcome page, as the plugin opens
  lines.forEach(l => {
    if (l.kind === "flow") {
      switch (l.action) {
      case "start tutorial": case "done": r.done(); break;
      case "skip": r.skip(); break;
      case "back": r.s = E.back(MANIFEST, r.s, NOW); break;
      case "redo": r.s = E.redoOpen(MANIFEST, r.s, ONLINE, NOW); break;
      default: throw new Error("unexpected flow action " + l.action);
      }
      if (l.current === null) return;
      eq(r.current(), l.current, "after " + l.action);
      eq(r.s.status, l.status, "status after " + l.action);
    }
  });
  // Recorded before the closing card, so the last Finish ended it there.
  eq(r.current(), "card");
  r.done();
  const flow = lines.filter(l => l.kind === "flow").map(l => l.action + ">" + (l.current || "-"));
  ok(flow.includes("back>super-key"), "went back to the Super key step");
  ok(flow.includes("redo>theme"), "Do them now re-entered the first skipped step");
  eq(flow[flow.length - 1], "done>-", "finished");
  eq(r.s.status, "completed");
  const { w } = replay("walkthrough-flow.jsonl");
  ok(w.done(), "every drill completed on the way");
});

test("synthetic walkthrough completes too", () => {
  ok(replay("synthetic-drills.jsonl").w.done());
});

test("a short recording stops at the unfinished drill", () => {
  const { w } = replay("menu-open-only.jsonl");
  ok(!w.done());
  eq(w.drill.step, "menu");
  eq(Object.keys(w.drill.ticked), ["open"]);
});

test("the walker can start later and rejects non-drills", () => {
  eq(walker({}, "shortcuts").drill.step, "shortcuts");
  throws(() => walker({}, "theme"), "'theme' is not a drill");
});

// ================================================================ copy

test("every step and sub-task has its copy", () => {
  const copy = C.steps();
  STEPS_JSON.steps.forEach(step => {
    ok(copy[step.id] && copy[step.id].title, step.id + " has a title");
    (step.subtasks || []).forEach(t => ok(copy[step.id].subtasks[t.id], step.id + "/" + t.id + " has a label"));
    eq((step.remember || []).length, (copy[step.id].remember || []).length, step.id + " remember rows");
    eq(!!step.link, !!copy[step.id].link, step.id + " link");
  });
  eq(Object.keys(copy), STEPS_JSON.steps.map(s => s.id), "no copy for a step that is gone");
});

test("copy goes through the catalog, and localize leaves steps.json alone", () => {
  const before = JSON.stringify(STEPS_JSON);
  const upper = C.localize(STEPS_JSON, (key, english) => english.toUpperCase());
  eq(upper.steps[2].title, "OPEN THE OMARCHY MENU");
  eq(upper.steps[2].subtasks[0].label, "OPEN THE MENU");
  eq(upper.steps[2].subtasks[0].keys, "Super + Space", "key names are not copy");
  eq(JSON.stringify(STEPS_JSON), before);
  const tr = (key, english) => "<" + key + ">";
  eq(U.welcomeChecklist({ online: false }, tr)[0].title, "<onboarding.notConnected>");
  eq(U.agentName("local", tr), "<onboarding.agentLocal>");
  eq(U.agentName("claude", tr), "Claude Code", "product names stay");
});

// The English beside each key in lib/ is what shows when a catalog is
// missing, and what these tests assert, so it must be the catalog's own.
test("the English in lib/ matches the catalog", () => {
  const catalog = JSON.parse(fs.readFileSync(path.join(REPO, "default", "i18n", "en", "shell.json"), "utf8"));
  let seen = 0;
  ["Copy.js", "Ui.js"].forEach(name => {
    const src = fs.readFileSync(path.join(ROOT, "lib", name), "utf8");
    for (const m of src.matchAll(/[^a-zA-Z_.]t\(("onboarding\.[a-zA-Z0-9]+"), ("(?:[^"\\]|\\.)*")\)/g)) {
      eq(JSON.parse(m[2]), catalog[JSON.parse(m[1])], JSON.parse(m[1]));
      seen++;
    }
  });
  ok(seen > 90, "found the lookups (" + seen + ")");
});

// ================================================================

console.log(passed + " passed, " + failed + " failed");
process.exit(failed ? 1 : 0);
