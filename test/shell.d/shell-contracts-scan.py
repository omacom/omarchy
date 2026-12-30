#!/usr/bin/env python3
"""Fast static contract scanner for shell/**/*.qml."""

import os
import re
import sys
import tempfile
import unittest

# Per-file caps (max allowlists) for intentional legacy/boot sites. Fixing or
# removing an allowlisted site is allowed; adding any new site — including an
# extra site in an allowlisted file — fails the check.
SYNC_IMAGE_ALLOWLIST = {
    # Wrapper forwarding `property bool asynchronous: true`.
    "shell/Ui/SizedImage.qml": 1,
    # Cached app-grid icons intentionally stay synchronous to avoid pop-in.
    "shell/plugins/dock/AppGrid.qml": 1,
    # Boot startup cover handoff requires synchronous first-frame decode.
    "shell/services/BackgroundIntro.qml": 1,
    "shell/startup-cover.qml": 1,
}

SHELL_CONCAT_ALLOWLIST = {
    # Numeric `Number(temp)` + constant identity ternary in bash -lc; exact
    # expression is asserted by test/shell.d/nightlight-test.sh:107.
    "shell/plugins/services/nightlight/Service.qml": 1,
}

BLOCKING_FILEVIEW_ALLOWLIST = {
    "shell/Commons/AudioNodes.qml": 1,
    "shell/plugins/bar/Bar.qml": 1,
    "shell/plugins/services/battery/Service.qml": 1,
    "shell/services/BackgroundIntro.qml": 2,
    "shell/services/BrightnessKeys.qml": 2,
    "shell/shell.qml": 5,
    "shell/startup-cover.qml": 1,
}

POLLING_TIMER_ALLOWLIST = {
    "shell/plugins/agents/Main.qml": 1,
    "shell/plugins/panels/dropbox/Service.qml": 2,
    "shell/plugins/panels/tailscale/Service.qml": 2,
    "shell/plugins/panels/weather/Panel.qml": 1,
    "shell/plugins/services/battery/Service.qml": 1,
}

SHELL_EXEC_RE = re.compile(
    r"""(["'])(?:bash|sh)\1\s*,\s*(["'])(-[a-zA-Z]*c)\2\s*,"""
)
PURE_STRING_RE = re.compile(
    r"""^(?:"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|`(?:\\.|[^`\\])*`)$""",
    re.DOTALL,
)
TEMPLATE_LITERAL_RE = re.compile(r"`(?:\\.|[^`\\])*`", re.DOTALL)

# Keywords after which `/` starts a JS regex literal rather than division.
REGEX_PRECEDING_KEYWORDS = frozenset({
    "return", "typeof", "void", "delete", "in", "instanceof", "new",
    "case", "throw", "else", "do", "yield", "await", "of",
})

# Single-pass JS/QML lexer pieces (excluding regex literals, handled contextually).
TOKEN_RE = re.compile(
    r"""
      (?P<line_comment>//[^\n]*)
    | (?P<block_comment>/\*[\s\S]*?\*/)
    | (?P<dq>"(?:\\.|[^"\\\n])*")
    | (?P<sq>'(?:\\.|[^'\\\n])*')
    | (?P<tmpl>`(?:\\.|[^`\\])*`)
    | (?P<ident>[A-Za-z_$][A-Za-z0-9_$]*)
    | (?P<num>[0-9]+(?:\.[0-9]+)?)
    | (?P<slash>/)
    | (?P<incdec>\+\+|--)
    | (?P<ws>\s+)
    | (?P<other>.)
    """,
    re.VERBOSE,
)
REGEX_LITERAL_RE = re.compile(
    r"/(?:\\.|\[(?:\\.|[^\]\\\n])*\]|[^/\\\n])+/[a-zA-Z]*"
)


def mask_preserving_newlines(token, outer_quotes=False):
    if outer_quotes and len(token) >= 2:
        inner = token[1:-1]
        masked = re.sub(r"[^\n]", " ", inner)
        return token[0] + masked + token[-1]
    return re.sub(r"[^\n]", " ", token)


def sanitize_qml(text):
    """Return (no_comments, no_comments_masked_strings) preserving line numbers.

    Handles // comments, /* */ comments, single/double/template strings, and
    JS regex literals (e.g. /'/g or /"foo"/) so quotes inside regexes cannot
    corrupt string state and QML-like text inside strings cannot trigger block
    matches or desync brace depth.
    """
    keep_strings = []
    mask_strings = []
    pos = 0
    n = len(text)
    last_sig = "start"  # "expr_end" vs anything else

    while pos < n:
        match = TOKEN_RE.match(text, pos)
        assert match is not None
        kind = match.lastgroup
        tok = match.group(0)

        if kind == "slash" and last_sig != "expr_end":
            rx = REGEX_LITERAL_RE.match(text, pos)
            if rx is not None:
                rtok = rx.group(0)
                keep_strings.append(rtok)
                mask_strings.append(mask_preserving_newlines(rtok))
                pos = rx.end()
                last_sig = "expr_end"
                continue

        pos = match.end()

        if kind == "line_comment":
            continue
        if kind == "block_comment":
            newlines = tok.count("\n")
            rep = "\n" * newlines if newlines else " "
            keep_strings.append(rep)
            mask_strings.append(rep)
            continue
        if kind in ("dq", "sq", "tmpl"):
            keep_strings.append(tok)
            mask_strings.append(mask_preserving_newlines(tok, outer_quotes=True))
            last_sig = "expr_end"
            continue
        if kind == "ws":
            keep_strings.append(tok)
            mask_strings.append(tok)
            continue

        keep_strings.append(tok)
        mask_strings.append(tok)

        if kind == "ident":
            last_sig = "kw" if tok in REGEX_PRECEDING_KEYWORDS else "expr_end"
        elif kind == "num":
            last_sig = "expr_end"
        elif kind == "incdec":
            # Keep previous context; conservative enough for postfix/prefix.
            pass
        elif tok in (")", "]"):
            last_sig = "expr_end"
        else:
            last_sig = "punct"

    return "".join(keep_strings), "".join(mask_strings)


def find_blocks(masked, type_name):
    pat = re.compile(
        r"(?<![A-Za-z0-9_.])(?:[A-Za-z_][A-Za-z0-9_]*\.)?" + re.escape(type_name) + r"\s*\{"
    )
    results = []
    n = len(masked)
    for match in pat.finditer(masked):
        start_brace = match.end() - 1
        line_no = masked.count("\n", 0, match.start()) + 1
        depth = 1
        i = start_brace + 1
        top = []
        while i < n and depth > 0:
            ch = masked[i]
            if ch == "{":
                depth += 1
            elif ch == "}":
                depth -= 1
            elif depth == 1:
                top.append(ch)
            i += 1
        results.append((line_no, "".join(top)))
    return results


def extract_arg(clean, pos):
    n = len(clean)
    i = pos
    paren = bracket = brace = 0
    in_str = None
    while i < n:
        ch = clean[i]
        if in_str:
            if ch == "\\" and i + 1 < n:
                i += 2
                continue
            if ch == in_str:
                in_str = None
        else:
            if ch in ('"', "'", "`"):
                in_str = ch
            elif ch == "(":
                paren += 1
            elif ch == ")":
                paren -= 1
            elif ch == "[":
                bracket += 1
            elif ch == "]":
                if paren == 0 and bracket == 0 and brace == 0:
                    return clean[pos:i]
                bracket -= 1
            elif ch == "{":
                brace += 1
            elif ch == "}":
                brace -= 1
            elif ch == "," and paren == 0 and bracket == 0 and brace == 0:
                return clean[pos:i]
        i += 1
    return clean[pos:]


def split_top_plus(expr):
    parts = []
    start = 0
    paren = bracket = brace = 0
    in_str = None
    i = 0
    n = len(expr)
    while i < n:
        ch = expr[i]
        if in_str:
            if ch == "\\" and i + 1 < n:
                i += 2
                continue
            if ch == in_str:
                in_str = None
        else:
            if ch in ('"', "'", "`"):
                in_str = ch
            elif ch == "(":
                paren += 1
            elif ch == ")":
                paren -= 1
            elif ch == "[":
                bracket += 1
            elif ch == "]":
                bracket -= 1
            elif ch == "{":
                brace += 1
            elif ch == "}":
                brace -= 1
            elif ch == "+" and paren == 0 and bracket == 0 and brace == 0:
                parts.append(expr[start:i].strip())
                start = i + 1
        i += 1
    parts.append(expr[start:].strip())
    return parts


def has_template_interpolation(expr):
    for match in TEMPLATE_LITERAL_RE.finditer(expr):
        if "${" in match.group(0):
            return True
    return False


def find_shell_concat_hits(clean):
    hits = []
    for match in SHELL_EXEC_RE.finditer(clean):
        flag = match.group(3)
        line_no = clean.count("\n", 0, match.start()) + 1
        expr = extract_arg(clean, match.end()).strip()
        if not expr:
            continue
        if "shellQuote(" in expr:
            hits.append(
                (line_no, f"pass positional args to bash {flag} instead of shellQuote()")
            )
            continue
        if has_template_interpolation(expr):
            hits.append(
                (line_no, f"template interpolation in bash {flag} command; use positional args")
            )
            continue
        parts = split_top_plus(expr)
        if len(parts) > 1 and any(not PURE_STRING_RE.match(p) for p in parts):
            hits.append(
                (line_no, f"dynamic string concatenation in bash {flag} command; use positional args")
            )
    return hits


def collect_violations(root):
    shell_dir = os.path.join(root, "shell")
    if not os.path.isdir(shell_dir):
        raise RuntimeError(f"{shell_dir} does not exist")

    walk_errors = []

    def on_error(err):
        walk_errors.append(str(err))

    qml_files = []
    for dirpath, dirnames, filenames in os.walk(shell_dir, onerror=on_error):
        dirnames.sort()
        for name in sorted(filenames):
            if name.endswith(".qml"):
                qml_files.append(os.path.join(dirpath, name))

    if walk_errors:
        raise RuntimeError("unreadable directory under shell/:\n" + "\n".join(walk_errors))
    if not qml_files:
        raise RuntimeError(f"no QML files found under {shell_dir}")

    violations = []
    for path in qml_files:
        rel = os.path.relpath(path, root)
        with open(path, "r", encoding="utf-8") as fh:
            clean, masked = sanitize_qml(fh.read())

        sync_images = [
            ln for ln, top in find_blocks(masked, "Image")
            if not re.search(r"\basynchronous\s*:\s*true\b", top)
        ]
        allowed_images = SYNC_IMAGE_ALLOWLIST.get(rel, 0)
        if len(sync_images) > allowed_images:
            for ln in sync_images:
                violations.append(
                    f"{rel}:{ln}: [image-sync] Image missing `asynchronous: true` "
                    f"(found {len(sync_images)}, max allowed {allowed_images})"
                )

        concat_hits = find_shell_concat_hits(clean)
        allowed_concat = SHELL_CONCAT_ALLOWLIST.get(rel, 0)
        if len(concat_hits) > allowed_concat:
            for ln, reason in concat_hits:
                violations.append(f"{rel}:{ln}: [shell-concat] {reason}")

        blocking_fv = [
            ln for ln, top in find_blocks(masked, "FileView")
            if re.search(r"\bblockLoading\s*:\s*true\b", top)
        ]
        allowed_fv = BLOCKING_FILEVIEW_ALLOWLIST.get(rel, 0)
        if len(blocking_fv) > allowed_fv:
            for ln in blocking_fv:
                violations.append(
                    f"{rel}:{ln}: [fileview-blocking] new FileView with `blockLoading: true` "
                    f"(found {len(blocking_fv)}, max allowed {allowed_fv})"
                )

        polling_timers = [
            ln for ln, top in find_blocks(masked, "Timer")
            if re.search(r"\brepeat\s*:\s*true\b", top) and re.search(r"\brunning\s*:\s*true\b", top)
        ]
        allowed_timers = POLLING_TIMER_ALLOWLIST.get(rel, 0)
        if len(polling_timers) > allowed_timers:
            for ln in polling_timers:
                violations.append(
                    f"{rel}:{ln}: [timer-always-polling] new unconditional Timer with `repeat: true` and `running: true` "
                    f"(found {len(polling_timers)}, max allowed {allowed_timers})"
                )

    return violations


class ScannerSelfTest(unittest.TestCase):
    def scan_qml(self, content, rel="shell/Ui/Fixture.qml"):
        with tempfile.TemporaryDirectory() as tmp:
            full = os.path.join(tmp, rel)
            os.makedirs(os.path.dirname(full), exist_ok=True)
            with open(full, "w", encoding="utf-8") as fh:
                fh.write(content)
            return collect_violations(tmp)

    def test_image_sync_rejected_and_async_accepted(self):
        bad = self.scan_qml('import QtQuick\nItem { Image { source: "file:///tmp/x.png" } }\n')
        self.assertTrue(any("[image-sync]" in v for v in bad))
        ok = self.scan_qml('import QtQuick\nItem { Image { source: "file:///tmp/x.png"; asynchronous: true } }\n')
        self.assertEqual(ok, [])

    def test_image_allowlist_enforces_per_file_cap(self):
        bad = self.scan_qml(
            'import QtQuick\nItem { Image { source: "a" } Image { source: "b" } }\n',
            rel="shell/startup-cover.qml",
        )
        self.assertTrue(any("[image-sync]" in v for v in bad))

    def test_regex_literals_do_not_corrupt_subsequent_scan(self):
        single_quote_rx = (
            "import QtQuick\n"
            "Item {\n"
            "  function q(s) { return s.replace(/'/g, \"\\\\'\") }\n"
            '  Image { source: "file:///tmp/x.png" }\n'
            "}\n"
        )
        self.assertTrue(any("[image-sync]" in v for v in self.scan_qml(single_quote_rx)))

        double_quote_rx = (
            "import QtQuick\n"
            "Item {\n"
            '  readonly property var r: /"updatedAt"\\s*:\\s*"[^"]*"/\n'
            '  Image { source: "file:///tmp/x.png" }\n'
            "}\n"
        )
        self.assertTrue(any("[image-sync]" in v for v in self.scan_qml(double_quote_rx)))

    def test_image_block_inside_string_literal_ignored(self):
        qml = 'import QtQuick\nItem { property string s: "Image { source: \'x\' }" }\n'
        self.assertEqual(self.scan_qml(qml), [])

    def test_bash_concat_and_template_rejected_across_all_c_flags(self):
        bad_c = self.scan_qml('import QtQuick\nItem { function f(p) { c = ["bash", "-c", ": > " + p] } }\n')
        self.assertTrue(any("[shell-concat]" in v for v in bad_c))
        bad_lc = self.scan_qml('import QtQuick\nItem { function f(p) { c = ["bash", "-lc", "rm -rf " + p] } }\n')
        self.assertTrue(any("[shell-concat]" in v for v in bad_lc))
        bad_q = self.scan_qml('import QtQuick\nItem { function f(p) { c = ["bash", "-lc", "echo " + Util.shellQuote(p)] } }\n')
        self.assertTrue(any("[shell-concat]" in v for v in bad_q))
        bad_tmpl = self.scan_qml('import QtQuick\nItem { function f(p) { c = ["bash", "-c", `echo ${p}`] } }\n')
        self.assertTrue(any("[shell-concat]" in v for v in bad_tmpl))
        ok = self.scan_qml(
            'import QtQuick\nItem { function f(p) { c = ["bash", "-c", "printf \'%s\\\\n\' " + \'"$1"\', "_", p] } }\n'
        )
        self.assertEqual(ok, [])

    def test_blocking_fileview_rejected_and_async_accepted(self):
        bad = self.scan_qml('import Quickshell.Io\nFileView { path: "/tmp/x"; blockLoading: true }\n')
        self.assertTrue(any("[fileview-blocking]" in v for v in bad))
        ok = self.scan_qml('import Quickshell.Io\nFileView { path: "/tmp/x"; watchChanges: true }\n')
        self.assertEqual(ok, [])

    def test_polling_timer_rejected_and_gated_accepted(self):
        bad = self.scan_qml("import QtQuick\nTimer { interval: 5000; repeat: true; running: true }\n")
        self.assertTrue(any("[timer-always-polling]" in v for v in bad))
        ok = self.scan_qml("import QtQuick\nTimer { interval: 5000; repeat: true; running: root.opened }\n")
        self.assertEqual(ok, [])

    def test_nested_child_property_does_not_mask_parent(self):
        bad = self.scan_qml(
            'import QtQuick\nImage {\n  source: "a"\n  Image { source: "b"; asynchronous: true }\n}\n'
        )
        self.assertTrue(any("[image-sync]" in v for v in bad))


def main():
    if len(sys.argv) == 2 and sys.argv[1] == "--self-test":
        suite = unittest.defaultTestLoader.loadTestsFromTestCase(ScannerSelfTest)
        result = unittest.TextTestRunner(verbosity=0).run(suite)
        return 0 if result.wasSuccessful() else 1
    if len(sys.argv) != 2:
        sys.stderr.write("Usage: shell-contracts-scan.py ROOT | --self-test\n")
        return 2
    try:
        violations = collect_violations(sys.argv[1])
    except RuntimeError as err:
        sys.stderr.write(f"error: {err}\n")
        return 2
    if violations:
        print("\n".join(violations))
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
