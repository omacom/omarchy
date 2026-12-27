#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

node --input-type=module - "$ROOT" <<'EOF'
import assert from "node:assert/strict";
import { registerHooks } from "node:module";
import * as path from "node:path";
import { pathToFileURL } from "node:url";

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
    if (Object.hasOwn(virtualModules, specifier)) {
      return { url: `pi-stub:${specifier}`, shortCircuit: true };
    }
    return nextResolve(specifier, context);
  },
  load(url, context, nextLoad) {
    if (url.startsWith("pi-stub:")) {
      return { format: "module", source: virtualModules[url.slice("pi-stub:".length)], shortCircuit: true };
    }
    return nextLoad(url, context);
  },
});

const root = process.argv[2];
const ext = await import(pathToFileURL(path.join(root, "default/agents/pi/extensions/footer.ts")).href);

async function renderBorderFor(cwd, home) {
  const prevHome = process.env.HOME;
  if (home === undefined) delete process.env.HOME;
  else process.env.HOME = home;
  try {
    const handlers = new Map();
    const fakePi = {
      on(name, fn) { handlers.set(name, fn); },
      getThinkingLevel() { return "off"; },
    };
    ext.default(fakePi);

    let editorFactory;
    const fakeCtx = {
      hasUI: true,
      sessionManager: {
        getCwd: () => cwd,
        getSessionName: () => "",
      },
      ui: {
        setEditorComponent(fn) { editorFactory = fn; },
        setFooter() {},
      },
    };
    await handlers.get("session_start")({}, fakeCtx);
    const editor = editorFactory({}, {}, {});
    return editor.renderTopBorder(80, 0);
  } finally {
    if (prevHome === undefined) delete process.env.HOME;
    else process.env.HOME = prevHome;
  }
}

assert.ok((await renderBorderFor("/home/alice", "/home/alice")).endsWith(" ~ ─"));
assert.ok((await renderBorderFor("/home/alice/proj", "/home/alice")).endsWith(" ~/proj ─"));
assert.ok((await renderBorderFor("/home/alice/proj", "/home/alice/")).endsWith(" ~/proj ─"));
assert.ok((await renderBorderFor("/home/alice-work/proj", "/home/alice")).endsWith(" /home/alice-work/proj ─"));
assert.ok((await renderBorderFor("/tmp/home/alice", "/home/alice")).endsWith(" /tmp/home/alice ─"));
assert.ok((await renderBorderFor("/tmp/proj", "")).endsWith(" /tmp/proj ─"));
console.log("ok - Pi footer only abbreviates HOME at a directory boundary");
EOF
