#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const Model = {}
vm.runInNewContext(fs.readFileSync(root + '/shell/plugins/panels/elsewhen/Model.js', 'utf8').replace(/^\.pragma.*$/mg, ''), Model)
const relative = Model.relativeOffsetLabel

// Kathmandu is UTC+5:45, India UTC+5:30.
assertEqual(relative(0, 345), '-5:45h', 'a quarter-hour gap reads as hours and minutes, not -5.7h')
assertEqual(relative(540, 345), '+3:15h', 'a zone ahead keeps its minutes')
assertEqual(relative(-480, 345), '-13:45h', 'a gap over ten hours keeps its minutes')
assertEqual(relative(345, 330), '+0:15h', 'a gap under an hour reads in minutes')
assertEqual(relative(-210, 0), '-3:30h', 'a half-hour gap reads as :30')
assertEqual(relative(540, 0), '+9h', 'a whole-hour gap has no minutes')
assertEqual(relative(-300, 60), '-6h', 'a whole-hour gap behind has no minutes')
assertEqual(relative(345, 345), '', 'the viewer\'s own offset has no label')

// The catalog's unit and the language's digits still apply.
const persian = {
  t: (key, english) => key === 'elsewhen.hoursShort' ? '%1 ساعت' : english,
  fmt: (value) => '۰۱۲۳۴۵۶۷۸۹'[value]
}
assertEqual(relative(0, 345, persian), '-۵:۴۵ ساعت', 'the label uses the language\'s unit and digits')
JS
