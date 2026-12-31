.pragma library

// Pure helpers for the overlay's view: the welcome checklist, the closing
// card (its facts, pattern and pictures), card placement,
// key caps, Omi's mode and gaze, idle hints, display probes and what
// "Do it for me" runs. Kept out of QML so node can test them.

// After 40 s without progress the key-cap hint grows and Omi nudges; after
// a minute the overlay offers "Do it for me".
var HINT_AFTER_MS = 40000;
var DO_IT_AFTER_MS = 60000;

// Copy comes from the catalog through `tr(key, english)`, which the overlay
// passes as I18n.t; without one (the tests) every line is its English.
function translator(tr) {
  return typeof tr === "function" ? tr : function (key, english) { return english; };
}
function fill(text, a) {
  return String(text).replace("%1", a);
}

// The line the clipboard step prints in a terminal for the user to copy and paste.
function clipboardSample(tr) {
  var t = translator(tr);
  return t("onboarding.clipboardSample", "Omarchy copies and pastes the same way everywhere");
}
// That terminal's app id (window class), so onboarding can close it, and only
// it, once the step is over. It must stay under org.omarchy.: Omarchy tags
// those as terminals (default/hypr/apps/terminals.lua), and Super + C / V only
// copy and paste in a window tagged terminal.
var SAMPLE_APP_ID = "org.omarchy.onboarding-sample";

// The plugin's id, for the calls its own binds and plans make to it.
var PLUGIN_ID = "omarchy.onboarding";

// Steps shown as a centered card that takes the keyboard. Every other step
// is a small card in the corner that leaves the keyboard to Hyprland, so
// Super shortcuts and the panels they open always reach it.
var CENTERED_STEPS = ["welcome", "super-key", "finish", "card"];

// When a step finishes by itself, the card stays this long so Omi's success
// (its morph and the pack's hold, about 2 s) plays on it, with every
// sub-task ticked, before the next.
var CELEBRATE_MS = 2000;

// 0: plain, 1: bigger key caps, 2: also offer "Do it for me".
function hintLevel(idleMs) {
  if (idleMs >= DO_IT_AFTER_MS) return 2;
  if (idleMs >= HINT_AFTER_MS) return 1;
  return 0;
}

// What Omi says in place of the step's own line while the user is stalled
// (as its cheer when a step is done): after 40 s a
// nudge, after a minute the offer to do it, when the step has a "Do it for me".
// "" when there is nothing to say.
function omiHint(stepId, hint, canDoIt, tr) {
  var t = translator(tr);
  if (hint >= 2 && canDoIt) return t("onboarding.hintStuck", "Stuck? I can do it.");
  if (hint >= 1) return stepId === "super-key" ? t("onboarding.hintSuperKey", "Bottom row, right next to Alt.")
                         : t("onboarding.hintTakeYourTime", "No rush. The keys are right here.");
  return "";
}

function isCentered(stepId) {
  return CENTERED_STEPS.indexOf(stepId) >= 0;
}

// Where the corner card sits, out of the way of what each step shows:
//   bottom-right   by default: menus, the keybindings list and the theme
//                  picker open in the middle, panels open from the bar
//   bottom-center  theme: under Omarchy's picker
//   top-left       workspaces: next to the bar's workspace numbers, or
//                  bottom-left when the bar is at the bottom
//   tiling         bottom-right until the terminal is open, bottom-centre
//                  until the browser is, then the right edge, centred
//   right-center   layouts: clear of floating windows, which open in the
//                  middle, and of the dock along the bottom
function coachPlacement(stepId, ticked, barPosition) {
  ticked = ticked || {};
  switch (stepId) {
  case "theme": return "bottom-center";
  case "layouts": return "right-center";
  case "workspaces": return barPosition === "bottom" ? "bottom-left" : "top-left";
  case "tiling":
    if (!ticked.terminal) return "bottom-right";
    if (!ticked.browser) return "bottom-center";
    return "right-center";
  default: return "bottom-right";
  }
}

// "Super + Shift + Return" -> ["Super", "Shift", "Return"]; "Arrows" becomes
// the four arrow keys.
function keyCaps(spec) {
  if (!spec) return [];
  var out = [];
  String(spec).split("+").forEach(function (part) {
    var key = part.trim();
    if (!key) return;
    if (key === "Arrows") out.push("←", "↑", "↓", "→");
    else out.push(key);
  });
  return out;
}

var ARROWS = ["←", "↑", "↓", "→"];

// Key caps with what goes before each: `plus` for keys held together (every
// key of a chord but the first, except between arrow keys, which read as
// one group), or `then` for the next key of a sequence. A spec is chords
// joined by " then ": "← + → then Enter" is the arrows, then Enter, and
// never Enter held with them.
function keyCapItems(spec) {
  var out = [];
  String(spec || "").split(/\s+then\s+/).forEach(function (chord, c) {
    var caps = keyCaps(chord);
    caps.forEach(function (label, i) {
      var arrowRun = i > 0 && ARROWS.indexOf(label) >= 0 && ARROWS.indexOf(caps[i - 1]) >= 0;
      out.push({ label: label, plus: i > 0 && !arrowRun, then: c > 0 && i === 0 });
    });
  });
  return out;
}

// A tutorial button's key as its chip shows it. The corner card never has
// the keyboard, so each of its keys is a Ctrl chord (binds.sh),
// and the chip says the whole chord: "/" alone would be a lie.
function tutorialChord(key) {
  return key ? "Ctrl + " + key : "";
}

// The welcome checklist's rows, from what the overlay knows:
//   {online, ssid, update: "checking"|"available"|"current"|"unknown"|"updating",
//    agent, agentName, version, agentVersion}
// `agent` is the default coding agent's id, "" when none is chosen, and
// null or undefined when there is none to choose (no row then).
// `version` is Omarchy's and `agentVersion` the agent's, "" when not known.
// Each row: {id, done, icon, iconFont, title, version, detail, action, hint, key, keys, clickable}.
// `version` follows the title, muted ("v4.6.0"), on the up-to-date and the
// chosen-agent rows.
// `clickable`: the whole row is its button (the shortcuts row). `action`
// is the button's label, or "" for none, and `key` the plain key that
// presses the button, or the row when it is the button. Icons are Nerd Font glyphs, except
// the update row's Omarchy logo, which is U+E900 in Omarchy's own "omarchy"
// font (the glyph its menu uses for Update › Omarchy).
var ICON_WIFI = "\u{F05A9}";
var ICON_WIFI_OFF = "\u{F05AA}";
var ICON_KEYBOARD = "\u{F030C}";
var ICON_OMARCHY = "\ue900";
var ICON_AGENT = "\u{F06A9}";
// The panels' rows show Omarchy's own binds, so they are learnt here: the
// card doesn't act on them, it sees the panel open and steps aside.
var NETWORK_KEYS = "Super + Ctrl + N";
var AGENTS_KEYS = "Super + Ctrl + X";
function welcomeChecklist(status, tr) {
  var t = translator(tr);
  status = status || {};
  var rows = [];

  if (status.online) {
    rows.push({ id: "wifi", done: true, icon: ICON_WIFI, iconFont: "",
          title: status.ssid ? fill(t("onboarding.connectedTo", "Connected to %1"), status.ssid) : t("onboarding.connected", "Connected to the internet"),
          // The whole row opens the network panel, to change network.
          detail: "", action: "", clickable: true, keys: NETWORK_KEYS });
  } else {
    rows.push({ id: "wifi", done: false, icon: ICON_WIFI_OFF, iconFont: "", title: t("onboarding.notConnected", "Not connected"),
          detail: "", action: t("onboarding.connect", "Connect"), keys: NETWORK_KEYS });
  }

  // The update row only appears once online: offline there is nothing to do.
  if (status.online) {
    var update = status.update || "checking";
    var updateRow = {
      checking: { done: false, title: t("onboarding.updateChecking", "Checking for updates…"), detail: "", action: "" },
      current: { done: true, title: t("onboarding.updateCurrent", "Omarchy is up to date"), detail: "", action: "" },
      available: { done: false, title: t("onboarding.updateAvailable", "An Omarchy update is available"), detail: "", action: "",
            clickable: true, key: "U", keys: "U" },
      updating: { done: false, title: t("onboarding.updateRunning", "Updating in the terminal…"),
            detail: t("onboarding.updateRunningDetail", "This updates by itself when it finishes."), action: "" },
      unknown: { done: false, title: t("onboarding.updateUnknown", "Couldn't check for updates"), detail: "", action: "",
           clickable: true, hint: t("onboarding.tryAgain", "Try again"), key: "U", keys: "U" }
    }[update] || { done: false, title: t("onboarding.updates", "Updates"), detail: "", action: "" };
    updateRow.id = "update";
    if (update === "current") updateRow.version = versionLabel(status.version);
    updateRow.icon = ICON_OMARCHY;
    updateRow.iconFont = "omarchy";
    // An update on offer, or a check to try again, is its own button,
    // like the agent and shortcuts rows: just its key, with a word
    // before it (`hint`) when the title doesn't say what the key does.
    rows.push(updateRow);
  }

  // The coding agent. Omarchy ships none as the default, and setting one
  // up signs in or installs, so the offer waits for the machine to be online. One
  // already chosen shows either way.
  if (status.agent) {
    rows.push({ id: "agent", done: true, icon: ICON_AGENT, iconFont: "",
          title: fill(t("onboarding.agentIs", "Your coding agent is %1"), status.agentName || status.agent),
          version: versionLabel(status.agentVersion),
          // Another one is a pick in the same Agents panel, which
          // signs in or installs like the first: the whole row
          // opens it, as when none is chosen.
          detail: "", action: "", clickable: !!status.online, keys: status.online ? AGENTS_KEYS : "" });
  } else if (status.agent === "" && status.online) {
    // Like the shortcuts row: no button, the whole row opens the Agents
    // panel.
    rows.push({ id: "agent", done: false, icon: ICON_AGENT, iconFont: "", title: t("onboarding.agentPick", "Pick your coding agent"),
          detail: "", action: "", clickable: true, keys: AGENTS_KEYS });
  }

  rows.push({ id: "keys", done: false, icon: ICON_KEYBOARD, iconFont: "", title: t("onboarding.seeShortcuts", "See keyboard shortcuts"),
        detail: "", action: "", clickable: true, keys: "Super + K" });
  return rows;
}

// A version as a row shows it: "v4.6.0", or as it is when it doesn't start
// with a number ("dev (abc1234)").
function versionLabel(version) {
  version = String(version || "").trim();
  return /^[0-9]/.test(version) ? "v" + version : version;
}

// What Omi shows on the welcome page, from the same status as the checklist:
//   {online, update: "checking"|"available"|"current"|"unknown"|"updating", agent}
// Offline is plain idle: the Wi-Fi row already says so.
function welcomeOmi(status) {
  status = status || {};
  if (!status.online) return "idle";
  switch (status.update || "checking") {
  case "checking": return "thinking";
  case "updating": return "updating";
  case "unknown": return "confused";
  default: return "idle";
  }
}

// The reaction, if any, when the welcome status changes from `before` to
// `after`: success when the machine comes online, an update finishes or an
// agent is chosen.
// Nothing for a check that just lands: that happens at every start.
function welcomeOmiReaction(before, after) {
  before = before || {};
  after = after || {};
  if (!before.online && after.online) return "success";
  if (before.update === "updating" && after.update !== "updating" && after.update !== "unknown") return "success";
  if (before.agent === "" && after.agent) return "success";
  return "";
}

// The stepped-aside card (ui/AwayCard.qml): its title, what Omi says and a
// small line under the title. `away` is what onboarding stepped aside for; the
// rest is for "agent", whose Agents panel is open, or an agent is being set
// up, or it is set.
//   {away, agent, agentName, menuOpen, busy}
function awayCard(ctx, tr) {
  var t = translator(tr);
  ctx = ctx || {};
  switch (ctx.away) {
  case "wifi": return { title: t("onboarding.awayWifiTitle", "Wi-Fi"), says: t("onboarding.awayWifiSays", "Pick your network in the panel."),
              note: t("onboarding.awayWifiNote", "I'll be back once you're online.") };
  case "update": return { title: t("onboarding.awayUpdateTitle", "Updating Omarchy"), says: t("onboarding.awayUpdateSays", "It's updating in the terminal."),
              note: t("onboarding.awayUpdateNote", "I'll be back when it's done.") };
  case "keys": return { title: t("onboarding.awayKeysTitle", "Every shortcut"), says: t("onboarding.awayKeysSays", "You can search this list."),
              note: t("onboarding.awayCloseNote", "Close it and I'll be back.") };
  case "menu": return { title: t("onboarding.awayMenuTitle", "The Omarchy menu"), says: t("onboarding.awayMenuSays", "Have a look around."),
              note: t("onboarding.awayCloseNote", "Close it and I'll be back.") };
  case "panel": return { title: t("onboarding.awayPanelTitle", "Taking a look"), says: t("onboarding.awayPanelSays", "Take your time."),
              note: t("onboarding.awayPanelNote", "Close the panel and I'll be back.") };
  case "manual": return { title: t("onboarding.awayManualTitle", "The manual"), says: t("onboarding.awayManualSays", "Have a read. I'll wait here."),
              note: t("onboarding.awayManualNote", "It's in the menu under Learn too.") };
  case "agent": break;
  default: return { title: "", says: "", note: "" };
  }
  var title = t("onboarding.awayAgentTitle", "Your coding agent");
  var name = ctx.agentName || ctx.agent || "";
  if (ctx.menuOpen) return { title: title, note: t("onboarding.awayAgentPanelNote", "The Agents panel is always here: Super + Ctrl + X."),
                 says: ctx.agent ? t("onboarding.awayAgentPick", "Pick the agent you'd like.") : t("onboarding.awayAgentAdd", "Add the agent you'd like.") };
  if (ctx.busy) return { title: title, says: t("onboarding.awayAgentBusy", "Setting it up."),
               note: name ? fill(t("onboarding.awayAgentBusyNote", "%1 is on its way. I'll be back when it's done."), name)
                     : t("onboarding.awayAgentBusyUnnamed", "Your agent is on its way. I'll be back when it's done.") };
  if (name) return { title: title, says: t("onboarding.awayAgentSet", "All set."), note: fill(t("onboarding.awayAgentSetNote", "%1 is your agent now."), name) };
  return { title: title, says: t("onboarding.awayAgentAdd", "Add the agent you'd like."), note: t("onboarding.awayPanelNote", "Close the panel and I'll be back.") };
}

// The agents' names, as omarchy-default-agent has them (product names, the
// same in every language); the id for one it doesn't know.
var AGENT_NAMES = {
  pi: "Pi", omp: "Oh My Pi", opencode: "OpenCode", ori: "Ori", claude: "Claude Code",
  codex: "Codex", crush: "Crush", grok: "Grok", openclaw: "OpenClaw", agy: "Antigravity", hermes: "Hermes",
  copilot: "GitHub Copilot", muse: "Muse Code", "cursor-agent": "Cursor CLI", kimi: "Kimi", qwen: "Qwen Code",
  dsh: "DeepSeek Harness", mcode: "MiniMax Code", freebuff: "Freebuff", kilo: "Kilo", devin: "Devin CLI",
  amp: "Amp"
};
function agentName(id, tr) {
  var t = translator(tr);
  if (id === "local") return t("onboarding.agentLocal", "a local model");
  return id ? AGENT_NAMES[id] || String(id) : "";
}

// What Omi shows on the other cards. Each tutorial step has a mode Omi holds
// while it's open; dialogs, the stepped-aside card, a stall and "Do it for me"
// override it. Ticks play a short success on top (Onboarding.omiReact).
//   ctx: {stepId, hint, doingIt, pausing, confirm, error, away}
var STEP_OMI = {
  "super-key": "listening",
  tiling: "tiling",
  clipboard: "typing",
  theme: "excited",
  finish: "party",
  card: "party"
};
var AWAY_OMI = { wifi: "sleeping", update: "updating", keys: "peek", menu: "peek", panel: "peek", agent: "peek", manual: "peek" };
function cardOmi(ctx) {
  ctx = ctx || {};
  if (ctx.error) return "error";
  // Every confirmation is for something that may ask for a password.
  if (ctx.confirm) return "sudo";
  if (ctx.pausing) return "sleeping";
  if (ctx.away) return AWAY_OMI[ctx.away] || "idle";
  if (ctx.doingIt) return "working";
  // On the last two there is nothing to be stuck on.
  if (ctx.hint >= 2 && ctx.stepId !== "finish" && ctx.stepId !== "card") return "confused";
  return STEP_OMI[ctx.stepId] || "idle";
}

// Where Omi looks from a card, [x, y] each -1..1 (Omi's gaze): toward what
// the step is about, from where the card sits. The pack keeps the eyes
// inside the logo, so a full look is always safe. The tiling card's mode
// has no eyes, so it has no look. After 40 s without progress (hint 1) Omi
// looks at the key caps instead: below on the Super key card, below and to
// the right of Omi on every other.
var UP_LEFT = [-1, -1];
function cardOmiLook(stepId, placement, ticked, hint) {
  ticked = ticked || {};
  if (hint === 1) return stepId === "super-key" ? [0, 1] : [1, 1];
  switch (stepId) {
  case "super-key": return [0, 1];             // the key caps below
  case "menu": return UP_LEFT;                 // the menu, mid-screen
  case "layouts": return [-1, 0];              // the windows, from the right edge
  case "window-controls": return UP_LEFT;      // the windows
  case "workspaces": return /^bottom/.test(placement) ? [0, 1] : [0, -1]; // the bar
  case "clipboard": return ticked.copy ? UP_LEFT : [0, 1]; // the line, then the terminal
  case "shortcuts": return UP_LEFT;            // the list, mid-screen
  case "theme": return [0, -1];                // the picker above the card
  default: return [0, 0];
  }
}

// The size to give an Omi item so it draws even (Meet Omi: "Drawing Omi
// crisp"): the next width up whose device pixels are a multiple of 22, so it
// is never smaller than asked, at any scale.
function evenOmiSize(px, dpr) {
  dpr = dpr || 1;
  return Math.ceil(px * dpr / 22 - 1e-6) * 22 / dpr;
}

// What Omi says on a card: its step's `omi` lines in steps.json, by moment
// (Engine.OMI_KEYS: "ask" on arrival). "" when it has none.
function omiLine(step, moment) {
  return step && step.omi && step.omi[moment] ? step.omi[moment] : "";
}

// A name on one line, or `fallback` when there is none.
function shownName(name, fallback) {
  var clean = String(name || "").replace(/[\u0000-\u001f\u007f-\u009f\u2028\u2029\u202a-\u202e\u2066-\u2069]+/g, " ").trim();
  return clean || fallback;
}

// How light a colour {r, g, b}, each 0 to 1, looks, and how far apart two are:
// WCAG's relative luminance and contrast ratio.
function luminance(c) {
  var f = function (v) { return v <= 0.03928 ? v / 12.92 : Math.pow((v + 0.055) / 1.055, 2.4); };
  return 0.2126 * f(c.r) + 0.7152 * f(c.g) + 0.0722 * f(c.b);
}
function contrast(a, b) {
  var x = luminance(a) + 0.05, y = luminance(b) + 0.05;
  return x > y ? x / y : y / x;
}

// The least an accent has to stand out from the background for Omi's thin
// lines to read. Most themes' do; the rest get theirs lifted (legible).
var CLEAR = 4;

// The accent, only as much lighter (on a dark background) or darker (on a
// light one) as it takes to stand out from it, in its own hue. Untouched when
// it already does.
function legible(accent, background) {
  var c = { r: accent.r, g: accent.g, b: accent.b };
  var to = luminance(background) < 0.18 ? 1 : 0, max = Math.max(c.r, c.g, c.b), min = Math.min(c.r, c.g, c.b);
  var light = (max + min) / 2, spread = max - min;
  // The same hue and saturation at another lightness (HSL).
  var at = function (l) {
    var full = 1 - Math.abs(2 * light - 1), sat = full > 0 ? spread / full : 0;
    var chroma = sat * (1 - Math.abs(2 * l - 1)), low = l - chroma / 2;
    var part = function (v) { return low + (spread > 0 ? (v - min) / spread * chroma : 0); };
    return { r: part(accent.r), g: part(accent.g), b: part(accent.b) };
  };
  for (var i = 1; i <= 100 && contrast(c, background) < CLEAR; i++) c = at(light + (to - light) * i / 100);
  return c;
}

// Black or white, whichever reads better on a colour {r, g, b}, each 0 to 1.
function onColor(c) {
  var light = luminance(c);
  return (light + 0.05) / 0.055 > 1.05 / (light + 0.05) ? "#0c0c0e" : "#ffffff";
}

// One display as the display step shows it. Alone, a display needs no name
// or resolution: "Built-in display, 160% scale". With more than one, each is
// told apart: "Built-in display · 3840×2160 · 160%", "DP-1 · 2560×1440 · 100%".
function monitorLine(m, count, tr) {
  var t = translator(tr);
  var builtIn = /^(eDP|LVDS|DSI)/i.test(m.name || "");
  var scale = Math.round(m.scale * 100) + "%";
  if (count <= 1) return fill(builtIn ? t("onboarding.displayBuiltInScale", "Built-in display, %1 scale") : t("onboarding.displayScale", "Display, %1 scale"), scale);
  return (builtIn ? t("onboarding.displayBuiltIn", "Built-in display") : m.name) + " · " + m.width + "×" + m.height + " · " + scale;
}

function hypr(expr) {
  return ["hyprctl", "dispatch", expr];
}

function focusWindow(addr) {
  return hypr("hl.dsp.focus({ window = 'address:0x" + addr + "' })");
}

// "up" or "down" when a display's scale changed between two readings of
// `hyprctl -j monitors` scales ([number]), else "". The first display that
// changed decides.
function scaleChange(before, after) {
  if (!before || !after) return "";
  for (var i = 0; i < Math.min(before.length, after.length); i++) {
    if (after[i] > before[i]) return "up";
    if (after[i] < before[i]) return "down";
  }
  return "";
}

// Whether `hyprctl hyprsunset temperature` output means the night light is
// on: below 6000 K, as omarchy-toggle-nightlight decides. "Couldn't connect"
// (hyprsunset not running) is off; it names the socket's path, whose digits
// are not a temperature, so only a reading that is a number counts.
function nightLightOn(text) {
  var m = String(text || "").match(/^\s*([0-9]+)\s*$/);
  return !!m && Number(m[1]) < 6000;
}

// The night light sub-task: done once the light has changed and come back to
// how it was when the step began (on then off, or off then on), so the
// screen is left as the user had it.
//   track: {start: bool|null, changed: bool}; returns the new track and done.
function nightLightStep(track, on) {
  track = track || { start: null, changed: false };
  if (track.start === null) return { start: on, changed: false, done: false };
  var changed = track.changed || on !== track.start;
  return { start: track.start, changed: changed, done: changed && on === track.start };
}

// What "Do it for me" does for a step, given its drill's state:
//   {run: [{argv, wait}]}  commands to run in order, waiting `wait` ms after each
//   {special: "complete" | "skip"}
// It only ever acts on the drill's own windows; when it doesn't know them it
// skips rather than touch the user's other windows.
//
// ctx: {ticked: {subtask: true}, windows: {terminal, browser, active},
//       workspace: number (the focused one), home: number (where the step began),
//       layout: {start, mode} (the layouts drill's, Drills.layoutsDrill)}
function doItPlan(stepId, ctx) {
  ctx = ctx || {};
  var ticked = ctx.ticked || {};
  var w = ctx.windows || {};
  var run = function (list) { return { run: list }; };
  var step = function (argv, wait) { return { argv: argv, wait: wait || 0 }; };

  switch (stepId) {
  case "super-key":
    return { special: "complete" };
  case "theme":
    // What Super + Ctrl + Shift + Space runs: Omarchy's own theme picker.
    return run([step(["omarchy-menu", "toggle", "theme"])]);
  case "display":
    if (!ticked.up)
      return run([step(["omarchy-hyprland-monitor-scaling", "up"], 1800), step(["omarchy-hyprland-monitor-scaling", "down"])]);
    if (!ticked.down) return run([step(["omarchy-hyprland-monitor-scaling", "down"])]);
    return run([step(["omarchy-toggle-nightlight"], 2500), step(["omarchy-toggle-nightlight"])]);
  case "clipboard":
    // Copy the line, then paste it into the terminal as Super + V would
    // there: Ctrl + Shift + V to the focused surface.
    if (!ticked.copy) return run([step(["wl-copy", ctx.sample || clipboardSample()])]);
    var key = function (state) {
      return hypr("hl.dsp.send_key_state({ mods = 'CTRL SHIFT', key = 'V', state = '" + state + "' })");
    };
    return run([step(hypr("hl.dsp.focus({ window = 'class:^" + SAMPLE_APP_ID + "$' })"), 400),
          step(key("down"), 60), step(key("up"))]);
  case "menu":
    if (!ticked.open) return run([step(["omarchy-menu", "toggle"], 1500), step(["omarchy-menu", "toggle"])]);
    return run([step(["omarchy-menu", "toggle"])]);
  case "shortcuts":
    // The list is the menu's layer, so the menu's toggle closes it.
    // The list is known by its key (Onboarding.pressed), so say it was
    // pressed, then open the list as Super + K does.
    if (!ticked.open)
      return run([step(["omarchy-shell", "-q", "shell", "call", PLUGIN_ID, "pressed", "keybindings"], 50),
            step(["omarchy-menu-keybindings"], 2000), step(["omarchy-menu", "toggle"])]);
    return run([step(["omarchy-menu", "toggle"])]);
  case "layouts":
    return layoutsPlan(ticked, w, Number(ctx.home) || 1, ctx.layout || {});
  case "tiling":
    if (!ticked.terminal) return run([step(["omarchy-launch-terminal"])]);
    if (!ticked.browser) return run([step(["omarchy-launch-browser"])]);
    if (!w.terminal || !w.browser) return { special: "skip" };
    if (!ticked.split) return run([step(focusWindow(w.terminal), 300), step(hypr('hl.dsp.layout("togglesplit")'))]);
    return run([step(focusWindow(w.active === w.terminal ? w.browser : w.terminal))]);
  case "window-controls":
    // Float and full screen on the terminal; close the browser last.
    if (!ticked.float || !ticked.fullscreen) {
      if (!w.terminal) return { special: "skip" };
      var action = !ticked.float ? "hl.dsp.window.float({ action = 'toggle' })"
                   : "hl.dsp.window.fullscreen({ mode = 'fullscreen' })";
      return run([step(focusWindow(w.terminal), 300), step(hypr(action), 700), step(hypr(action))]);
    }
    if (!w.browser) return { special: "skip" };
    return run([step(hypr("hl.dsp.window.close({ window = 'address:0x" + w.browser + "' })"))]);
  case "workspaces":
    // Each monitor has its own workspaces 1-10, numbered 11-20 on the
    // second and so on, so the neighbour stays within the block.
    var here = Number(ctx.home) || Number(ctx.workspace) || 1;
    var there = (here - 1) % 10 >= 8 ? here - 1 : here + 1;
    if (!ticked.switch)
      return run([step(hypr("hl.dsp.focus({ workspace = '" + there + "' })"), 900),
            step(hypr("hl.dsp.focus({ workspace = '" + here + "' })"))]);
    if (!ticked.back) return run([step(hypr("hl.dsp.focus({ workspace = '" + here + "' })"))]);
    if (!w.terminal) return { special: "skip" };
    return run([step(focusWindow(w.terminal), 300), step(hypr("hl.dsp.window.move({ workspace = '" + there + "' })"))]);
  default:
    return null;
  }
}

// A step's sub-tasks as the card lists them: the layouts step asks for no
// minimize when the dock is off (`dock` is `omarchy dock visibility`), since
// Super + M does nothing then.
function stepSubtasks(step, dock) {
  var list = step && step.subtasks ? step.subtasks : [];
  if (!step || step.id !== "layouts" || dock !== "off") return list;
  return list.filter(function (t) { return t.id !== "minimize"; });
}

// The order Super + L cycles a workspace's layout through
// (omarchy-hyprland-workspace-layout-toggle).
var LAYOUTS = ["dwindle", "floating", "scrolling"];

// The layouts step's "Do it for me": what Super + L, Super + M and a click in
// the dock do, on the workspace the step began on. `layout` is where it began
// and where it is now; unknown counts as tiling, the default.
function layoutsPlan(ticked, w, home, layout) {
  var mode = layout.mode || "dwindle";
  var step = function (argv, wait) { return { argv: argv, wait: wait || 0 }; };
  // Super + L until the workspace is in `to`, from wherever it is.
  var cycleTo = function (to) {
    var presses = (LAYOUTS.indexOf(to) - LAYOUTS.indexOf(mode) + LAYOUTS.length) % LAYOUTS.length;
    var out = [step(hypr("hl.dsp.focus({ workspace = '" + home + "' })"), 300)];
    for (var i = 0; i < presses; i++) out.push(step(["omarchy-hyprland-workspace-layout-toggle"], 1200));
    return out;
  };
  if (!ticked.floating) return { run: cycleTo("floating") };
  if (!ticked.minimize && layout.dock !== false) {
    if (!w.terminal) return { special: "skip" };
    return { run: cycleTo("floating").concat([
      step(["omarchy-hyprland-window-minimize", "0x" + w.terminal], 1500),
      step(hypr("hl.dsp.window.move({ workspace = '" + home + "', window = 'address:0x" + w.terminal + "' })"), 300),
      step(focusWindow(w.terminal))]) };
  }
  if (!ticked.scrolling) return { run: cycleTo("scrolling") };
  return { run: cycleTo(layout.start || "dwindle") };
}

// ---------------------------------------------------------------- the card
//
// The closing card (ui/CardFace.qml) is laid out on a grid of square cells: a
// mirrored pattern on the left, and on the accent beside it the wordmark, the
// name and the facts. Everything here is in cells, so the one on screen and
// the picture that is saved are the same card.
//
// Three levels of type: the name, large; the facts, all one size, far smaller
// and lighter; the wordmark, small, as the maker's mark. The same margin all
// around, `x - split`, and everything starts on it.
var CARD = {
  w: 31, h: 19, split: 13, x: 14.5, room: 15, advance: 0.56,
  mark: 5.6,
  // The name: its largest size, from one line to the next, and where its
  // baseline is in its line box.
  name: 3.8, leading: 0.92, baseline: 0.86,
  // The facts: their size at most and at least, how far apart, the middle
  // of the last one, and the room from there up to the name.
  fact: 0.8, small: 0.64, step: 1.3, last: 17.15, gap: 2.05
};
var NAME_MAX = 28;

// How wide some text is in letters. Chinese, Japanese and Korean ones, and
// emoji, take more.
function columns(text) {
  var n = 0;
  Array.from(text).forEach(function (c) { n += c > "\u2e7f" ? 1.72 : 1; });
  return n;
}

// The name as the card sets it, in capitals. Letter for letter, so the caret
// stays in its place: one whose capital is two letters is left as it is.
function capitals(name) {
  return String(name).split("").map(function (c) {
    var up = c.toUpperCase();
    return up.length === 1 ? up : c;
  }).join("");
}

// The name on the card as big as fits, on one line or two:
//   {size, lines: [{text, from, y}]}   `from` is where the line starts in the
// name, for the caret, and `y` the top of its line box, `size` high.
function fitName(name, facts) {
  var text = String(name), longest = Math.max(1, columns(text));
  for (var i = 1; i < text.length - 1; i++)
    if (text[i] === " ") longest = Math.min(longest, Math.max(columns(text.slice(0, i)), columns(text.slice(i + 1))));
  var size = Math.min(CARD.name, CARD.room / (CARD.advance * longest));
  var fits = CARD.room / (CARD.advance * size) + 0.01;
  // Broken where the lines are most even.
  var at = -1, best = Infinity;
  if (columns(text) > fits)
    for (i = 1; i < text.length - 1; i++) {
      if (text[i] !== " ") continue;
      var wide = Math.max(columns(text.slice(0, i)), columns(text.slice(i + 1)));
      if (wide < best) { best = wide; at = i; }
    }
  var lines = at < 0 ? [{ text: text, from: 0 }] : [{ text: text.slice(0, at), from: 0 }, { text: text.slice(at + 1), from: at + 1 }];
  var base = CARD.last - (Math.max(1, facts) - 1) * CARD.step - CARD.gap;
  lines.forEach(function (line, n) { line.y = base - (CARD.baseline + (lines.length - 1 - n) * CARD.leading) * size; });
  return { size: size, lines: lines };
}

// The card's pattern: 19 rows of 13 cells, mirrored, each an index into the
// colours (0 the accent, n the theme's color<n>), or -1 for none. The same
// name, seed and colours always make the same one. One that is nearly all one
// colour, or nearly empty or full, is passed over for the next.
function pattern(name, seed, colors) {
  var key = name + "/" + seed, h = 2166136261;
  for (var i = 0; i < key.length; i++) h = Math.imul(h ^ key.charCodeAt(i), 16777619) >>> 0;
  var rnd = function () {
    h = (h + 0x6D2B79F5) >>> 0;
    var z = Math.imul(h ^ h >>> 15, 1 | h);
    z = z + Math.imul(z ^ z >>> 7, 61 | z) ^ z;
    return ((z ^ z >>> 14) >>> 0) / 4294967296;
  };
  var choice = distinctColors(colors), out;
  for (var tries = 0; tries < 60; tries++) {
    out = drawPattern(rnd, choice);
    if (lively(out, Math.min(2, choice.length))) break;
  }
  return out;
}
function drawPattern(rnd, choice) {
  // Which three of the theme's.
  var order = choice.slice(), i;
  for (i = order.length - 1; i > 0; i--) {
    var j = Math.floor(rnd() * (i + 1)), t = order[i];
    order[i] = order[j];
    order[j] = t;
  }
  var inks = [0].concat(order.slice(0, 3)), half = (CARD.split + 1) / 2, out = [];
  for (var y = 0; y < CARD.h; y++) {
    for (var x = 0; x < half; x++) {
      var up = y ? out[(y - 1) * CARD.split + x] : -1, left = x ? out[y * CARD.split + x - 1] : -1;
      var v = rnd() < 0.62 ? (rnd() < 0.55 ? up : left) : rnd() < 0.6 ? inks[Math.floor(rnd() * rnd() * inks.length)] : -1;
      out[y * CARD.split + x] = out[y * CARD.split + CARD.split - 1 - x] = v;
    }
  }
  return out;
}
// Enough of the accent and of `more` other colours, and enough left open.
function lively(cells, more) {
  var count = {}, all = cells.length;
  cells.forEach(function (c) { count[c] = (count[c] || 0) + 1; });
  var others = Object.keys(count).filter(function (c) { return c > 0 && count[c] >= 0.05 * all; }).length;
  return others >= more && count[0] >= 0.12 * all && count[-1] >= 0.25 * all && count[-1] <= 0.6 * all;
}
// Which of the theme's six colours can be told from its accent, its background
// and each other: many themes use one of them as the accent.
function distinctColors(colors) {
  colors = colors || {};
  var rgb = function (hex) {
    return [1, 3, 5].map(function (i) { return parseInt(String(hex).slice(i, i + 2), 16); });
  };
  var seen = [colors.accent, colors.background].filter(Boolean).map(rgb);
  return [1, 2, 3, 4, 5, 6].filter(function (n) {
    if (!colors["color" + n]) return false;
    var c = rgb(colors["color" + n]);
    var alike = seen.some(function (s) {
      return Math.abs(s[0] - c[0]) + Math.abs(s[1] - c[1]) + Math.abs(s[2] - c[2]) < 60;
    });
    if (!alike) seen.push(c);
    return !alike;
  });
}

// What card.sh read, or null: {name, since (seconds),
// machine: {model, product, chassis}, theme, colors: {background, accent, color1..6}}.
function parseCard(text) {
  try {
    var c = JSON.parse(text);
    return c && typeof c === "object" ? c : null;
  } catch (e) {
    return null;
  }
}

// Whether to draw it as a laptop: the firmware's kind of case.
function isLaptop(m) {
  return !!m && [8, 9, 10, 14, 30, 31, 32].indexOf(Number(m.chassis)) >= 0 && !/^i?mac(?!book)/i.test(m.product || "");
}

// The card's lines, only the ones that are known: [{icon, text}]. `day` is the
// first day, written out.
function cardFacts(card, agent, day) {
  if (!card) return [];
  return [
    { icon: "calendar", text: shownName(day, "") },
    { icon: isLaptop(card.machine) ? "laptop" : "display", text: shownName(card.machine && card.machine.model, "") },
    { icon: "theme", text: shownName(card.theme, "") },
    { icon: "agent", text: shownName(agent, "") }
  ].filter(function (f) { return f.text !== ""; });
}
// How big the facts are, in cells: all the same, so a long one makes them all
// smaller, down to CARD.small, where it is cut off instead.
var FACT_X = 1.5;
function factSize(facts) {
  var longest = Math.max.apply(null, [1].concat((facts || []).map(function (f) { return columns(f.text); })));
  return Math.max(CARD.small, Math.min(CARD.fact, (CARD.room - FACT_X) / (0.6 * longest)));
}

// The icons, drawn in the card's own pixels: 11 by 9.
var PIXELS = {
  calendar: "..#.....#..|###########|#.#.....#.#|###########|#.........#|#.##.##.#.#|#.........#|#.##.##...#|###########",
  laptop: "...........|.#########.|.#.......#.|.#.......#.|.#.......#.|.#.......#.|.#########.|...........|###########",
  display: "###########|#.........#|#.........#|#.........#|#.........#|#.........#|###########|.....#.....|...#####...",
  theme: "#####.#####|#####.#...#|#####.#...#|#####.#####|...........|#####.#####|#...#.#####|#...#.#####|#####.#####",
  agent: ".....#.....|..#######..|..#.....#..|#.#.#.#.#.#|#.#.#.#.#.#|..#.....#..|..#.###.#..|..#.....#..|..#######..",
  shuffle: "...#####..#|..#.....#.#|.#.......##|.#.....####|.#.........|.#.......#.|.#.......#.|..#.....#..|...#####...",
  save: ".....#.....|.....#.....|..#..#..#..|...#.#.#...|....###....|.....#.....|...........|.#.......#.|.#########."
};
function iconRuns(name) { return pixelRuns((PIXELS[name] || "").split("|")); }
// Rows of # as [x, y, width] runs, so they take few rectangles.
function pixelRuns(rows) {
  var out = [];
  rows.forEach(function (row, y) {
    (row.match(/#+|\.+/g) || []).reduce(function (x, run) {
      if (run[0] === "#") out.push([x, y, run.length]);
      return x + run.length;
    }, 0);
  });
  return out;
}

// The pictures of the card, in pixels: each is `w` by `h` with the card in the
// middle, `cell` pixels to a cell. The first, the default, is the card alone.
var SHOTS = [
  { id: "card", w: 31 * 54, h: 19 * 54, cell: 54 },
  { id: "wide", w: 1920, h: 1080, cell: 40 },
  { id: "square", w: 1080, h: 1080, cell: 31 }
];

// What a picture is called, on its button and as a line of its own.
function shotWords(id, tr) {
  var t = translator(tr);
  switch (id) {
  case "wide": return { label: t("onboarding.shotWide", "Wide"), note: t("onboarding.shotWideNote", "Wide.") };
  case "square": return { label: t("onboarding.shotSquare", "Square"), note: t("onboarding.shotSquareNote", "Square.") };
  default: return { label: t("onboarding.shotCard", "Just the card"), note: t("onboarding.shotCardNote", "Just the card.") };
  }
}

// The saved picture's name: letters and digits of any script.
function shotName(name) {
  var slug = String(name).toLowerCase().replace(/[\s\u0000-\u002f\u003a-\u0040\u005b-\u0060\u007b-\u00bf\u2000-\u206f]+/g, "-").replace(/^-+|-+$/g, "");
  return "omarchy-card" + (slug ? "-" + slug : "") + ".png";
}

// The card's cell in pixels on a screen `width` wide with `room` free between
// the bar and the panel below the card. `scale` is the shell's size for text. The tallest
// picture, the square one, has to fit around it.
function cardCell(width, room, scale, dpr) {
  var wide = Math.min(Math.max(496 * scale, 0.3 * width), 720 * scale);
  var cell = Math.min(wide / CARD.w, room / 36, 0.9 * width / 48);
  return Math.max(1, Math.floor(cell * dpr)) / dpr;
}
