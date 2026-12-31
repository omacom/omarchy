#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

# web_fetch converts pages of up to 10 MiB on Pi's event loop, so conversion
# time has to stay proportional to the page.
node --input-type=module - "$ROOT" <<'EOF_NODE'
import assert from "node:assert/strict";
import * as path from "node:path";
import { pathToFileURL } from "node:url";

const lib = path.join(process.argv[2], "default/agents/pi/lib/html-to-markdown.ts");
const { htmlToMarkdown } = await import(pathToFileURL(lib).href);

const count = 40000;
const started = Date.now();
const list = htmlToMarkdown(`<ul>${"<li>a</li>".repeat(count)}</ul>`);
const paragraphs = htmlToMarkdown("<p>a</p>".repeat(count));
const cells = htmlToMarkdown(`<table><tr>${"<td>a".repeat(count)}</tr></table>`);
const breaks = htmlToMarkdown(`a${"<br>".repeat(count)}b`);
const elapsed = Date.now() - started;

assert.equal(list, Array(count).fill("- a").join("\n"));
assert.equal(paragraphs, Array(count).fill("a").join("\n\n"));
assert.equal(cells, `|${" a |".repeat(count)}\n|${" --- |".repeat(count)}`);
assert.equal(breaks, "a\n\nb");
assert.ok(elapsed < 15000, `converting four large pages took ${elapsed} ms`);

assert.equal(htmlToMarkdown("<p>one</p></pre><p>two</p>"), "one\n\ntwo");
EOF_NODE

pass "Pi HTML to Markdown conversion scales with the page"
