#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(dirname -- "${BASH_SOURCE[0]}")/base-test.sh"

bar_qml="$ROOT/shell/plugins/bar/Bar.qml"
skill_md="$ROOT/default/agents/skills/omarchy-make-plugin/SKILL.md"

[[ -f $bar_qml ]] || fail "Bar.qml exists"
[[ -f $skill_md ]] || fail "omarchy-make-plugin SKILL.md exists"

# WidgetHost must guard teardown and detach items reparented into foreign windows.
grep -q 'property bool destroying: false' "$bar_qml" || fail "WidgetHost defines destroying flag"
grep -q 'active: !host.destroying && host.placed && host.registered' "$bar_qml" || fail "registryLoader respects host.destroying"
grep -q 'active: !host.destroying && host.placed && host.qmlCustom' "$bar_qml" || fail "qmlLoader respects host.destroying"
grep -q 'active: !host.destroying && host.placed && !host.qmlCustom && !host.registered' "$bar_qml" || fail "componentLoader respects host.destroying"
grep -q 'unplaced.stop()' "$bar_qml" || fail "WidgetHost stops unplaced timer on destruction"
grep -q 'detachReparentedItems(activeItem)' "$bar_qml" || fail "WidgetHost detaches reparented items on destruction"
grep -q 'function detachReparentedItems(item)' "$bar_qml" || fail "WidgetHost implements detachReparentedItems"
grep -q 'function isDescendantOf(item, ancestor)' "$bar_qml" || fail "WidgetHost implements isDescendantOf"
grep -q 'if (destroying) return' "$bar_qml" || fail "injectProps returns early while destroying"
grep -q 'onTriggered: if (!host.destroying && !host.owner) host.placed = false' "$bar_qml" || fail "unplaced timer checks host.destroying"

# Plugin authoring guide warns against reparenting widget items into barWindow.contentItem.
grep -q 'barWindow.contentItem' "$skill_md" || fail "omarchy-make-plugin warns against barWindow.contentItem reparenting"
grep -q 'QsWindow.window.contentItem' "$skill_md" || fail "omarchy-make-plugin warns against QsWindow.window.contentItem reparenting"

pass "WidgetHost teardown guards and plugin reparenting warning are in place"
