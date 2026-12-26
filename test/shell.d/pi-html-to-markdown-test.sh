#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

node --input-type=module - "$ROOT" <<'EOF'
import assert from "node:assert/strict";
import { test } from "node:test";
import { pathToFileURL } from "node:url";

const { htmlToMarkdown } = await import(pathToFileURL(process.argv[2] + "/default/agents/pi/lib/html-to-markdown.ts"));
const page = "https://example.org/docs/";

test("a less-than sign keeps the comparison and following markup", () => {
  assert.equal(htmlToMarkdown("<p>Use 0 < x <strong>here</strong>.</p>"), "Use 0 < x **here**.");
});

test("a trailing slash belongs to an unquoted URL", () => {
  assert.equal(htmlToMarkdown("<a href=../api/>API</a>", page), "[API](https://example.org/api/)");
});

test("only the base element's href resolves relative links", () => {
  const html = '<base data-href="/old/" href="/v2/"><a href="api">API</a>';
  assert.equal(htmlToMarkdown(html, page), "[API](https://example.org/v2/api)");
});

test("syntax highlighting and linked symbols leave code samples intact", () => {
  const html = '<pre><code class="language-js"><b>const</b> x = <a href="/fn">fn</a>();</code></pre>';
  assert.equal(htmlToMarkdown('<code><a href="/api">fn</a>(<b>x</b>)</code>'), "`fn(x)`");
  assert.equal(htmlToMarkdown(html, page), "```js\nconst x = fn();\n```");
});

test("inline code can contain backticks, including at the edges", () => {
  assert.equal(htmlToMarkdown("<code>x</code><code>`a`</code>"), "`` x`a` ``");
  assert.equal(htmlToMarkdown("Use <code>`a`</code> or <code>a``b</code>."), "Use `` `a` `` or ```a``b```.");
});
EOF
