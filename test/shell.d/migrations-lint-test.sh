#!/bin/bash

# Repo-wide lint for migrations/*.sh. Per-migration tests were removed because
# shipped migrations run once and freeze; this fast check guards the structural,
# syntax, privilege, and locale invariants across all of them.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3

python3 - "$ROOT" <<'PYTHON'
import os, re, stat, subprocess, sys, tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

NAME_RE = re.compile(r"^[0-9]{10}\.sh$")
ASSIGN_RE = re.compile(r"^[A-Za-z_][A-Za-z0-9_]*=")
REDIR_OP_RE = re.compile(r"^(?:\d?|&)>|>&$")
CONTROL_WORDS = {"if", "elif", "then", "else", "do", "while", "until", "!", "time"}
SUDO_ARG_FLAGS = set("CDRTUacghprtu")
SUDO_LONG_ARGS = {"--user", "--group", "--prompt", "--chdir", "--host", "--role", "--type", "--other-user", "--chroot"}
LOCALE_SAFE = {"C", "C.UTF-8", "C.utf8", "POSIX"}

# Frozen legacy migrations predating the locale and grep -m1 checks.
# Stale entries fail this test so the allowlists can only shrink.
LOCALE_ALLOWLIST = frozenset({"1795792977.sh", "1796287624.sh", "1796300946.sh"})
GREP_O_ALLOWLIST = frozenset({"1795792977.sh"})


def read_heredoc_delim(text, pos):
    n = len(text)
    strip_tabs = pos < n and text[pos] == "-"
    if strip_tabs:
        pos += 1
    while pos < n and text[pos] in " \t":
        pos += 1
    delim, i = [], pos
    while i < n and text[i] not in " \t\r\n;&|<>()#":
        ch = text[i]
        if ch == "\\" and i + 1 < n and text[i + 1] != "\n":
            delim.append(text[i + 1]); i += 2
        elif ch in ("'", '"'):
            end = text.find(ch, i + 1)
            if end == -1 or "\n" in text[i + 1:end]:
                return None
            delim.append(text[i + 1:end]); i = end + 1
        else:
            delim.append(ch); i += 1
    return ("".join(delim), strip_tabs, i) if delim else None


def consume_heredocs(text, pos, lineno, pending):
    for delim, strip_tabs in pending:
        scan, ln = pos, lineno
        while scan < len(text):
            nl = text.find("\n", scan)
            end = len(text) if nl == -1 else nl
            line = text[scan:end]
            scan = len(text) if nl == -1 else nl + 1
            ln += 1 if nl != -1 else 0
            if (line.lstrip("\t") if strip_tabs else line) == delim:
                pos, lineno = scan, ln
                break
    return pos, lineno


def scan_file(text):
    """Single-pass scanner yielding (lineno, stages, merged_set) across a file."""
    out, frames, stack, pending_hd = [], [], [], []
    pipe, stage, merged, buf, pipe_line = [], [], set(), None, 1
    lineno, i, n = 1, 0, len(text)

    def start_tok():
        nonlocal buf, pipe_line
        if buf is None:
            if not pipe and not stage:
                pipe_line = lineno
            buf = []

    def flush_tok():
        nonlocal buf
        if buf is not None:
            stage.append("".join(buf))
            buf = None

    def flush_stage():
        flush_tok()
        if stage:
            pipe.append(list(stage))
            stage.clear()

    def flush_pipe():
        flush_stage()
        if pipe:
            out.append((pipe_line, list(pipe), set(merged)))
            pipe.clear()
            merged.clear()

    def push_frame(kind):
        nonlocal pipe, stage, merged, buf, pipe_line
        frames.append((pipe, stage, merged, buf, pipe_line))
        pipe, stage, merged, buf, pipe_line = [], [], set(), None, lineno
        stack.append(kind)

    def pop_frame():
        nonlocal pipe, stage, merged, buf, pipe_line
        flush_pipe()
        stack.pop()
        pipe, stage, merged, buf, pipe_line = frames.pop()

    while i < n:
        ch, top = text[i], (stack[-1] if stack else None)
        if top == "sq":
            if ch == "\n": lineno += 1
            if ch == "'": stack.pop()
            else: buf.append(ch)
            i += 1; continue
        if top == "ansic":
            if ch == "\\" and i + 1 < n:
                if text[i + 1] == "\n": lineno += 1
                else: buf.append(text[i + 1])
                i += 2; continue
            if ch == "\n": lineno += 1
            if ch == "'": stack.pop()
            else: buf.append(ch)
            i += 1; continue
        if top == "dq":
            if ch == "\\" and i + 1 < n:
                if text[i + 1] == "\n": lineno += 1
                else: buf.append(text[i + 1])
                i += 2; continue
            if ch == '"': stack.pop(); i += 1; continue
            if text[i:i + 2] == "${": buf.extend("${"); stack.append("param"); i += 2; continue
            if text[i:i + 2] == "$(": push_frame("cmd"); i += 2; continue
            if ch == "`": push_frame("bt"); i += 1; continue
            if ch == "\n": lineno += 1
            buf.append(ch); i += 1; continue
        if top == "param":
            if ch == "\\" and i + 1 < n:
                if text[i + 1] == "\n": lineno += 1
                else: buf.append(text[i + 1])
                i += 2; continue
            if ch == "}": stack.pop(); buf.append(ch); i += 1; continue
            if text[i:i + 2] == "$'": buf.extend("$'"); stack.append("ansic"); i += 2; continue
            if ch in ("'", '"'):
                buf.append(ch); stack.append("sq" if ch == "'" else "dq"); i += 1; continue
            if text[i:i + 2] == "${": buf.extend("${"); stack.append("param"); i += 2; continue
            if text[i:i + 2] == "$(": push_frame("cmd"); i += 2; continue
            if ch == "`": push_frame("bt"); i += 1; continue
            if ch == "\n": lineno += 1
            buf.append(ch); i += 1; continue

        if ch == "\\" and i + 1 < n:
            if text[i + 1] == "\n": lineno += 1; i += 2; continue
            start_tok(); buf.append(text[i + 1]); i += 2; continue
        if ch == "#" and buf is None:
            nl = text.find("\n", i)
            i = n if nl == -1 else nl
            continue
        if ch == "\n":
            lineno += 1; i += 1
            flush_tok()
            if pending_hd:
                i, lineno = consume_heredocs(text, i, lineno, pending_hd)
                pending_hd.clear()
            if not (pipe and not stage):
                flush_pipe()
            continue
        if ch in " \t\r": flush_tok(); i += 1; continue
        if text[i:i + 2] == "$'": start_tok(); stack.append("ansic"); i += 2; continue
        if ch in ("'", '"'):
            start_tok(); stack.append("sq" if ch == "'" else "dq"); i += 1; continue
        if text[i:i + 2] == "${": start_tok(); buf.extend("${"); stack.append("param"); i += 2; continue
        if text[i:i + 2] == "$(": push_frame("cmd"); i += 2; continue
        if ch == "`":
            if top == "bt": pop_frame()
            else: push_frame("bt")
            i += 1; continue
        if ch == "(": flush_pipe(); stack.append("paren"); i += 1; continue
        if ch == ")" and top == "cmd": pop_frame(); i += 1; continue
        if ch == ")" and top == "paren": flush_pipe(); stack.pop(); i += 1; continue
        if text[i:i + 3] == "<<<": flush_tok(); i += 3; continue
        if text[i:i + 2] == "<<":
            hd = read_heredoc_delim(text, i + 2)
            if hd:
                pending_hd.append((hd[0], hd[1]))
                flush_tok(); i = hd[2]; continue
        if text[i:i + 2] in ("&&", "||"): flush_pipe(); i += 2; continue
        if text[i:i + 2] == "|&": flush_stage(); merged.add(len(pipe) - 1); i += 2; continue
        if ch == "|": flush_stage(); i += 1; continue
        if ch in (";", ")"): flush_pipe(); i += 1; continue
        if ch == "{" and buf is None and i + 1 < n and text[i + 1] in " \t\n": flush_pipe(); i += 1; continue
        if ch == "}" and buf is None and (i + 1 >= n or text[i + 1] in " \t\r\n;|&)"): flush_pipe(); i += 1; continue
        if ch == "&" and (i == 0 or text[i - 1] not in "<>") and (i + 1 >= n or text[i + 1] != ">"):
            flush_pipe(); i += 1; continue
        if ch == ">" and buf and "".join(buf) not in ("1", "2", "&"):
            flush_tok()
        start_tok(); buf.append(ch); i += 1

    flush_pipe()
    return out


def parse_stage(toks):
    i, has_lc, redirs, words = 0, False, [], []
    while i < len(toks) and toks[i] in CONTROL_WORDS:
        i += 1
    while i < len(toks) and ASSIGN_RE.match(toks[i]):
        k, v = toks[i].split("=", 1)
        has_lc |= (k == "LC_ALL" and v in LOCALE_SAFE)
        i += 1
    while i < len(toks):
        t = toks[i]
        if REDIR_OP_RE.fullmatch(t) and i + 1 < len(toks):
            redirs.append(t + toks[i + 1]); i += 2
        elif re.match(r"^(?:\d?|&)>[>&]?", t):
            redirs.append(t); i += 1
        else:
            words.append(t); i += 1
    return (words[0], words[1:], has_lc, redirs) if words else (None, [], has_lc, redirs)


def unwrap(cmd, args, has_lc):
    has_sudo_v = False
    while cmd:
        base = os.path.basename(cmd)
        if base not in ("env", "command", "sudo"):
            break
        i = 0
        while i < len(args):
            a = args[i]
            if a == "--": i += 1; break
            if base == "sudo":
                if a == "--validate": has_sudo_v = True; i += 1; continue
                if a in SUDO_LONG_ARGS: i += 2; continue
                if a.startswith("-") and not a.startswith("--") and len(a) > 1:
                    skip = False
                    for j, ch in enumerate(a[1:]):
                        if ch == "v": has_sudo_v = True
                        elif ch in SUDO_ARG_FLAGS: skip = (j == len(a) - 2); break
                    i += 2 if skip else 1; continue
            if base == "env" and a in ("-u", "-C", "-S"): i += 2; continue
            if a.startswith("-") and a != "-": i += 1; continue
            if base in ("env", "sudo") and ASSIGN_RE.match(a):
                k, v = a.split("=", 1)
                has_lc |= (k == "LC_ALL" and v in LOCALE_SAFE)
                i += 1; continue
            break
        cmd, args = (args[i], args[i + 1:]) if i < len(args) else (None, [])
    return cmd, args, has_lc, has_sudo_v


def grep_o_unbounded(cmd, args):
    if not cmd or os.path.basename(cmd) != "grep":
        return False
    has_o, has_m1, i = False, False, 0
    while i < len(args) and args[i] != "--":
        a = args[i]
        if a == "--only-matching": has_o = True
        elif a == "--max-count=1": has_m1 = True
        elif a == "--max-count": has_m1 = (i + 1 < len(args) and args[i + 1] == "1"); i += 1
        elif a.startswith("-") and not a.startswith("--") and len(a) > 1:
            for j, ch in enumerate(a[1:]):
                if ch == "o": has_o = True
                elif ch == "m":
                    rest = a[j + 2:]
                    has_m1 = (rest == "1") if rest else (i + 1 < len(args) and args[i + 1] == "1")
                    i += (not rest); break
                elif ch in "ef": i += (j == len(a) - 2); break
        i += 1
    return has_o and not has_m1


def check_pipeline(name, lineno, stages, merged, errors, locale_hits, grep_o_hits):
    unwrapped = []
    for st in stages:
        cmd, args, has_lc, redirs = parse_stage(st)
        ucmd, uargs, ulc, sudo_v = unwrap(cmd, args, has_lc) if cmd else (None, [], has_lc, False)
        if sudo_v:
            errors.append(f"{name}:{lineno}: must not use sudo -v (prompts under verifypw=all)")
        unwrapped.append((ucmd, uargs, ulc, redirs))

    for s_idx, (pcmd, pargs, plc, redirs) in enumerate(unwrapped):
        if not pcmd or os.path.basename(pcmd) != "pacman":
            continue
        short, longs = set(), set()
        for a in pargs:
            if a == "--": break
            if a.startswith("--"): longs.add(a.split("=", 1)[0])
            elif a.startswith("-"): short.update(a[1:])
        is_q, is_s = ("Q" in short or "--query" in longs), ("S" in short or "--sync" in longs)
        is_i, is_o, is_quiet = ("i" in short or "--info" in longs), ("o" in short or "--owns" in longs), ("q" in short or "--quiet" in longs)
        if (is_q and (is_o or is_i)) or (is_s and is_i):
            out_null, err_merged = False, False
            for r in redirs:
                if r in ("&>/dev/null", ">&/dev/null"): out_null, err_merged = True, False
                elif r in (">/dev/null", "1>/dev/null"): out_null = True
                elif r == "2>&1": err_merged = not out_null
                elif r == "2>/dev/null": err_merged = False
            if s_idx in merged:
                err_merged = not out_null
            if ((not out_null and not (is_q and is_o and is_quiet)) or err_merged) and not plc:
                locale_hits.setdefault(name, []).append(lineno)
        if is_s and is_i and any(grep_o_unbounded(gcmd, gargs) for gcmd, gargs, _, _ in unwrapped[s_idx + 1:]):
            grep_o_hits.setdefault(name, []).append(lineno)


def lint_dir(migrations_dir, *, locale_allowlist=frozenset(), grep_o_allowlist=frozenset()):
    errors, syntax_targets, locale_hits, grep_o_hits = [], [], {}, {}
    entries = sorted(migrations_dir.iterdir())
    if not entries:
        return ["migrations directory is empty"], 0

    for p in entries:
        name = p.name
        if p.is_symlink() or not p.is_file() or not NAME_RE.fullmatch(name):
            errors.append(f"{name}: must be a regular file named <10-digit unix timestamp>.sh")
            continue
        mode = stat.S_IMODE(p.stat().st_mode)
        if mode & 0o111:
            errors.append(f"{name}: must not be executable (mode {mode:04o}, expected non-executable)")
        text = p.read_text(errors="replace")
        lines = text.splitlines()
        if lines and lines[0].startswith("#!"):
            errors.append(f"{name}:1: must not have a shebang line")
        first = next((l.strip() for l in lines if l.strip() and not l.strip().startswith("#")), "")
        if not re.match(r"^echo(?:\s|$)", first):
            errors.append(f"{name}: first non-empty non-comment line must start with echo")
        syntax_targets.append(p)
        for lineno, stages, merged in scan_file(text):
            check_pipeline(name, lineno, stages, merged, errors, locale_hits, grep_o_hits)

    run_bash = lambda f: subprocess.run(["bash", "-n", str(f)], capture_output=True, text=True)
    if len(syntax_targets) > 4:
        with ThreadPoolExecutor(max_workers=min(8, os.cpu_count() or 4)) as pool:
            results = list(pool.map(run_bash, syntax_targets))
    else:
        results = [run_bash(f) for f in syntax_targets]
    for p, res in zip(syntax_targets, results):
        if res.returncode:
            errors.append(f"{p.name}: bash -n failed: {res.stderr.strip()}")

    for label, hits, allow, msg in (
        ("LOCALE_ALLOWLIST", locale_hits, locale_allowlist, "pacman -Qo/-Qi/-Si output parsed without LC_ALL=C"),
        ("GREP_O_ALLOWLIST", grep_o_hits, grep_o_allowlist, "pacman -Si piped to grep -o without -m1"),
    ):
        for name, lns in sorted(hits.items()):
            if name not in allow:
                errors.extend(f"{name}:{ln}: {msg}" for ln in lns)
        for stale in sorted(allow - set(hits)):
            errors.append(f"{stale}: stale {label} entry (remove it)")
    return errors, len(entries)


root = Path(sys.argv[1])
real_errors, count = lint_dir(root / "migrations", locale_allowlist=LOCALE_ALLOWLIST, grep_o_allowlist=GREP_O_ALLOWLIST)
if real_errors:
    print("not ok - migrations lint found violations", file=sys.stderr)
    print("\n".join(f"  {e}" for e in real_errors), file=sys.stderr)
    sys.exit(1)
print(f"ok - all {count} migrations pass lint checks")

# Self-tests: prove every rule rejects violations and accepts valid migrations.
VALID = """# comment ending with \\

echo "not sudo -v; $(hostname) sudo -v; \\`sudo -v\\`"
echo "a; sudo -v">/dev/null
message='Example commands:
sudo -v
pacman -Si foo
'
sudo true
sudo rm -v /tmp/x
sudo journalctl --vacuum-size=100M
LC_ALL=C pacman -Si foo | awk '{print}'
LC_ALL="C" pacman -Qi foo
env LC_ALL=C pacman -Qo /etc/foo
pacman -Si foo >"/dev/null" 2>&1
pacman -Si foo &>/dev/null
pacman -Qo /etc/foo &>/dev/null
pacman -Qoq /etc/foo 2>/dev/null
LC_ALL=C pacman -Si foo | grep -o -m1 'a=[^ ]*'
LC_ALL=C pacman -Si foo | grep -om1 'a=[^ ]*'
LC_ALL=C pacman -Si foo | grep -o --max-count=1 'a=[^ ]*'
cat <<'EOF' >/dev/null
sudo -v
pacman -Si foo
EOF
sed 's/#.*//' <<\\EOF >/dev/null
sudo -v
EOF
cat <<'END-MARKER' >/dev/null
sudo -v
pacman -Si foo
END-MARKER
cat <<-'END-2' >/dev/null
\tsudo -v
\tEND-2
"""

CASES = [
    ("accepts valid migration shapes, quoted heredocs, multiline strings, and 0664 mode", {"1799999999.sh": (VALID, 0o664)}, None, 0, {}),
    ("rejects non-timestamp filename and symlink", {"bad-name.sh": "echo hi\n", "1799999999.sh": "SYMLINK"}, "must be a regular file", 2, {}),
    ("rejects executable migration", {"1799999999.sh": ("echo hi\n", 0o755)}, "must not be executable", 1, {}),
    ("rejects shebang line", {"1799999999.sh": "#!/bin/bash\necho hi\n"}, "shebang", 1, {}),
    ("rejects bash syntax error", {"1799999999.sh": "echo hi\nif true; then\n"}, "bash -n failed", 1, {}),
    ("rejects missing leading echo", {"1799999999.sh": "# note\ntrue\necho hi\n"}, "start with echo", 1, {}),
    ("rejects sudo -v across groups, subshells, backticks, ${#arr[@]}, and mid-word #", {"1799999999.sh": 'echo "note <<EOF>>"\n{ sudo -v; }\nx="$(grep " # " /etc/hosts && sudo --validate)"\ny="`sudo -nv`"\narr=(a b)\nif (( ${#arr[@]} > 0 )); then sudo -v; fi\necho foo#bar && sudo -v\nz=${unset_var:-$(sudo -v)}\necho "${label//$\'\\\'\'/}" && sudo -v\n'}, "sudo -v", 7, {}),
    ("rejects pacman -Si, -Qi, -Qo, and -Qoq |& without LC_ALL=C", {"1799999999.sh": "echo hi\nsudo -nu root pacman -Si foo | awk '{print}'\npacman -Qi foo\npacman -Qo /etc/foo\npacman -Qoq /etc/foo 2>/dev/null |& grep foo\n"}, "without LC_ALL=C", 4, {}),
    ("rejects wrapped pacman -Si | grep -o (with mid-pipe comment), backtick form, and -m2", {"1799999999.sh": 'echo hi\nLC_ALL=C pacman -Si foo |\n  # match version\n  command grep -o "a=[^ ]*"\nLC_ALL=C pacman -Si foo | grep -o -m2 "a=[^ ]*" | head -n 1\nx="`LC_ALL=C pacman -Si foo | grep -o a`"\n'}, "without -m1", 3, {}),
    ("rejects stale allowlist entries", {"1799999999.sh": "echo hi\n"}, "stale ", 2, {"locale_allowlist": frozenset({"1799999999.sh"}), "grep_o_allowlist": frozenset({"1799999999.sh"})}),
]

for desc, files, expected, want_n, kwargs in CASES:
    with tempfile.TemporaryDirectory() as td:
        for fname, spec in files.items():
            p = Path(td) / fname
            if spec == "SYMLINK":
                p.symlink_to("/dev/null")
            else:
                body, mode = spec if isinstance(spec, tuple) else (spec, 0o644)
                p.write_text(body); p.chmod(mode)
        errs, _ = lint_dir(Path(td), **kwargs)
    hits = [e for e in errs if expected and expected in e]
    bad_syntax = expected != "bash -n failed" and any("bash -n" in e for e in errs)
    if (bool(errs) if expected is None else (len(hits) != want_n or bad_syntax)):
        print(f"not ok - {desc}: expected {want_n}x {expected!r}, got {errs}", file=sys.stderr)
        sys.exit(1)
    print(f"ok - {desc}")
PYTHON
