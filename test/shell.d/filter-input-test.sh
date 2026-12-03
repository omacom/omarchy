#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# /usr/bin/qmltestrunner is the Qt 5 binary, which exits 0 having run nothing.
qml_test_runner=""
for candidate in /usr/lib/qt6/bin/qmltestrunner /usr/lib/qt6/qmltestrunner; do
  if [[ -x $candidate ]]; then
    qml_test_runner=$candidate
    break
  fi
done

if [[ -z $qml_test_runner ]]; then
  skip "qt6 qmltestrunner not found; skipping filter input tests"
  exit 0
fi

output=$(QT_QPA_PLATFORM=offscreen QT_QUICK_BACKEND=software "$qml_test_runner" -input "$SHELL_TEST_DIR/filter-input/qml" -o -,txt 2>&1) ||
  fail "filter input types only what its panel leaves alone" "$output"
pass "filter input types only what its panel leaves alone"

# QtTest cannot inject QInputMethodEvent preeditText directly from QML, so
# exercise FilterInput's composition-aware helpers directly against non-empty
# preeditText and inputMethodComposing states.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')

const qml = fs.readFileSync(path.join(root, 'shell/Ui/FilterInput.qml'), 'utf8')
const effectiveExpr = /readonly property string effectiveText: ([^\n]+)/.exec(qml)[1]
const clearAllFn = qml.match(/function clearAll\(\) \{[\s\S]*?\n  \}/)[0]
const handleEditKeyFn = qml.match(/function handleEditKey\(event\) \{[\s\S]*?\n  \}/)[0]

const QtConst = {
  NoModifier: 0,
  ShiftModifier: 1,
  ControlModifier: 2,
  AltModifier: 4,
  MetaModifier: 8,
  Key_U: 85,
  Key_Backspace: 16777219
}

function makeInput(text, preeditText, readOnly = false) {
  let resets = 0
  const ctx = {
    text,
    preeditText,
    readOnly,
    get inputMethodComposing() { return this.preeditText.length > 0 },
    get effectiveText() { return new Function('text', 'preeditText', `return ${effectiveExpr}`)(this.text, this.preeditText) },
    get resets() { return resets },
    Qt: Object.assign({}, QtConst, {
      inputMethod: {
        reset() {
          resets += 1
          ctx.preeditText = ''
        }
      }
    })
  }
  vm.runInNewContext(`${clearAllFn}\n${handleEditKeyFn}`, ctx)
  return ctx
}

// 1. effectiveText concatenates committed text and uncommitted preeditText.
let fi = makeInput('한', '글')
assertEqual(fi.effectiveText, '한글', 'effectiveText combines committed text and active preedit')

// 2. Plain Backspace yields to active IME preedit so the engine deletes one jamo at a time.
assertEqual(
  fi.handleEditKey({ key: QtConst.Key_Backspace, modifiers: QtConst.NoModifier }),
  false,
  'plain Backspace yields to the IME while composing'
)
assertEqual(fi.effectiveText, '한글', 'yielding plain Backspace leaves text and preedit untouched')
assertEqual(fi.resets, 0, 'yielding plain Backspace does not reset the IME')

// 3. Ctrl+Backspace deletes the whole word across committed + preedit and resets the IME.
fi = makeInput('한글 단', '어')
assertEqual(
  fi.handleEditKey({ key: QtConst.Key_Backspace, modifiers: QtConst.ControlModifier }),
  true,
  'Ctrl+Backspace edits across committed text and active preedit'
)
assertEqual(fi.text, '한글 ', 'Ctrl+Backspace removes the word spanning committed and preedit text')
assertEqual(fi.preeditText, '', 'Ctrl+Backspace clears active preedit via Qt.inputMethod.reset()')
assertEqual(fi.resets, 1, 'Ctrl+Backspace resets the IME once when composing')

// 4. Ctrl+U clears preedit-only composition even when committed text is empty.
fi = makeInput('', '한')
assertEqual(
  fi.handleEditKey({ key: QtConst.Key_U, modifiers: QtConst.ControlModifier }),
  true,
  'Ctrl+U clears preedit-only input'
)
assertEqual(fi.effectiveText, '', 'Ctrl+U leaves effectiveText empty')
assertEqual(fi.resets, 1, 'Ctrl+U resets the IME when composing')

// 5. readOnly refuses handleEditKey even when preeditText is non-empty.
fi = makeInput('', '한', true)
assertEqual(
  fi.handleEditKey({ key: QtConst.Key_U, modifiers: QtConst.ControlModifier }),
  false,
  'readOnly blocks Ctrl+U even with active preedit'
)
assertEqual(fi.resets, 0, 'readOnly handleEditKey does not reset the IME')

// 6. Plain Backspace when not composing edits committed text without spurious IME resets.
fi = makeInput('abc', '')
assertEqual(
  fi.handleEditKey({ key: QtConst.Key_Backspace, modifiers: QtConst.NoModifier }),
  true,
  'plain Backspace edits committed text when not composing'
)
assertEqual(fi.text, 'ab', 'plain Backspace removes the last character')
assertEqual(fi.resets, 0, 'plain Backspace skips Qt.inputMethod.reset() when not composing')
JS
