#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The title's click area is a MouseArea whose handler is QML, so it cannot be
# called from JS directly. Run the widget's own onClicked body against a
# toplevel double: middle-click closes the window it names, every other button
# raises it, and right-click is not one of its buttons at all (#7077, #21532).
run_node_test <<'JS'
const fs = require('fs')
const source = fs.readFileSync(root + '/shell/plugins/bar/widgets/ActiveWindow.qml', 'utf8')

const area = source.match(/acceptedButtons: ([^\n]+)/)
assert(area !== null, 'active window declares the buttons it takes')
const accepted = area[1]
for (const button of ['Qt.LeftButton', 'Qt.MiddleButton'])
  assert(accepted.includes(button), `active window takes ${button}`)
assert(!accepted.includes('Qt.RightButton'), 'active window does not take right-click')

const body = source.match(/onClicked: function\(mouse\) \{([\s\S]*?)\n    \}/)
assert(body !== null, 'active window handles clicks')
const runClick = new Function('widget', 'mouse', 'Qt', 'const root = widget;\n' + body[1])
const calls = []
const widget = { toplevel: { close() { calls.push('close') }, activate() { calls.push('activate') } } }
const Qt = { MiddleButton: 4, RightButton: 2, LeftButton: 1 }

calls.length = 0
runClick(widget, { button: 4 }, Qt) // Qt.MiddleButton
assertEqual(calls.join(','), 'close', 'middle-click closes the focused window')

calls.length = 0
runClick(widget, { button: 2 }, Qt) // Qt.RightButton
assertEqual(calls.join(','), 'activate', 'right-click raises instead of closing')

calls.length = 0
runClick({ toplevel: null }, { button: 4 }, Qt)
assertEqual(calls.join(','), '', 'a click with no focused window does nothing')
JS
