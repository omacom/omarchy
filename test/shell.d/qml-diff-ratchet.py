#!/usr/bin/env python3
"""Fail if added or modified shell QML lines introduce ratcheted qmllint warnings."""

import argparse
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile

RATCHET_IDS = {
    "unqualified",
    "missing-property",
    "block-scope-var-declaration",
}

HUNK_RE = re.compile(r"^@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@")


def find_qmllint(explicit):
    if explicit:
        return explicit
    if os.access("/usr/lib/qt6/bin/qmllint", os.X_OK):
        return "/usr/lib/qt6/bin/qmllint"
    for name in ("qmllint", "qmllint6"):
        found = shutil.which(name)
        if found:
            return found
    return ""


def parse_changed_lines(diff_text):
    changed = {}
    current = None
    old_rem = 0
    new_rem = 0

    for line in diff_text.splitlines():
        if old_rem > 0 or new_rem > 0:
            if line.startswith("-"):
                old_rem -= 1
            elif line.startswith("+"):
                new_rem -= 1
            elif line.startswith(" "):
                old_rem -= 1
                new_rem -= 1
            elif line.startswith("\\"):
                pass
            continue

        if line.startswith("diff --git "):
            current = None
            continue
        if line.startswith("+++ "):
            target = line[4:].split("\t", 1)[0]
            if target == "/dev/null":
                current = None
                continue
            if target.startswith("b/"):
                target = target[2:]
            if target.startswith("shell/") and target.endswith(".qml"):
                current = target
            else:
                current = None
            continue
        match = HUNK_RE.match(line)
        if not match:
            continue
        old_rem = 1 if match.group(2) is None else int(match.group(2))
        new_start = int(match.group(3))
        new_rem = 1 if match.group(4) is None else int(match.group(4))
        if current is not None and new_rem > 0:
            changed.setdefault(current, set()).update(range(new_start, new_start + new_rem))
    return changed


def load_diff(root, base, diff_file):
    if diff_file:
        with open(diff_file, "r", encoding="utf-8") as fh:
            return fh.read()
    proc = subprocess.run(
        ["git", "-C", root, "diff", "--unified=0", f"{base}...HEAD", "--", "shell/"],
        capture_output=True,
        text=True,
        check=False,
    )
    if proc.returncode != 0:
        sys.stderr.write(f"git diff failed ({proc.returncode}): {proc.stderr.strip()}\n")
        sys.exit(2)
    return proc.stdout


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", default=".", help="Repository root containing shell/")
    parser.add_argument("--base", default=os.environ.get("OMARCHY_QML_DIFF_BASE", ""), help="Base git ref/SHA")
    parser.add_argument("--diff-file", default=os.environ.get("OMARCHY_QML_DIFF_FILE", ""), help="Precomputed unified=0 diff file")
    parser.add_argument("--qmllint", default="", help="Path to qmllint binary")
    args = parser.parse_args()

    if not args.diff_file and not args.base:
        sys.stderr.write("error: pass --base <ref> (or OMARCHY_QML_DIFF_BASE) or --diff-file <path>\n")
        return 2

    root = os.path.realpath(args.root)
    diff_text = load_diff(root, args.base, args.diff_file)
    changed = parse_changed_lines(diff_text)

    targets = []
    for rel in sorted(changed):
        full = os.path.join(root, rel)
        if os.path.isfile(full) and changed[rel]:
            targets.append((rel, full))

    if not targets:
        return 0

    qmllint_bin = find_qmllint(args.qmllint)
    if not qmllint_bin:
        sys.stderr.write("error: qmllint not found\n")
        return 2

    with tempfile.TemporaryDirectory() as tmp:
        os.symlink(os.path.join(root, "shell"), os.path.join(tmp, "qs"))
        json_out = os.path.join(tmp, "qmllint.json")
        cmd = [
            qmllint_bin,
            "--unqualified", "warning",
            "--missing-property", "warning",
            "--block-scope-var-declaration", "warning",
            "--json", json_out,
            "-I", tmp,
        ]
        if os.path.isdir("/usr/lib/qt6/qml"):
            cmd.extend(["-I", "/usr/lib/qt6/qml"])
        cmd.extend(full for _, full in targets)

        proc = subprocess.run(cmd, capture_output=True, text=True, check=False)
        if not os.path.isfile(json_out) or os.path.getsize(json_out) == 0:
            sys.stderr.write(f"error: qmllint produced no JSON report ({proc.stderr.strip()})\n")
            return 2

        try:
            with open(json_out, "r", encoding="utf-8") as fh:
                data = json.load(fh)
        except (OSError, json.JSONDecodeError) as err:
            sys.stderr.write(f"error: failed to parse qmllint JSON report: {err}\n")
            return 2

    expected = {rel for rel, _ in targets}
    reported = set()
    issues = []
    for entry in data.get("files", []):
        rel = os.path.relpath(os.path.realpath(entry["filename"]), root)
        reported.add(rel)
        lines = changed.get(rel, set())
        for warning in entry.get("warnings", []):
            wid = warning.get("id", "")
            line_no = warning.get("line", 0)
            if wid in RATCHET_IDS and line_no in lines:
                col = warning.get("column", 0)
                msg = warning.get("message", "").split("\n", 1)[0]
                issues.append(f"{rel}:{line_no}:{col}: [{wid}] {msg}")

    for rel in sorted(expected - reported):
        issues.append(f"{rel}:0:0: [missing-report] qmllint omitted file from JSON report")

    if issues:
        sys.stderr.write("\n".join(issues) + "\n")
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
