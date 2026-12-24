#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

node --input-type=module - "$ROOT" <<'EOF'
import assert from "node:assert/strict";
import * as fs from "node:fs";
import * as http from "node:http";
import { registerHooks } from "node:module";
import * as path from "node:path";
import { pathToFileURL } from "node:url";

const root = process.argv[2];
const piDir = path.join(root, "default/agents/pi");
const mdMod = await import(pathToFileURL(path.join(piDir, "lib/html-to-markdown.ts")).href);
const { decodeEntities, htmlToMarkdown } = mdMod;

// 1. decodeEntities must reject UTF-16 surrogate code points while decoding valid scalars.
assert.equal(decodeEntities("&#xD800; &#xDFFF; &#55296;"), "&#xD800; &#xDFFF; &#55296;");
assert.equal(decodeEntities("&#xD7FF;&#xE000;&#x1F600;"), "\uD7FF\uE000\u{1F600}");
console.log("ok - decodeEntities rejects lone UTF-16 surrogates");

// 2. Ordered lists with empty, non-numeric, or overflowing start attributes fall back to 1.
assert.equal(htmlToMarkdown("<ol start=\"\"><li>A</li><li>B</li></ol>"), "1. A\n2. B");
assert.equal(htmlToMarkdown("<ol start=\"abc\"><li>A</li><li>B</li></ol>"), "1. A\n2. B");
assert.equal(htmlToMarkdown("<ol start=\"99999999999999999999999\"><li>A</li></ol>"), "1. A");
assert.equal(htmlToMarkdown("<ol start=\"3\"><li>A</li><li>B</li></ol>"), "3. A\n4. B");
assert.equal(htmlToMarkdown('<ol start="+3"><li>A</li><li>B</li></ol>'), "3. A\n4. B");
console.log("ok - htmlToMarkdown handles malformed and valid ordered list start attributes");

// 3. Literal pipes inside table cells are escaped so column counts stay aligned.
assert.equal(
  htmlToMarkdown("<table><tr><td>a | b</td><td>c</td></tr><tr><td>1</td><td>2</td></tr></table>"),
  "| a \\| b | c |\n| --- | --- |\n| 1 | 2 |",
);
assert.equal(
  htmlToMarkdown('<table><tr><th><a href="a|b">A</a></th><td><img alt="x|y" src="c|d"></td></tr></table>'),
  "| [A](a\\|b) | ![x\\|y](c\\|d) |\n| --- | --- |",
);
console.log("ok - htmlToMarkdown escapes literal pipes inside table cells");

// 4. Load the web-fetch extension with Pi module stubs and verify filename sanitization and live HTTP fetch.
const virtualModules = {
  "@earendil-works/pi-coding-agent": `
    export const DEFAULT_MAX_LINES = 50;
    export const DEFAULT_MAX_BYTES = 4096;
    export const formatSize = (n) => n + " B";
    export function truncateHead(text, { maxLines, maxBytes }) {
      const lines = text.split("\\n");
      const sliced = lines.slice(0, maxLines).join("\\n").slice(0, maxBytes);
      const truncated = sliced.length < text.length;
      return {
        content: sliced,
        truncated,
        outputLines: sliced.split("\\n").length,
        totalLines: lines.length,
        outputBytes: Buffer.byteLength(sliced, "utf8"),
        totalBytes: Buffer.byteLength(text, "utf8"),
      };
    }
  `,
  "@earendil-works/pi-tui": `
    export class Text {
      constructor(text) { this.text = text; }
    }
  `,
  typebox: `
    export const Type = {
      Object: (props) => ({ type: "object", properties: props }),
      String: (opts) => ({ type: "string", ...opts }),
      Number: (opts) => ({ type: "number", ...opts }),
      Boolean: (opts) => ({ type: "boolean", ...opts }),
      Optional: (inner) => ({ optional: true, ...inner }),
    };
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

const fetchMod = await import(pathToFileURL(path.join(piDir, "extensions/web-fetch.ts")).href);
const { fileNameFor } = fetchMod;
assert.equal(typeof fileNameFor, "function", "fileNameFor should be exported");
assert.equal(fileNameFor(new URL("https://example.com/report.verylongextension1234567890"), "application/octet-stream"), "report.verylongextensio");
assert.equal(fileNameFor(new URL("https://example.com/item"), "application/.. bad"), "item.bad");
assert.equal(fileNameFor(new URL("https://example.com/item"), "application/.."), "item.bin");
assert.equal(fileNameFor(new URL("https://example.com/..."), "application/pdf"), "download.pdf");
assert.equal(fileNameFor(new URL("https://example.com/archive.tar.gz"), "application/gzip"), "archive.tar.gz");
console.log("ok - fileNameFor sanitizes Content-Type extensions and long extension stems");

const savedDirs = [];
const server = http.createServer((req, res) => {
  if (req.url === "/page") {
    res.writeHead(200, { "Content-Type": "text/html; charset=utf-8" });
    res.end("<html><body><ol start=\"bad\"><li>&#xD800; item</li></ol><table><tr><td>x | y</td><td>z</td></tr></table></body></html>");
    return;
  }
  if (req.url === "/bin") {
    res.writeHead(200, { "Content-Type": "application/.. weird" });
    res.end(Buffer.from([0x00, 0x01, 0x02, 0x03]));
    return;
  }
  res.writeHead(404);
  res.end("not found");
});

await new Promise((resolve) => server.listen(0, "127.0.0.1", resolve));
const { port } = server.address();
const base = `http://127.0.0.1:${port}`;

try {
  const tools = new Map();
  fetchMod.default({ registerTool(def) { tools.set(def.name, def); } });
  const tool = tools.get("web_fetch");
  assert.ok(tool);

  const page = await tool.execute("id-1", { url: `${base}/page` });
  assert.ok(!page.isError);
  assert.match(page.content[0].text, /1\. &#xD800; item/);
  assert.match(page.content[0].text, /\| x \\\| y \| z \|/);
  assert.ok(!/[\uD800-\uDFFF]/.test(page.content[0].text));

  const bin = await tool.execute("id-2", { url: `${base}/bin` });
  assert.ok(!bin.isError);
  assert.ok(bin.details.savedTo && fs.existsSync(bin.details.savedTo));
  savedDirs.push(path.dirname(bin.details.savedTo));
  assert.equal(path.basename(bin.details.savedTo), "bin.weird");
  console.log("ok - web_fetch end-to-end handles malformed HTML and Content-Type safely");
} finally {
  server.close();
  for (const dir of savedDirs) fs.rmSync(dir, { recursive: true, force: true });
}
EOF
