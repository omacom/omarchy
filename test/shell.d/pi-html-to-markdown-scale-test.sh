#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

export OMARCHY_PI_HTML_MAX_RATIO=${OMARCHY_PI_HTML_MAX_RATIO:-24}

# web_fetch converts pages of up to 10 MiB on Pi's event loop, so conversion
# time has to stay proportional to the page.
node --input-type=module - "$ROOT" <<'EOF_NODE'
import assert from "node:assert/strict";
import * as path from "node:path";
import { pathToFileURL } from "node:url";

const lib = path.join(process.argv[2], "default/agents/pi/lib/html-to-markdown.ts");
const { htmlToMarkdown } = await import(pathToFileURL(lib).href);

function measure(count) {
  const started = performance.now();
  const list = htmlToMarkdown(`<ul>${"<li>a</li>".repeat(count)}</ul>`);
  const paragraphs = htmlToMarkdown("<p>a</p>".repeat(count));
  const cells = htmlToMarkdown(`<table><tr>${"<td>a".repeat(count)}</tr></table>`);
  const breaks = htmlToMarkdown(`a${"<br>".repeat(count)}b`);
  const elapsed = performance.now() - started;

  assert.equal(list, Array(count).fill("- a").join("\n"));
  assert.equal(paragraphs, Array(count).fill("a").join("\n\n"));
  assert.equal(cells, `|${" a |".repeat(count)}\n|${" --- |".repeat(count)}`);
  assert.equal(breaks, "a\n\nb");
  return elapsed;
}

function fastest(count) {
  return Math.min(measure(count), measure(count), measure(count));
}

// Eight times the input costs about 8x for linear work and 64x for quadratic.
const small = fastest(5000);
const large = fastest(40000);
assert.ok(large / small < Number(process.env.OMARCHY_PI_HTML_MAX_RATIO),
  `8x the input took ${(large / small).toFixed(1)}x as long`);

assert.equal(htmlToMarkdown("<p>one</p></pre><p>two</p>"), "one\n\ntwo");
EOF_NODE

pass "Pi HTML to Markdown conversion scales with the page"
