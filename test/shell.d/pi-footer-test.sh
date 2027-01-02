#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

cd "$ROOT"
node --input-type=module <<'EOF'
import assert from "node:assert/strict";
import { registerHooks } from "node:module";

const virtualModules = {
  "@earendil-works/pi-coding-agent": `
    export class CustomEditor {
      borderColor(s) { return s; }
      renderTopBorder(width) { return "─".repeat(width); }
    }
  `,
  "@earendil-works/pi-tui": `
    export const visibleWidth = (s) => s.length;
    export const truncateToWidth = (s, w) => s.slice(0, w);
  `,
};

registerHooks({
  resolve(specifier, context, nextResolve) {
    if (!Object.hasOwn(virtualModules, specifier)) return nextResolve(specifier, context);
    return { url: `data:text/javascript,${encodeURIComponent(virtualModules[specifier])}`, shortCircuit: true };
  },
});

const { default: footer } = await import("./default/agents/pi/extensions/footer.ts");
const handlers = new Map();
footer({ on(name, fn) { handlers.set(name, fn); } });

let cwd, editor;
await handlers.get("session_start")({}, {
  hasUI: true,
  sessionManager: { getCwd: () => cwd, getSessionName: () => "" },
  ui: {
    setEditorComponent(factory) { editor = factory({}, {}, {}); },
    setFooter() {},
  },
});

function check(directory, home, expected) {
  cwd = directory;
  if (home === undefined) delete process.env.HOME;
  else process.env.HOME = home;
  const border = editor.renderTopBorder(80, 0);
  assert.ok(border.endsWith(` ${expected} ─`), `Expected ${expected} in ${border}`);
}

check("/home/alice", "/home/alice", "~");
check("/home/alice/proj", "/home/alice", "~/proj");
check("/home/alice-work/proj", "/home/alice", "/home/alice-work/proj");
check("/tmp/home/alice", "/home/alice", "/tmp/home/alice");
check("/home/alice/proj", "/home/alice/", "~/proj");
check("/", "/", "~");
check("/home/alice", "/", "~/home/alice");
check("/home/alice", "///", "~/home/alice");
check("relative", "/", "relative");
check("/tmp/proj", "", "/tmp/proj");
check("/tmp/proj", undefined, "/tmp/proj");
console.log("ok - Pi footer only abbreviates HOME at a directory boundary");
EOF
