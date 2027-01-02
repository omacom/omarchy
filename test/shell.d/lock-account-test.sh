#!/bin/bash
set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const service = require('fs').readFileSync(path.join(root, 'shell/plugins/lock/Service.qml'), 'utf8')
const sessionLabel = eval('(' + service.match(/function sessionLabel\(passwd, owner\) \{[\s\S]*?\n  \}/)[0] + ')')
const single = `root:x:0:0::/root:/bin/bash
alice:x:1000:1000::/home/alice:/bin/bash
daemon:x:1001:1001::/:/usr/bin/nologin
backup:x:1002:1002::/:/bin/false
nobody:x:65534:65534::/:/bin/sh
`
const shared = single + 'bob:x:1003:1003::/home/bob:/bin/zsh'
assert(sessionLabel('', 'alice') === '', 'unknown accounts hide the label')
assert(sessionLabel(single, 'alice') === '', 'a single login stays private')
assert(sessionLabel(shared, 'alice') === 'alice', 'shared computer identifies the first owner')
assert(sessionLabel(shared, 'bob') === 'bob', 'shared computer identifies the second owner')
assert(sessionLabel(shared, 'unknown') === '', 'an unlisted owner stays private')
pass('only shared computers show the session owner')
JS
