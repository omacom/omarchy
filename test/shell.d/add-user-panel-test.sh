#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/panels/adduser/AddUserModel.js')

assertEqual(JSON.stringify(model.parseEvent('ask 3')), '{"kind":"ask","value":3}', 'ask carries existing people count')
assertEqual(JSON.stringify(model.parseEvent('disklock 1')), '{"kind":"disklock","value":1}', 'disklock carries count')
assertEqual(model.parseEvent('ask 99'), null, 'people count beyond 32 LUKS slots is dropped')
assertEqual(model.parseEvent('ask -1'), null, 'negative people count is dropped')
assertEqual(JSON.stringify(model.parseEvent('hello encrypted')), '{"kind":"hello","value":"encrypted"}', 'hello encrypted parses')
assertEqual(model.parseEvent('hello sideways'), null, 'unknown hello mode is dropped')
assertEqual(JSON.stringify(model.parseEvent('name taken')), '{"kind":"name","value":"taken"}', 'name taken parses')
assertEqual(JSON.stringify(model.parseEvent('password opens-disk')), '{"kind":"password","value":"opens-disk"}', 'password opens-disk parses')
assertEqual(JSON.stringify(model.parseEvent('confirm mismatch')), '{"kind":"confirm","value":"mismatch"}', 'confirm mismatch parses')
assertEqual(JSON.stringify(model.parseEvent('step key')), '{"kind":"step","value":"key"}', 'work step parses')
assertEqual(JSON.stringify(model.parseEvent('done')), '{"kind":"done","value":""}', 'bare done parses')
assertEqual(model.parseEvent('done extra'), null, 'bare event with extra value is dropped')
assertEqual(JSON.stringify(model.parseEvent('fail no-room')), '{"kind":"fail","value":"no-room"}', 'coded failure parses')
assertEqual(model.parseEvent('fail <b>'), null, 'non-code failure is dropped')
assertEqual(model.parseEvent('sudo chatter line'), null, 'tool chatter is dropped')

assertEqual(model.sanitizeUsername('Ada_Lovelace!'), 'ada_lovelace', 'username lowercases and strips invalid characters')
assertEqual(model.sanitizeUsername('123ada'), 'ada', 'username drops leading digits')
assertEqual(model.validDemoScenario('auto'), 'auto', 'auto demo scenario is accepted')
assertEqual(model.validDemoScenario('evil;rm'), '', 'invalid demo scenario is rejected')
assertEqual(model.stepProgress('account', true), 0.3, 'account step progress')
assertEqual(model.stepProgress('key', true), 0.7, 'key step progress')
assertEqual(model.stepProgress('done', true), 1.0, 'done progress')
JS

pass "adduser panel event model"

# Demo broker exercises the full wire protocol without touching root or LUKS.
unfinished_out=$("$ROOT/bin/omarchy-user-add" panel --demo unfinished)
[[ $unfinished_out == "unfinished" ]] || fail "unfinished demo emits unfinished" "$unfinished_out"

plain_out=$(printf '%s\n' "mypw" "name ada" "password hunter2!" "password goodpass" "confirm wrongpass" "password goodpass" "confirm goodpass" "commit standard" |
  "$ROOT/bin/omarchy-user-add" panel --demo plain)
expected_plain=$'ask 3\nhello plain\nname ok\npassword used\npassword ok\nconfirm mismatch\npassword ok\nconfirm ok\nstep account\nstep login\ndone'
[[ $plain_out == "$expected_plain" ]] || fail "plain demo broker follows wire protocol" "got:\n$plain_out"

disklock_out=$(printf '%s\n' "confirm-disklock" "wrong" "mypw" "name root" "name ada" "password short" "password goodpass" "confirm goodpass" "commit admin" |
  "$ROOT/bin/omarchy-user-add" panel --demo disklock)
expected_dl=$'disklock 3\nask 3\nwrong\nhello encrypted\nname taken\nname ok\npassword short\npassword ok\nconfirm ok\nstep account\nstep disklock\nstep key\nstep login\ndone'
[[ $disklock_out == "$expected_dl" ]] || fail "disklock demo broker follows wire protocol" "got:\n$disklock_out"

pass "omarchy-user-add panel demo broker protocol"
