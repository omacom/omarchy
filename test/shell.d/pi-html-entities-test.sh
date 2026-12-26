#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command node

node --input-type=module - "$ROOT" <<'JS'
import assert from "node:assert/strict";
import { test } from "node:test";
import { pathToFileURL } from "node:url";

const { decodeEntities } = await import(pathToFileURL(process.argv[2] + "/default/agents/pi/lib/html-to-markdown.ts"));
for (const [input, expected] of [
  ["&constructor;", "&constructor;"],
  ["&lArr; &rArr; &rarr; &AMP;", "⇐ ⇒ → &"],
  ["👩&zwj;💻 می&zwnj;روم", "👩\u200d💻 می\u200cروم"],
]) {
  test(input, () => assert.equal(decodeEntities(input), expected));
}
JS
