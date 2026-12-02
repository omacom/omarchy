#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Bash turns errexit off inside anything run as the condition of if, elif,
# while or until, after !, as any but the last command of a && or || list, or
# inside $(): a function called there carries on past a failing step. The
# switch and boot-sync call their read-only helpers that way freely; a helper
# that changes anything and is reached from such a call has to check every
# step itself, and is listed here once it does. A new one fails this test.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

cat >"$test_tmp/errexit.py" <<'PY'
# Functions of a script called where errexit is off (the condition of if,
# elif, while or until, after !, or any but the last command of a && / ||
# list), and every function those reach, for the test to check against its
# allowlists. Prints "direct NAME" and "mutating NAME" lines.
import re, sys

def strip_comment(line):
    out = []; q = None; i = 0
    while i < len(line):
        c = line[i]
        if q:
            if c == '\\' and q == '"': out.append(line[i:i + 2]); i += 2; continue
            if c == q: q = None
        else:
            if c in '\'"': q = c
            elif c == '#' and (i == 0 or line[i - 1] in ' \t;'): break
        out.append(c); i += 1
    return ''.join(out)

def open_quote(s):
    q = None; i = 0
    while i < len(s):
        c = s[i]
        if q == "'":
            if c == "'": q = None
        elif q == '"':
            if c == '\\': i += 1
            elif c == '"': q = None
        else:
            if c == '\\': i += 1
            elif c in '\'"': q = c
        i += 1
    return q

def logical_lines(text):
    buf = ''; heredoc = None; program = False
    for raw in text.split('\n'):
        # A here-document's body is data, not commands.
        if heredoc:
            if raw.strip() == heredoc: heredoc = None
            continue
        # So is a single-quoted program spanning lines, up to its closing quote.
        if program:
            if "'" not in raw: buf += ' '; continue
            raw = "'" + raw[raw.index("'") + 1:]
            program = False
        l = strip_comment(raw).rstrip()
        m = re.search(r"<<-?\s*['\"]?(\w+)['\"]?", l)
        if m and '<<<' not in l: heredoc = m.group(1)
        if l.endswith('\\'): buf += l[:-1] + ' '; continue
        buf += l
        if buf.rstrip().endswith(('&&', '||', '|')): buf += ' '; continue
        # A quoted program (awk, python) that spans lines is one word.
        q = open_quote(buf)
        if q == "'": buf += "'"; program = True; continue
        if q: buf += ' '; continue
        yield buf; buf = ''
    if buf: yield buf

def split_top(line):
    segs = []; cur = ''; depth = 0; dbr = 0; q = None; i = 0
    while i < len(line):
        c = line[i]
        if q:
            cur += c
            if c == '\\' and q == '"' and i + 1 < len(line): cur += line[i + 1]; i += 2; continue
            if c == q: q = None
            i += 1; continue
        if c in '\'"': q = c; cur += c; i += 1; continue
        if line.startswith('[[', i): dbr += 1; cur += '[['; i += 2; continue
        if line.startswith(']]', i) and dbr: dbr -= 1; cur += ']]'; i += 2; continue
        if c == '(': depth += 1
        if c == ')' and depth: depth -= 1
        if depth == 0 and dbr == 0:
            if line.startswith('&&', i) or line.startswith('||', i):
                segs.append((cur, line[i:i + 2])); cur = ''; i += 2; continue
            if c == ';' and not line.startswith(';;', i):
                segs.append((cur, ';')); cur = ''; i += 1; continue
        cur += c; i += 1
    segs.append((cur, None))
    return segs

CASE_LABEL = re.compile(r'^\s*\(?\s*("[^"]*"|[\w\-./*$\[\]{}:@+]+)(\s*\|\s*("[^"]*"|[\w\-./*$\[\]{}:@+]+))*\)\s*')
DEF = re.compile(r'^([a-z_][a-z0-9_]*)\(\) \{(.*)$')

def first_word(seg):
    s = seg.strip(); cond = False; changed = True
    while changed:
        changed = False
        for kw in ('if ', 'elif ', 'while ', 'until ', '! '):
            if s.startswith(kw): s = s[len(kw):].lstrip(); cond = True; changed = True
        for kw in ('then ', 'else ', 'do ', '{ ', '( '):
            if s.startswith(kw): s = s[len(kw):].lstrip(); changed = True
        m = re.match(r'^[A-Za-z_][A-Za-z0-9_]*=(\$\([^()]*(\([^()]*\)[^()]*)*\)|"[^"]*"|\'[^\']*\'|[^\s$]*)(\s+|$)', s)
        if m: s = s[m.end():]; changed = True
    w = re.match(r'^[A-Za-z_][A-Za-z0-9_-]*', s)
    return (w.group(0) if w else None), cond, s

def unlabel(line):
    return CASE_LABEL.sub('', line, count=1) if CASE_LABEL.match(line) and not DEF.match(line) else line

def bodies(text):
    out = {}; cur = None; buf = []
    for line in text.split('\n'):
        m = DEF.match(line)
        if m and cur is None:
            cur = m.group(1); buf = [m.group(2)]
            if m.group(2).rstrip().endswith('}'): out[cur] = '\n'.join(buf); cur = None
            continue
        if cur is not None:
            if line == '}': out[cur] = '\n'.join(buf); cur = None
            else: buf.append(line)
    return out

MUTATORS = {'rm', 'mv', 'cp', 'mkdir', 'rmdir', 'chmod', 'ln', 'touch', 'install', 'truncate', 'fallocate',
            'dd', 'snapper', 'pacman', 'systemctl', 'bootctl', 'flock', 'exec', 'efibootmgr', 'tee', 'sed', 'sync'}

# Every command of a condition is in it, up to its then or do: a
# { ...; helper; } there runs helper without errexit as much as the first.
def opens_condition(seg):
    return re.match(r'^\s*(\{\s*)?(if|elif|while|until)\s', seg) is not None

def closes_condition(seg):
    return re.match(r'^\s*(\}\s*)?(then|do)(\s|$)', seg) is not None

def commands(text):
    in_cond = False
    for line in logical_lines(text):
        line = unlabel(line)
        # A command substitution runs without errexit too (no inherit_errexit).
        for sub, piece in [(False, line)] + [(True, p) for p in re.findall(r'\$\(([^()]*)', line)]:
            segs = split_top(piece)
            for seg, op in segs:
                if not sub:
                    if opens_condition(seg): in_cond = True
                    elif closes_condition(seg): in_cond = False
                parts = re.split(r'(?<!\|)\|(?!\|)', seg)
                for k, part in enumerate(parts):
                    w, cond, rest = first_word(part)
                    yield w, sub or cond or in_cond or op in ('&&', '||'), rest

def mutating_command(w, rest):
    if w in MUTATORS:
        if w == 'efibootmgr' and not re.search(r'--(create|bootorder|delete|bootnext|active|inactive)|-[bB]\b', rest): return False
        if w == 'sed' and not re.search(r'\s-i', rest): return False
        if w == 'systemctl' and re.match(r'systemctl\s+(cat|is-|show|status)', rest): return False
        if w == 'pacman' and not re.search(r'\s-[SURD]', rest): return False
        if w == 'bootctl' and not re.search(r'\s(set-|install|update|remove|unlink)', rest): return False
        if w == 'dd' and 'of=' not in rest: return False
        if w == 'snapper' and not re.search(r'\s(create|delete|modify|rollback|undochange)', rest): return False
        return True
    # An interpreter's program is quoted; only what follows its last quote
    # is the shell's.
    if w in ('awk', 'python3', 'perl', 'jq') and "'" in rest: rest = rest[rest.rindex("'") + 1:]
    bare = re.sub(r"'[^']*'|\"(\\.|[^\"\\])*\"", '""', rest)
    bare = re.sub(r'\[\[.*?\]\]|\(\(.*?\)\)', '', bare)
    return bool(re.search(r'(^|[^>&0-9<])>>?\s*(?!/dev/null|&)\S', bare))

# In an audited helper, every command that changes something is checked:
# followed by ||, or the condition of an if.
def unchecked(body, funcs_checked):
    bad = []; in_cond = False
    for line in logical_lines(body):
        line = unlabel(line)
        segs = split_top(line)
        handler = False
        for i, (seg, op) in enumerate(segs):
            st = seg.strip()
            if opens_condition(seg): in_cond = True
            elif closes_condition(seg): in_cond = False
            # The commands of a { ...; } that handles a failure (after ||)
            # are its cleanup, not steps of their own.
            if i and segs[i - 1][1] == '||' and st.startswith('{'): handler = True
            if handler:
                if st.endswith('}') or st == '}': handler = False
                continue
            w, cond, rest = first_word(seg)
            handled = op == '||' or (op == '&&' and any(o == '||' for _, o in segs[i:]))
            if (mutating_command(w, rest) or w in funcs_checked) and not (cond or in_cond) and not handled:
                bad.append(st[:100])
    return bad

# A helper that stops the run itself: every step that changes something, or
# calls a helper that returns failure, is followed by || die.
def undying(body, funcs_checked):
    bad = []; in_cond = False
    for line in logical_lines(body):
        line = unlabel(line)
        segs = split_top(line)
        for i, (seg, op) in enumerate(segs):
            if opens_condition(seg): in_cond = True
            elif closes_condition(seg): in_cond = False
            w, cond, rest = first_word(seg)
            if not (mutating_command(w, rest) or w in funcs_checked) or cond or in_cond: continue
            nxt = first_word(segs[i + 1][0])[0] if op == '||' and i + 1 < len(segs) else None
            if nxt != 'die': bad.append(seg.strip()[:100])
    return bad

def mutates(body):
    for w, _, rest in commands(body):
        if mutating_command(w, rest): return True
    return False

def _old_mutates(body):
    for w, _, rest in commands(body):
        if w in MUTATORS:
            if w == 'efibootmgr' and not re.search(r'--(create|bootorder|delete|bootnext|active|inactive)|-[bB]\b', rest): continue
            if w == 'sed' and not re.search(r'\s-i', rest): continue
            if w == 'systemctl' and re.match(r'systemctl\s+(cat|is-|show|status)', rest): continue
            if w == 'pacman' and not re.search(r'\s-[SURD]', rest): continue
            if w == 'bootctl' and not re.search(r'\s(set-|install|update|remove|unlink)', rest): continue
            if w == 'dd' and 'of=' not in rest: continue
            if w == 'snapper' and not re.search(r'\s(create|delete|modify|rollback|undochange)', rest): continue
            return True
        bare = re.sub(r"'[^']*'|\"(\\.|[^\"\\])*\"", '""', rest)
        bare = re.sub(r'\[\[.*?\]\]|\(\(.*?\)\)', '', bare)
        if re.search(r'(^|[^>&0-9<])>>?\s*(?!/dev/null|&)\S', bare): return True
    return False

text = open(sys.argv[1]).read()
b = bodies(text)
funcs = set(b)
direct = set()
for w, cond, _ in commands(text):
    if w in funcs and cond: direct.add(w)
calls = {f: {w for w, _, _ in commands(b[f]) if w in funcs and w != f} for f in b}
seen = set(direct); stack = list(direct)
while stack:
    f = stack.pop()
    for g in calls.get(f, ()):
        if g not in seen: seen.add(g); stack.append(g)
# argv[2]: the helpers audited to check every step themselves, which also
# return failure (comma-separated); argv[3]: ones that stop the run themselves.
audited = set(filter(None, (sys.argv[2] if len(sys.argv) > 2 else '').split(',')))
dying = set(filter(None, (sys.argv[3] if len(sys.argv) > 3 else '').split(',')))
for f in sorted(seen):
    if mutates(b[f]) and f not in audited | dying: print('unaudited', f)
for f in sorted(audited):
    if f not in b: print('missing', f); continue
    for seg in unchecked(b[f], audited): print('unchecked', f + ':', seg)
for f in sorted(dying - {'die'}):
    if f not in b: print('missing', f); continue
    for seg in undying(b[f], audited): print('undying', f + ':', seg)
PY

# Helpers that change something and check every step themselves, returning
# failure; and ones that stop the run themselves when a step fails.
switch_audited=clear_stale_pacman_lock,commit_new,drop_fallback_temp,drop_owned_temp,drop_recovery_reserve,establish_limine_route,kv_set,kv_unset,limine_route_active,loader_entry,put_file,quiesce_limine,remove_proved_copies,replace_fallback,reserve_recovery_space,restore_owned_files,restore_proved_image,settle_order,systemd_package_whole,transition_lock_idle,write_lines
switch_dying=state_set,state_unset,record_step,record_digest,transition_lock,die
sync_audited=commit_loader_conf,kv_set,derive_image
sync_dying=state_set,die

out=$(python3 -I "$test_tmp/errexit.py" "$ROOT/bin/omarchy-boot-switch" "$switch_audited" "$switch_dying")
[[ -z $out ]] || fail "every helper of the switch that changes something and runs with errexit off checks its own steps" "$out"
out=$(python3 -I "$test_tmp/errexit.py" "$ROOT/bin/omarchy-boot-sync" "$sync_audited" "$sync_dying")
[[ -z $out ]] || fail "every helper of boot-sync that changes something and runs with errexit off checks its own steps" "$out"

# The check itself finds one: a helper that writes, called under ||.
cat >"$test_tmp/sample" <<'SAMPLE'
#!/bin/bash
writes() {
  rm -f "$1"
  mv "$2" "$1"
}
checks() {
  rm -f "$1" || return 1
}
main() {
  writes a b || echo failed
  checks a || echo failed
  if checks b; then :; fi
}
SAMPLE
out=$(python3 -I "$test_tmp/errexit.py" "$test_tmp/sample" checks "")
[[ $out == "unaudited writes" ]] || fail "a writing helper under || is reported" "$out"
out=$(python3 -I "$test_tmp/errexit.py" "$test_tmp/sample" checks,writes "")
[[ $out == *"unchecked writes: rm -f"* && $out == *"unchecked writes: mv"* ]] || fail "and one listed as audited that doesn't check its steps" "$out"
# A helper inside a { ...; } that is an if's condition runs without errexit
# as much as the first command there.
cat >"$test_tmp/sample-group" <<'SAMPLE'
#!/bin/bash
writes() {
  rm -f "$1"
}
main() {
  if { true; writes a; }; then :; fi
}
SAMPLE
out=$(python3 -I "$test_tmp/errexit.py" "$test_tmp/sample-group" "" "")
[[ $out == "unaudited writes" ]] || fail "a writing helper inside an if's { ...; } condition is reported" "$out"
# A sync is a step like any other.
cat >"$test_tmp/sample-sync" <<'SAMPLE'
#!/bin/bash
flushes() {
  sync "$1"
  rm -f "$1" || return 1
}
main() {
  flushes a || echo failed
}
SAMPLE
out=$(python3 -I "$test_tmp/errexit.py" "$test_tmp/sample-sync" flushes "")
[[ $out == "unchecked flushes: sync \"\$1\"" ]] || fail "an unchecked sync in an audited helper is reported" "$out"
# A helper listed as stopping the run has to: each step followed by || die.
cat >"$test_tmp/sample-die" <<'SAMPLE'
#!/bin/bash
die() { echo "$1" >&2; exit 1; }
records() {
  mv "$1.new" "$1" || true
}
dies() {
  mv "$1.new" "$1" || die "no"
}
main() {
  records a || echo failed
  dies a || echo failed
}
SAMPLE
out=$(python3 -I "$test_tmp/errexit.py" "$test_tmp/sample-die" "" records,dies,die)
[[ $out == "undying records: mv \"\$1.new\" \"\$1\"" ]] || fail "a helper listed as stopping the run that carries on is reported" "$out"
pass "helpers that change something and run with errexit off check every step themselves"
