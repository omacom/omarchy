#!/bin/bash

# Verify deferred menu open work: guard script caching, nice -n 10 batch
# execution, reveal/fallback timer scheduling, run-once semantics, and
# cancellation when the menu closes before the timer fires.

set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
MENU_QML="$ROOT/shell/plugins/menu/Menu.qml"

command -v node >/dev/null 2>&1 || { echo "SKIP: node not available"; exit 0; }

node - "$MENU_QML" <<'EOF'
const fs = require("fs");
const assert = require("assert");

const src = fs.readFileSync(process.argv[2], "utf8");

function extractFunction(name) {
  const marker = `function ${name}(`;
  const start = src.indexOf(marker);
  assert(start !== -1, `missing ${marker}`);
  const braceStart = src.indexOf("{", start);
  let depth = 0;
  for (let i = braceStart; i < src.length; i++) {
    if (src[i] === "{") depth++;
    else if (src[i] === "}") {
      depth--;
      if (depth === 0) return src.slice(start, i + 1);
    }
  }
  throw new Error(`unclosed function ${name}`);
}

// 1. Static contract checks on Menu.qml
assert(
  src.includes('guardProc.command = ["nice", "-n", "10", "bash", "-lc", script]'),
  "guard batch must run under nice -n 10"
);
const openBody = extractFunction("openExistingMenu");
assert(openBody.includes("root.scheduleOpenWork()"), "openExistingMenu must call scheduleOpenWork()");
assert(!openBody.includes("root.evaluateGuards()"), "openExistingMenu must not call evaluateGuards() synchronously");
assert(!openBody.includes("refreshIcons()"), "openExistingMenu must not call refreshIcons() synchronously");
assert(
  src.includes("onContentRevealedChanged: if (contentRevealed && root.openWorkPending) openWorkTimer.start()"),
  "panel must start openWorkTimer on contentRevealed"
);
assert(src.includes("openWorkPending = false"), "closing menu must clear openWorkPending");
assert(src.includes("openWorkTimer.stop()"), "closing menu must stop openWorkTimer");
assert(src.includes("openWorkFallbackTimer.stop()"), "closing menu must stop openWorkFallbackTimer");

// 2. Runtime simulation of guardScriptForItems cache
let scriptCalls = 0;
const MenuModel = {
  guardScript(items) {
    scriptCalls++;
    return `script:${items.id}`;
  },
};
const root = {
  cachedGuardItems: null,
  cachedGuardScript: "",
  items: { id: "v1" },
  openWorkPending: false,
  opened: false,
  guardsRan: 0,
  iconsRefreshed: 0,
  evaluateGuards() { this.guardsRan++; },
  appLibrary: { refreshIcons() { root.iconsRefreshed++; } },
};
const guardScriptForItems = new Function("root", "MenuModel", `return (${extractFunction("guardScriptForItems")})();`);
assert.strictEqual(guardScriptForItems(root, MenuModel), "script:v1");
assert.strictEqual(guardScriptForItems(root, MenuModel), "script:v1");
assert.strictEqual(scriptCalls, 1, "same items object must reuse cached guard script");
root.items = { id: "v2" };
assert.strictEqual(guardScriptForItems(root, MenuModel), "script:v2");
assert.strictEqual(scriptCalls, 2, "new items object must rebuild guard script");

// 3. Runtime simulation of scheduleOpenWork / runDeferredOpenWork
function makeTimer() {
  return {
    running: false,
    start() { this.running = true; },
    restart() { this.running = true; },
    stop() { this.running = false; },
  };
}
const openWorkTimer = makeTimer();
const openWorkFallbackTimer = makeTimer();
const panel = { contentRevealed: false };

const scheduleOpenWork = new Function(
  "root", "openWorkTimer", "openWorkFallbackTimer", "panel",
  `return (${extractFunction("scheduleOpenWork")})();`
);
const runDeferredOpenWork = new Function(
  "root", "openWorkTimer", "openWorkFallbackTimer",
  `return (${extractFunction("runDeferredOpenWork")})();`
);

// Opening before reveal starts only fallback timer
root.opened = true;
scheduleOpenWork(root, openWorkTimer, openWorkFallbackTimer, panel);
assert.strictEqual(root.openWorkPending, true);
assert.strictEqual(openWorkTimer.running, false);
assert.strictEqual(openWorkFallbackTimer.running, true);

// Firing runs once and stops both timers
runDeferredOpenWork(root, openWorkTimer, openWorkFallbackTimer);
assert.strictEqual(root.openWorkPending, false);
assert.strictEqual(openWorkTimer.running, false);
assert.strictEqual(openWorkFallbackTimer.running, false);
assert.strictEqual(root.guardsRan, 1);
assert.strictEqual(root.iconsRefreshed, 1);

// Second trigger is a no-op
runDeferredOpenWork(root, openWorkTimer, openWorkFallbackTimer);
assert.strictEqual(root.guardsRan, 1);
assert.strictEqual(root.iconsRefreshed, 1);

// Opening onto an already revealed panel starts openWorkTimer immediately
panel.contentRevealed = true;
scheduleOpenWork(root, openWorkTimer, openWorkFallbackTimer, panel);
assert.strictEqual(openWorkTimer.running, true);
assert.strictEqual(openWorkFallbackTimer.running, true);

// Closing before trigger suppresses work
root.opened = false;
runDeferredOpenWork(root, openWorkTimer, openWorkFallbackTimer);
assert.strictEqual(root.guardsRan, 1);
assert.strictEqual(root.iconsRefreshed, 1);

console.log("PASS: menu open work deferral, caching, nice -n 10, and cancellation");
EOF
