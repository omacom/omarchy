#!/bin/bash

set -euo pipefail
test_file=$(realpath -e -- "${BASH_SOURCE[0]}")
source "${test_file%/*}/base-test.sh"

node --input-type=module <<'JS'
import assert from 'node:assert/strict';
import { pathToFileURL } from 'node:url';
const { parseAgentLine } = await import(pathToFileURL(process.env.ROOT + '/default/studio/agents.mjs'));
const text = [], states = [];
const ctx = {
  startText() {},
  emitDelta(value) { this.sawMsgText = true; text.push(value); },
  resetMessage() { this.sawMsgText = false; },
  activity(id, label, { state }) { states.push(state); },
};

for (const format of ['claude', 'pi']) {
  const message = { role: 'assistant', content: ['first', 'second'].map(text => ({ type: 'text', text })) };
  const line = JSON.stringify({ type: format === 'pi' ? 'message_end' : 'assistant', message });
  parseAgentLine(format, line, ctx);
  assert.deepEqual(text.splice(0), ['first', 'second']);
  ctx.sawMsgText = true;
  parseAgentLine(format, line, ctx);
  assert.deepEqual(text, []);
}

parseAgentLine('codex', 'null', ctx);
for (const status of ['failed', 'completed']) {
  parseAgentLine('codex', JSON.stringify({ type: 'item.completed', item: { type: 'file_change', status } }), ctx);
}
assert.deepEqual(states, ['error', 'done']);
JS
pass "Studio keeps unstreamed reply blocks and reports failed Codex edits"
