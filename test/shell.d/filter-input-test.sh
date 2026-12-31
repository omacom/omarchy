#!/bin/bash
# omarchy:exclusive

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
const cancelLocalPreeditFn = qml.match(/function cancelLocalPreedit\(\) \{[\s\S]*?\n  \}/)[0]
const onReadOnlyBody = qml.match(/onReadOnlyChanged: \{([\s\S]*?)\n  \}/)[1]
const commitCompositionFn = qml.match(/function commitComposition\(\) \{[\s\S]*?\n  \}/)[0]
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

function makeInput(initialText, preeditText, readOnly = false, activeFocus = !readOnly) {
  let committed = initialText
  let isReadOnly = readOnly
  let resets = 0
  let commits = 0
  let textWrites = 0

  // Model Qt6 QQuickTextInput + QWaylandTextInputv3:
  // - Qt.inputMethod.reset() only clears pending backend state, not preeditText.
  // - Qt.inputMethod.commit() only sends the protocol commit, not local text/preedit.
  // - setText() returns early when unchanged; otherwise it calls cancelPreedit().
  // - clear() calls cancelPreedit() only when editable and focused, then clears text.
  function cancelPreedit() {
    if (!ctx.preeditText) return
    resets += 1
    ctx.preeditText = ''
  }

  const ctx = {
    get text() { return committed },
    set text(value) {
      if (value === committed) return
      cancelPreedit()
      committed = value
      textWrites += 1
    },
    preeditText,
    get readOnly() { return isReadOnly },
    set readOnly(value) {
      if (value === isReadOnly) return
      isReadOnly = value
      ctx._onReadOnlyChanged()
    },
    activeFocus,
    clear() {
      if (!ctx.readOnly && ctx.activeFocus) cancelPreedit()
      committed = ''
    },
    get inputMethodComposing() { return this.preeditText.length > 0 },
    get effectiveText() { return new Function('text', 'preeditText', `return ${effectiveExpr}`)(this.text, this.preeditText) },
    get resets() { return resets },
    get commits() { return commits },
    get textWrites() { return textWrites },
    Qt: Object.assign({}, QtConst, {
      inputMethod: {
        reset() {
          resets += 1
        },
        commit() {
          commits += 1
        }
      }
    })
  }
  vm.runInNewContext(
    `${cancelLocalPreeditFn}\nfunction _onReadOnlyChanged() {${onReadOnlyBody}\n}\n${commitCompositionFn}\n${clearAllFn}\n${handleEditKeyFn}`,
    ctx
  )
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

// 3. Ctrl+Backspace deletes the whole word across committed + preedit and cancels preedit.
fi = makeInput('한글 단', '어')
assertEqual(
  fi.handleEditKey({ key: QtConst.Key_Backspace, modifiers: QtConst.ControlModifier }),
  true,
  'Ctrl+Backspace edits across committed text and active preedit'
)
assertEqual(fi.text, '한글 ', 'Ctrl+Backspace removes the word spanning committed and preedit text')
assertEqual(fi.preeditText, '', 'Ctrl+Backspace clears local preedit when committed text changes')
assertEqual(fi.resets, 1, 'Ctrl+Backspace resets the IME once when composing')

// 4. Ctrl+Backspace removing a preedit-only trailing word still cancels local preedit.
fi = makeInput('한글 ', '어')
assertEqual(
  fi.handleEditKey({ key: QtConst.Key_Backspace, modifiers: QtConst.ControlModifier }),
  true,
  'Ctrl+Backspace removes a preedit-only word after a trailing space'
)
assertEqual(fi.text, '한글 ', 'Ctrl+Backspace preserves the preceding committed words')
assertEqual(fi.preeditText, '', 'Ctrl+Backspace cancels local preedit even when committed text is unchanged')
assertEqual(fi.resets, 1, 'Ctrl+Backspace resets the IME once for a preedit-only trailing word')

// 5. Ctrl+U clears preedit-only composition even on Wayland text-input-v3 where text is already empty.
fi = makeInput('', '한')
assertEqual(
  fi.handleEditKey({ key: QtConst.Key_U, modifiers: QtConst.ControlModifier }),
  true,
  'Ctrl+U clears preedit-only input'
)
assertEqual(fi.effectiveText, '', 'Ctrl+U leaves effectiveText empty')
assertEqual(fi.preeditText, '', 'Ctrl+U cancels local preedit even when committed text is already empty')
assertEqual(fi.textWrites, 0, 'Ctrl+U on a focused field cancels preedit via clear() without a dummy text write')
assertEqual(fi.resets, 1, 'Ctrl+U resets the IME when composing')

// 6. clearAll also cancels leftover preedit-only composition on a closed/read-only field.
fi = makeInput('', '한', true, false)
fi.clearAll()
assertEqual(fi.effectiveText, '', 'clearAll clears leftover preedit-only input while readOnly')
assertEqual(fi.preeditText, '', 'clearAll cancels local preedit even when readOnly/unfocused')
assertEqual(fi.resets, 1, 'clearAll resets the IME once when readOnly/unfocused')

// 7. readOnly refuses handleEditKey even when preeditText is non-empty.
fi = makeInput('', '한', true)
assertEqual(
  fi.handleEditKey({ key: QtConst.Key_U, modifiers: QtConst.ControlModifier }),
  false,
  'readOnly blocks Ctrl+U even with active preedit'
)
assertEqual(fi.resets, 0, 'readOnly handleEditKey does not reset the IME')

// 8. Turning readOnly on drops unfinished preedit locally on Wayland text-input-v3.
fi = makeInput('sample ', '한')
fi.readOnly = true
assertEqual(fi.preeditText, '', 'readOnly clears local preedit even when Qt.inputMethod.reset() leaves it set')
assertEqual(fi.text, 'sample ', 'readOnly preserves already committed text')
assertEqual(fi.effectiveText, 'sample ', 'readOnly drops unfinished preedit from effectiveText')

// 9. Turning readOnly on with preedit-only text leaves effectiveText empty.
fi = makeInput('', '한')
fi.readOnly = true
assertEqual(fi.preeditText, '', 'readOnly clears preedit-only composition')
assertEqual(fi.effectiveText, '', 'readOnly leaves effectiveText empty for preedit-only composition')

// 10. commitComposition materializes Wayland preedit into text before readOnly flips.
fi = makeInput('sample ', '한')
fi.commitComposition()
assertEqual(fi.commits, 1, 'commitComposition invokes Qt.inputMethod.commit()')
assertEqual(fi.text, 'sample 한', 'commitComposition preserves composed text locally on Wayland text-input-v3')
assertEqual(fi.preeditText, '', 'commitComposition clears local preedit')
fi.readOnly = true
assertEqual(fi.effectiveText, 'sample 한', 'readOnly after commitComposition keeps the committed query')

// 11. commitComposition is a no-op when not composing.
fi = makeInput('sample', '')
fi.commitComposition()
assertEqual(fi.commits, 0, 'commitComposition skips Qt.inputMethod.commit() when idle')
assertEqual(fi.textWrites, 0, 'commitComposition avoids text writes when idle')
JS

require_compositor "Wayland filter input composition"
qml_fixture_scratch
probe="$QML_FIXTURE_TMP/bin/preedit"
c++ -std=c++20 -fPIC "$SHELL_TEST_DIR/filter-input/preedit.cpp" -o "$probe" $(pkg-config --cflags --libs Qt6Quick Qt6Test)
QT_QPA_PLATFORM=wayland QT_IM_MODULE=wayland QT_QUICK_BACKEND=software "$probe" "$ROOT/shell/Ui/FilterInput.qml" || {
  case $? in
    2) fail "Ctrl+U cancels Wayland preedit" ;;
    3) fail "Ctrl+Backspace cancels Wayland preedit and keeps the prefix" ;;
    4) fail "readOnly drops Wayland preedit and disables input method" ;;
    5) fail "commitComposition keeps Wayland preedit across readOnly" ;;
    *) fail "Wayland filter input receives focus" ;;
  esac
}
pass "Wayland preedit clears on shortcuts, readOnly, and modal commit"
