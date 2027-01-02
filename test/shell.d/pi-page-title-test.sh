#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command node

node --input-type=module - "$ROOT" <<'JS'
import assert from "node:assert/strict";
import { test } from "node:test";
import { pathToFileURL } from "node:url";

const { titleOf } = await import(pathToFileURL(process.argv[2] + "/default/agents/pi/lib/html-to-markdown.ts"));
for (const [name, html] of [
  ["metadata", '<meta content="Using <script>"><title>News</title><script src="app.js"></script>'],
  ["comment", "<!-- <title>Draft</title> --><title>News</title>"],
  ["script", '<script>let tpl = "<title>Widget</title>"</script><title>News</title>'],
  ["quoted attribute", '<title data-test="a > b">News</title>'],
  ["unquoted apostrophes", "<meta name=description content=Today's><title>News</title><meta name=author content=O'Neil>"],
  ["unquoted double quotes", '<meta content=6"><title>News</title><meta content=4">'],
  ["unquoted title attribute", "<title data-label=Today's>News</title><meta content=O'Neil>"],
  ["quoted markup", "<meta content = 'a > <title>Draft</title>'><title>News</title>"],
  ["closing whitespace", "<title>News</title >"],
]) {
  test(name, () => assert.equal(titleOf(html), "News"));
}
test("no document title", () => assert.equal(titleOf('<script>let tpl = "<title>Widget</title>"</script>'), undefined));
const page = '<script src="app.js" /><title>News</title>';
test("XHTML closes empty scripts", () => assert.equal(titleOf(page, "application/xhtml+xml"), "News"));
test("HTML keeps the script open", () => assert.equal(titleOf(page, "text/html"), undefined));
test("XHTML quoted slash is not a closing delimiter", () => {
  const html = '<script src="app/"><title>Widget</title></script><style/><title>News</title>';
  assert.equal(titleOf(html, "application/xhtml+xml"), "News");
});
JS
