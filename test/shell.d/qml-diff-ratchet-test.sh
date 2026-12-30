#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

qmllint_bin=""
if [[ -x /usr/lib/qt6/bin/qmllint ]]; then
  qmllint_bin="/usr/lib/qt6/bin/qmllint"
elif command -v qmllint >/dev/null 2>&1; then
  qmllint_bin=$(command -v qmllint)
elif command -v qmllint6 >/dev/null 2>&1; then
  qmllint_bin=$(command -v qmllint6)
fi

if [[ -z $qmllint_bin ]]; then
  if [[ -f /etc/os-release ]] && grep -q "^ID=arch$" /etc/os-release; then
    fail "qmllint is installed (expected /usr/lib/qt6/bin/qmllint from qt6-declarative)"
  fi
  skip "qmllint not installed on this host"
  exit 0
fi

require_command python3

RATCHET="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/qml-diff-ratchet.py"

fixture=$(mktemp -d)
trap 'rm -rf "$fixture"' EXIT
mkdir -p "$fixture/shell/Ui"
cp "$ROOT/shell/.qmllint.ini" "$fixture/shell/"

cat >"$fixture/shell/Ui/Legacy.qml" <<'QML'
import QtQuick

Item {
  id: root
  property int baseValue: 1

  Item {
    property int legacyUnqualified: baseValue
    property int legacyMissing: root.noSuchProperty
    function legacyBlockVar(flag) {
      if (flag) {
        var leaked = 1
        return leaked
      }
      return 0
    }
    property int cleanProp: root.baseValue
    property int newUnqualified: baseValue
    property int newMissing: root.anotherMissing
    function newBlockVar(flag) {
      if (flag) {
        var addedLeak = 2
        return addedLeak
      }
      return 0
    }
    function bump(x) {
++ x
      return x
    }
  }
}
QML

# 1. Touching an unrelated clean line in a file with legacy warnings passes.
cat >"$fixture/clean.diff" <<'DIFF'
diff --git a/shell/Ui/Legacy.qml b/shell/Ui/Legacy.qml
--- a/shell/Ui/Legacy.qml
+++ b/shell/Ui/Legacy.qml
@@ -17 +17 @@
-    property int cleanProp: 0
+    property int cleanProp: root.baseValue
DIFF

if output=$(python3 "$RATCHET" --root "$fixture" --diff-file "$fixture/clean.diff" --qmllint "$qmllint_bin" 2>&1); then
  pass "diff ratchet ignores legacy warnings on untouched lines"
else
  fail "diff ratchet ignores legacy warnings on untouched lines" "$output"
fi

# 2. Pure deletion hunk passes.
cat >"$fixture/delete.diff" <<'DIFF'
diff --git a/shell/Ui/Legacy.qml b/shell/Ui/Legacy.qml
--- a/shell/Ui/Legacy.qml
+++ b/shell/Ui/Legacy.qml
@@ -8,2 +8,0 @@
-    // deleted lines
-    // deleted lines
DIFF

if output=$(python3 "$RATCHET" --root "$fixture" --diff-file "$fixture/delete.diff" --qmllint "$qmllint_bin" 2>&1); then
  pass "diff ratchet ignores deletion-only hunks"
else
  fail "diff ratchet ignores deletion-only hunks" "$output"
fi

# 3. Adding a new UnqualifiedAccess line fails.
cat >"$fixture/unqualified.diff" <<'DIFF'
diff --git a/shell/Ui/Legacy.qml b/shell/Ui/Legacy.qml
--- a/shell/Ui/Legacy.qml
+++ b/shell/Ui/Legacy.qml
@@ -17,0 +18 @@
+    property int newUnqualified: baseValue
DIFF

rc=0
output=$(python3 "$RATCHET" --root "$fixture" --diff-file "$fixture/unqualified.diff" --qmllint "$qmllint_bin" 2>&1) || rc=$?
if (( rc == 1 )) && [[ $output == *"[unqualified]"* ]]; then
  pass "diff ratchet rejects new UnqualifiedAccess on changed line"
else
  fail "diff ratchet rejects new UnqualifiedAccess on changed line" "rc=$rc output=$output"
fi

# 4. Adding a new MissingProperty line fails.
cat >"$fixture/missing.diff" <<'DIFF'
diff --git a/shell/Ui/Legacy.qml b/shell/Ui/Legacy.qml
--- a/shell/Ui/Legacy.qml
+++ b/shell/Ui/Legacy.qml
@@ -18,0 +19 @@
+    property int newMissing: root.anotherMissing
DIFF

rc=0
output=$(python3 "$RATCHET" --root "$fixture" --diff-file "$fixture/missing.diff" --qmllint "$qmllint_bin" 2>&1) || rc=$?
if (( rc == 1 )) && [[ $output == *"[missing-property]"* ]]; then
  pass "diff ratchet rejects new MissingProperty on changed line"
else
  fail "diff ratchet rejects new MissingProperty on changed line" "rc=$rc output=$output"
fi

# 5. Adding a new BlockScopeVarDeclaration line fails.
cat >"$fixture/blockvar.diff" <<'DIFF'
diff --git a/shell/Ui/Legacy.qml b/shell/Ui/Legacy.qml
--- a/shell/Ui/Legacy.qml
+++ b/shell/Ui/Legacy.qml
@@ -21,0 +22 @@
+        var addedLeak = 2
DIFF

rc=0
output=$(python3 "$RATCHET" --root "$fixture" --diff-file "$fixture/blockvar.diff" --qmllint "$qmllint_bin" 2>&1) || rc=$?
if (( rc == 1 )) && [[ $output == *"[block-scope-var-declaration]"* ]]; then
  pass "diff ratchet rejects new BlockScopeVarDeclaration on changed line"
else
  fail "diff ratchet rejects new BlockScopeVarDeclaration on changed line" "rc=$rc output=$output"
fi

# 6. An added line starting with `++ ` (rendered as `+++ `) inside a hunk must
# not reset the current file before later hunks in the same file.
cat >"$fixture/triple-plus.diff" <<'DIFF'
diff --git a/shell/Ui/Legacy.qml b/shell/Ui/Legacy.qml
--- a/shell/Ui/Legacy.qml
+++ b/shell/Ui/Legacy.qml
@@ -27,0 +28 @@
+++ x
@@ -17,0 +18 @@
+    property int newUnqualified: baseValue
DIFF

rc=0
output=$(python3 "$RATCHET" --root "$fixture" --diff-file "$fixture/triple-plus.diff" --qmllint "$qmllint_bin" 2>&1) || rc=$?
if (( rc == 1 )) && [[ $output == *"[unqualified]"* ]]; then
  pass "diff ratchet keeps tracking file after added line starting with ++ "
else
  fail "diff ratchet keeps tracking file after added line starting with ++ " "rc=$rc output=$output"
fi

# 7. End-to-end --base check when git is available.
if command -v git >/dev/null 2>&1; then
  git_repo="$fixture/repo"
  mkdir -p "$git_repo/shell/Ui"
  cp "$ROOT/shell/.qmllint.ini" "$git_repo/shell/"
  git -C "$git_repo" init -q
  git -C "$git_repo" config user.name "Test"
  git -C "$git_repo" config user.email "test@example.com"
  cat >"$git_repo/shell/Ui/Sample.qml" <<'QML'
import QtQuick

Item {
  id: root
  property int baseValue: 1
  Item {
    property int legacy: baseValue
    property int cleanProp: 0
  }
}
QML
  git -C "$git_repo" add shell/Ui/Sample.qml
  git -C "$git_repo" commit -qm "base"
  base_sha=$(git -C "$git_repo" rev-parse HEAD)

  cat >"$git_repo/shell/Ui/Sample.qml" <<'QML'
import QtQuick

Item {
  id: root
  property int baseValue: 1
  Item {
    property int legacy: baseValue
    property int cleanProp: root.baseValue
  }
}
QML
  git -C "$git_repo" commit -qam "clean change"
  if output=$(python3 "$RATCHET" --root "$git_repo" --base "$base_sha" --qmllint "$qmllint_bin" 2>&1); then
    pass "diff ratchet --base passes when only clean lines change"
  else
    fail "diff ratchet --base passes when only clean lines change" "$output"
  fi

  cat >"$git_repo/shell/Ui/Sample.qml" <<'QML'
import QtQuick

Item {
  id: root
  property int baseValue: 1
  Item {
    property int legacy: baseValue
    property int cleanProp: root.baseValue
    property int badProp: baseValue
  }
}
QML
  git -C "$git_repo" commit -qam "bad change"
  rc=0
  output=$(python3 "$RATCHET" --root "$git_repo" --base "$base_sha" --qmllint "$qmllint_bin" 2>&1) || rc=$?
  if (( rc == 1 )) && [[ $output == *"[unqualified]"* ]]; then
    pass "diff ratchet --base fails when a new warning is added"
  else
    fail "diff ratchet --base fails when a new warning is added" "rc=$rc output=$output"
  fi
else
  skip "git not installed on this host (skipped --base test)"
fi
