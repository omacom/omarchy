#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3

ROOT="$ROOT" python3 <<'PY'
import os
import re
import sys
from pathlib import Path

root = Path(os.environ["ROOT"])
manifest_path = root / "default/package-manifest.tsv"
if not manifest_path.is_file():
  print(f"missing manifest: {manifest_path}", file=sys.stderr)
  sys.exit(1)

valid_packages = {"omarchy", "omarchy-settings", "-"}
valid_classes = {"packaged", "conditional"}
mode_re = re.compile(r"^[0-7]{4}$")

errors = []
seen_sources = {}
seen_dests = {}
rows = []

for lineno, raw in enumerate(manifest_path.read_text().splitlines(), 1):
  stripped = raw.strip()
  if not stripped or stripped.startswith("#"):
    continue
  fields = raw.split("\t")
  if len(fields) != 5:
    errors.append(f"line {lineno}: expected 5 tab-separated columns, got {len(fields)}: {raw!r}")
    continue

  source, package, dest, mode, cls = fields
  if not source or source.startswith("/") or ".." in Path(source).parts:
    errors.append(f"line {lineno}: invalid source path: {source!r}")
  elif not (root / source).is_file():
    errors.append(f"line {lineno}: source file does not exist: {source}")

  if source in seen_sources:
    errors.append(f"line {lineno}: duplicate source {source} (first seen on line {seen_sources[source]})")
  else:
    seen_sources[source] = lineno

  if cls not in valid_classes:
    errors.append(f"line {lineno}: invalid class {cls!r} (expected one of {sorted(valid_classes)})")

  if package not in valid_packages:
    errors.append(f"line {lineno}: invalid package {package!r} (expected one of {sorted(valid_packages)})")
  elif cls == "packaged" and package == "-":
    errors.append(f"line {lineno}: packaged entry {source} must name a package (omarchy or omarchy-settings)")
  elif cls == "conditional" and package != "-":
    errors.append(f"line {lineno}: conditional entry {source} must use '-' for package, got {package!r}")

  if cls == "packaged" and not dest.startswith("/"):
    errors.append(f"line {lineno}: packaged entry {source} must have an absolute dest, got {dest!r}")
  elif cls == "conditional" and not (dest.startswith("/") or dest.startswith("~/")):
    errors.append(f"line {lineno}: conditional entry {source} must have an absolute or ~/ dest, got {dest!r}")

  if dest in seen_dests:
    errors.append(f"line {lineno}: duplicate dest {dest} (first seen on line {seen_dests[dest]})")
  else:
    seen_dests[dest] = lineno

  if not mode_re.match(mode):
    errors.append(f"line {lineno}: invalid octal mode {mode!r} for {source}")

  rows.append((lineno, source, package, dest, mode, cls))

if not rows:
  errors.append("manifest contains no entries")

# Every live system file in these audited trees must be explicitly declared so
# new units, sleep hooks, initcpio hooks, libalpm hooks, or polkit policies
# cannot silently land under default/ without a packaging decision.
audited_dirs = (
  "default/systemd/user",
  "default/systemd/system",
  "default/systemd/system-sleep",
  "default/initcpio",
  "default/libalpm/hooks",
  "default/polkit",
)
for rel_dir in audited_dirs:
  dir_path = root / rel_dir
  if not dir_path.is_dir():
    errors.append(f"audited directory missing: {rel_dir}")
    continue
  for file_path in sorted(p for p in dir_path.rglob("*") if p.is_file()):
    rel = file_path.relative_to(root).as_posix()
    if rel not in seen_sources:
      errors.append(f"undeclared live system file: {rel} (add to default/package-manifest.tsv)")

if errors:
  print("\n".join(errors), file=sys.stderr)
  sys.exit(1)
PY
pass "default/package-manifest.tsv schema, paths, and audited tree coverage are valid"

pkgs_root_env=""
if find_omarchy_pkgs; then
  pkgs_root_env="$OMARCHY_PKGS_ROOT"
fi

ROOT="$ROOT" OMARCHY_PKGS_ROOT="$pkgs_root_env" python3 <<'PY'
import fnmatch
import os
import re
import shlex
import sys
import textwrap
from pathlib import Path

root = Path(os.environ["ROOT"])
pkgs_root_str = os.environ.get("OMARCHY_PKGS_ROOT", "")
manifest_path = root / "default/package-manifest.tsv"


class _ContinueLoop(Exception):
  pass


def strip_bash_comment(line):
  in_single = False
  in_double = False
  escaped = False
  brace_depth = 0
  for i, ch in enumerate(line):
    if escaped:
      escaped = False
      continue
    if ch == "\\" and not in_single:
      escaped = True
      continue
    if ch == "'" and not in_double:
      in_single = not in_single
      continue
    if ch == '"' and not in_single:
      in_double = not in_double
      continue
    if not in_single:
      if ch == "$" and i + 1 < len(line) and line[i + 1] == "{":
        brace_depth += 1
        continue
      if ch == "}" and brace_depth > 0:
        brace_depth -= 1
        continue
    if not in_single and not in_double and brace_depth == 0 and ch == "#":
      if i == 0 or line[i - 1] in " \t;(&|":
        return line[:i]
  return line


def logical_lines(text):
  raw_lines = textwrap.dedent(text).splitlines()
  out = []
  buf = ""
  for raw in raw_lines:
    cleaned = strip_bash_comment(raw).rstrip()
    if not cleaned and not buf:
      continue
    if cleaned.endswith("\\") and not cleaned.endswith("\\\\"):
      buf += cleaned[:-1] + " "
    else:
      line = (buf + cleaned).rstrip()
      buf = ""
      if line.strip():
        out.append(line)
  if buf.strip():
    out.append(buf.rstrip())
  return out


def extract_arrays(lines):
  arrays = {}
  i = 0
  while i < len(lines):
    s = lines[i].strip()
    m = re.match(r"^([A-Za-z_][A-Za-z0-9_]*)=\((.*)$", s)
    if m:
      name, rest = m.group(1), m.group(2)
      chunks = []
      while ")" not in rest and i + 1 < len(lines):
        chunks.append(rest)
        i += 1
        rest = lines[i].strip()
      before_close = rest.split(")", 1)[0]
      chunks.append(before_close)
      try:
        arrays[name] = shlex.split(" ".join(chunks))
      except ValueError:
        arrays[name] = []
    i += 1
  return arrays


def extract_package_body(lines):
  in_pkg = False
  body = []
  for line in lines:
    if not in_pkg:
      if re.match(r"^package\s*\(\s*\)\s*\{", line):
        in_pkg = True
      continue
    if re.match(r"^\}\s*$", line):
      break
    body.append(line)
  return body


def expand_vars(s, env):
  def repl_basename(m):
    var = m.group(1)
    if var in env:
      return env[var].rsplit("/", 1)[-1]
    return m.group(0)

  s = re.sub(r'\$\(basename\s+"?\$\{?([A-Za-z_][A-Za-z0-9_]*)\}?"?\)', repl_basename, s)
  s = re.sub(r"\$\{([A-Za-z_][A-Za-z0-9_]*)##\*/\}", repl_basename, s)

  def repl_braced(m):
    var = m.group(1)
    if var in ("pkgdir", "srcdir"):
      return m.group(0)
    return env.get(var, m.group(0))

  s = re.sub(r"\$\{([A-Za-z_][A-Za-z0-9_]*)\}", repl_braced, s)

  def repl_plain(m):
    var = m.group(1)
    if var in ("pkgdir", "srcdir"):
      return m.group(0)
    return env.get(var, m.group(0))

  s = re.sub(r"\$([A-Za-z_][A-Za-z0-9_]*)", repl_plain, s)
  return s


def strip_pkgdir(path):
  for prefix in ("$pkgdir", "${pkgdir}"):
    if path.startswith(prefix + "/"):
      return path[len(prefix):]
    if path == prefix:
      return "/"
  return None


def normalize_src(path):
  for prefix in ("$srcdir/omarchy/", "${srcdir}/omarchy/", "./"):
    if path.startswith(prefix):
      return path[len(prefix):]
  return path


def normalize_mode(mode):
  if not mode:
    return None
  if re.fullmatch(r"[0-7]{3}", mode):
    return "0" + mode
  if re.fullmatch(r"[0-7]{4}", mode):
    return mode
  return mode


def eval_file_test(op, raw_expr, env, src_root, copied_etc):
  expr = expand_vars(raw_expr, env).strip()
  try:
    parts = shlex.split(expr)
    target = parts[0] if parts else ""
  except ValueError:
    target = expr.strip("'\"")
  pkg_rel = strip_pkgdir(target)
  if pkg_rel is not None:
    rel = pkg_rel.lstrip("/")
    if copied_etc and rel.startswith("etc/"):
      p = src_root / rel
    else:
      return False
  else:
    p = src_root / normalize_src(target)
  return p.is_file() if op == "-f" else p.is_dir()


def parse_install_cmd(tokens, state):
  i = 1
  mode = None
  target_dir = None
  positional = []
  while i < len(tokens):
    tok = tokens[i]
    if tok == "--":
      positional.extend(tokens[i + 1:])
      break
    if tok.startswith("-") and len(tok) > 1:
      if tok == "-d" or (not tok.startswith("--") and "d" in tok[1:] and "m" not in tok[1:]):
        return
      if tok in ("-m", "--mode") and i + 1 < len(tokens):
        mode = normalize_mode(tokens[i + 1])
        i += 2
        continue
      if tok in ("-t", "--target-directory") and i + 1 < len(tokens):
        target_dir = tokens[i + 1]
        i += 2
        continue
      if tok in ("-o", "-g", "--owner", "--group") and i + 1 < len(tokens):
        i += 2
        continue
      m_short = re.match(r"^-[A-Za-z]*m([0-7]{3,4})$", tok)
      if m_short:
        mode = normalize_mode(m_short.group(1))
        i += 1
        continue
      if tok.startswith("--mode="):
        mode = normalize_mode(tok.split("=", 1)[1])
        i += 1
        continue
      if tok.startswith("--target-directory="):
        target_dir = tok.split("=", 1)[1]
        i += 1
        continue
      i += 1
      continue
    positional.append(tok)
    i += 1

  if target_dir is not None:
    dst_dir = strip_pkgdir(target_dir)
    if dst_dir is None:
      return
    dst_dir = dst_dir.rstrip("/")
    for src_tok in positional:
      src = normalize_src(src_tok)
      state["installed"].add((src, f"{dst_dir}/{Path(src).name}", mode))
    return

  if len(positional) < 2:
    return
  dst_raw = positional[-1]
  dst = strip_pkgdir(dst_raw)
  if dst is None:
    return
  srcs = positional[:-1]
  for src_tok in srcs:
    src = normalize_src(src_tok)
    final_dst = f"{dst.rstrip('/')}/{Path(src).name}" if dst.endswith("/") or len(srcs) > 1 else dst
    state["installed"].add((src, final_dst, mode))


def parse_mv_cmd(tokens, state):
  if not state["copied_etc"]:
    return
  positional = [t for t in tokens[1:] if not t.startswith("-")]
  if len(positional) != 2:
    return
  src_rel = strip_pkgdir(positional[0])
  dst_rel = strip_pkgdir(positional[1])
  if src_rel is None or dst_rel is None:
    return
  src = src_rel.lstrip("/")
  if src.startswith("etc/"):
    state["installed"].add((src, dst_rel, None))


def parse_cp_cmd(tokens, state):
  positional = [t for t in tokens[1:] if not t.startswith("-")]
  if len(positional) >= 2:
    src = normalize_src(positional[0]).rstrip("/.")
    dst = strip_pkgdir(positional[-1])
    if src == "etc" and dst is not None and dst.rstrip("/") in ("", "/etc"):
      state["copied_etc"] = True


def exec_simple(stmt, env, state, src_root):
  stmt = stmt.strip()
  if not stmt:
    return

  m_cont = re.match(r"^\[\[\s*(-[fd])\s+(.+?)\s*\]\]\s*\|\|\s*continue\s*$", stmt)
  if m_cont:
    if not eval_file_test(m_cont.group(1), m_cont.group(2), env, src_root, state["copied_etc"]):
      raise _ContinueLoop()
    return

  m_and = re.match(r"^\[\[\s*(-[fd])\s+(.+?)\s*\]\]\s*&&\s*(.+)$", stmt)
  if m_and:
    if eval_file_test(m_and.group(1), m_and.group(2), env, src_root, state["copied_etc"]):
      exec_simple(m_and.group(3), env, state, src_root)
    return

  m_not_or = re.match(r"^\[\[\s*!\s*(-[fd])\s+(.+?)\s*\]\]\s*\|\|\s*(.+)$", stmt)
  if m_not_or:
    if eval_file_test(m_not_or.group(1), m_not_or.group(2), env, src_root, state["copied_etc"]):
      exec_simple(m_not_or.group(3), env, state, src_root)
    return

  expanded = expand_vars(stmt, env)
  try:
    tokens = shlex.split(expanded)
  except ValueError:
    return
  if not tokens:
    return

  cmd = tokens[0]
  if cmd == "local":
    for tok in tokens[1:]:
      if "=" in tok:
        k, v = tok.split("=", 1)
        if re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*", k):
          env[k] = v
    return
  if re.fullmatch(r"[A-Za-z_][A-Za-z0-9_]*=.*", cmd) and len(tokens) == 1:
    k, v = cmd.split("=", 1)
    env[k] = v
    return
  if cmd == "install":
    parse_install_cmd(tokens, state)
  elif cmd == "mv":
    parse_mv_cmd(tokens, state)
  elif cmd == "cp":
    parse_cp_cmd(tokens, state)


def find_matching_block(lines, start_idx, open_re, close_re):
  depth = 1
  idx = start_idx
  while idx < len(lines):
    s = lines[idx].strip()
    if open_re.match(s):
      depth += 1
    elif close_re.match(s):
      depth -= 1
      if depth == 0:
        return idx
    idx += 1
  return len(lines) - 1


def exec_block(lines, env, arrays, state, src_root):
  if_stack = []  # list of (known, active)
  i = 0
  while i < len(lines):
    s = lines[i].strip()
    if not s:
      i += 1
      continue

    if re.match(r"^if\b", s):
      m_f = re.match(r"^if\s+\[\[\s*(-[fd])\s+(.+?)\s*\]\]\s*;\s*then\s*$", s)
      if m_f:
        val = eval_file_test(m_f.group(1), m_f.group(2), env, src_root, state["copied_etc"])
        if_stack.append((True, val))
      else:
        if_stack.append((False, True))
      i += 1
      continue
    if re.match(r"^elif\b", s):
      if if_stack:
        known, prev = if_stack.pop()
        if known and prev:
          if_stack.append((True, False))
        else:
          m_f = re.match(r"^elif\s+\[\[\s*(-[fd])\s+(.+?)\s*\]\]\s*;\s*then\s*$", s)
          if m_f:
            val = eval_file_test(m_f.group(1), m_f.group(2), env, src_root, state["copied_etc"])
            if_stack.append((True, val))
          else:
            if_stack.append((False, True))
      i += 1
      continue
    if s == "else":
      if if_stack:
        known, prev = if_stack.pop()
        if_stack.append((known, (not prev) if known else True))
      i += 1
      continue
    if s == "fi":
      if if_stack:
        if_stack.pop()
      i += 1
      continue

    if not all(active for _, active in if_stack):
      i += 1
      continue

    m_for = re.match(r"^for\s+([A-Za-z_][A-Za-z0-9_]*)\s+in\s+(.+?)(?:\s*;\s*do)?\s*$", s)
    if m_for:
      var, raw_items = m_for.group(1), m_for.group(2)
      body_start = i + 1
      if not s.endswith("do") and body_start < len(lines) and lines[body_start].strip() == "do":
        body_start += 1
      end_idx = find_matching_block(
        lines, body_start, re.compile(r"^(?:for|while)\b"), re.compile(r"^done\b")
      )
      body = lines[body_start:end_idx]
      try:
        item_tokens = shlex.split(raw_items)
      except ValueError:
        item_tokens = raw_items.split()
      values = []
      for tok in item_tokens:
        m_arr = re.fullmatch(r"\$\{([A-Za-z_][A-Za-z0-9_]*)\[@\]\}", tok)
        if m_arr:
          values.extend(arrays.get(m_arr.group(1), []))
          continue
        exp = expand_vars(tok, env)
        if any(ch in exp for ch in "*?["):
          matches = sorted(p.relative_to(src_root).as_posix() for p in src_root.glob(exp) if p.is_file())
          values.extend(matches)
        else:
          values.append(exp)
      for val in values:
        loop_env = dict(env)
        loop_env[var] = val
        try:
          exec_block(body, loop_env, arrays, state, src_root)
        except _ContinueLoop:
          continue
      i = end_idx + 1
      continue

    if re.match(r"^while\b", s):
      body_start = i + 1
      if not s.endswith("do") and body_start < len(lines) and lines[body_start].strip() == "do":
        body_start += 1
      end_idx = find_matching_block(
        lines, body_start, re.compile(r"^(?:for|while)\b"), re.compile(r"^done\b")
      )
      done_line = lines[end_idx].strip() if end_idx < len(lines) else ""
      body_text = "\n".join(lines[body_start:end_idx])
      if (
        "read" in s
        and re.search(r"<\s*[^\n]*default/package-manifest\.tsv", done_line)
        and re.search(r"\binstall\b(?![ \t]+-d\b)[^\n]*\$\{?pkgdir\b", body_text)
      ):
        pkgs = set(re.findall(r'==\s*["\']?(omarchy(?:-settings)?)["\']?', body_text))
        state["manifest_packages"].update(pkgs if pkgs else {"*"})
      i = end_idx + 1
      continue

    m_case = re.match(r"^case\s+(.+?)\s+in\s*$", s)
    if m_case:
      case_raw = expand_vars(m_case.group(1), env).strip()
      try:
        parts = shlex.split(case_raw)
        case_val = parts[0] if parts else ""
      except ValueError:
        case_val = case_raw.strip("'\"")
      end_idx = find_matching_block(
        lines, i + 1, re.compile(r"^case\b"), re.compile(r"^esac\b")
      )
      arm_lines = lines[i + 1:end_idx]
      j = 0
      matched = False
      while j < len(arm_lines) and not matched:
        arm_s = arm_lines[j].strip()
        m_pat = re.match(r"^([^()]+)\)(.*)$", arm_s)
        if not m_pat:
          j += 1
          continue
        pats = [p.strip().strip("'\"") for p in m_pat.group(1).split("|")]
        cmd_chunks = []
        rest = m_pat.group(2).strip()
        while True:
          if ";;" in rest:
            before = rest.split(";;", 1)[0].strip()
            if before:
              cmd_chunks.append(before)
            break
          if rest:
            cmd_chunks.append(rest)
          j += 1
          if j >= len(arm_lines):
            break
          rest = arm_lines[j].strip()
        if any(fnmatch.fnmatch(case_val, pat) for pat in pats):
          exec_block(cmd_chunks, env, arrays, state, src_root)
          matched = True
        j += 1
      i = end_idx + 1
      continue

    exec_simple(s, env, state, src_root)
    i += 1


def analyze_pkgbuild(text, src_root):
  lines = logical_lines(text)
  arrays = extract_arrays(lines)
  body = extract_package_body(lines)
  state = {
    "installed": set(),
    "copied_etc": False,
    "manifest_packages": set(),
  }
  exec_block(body, {}, arrays, state, src_root)
  return state


def pkgbuild_installs(analysis, package, source, dest, mode):
  if "*" in analysis["manifest_packages"] or package in analysis["manifest_packages"]:
    return True
  for s, d, m in analysis["installed"]:
    if s == source and d == dest and (m is None or m == mode):
      return True
  return False


def pkgbuild_installs_source(analysis, source):
  return any(s == source for s, _, _ in analysis["installed"])


# Self-tests exercising the PKGBUILD parity analyzer against real omarchy-pkgs
# idioms and verifying it rejects comments, non-installs, and incomplete loops.
selftest_errors = []


def expect(cond, msg):
  if not cond:
    selftest_errors.append(msg)


# 1. Direct install (single-line and multi-line) passes; comment/echo/wrong-dest/wrong-mode fail.
direct_pb = analyze_pkgbuild(
  """
  package() {
    # install -Dm644 default/systemd/user/bt-agent.service "$pkgdir/usr/lib/systemd/user/bt-agent.service"
    echo "default/systemd/user/omarchy-fcitx5.service /usr/lib/systemd/user/omarchy-fcitx5.service"
    install -Dm644 default/systemd/user/omarchy-sleep-lock.service \\
      "$pkgdir/usr/lib/systemd/user/omarchy-sleep-lock.service"
    install -Dm644 default/systemd/system-sleep/unmount-fuse \\
      "$pkgdir/usr/lib/systemd/system-sleep/unmount-fuse"
  }
  """,
  root,
)
expect(
  not pkgbuild_installs(direct_pb, "omarchy-settings", "default/systemd/user/bt-agent.service", "/usr/lib/systemd/user/bt-agent.service", "0644"),
  "commented-out install must not satisfy parity",
)
expect(
  not pkgbuild_installs(direct_pb, "omarchy-settings", "default/systemd/user/omarchy-fcitx5.service", "/usr/lib/systemd/user/omarchy-fcitx5.service", "0644"),
  "non-install echo mentioning source and dest must not satisfy parity",
)
expect(
  pkgbuild_installs(direct_pb, "omarchy-settings", "default/systemd/user/omarchy-sleep-lock.service", "/usr/lib/systemd/user/omarchy-sleep-lock.service", "0644"),
  "backslash-continued install must satisfy parity",
)
expect(
  not pkgbuild_installs(direct_pb, "omarchy-settings", "default/systemd/system-sleep/unmount-fuse", "/usr/lib/systemd/system-sleep/unmount-fuse", "0755"),
  "mode mismatch (0644 vs 0755) must fail parity",
)

# 2. Bare mention of default/package-manifest.tsv must NOT pass; real loop must pass for its package only.
fake_manifest_pb = analyze_pkgbuild(
  """
  # Consumes default/package-manifest.tsv (not yet wired)
  package() {
    echo "default/package-manifest.tsv"
  }
  """,
  root,
)
expect(
  not pkgbuild_installs(fake_manifest_pb, "omarchy-settings", "default/systemd/user/bt-agent.service", "/usr/lib/systemd/user/bt-agent.service", "0644"),
  "bare mention of default/package-manifest.tsv must not satisfy parity",
)

real_manifest_pb = analyze_pkgbuild(
  """
  package() {
    while IFS=$'\\t' read -r src pkg dst mode cls; do
      [[ -z $src || $src == \\#* ]] && continue
      [[ $cls == "packaged" && $pkg == "omarchy-settings" ]] || continue
      install -Dm"$mode" "$srcdir/omarchy/$src" "$pkgdir$dst"
    done < "$srcdir/omarchy/default/package-manifest.tsv"
  }
  """,
  root,
)
expect(
  pkgbuild_installs(real_manifest_pb, "omarchy-settings", "default/systemd/user/bt-agent.service", "/usr/lib/systemd/user/bt-agent.service", "0644"),
  "manifest-driven install loop must satisfy parity for its own package",
)
expect(
  not pkgbuild_installs(real_manifest_pb, "omarchy", "default/libalpm/hooks/00-omarchy-update-guard.hook", "/usr/share/libalpm/hooks/00-omarchy-update-guard.hook", "0644"),
  "manifest-driven loop filtered to omarchy-settings must not satisfy parity for omarchy",
)

# 3. Dynamic initcpio_dir + for-hook loop and for-unit nvpcr loop.
loops_pb = analyze_pkgbuild(
  """
  package() {
    local hook initcpio_dir="$pkgdir/usr/lib/initcpio"
    if [[ -f default/libalpm/hooks/91-omarchy-initcpio-rebuild.hook ]]; then
      initcpio_dir="$pkgdir/etc/initcpio"
    fi
    for hook in omarchy-snapshot-overlay omarchy-restore; do
      [[ -f default/initcpio/hooks/$hook ]] || continue
      install -Dm644 "default/initcpio/hooks/$hook" "$initcpio_dir/hooks/$hook"
      install -Dm644 "default/initcpio/install/$hook" "$initcpio_dir/install/$hook"
    done
    local unit
    for unit in systemd-tpm2-setup-early.service systemd-pcrproduct.service; do
      if [[ -f default/systemd/system/$unit.d/10-omarchy-nvpcr.conf ]]; then
        install -Dm644 "default/systemd/system/$unit.d/10-omarchy-nvpcr.conf" "$pkgdir/usr/lib/systemd/system/$unit.d/10-omarchy-nvpcr.conf"
      fi
    done
  }
  """,
  root,
)
expect(
  pkgbuild_installs(loops_pb, "omarchy-settings", "default/initcpio/hooks/omarchy-restore", "/etc/initcpio/hooks/omarchy-restore", "0644"),
  "dynamic initcpio_dir + for-hook loop must satisfy parity for /etc/initcpio/hooks/omarchy-restore",
)
expect(
  not pkgbuild_installs(loops_pb, "omarchy-settings", "default/initcpio/hooks/omarchy-restore", "/usr/lib/initcpio/hooks/omarchy-restore", "0644"),
  "reassigned initcpio_dir must not falsely match old /usr/lib/initcpio path",
)
expect(
  pkgbuild_installs(loops_pb, "omarchy-settings", "default/systemd/system/systemd-pcrproduct.service.d/10-omarchy-nvpcr.conf", "/usr/lib/systemd/system/systemd-pcrproduct.service.d/10-omarchy-nvpcr.conf", "0644"),
  "for-unit loop must satisfy parity for listed nvpcr drop-in",
)
expect(
  not pkgbuild_installs(loops_pb, "omarchy-settings", "default/systemd/system/systemd-pcrlogin@.service.d/10-omarchy-nvpcr.conf", "/usr/lib/systemd/system/systemd-pcrlogin@.service.d/10-omarchy-nvpcr.conf", "0644"),
  "for-unit loop must fail parity when a unit is omitted from the loop",
)

# 4. Polkit glob loop and etc-overrides array + case/mv.
glob_and_etc_pb = analyze_pkgbuild(
  """
  _etc_override_paths=(
    'etc/nsswitch.conf'
    'etc/cups/cups-files.conf'
  )
  package() {
    for policy in default/polkit/*.policy; do
      [[ -f $policy ]] && install -Dm644 "$policy" "$pkgdir/usr/share/polkit-1/actions/${policy##*/}"
    done
    cp -a etc/. "$pkgdir/etc/"
    for path in "${_etc_override_paths[@]}"; do
      case "$path" in
        'etc/nsswitch.conf')
          mv "$pkgdir/$path" "$pkgdir/usr/share/omarchy/etc-overrides/nsswitch.conf" ;;
        'etc/cups/cups-files.conf')
          [[ ! -f $pkgdir/$path ]] || mv "$pkgdir/$path" "$pkgdir/usr/share/omarchy/etc-overrides/cups-cups-files.conf" ;;
      esac
    done
  }
  """,
  root,
)
expect(
  pkgbuild_installs(glob_and_etc_pb, "omarchy", "default/polkit/org.omarchy.security-tpm.policy", "/usr/share/polkit-1/actions/org.omarchy.security-tpm.policy", "0644"),
  "glob loop with ${policy##*/} must satisfy parity for polkit policy",
)
expect(
  pkgbuild_installs(glob_and_etc_pb, "omarchy-settings", "etc/nsswitch.conf", "/usr/share/omarchy/etc-overrides/nsswitch.conf", "0644"),
  "cp -a etc/. + _etc_override_paths case/mv must satisfy parity for etc-overrides",
)
expect(
  pkgbuild_installs(glob_and_etc_pb, "omarchy-settings", "etc/cups/cups-files.conf", "/usr/share/omarchy/etc-overrides/cups-cups-files.conf", "0644"),
  "guarded [[ ! -f $pkgdir/$path ]] || mv must satisfy parity for existing etc-override",
)
expect(
  not pkgbuild_installs(glob_and_etc_pb, "omarchy-settings", "etc/security/faillock.conf", "/usr/share/omarchy/etc-overrides/security-faillock.conf", "0644"),
  "omitted etc-override must fail parity",
)

# 5. Conditional-file detection catches loop installs and ignores comments.
cond_pb = analyze_pkgbuild(
  """
  package() {
    # default/systemd/system/camlink-4k-loopback.service is conditional
    for svc in omarchy-hibernate-swap.service; do
      install -Dm644 "default/systemd/system/$svc" "$pkgdir/usr/lib/systemd/system/$svc"
    done
  }
  """,
  root,
)
expect(
  not pkgbuild_installs_source(cond_pb, "default/systemd/system/camlink-4k-loopback.service"),
  "comment mentioning conditional file must not be treated as a global install",
)
expect(
  pkgbuild_installs_source(cond_pb, "default/systemd/system/omarchy-hibernate-swap.service"),
  "loop installing conditional file globally must be detected",
)

if selftest_errors:
  print("\n".join(selftest_errors), file=sys.stderr)
  sys.exit(1)

if not pkgs_root_str:
  sys.exit(0)

pkgs_root = Path(pkgs_root_str)
pkgbuild_targets = {
  "omarchy": [
    pkgs_root / "omarchy/PKGBUILD",
    pkgs_root / "omarchy-dev/PKGBUILD",
  ],
  "omarchy-settings": [
    pkgs_root / "omarchy-settings/PKGBUILD",
    pkgs_root / "omarchy-settings-dev/PKGBUILD",
  ],
}

pkgbuild_analyses = {}
errors = []
for pkg, paths in pkgbuild_targets.items():
  for path in paths:
    if not path.is_file():
      errors.append(f"missing PKGBUILD for parity check: {path}")
    else:
      pkgbuild_analyses[path] = analyze_pkgbuild(path.read_text(), root)

for lineno, raw in enumerate(manifest_path.read_text().splitlines(), 1):
  stripped = raw.strip()
  if not stripped or stripped.startswith("#"):
    continue
  source, package, dest, mode, cls = raw.split("\t")
  if cls == "packaged":
    for pb_path in pkgbuild_targets[package]:
      analysis = pkgbuild_analyses.get(pb_path)
      if analysis is None:
        continue
      if not pkgbuild_installs(analysis, package, source, dest, mode):
        errors.append(
          f"{pb_path.relative_to(pkgs_root.parent)}: missing packaged file "
          f"{source} -> {dest} (mode {mode}, manifest line {lineno})"
        )
  elif cls == "conditional":
    # Hardware/feature-gated files must not be installed globally by omarchy-settings.
    for pb_path in pkgbuild_targets["omarchy-settings"]:
      analysis = pkgbuild_analyses.get(pb_path)
      if analysis is None:
        continue
      if pkgbuild_installs_source(analysis, source):
        errors.append(
          f"{pb_path.relative_to(pkgs_root.parent)}: installs conditional file "
          f"{source} globally (manifest line {lineno})"
        )

if errors:
  print("\n".join(errors), file=sys.stderr)
  sys.exit(1)
PY
pass "PKGBUILD parity analyzer handles direct installs, loops, initcpio_dir, globs, etc-overrides, and rejects false positives"

if [[ -n $pkgs_root_env ]]; then
  pass "default/package-manifest.tsv matches stable and -dev PKGBUILDs in omarchy-pkgs"
else
  skip "omarchy-pkgs PKGBUILD parity check: needs the omarchy-pkgs checkout; set OMARCHY_PKGS_PATH to it"
fi
