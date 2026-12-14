"""Confirmation hook for destructive commands in local Claude voice turns."""

import fcntl
import json
import os
from pathlib import Path
import re
import secrets
import shlex
import subprocess
import sys
import unicodedata


CANCELLED = "I cancelled the command."
UNAVAILABLE = "I couldn't get confirmation, so I left the command unrun."

_SHELL_TOKEN = re.compile(
  r"""
  (?P<comment>\#[^\n]*)
  | (?P<redirect>&>>?|[0-9]*(?:<<<|<<-?|<&|<>|<|>>|>\||>&|>))
  | (?P<separator>&&|\|\||\|&|[;&|()\n])
  | (?P<word>(?:'[^']*'|"(?:[^"\\]|\\.)*"|\\.|[^ \t\r\n;&|()<>\\'"])+)
  | (?P<invalid>\S)
  """,
  re.VERBOSE | re.DOTALL,
)
_OUTPUT_REDIRECTS = {">", ">>", ">|", ">&", "&>", "&>>", "<>"}
_PREFIXES = {"!", "{", "}", "if", "then", "else", "elif", "while", "until", "do"}
_WRAPPERS = {"sudo", "pkexec", "env", "command", "exec", "nohup", "busybox", "xargs", "time"}
_SHELLS = {"bash", "sh", "zsh", "fish", "dash", "ksh"}
_ALWAYS_CONFIRM = {
  "rm", "rmdir", "unlink", "shred", "wipefs", "blkdiscard", "mkfs", "mkswap",
  "fdisk", "cfdisk", "sfdisk", "parted", "sgdisk",
  "shutdown", "poweroff", "reboot", "halt", "trash-empty", "empty-trash",
}
_SESSION_ACTIONS = {"exit", "logout", "halt", "poweroff", "reboot", "terminate-session", "terminate-user", "kill-session", "kill-user"}
_SESSION_PROCESSES = {"Hyprland", "hyprland", "uwsm", "systemd", "quickshell", "Xorg", "Xwayland"}
_OMARCHY_SYSTEM_ACTIONS = {"suspend", "hibernate", "logout", "reboot", "firmware", "shutdown"}
_ASSIGNMENT = re.compile(r"[A-Za-z_][A-Za-z_0-9]*=")


def _short_option(args: list[str], letter: str) -> bool:
  return any(re.fullmatch(r"-[a-zA-Z]+", arg) and letter in arg[1:] for arg in args)


def _device_path(arg: str) -> bool:
  return arg.startswith("/dev/") and arg not in {"/dev/null", "/dev/stdout", "/dev/stderr"} and not arg.startswith("/dev/fd/")


def _git_push_destructive(args: list[str]) -> bool:
  positionals = []
  repo_option = False
  arg_iter = iter(args)
  for arg in arg_iter:
    if arg == "--":
      positionals.extend(arg_iter)
      break
    if not arg.startswith("-") or arg == "-":
      positionals.append(arg)
      continue
    option, equals, _ = arg.partition("=")
    if option in {"-o", "--push-option", "--repo", "--receive-pack", "--exec", "--recurse-submodules"}:
      if not equals:
        next(arg_iter, None)
      repo_option |= option == "--repo"
    elif option in {"--force", "--force-with-lease", "--delete", "--mirror", "--prune"}:
      return True
    elif not option.startswith("-o") and (_short_option([option], "f") or _short_option([option], "d")):
      return True
  refspecs = positionals if repo_option else positionals[1:]
  return any(ref.startswith("+") or (ref.startswith(":") and len(ref) > 1) for ref in refspecs)


def _git_destructive(args: list[str]) -> bool:
  # Git accepts options such as -C <dir> and -c <key=value> before the subcommand.
  while args and args[0].startswith("-"):
    args = args[2:] if args[0] in {"-C", "-c", "--git-dir", "--work-tree", "--namespace", "--config-env"} else args[1:]
  if not args:
    return False
  action, *args = args
  if action == "clean":
    if "--" in args:
      args = args[:args.index("--")]
    return not ("--dry-run" in args or _short_option(args, "n"))
  if action == "reset":
    return "--hard" in args
  if action == "push":
    return _git_push_destructive(args)
  return (
    action in {"rebase", "rm"}
    or (action == "branch" and ("--delete" in args or _short_option(args, "d") or _short_option(args, "D")))
    or (action == "stash" and args[:1] in (["drop"], ["clear"]))
    or (action == "reflog" and args[:1] in (["expire"], ["delete"], ["drop"]))
  )


def _command_parts(words: list[str]) -> tuple[str, list[str]]:
  while words:
    executable, *args = words
    name = os.path.basename(executable)
    if name in _PREFIXES or _ASSIGNMENT.match(executable):
      words = args
    elif name in _WRAPPERS:
      while args and (args[0].startswith("-") or _ASSIGNMENT.match(args[0])):
        if args[0] == "--":
          args = args[1:]
          break
        if name == "command" and (_short_option(args[:1], "v") or _short_option(args[:1], "V")):
          return "", []
        args = args[2:] if args[0] in {"-u", "--user", "-g", "--group", "--unset", "-C", "--chdir"} else args[1:]
      words = args
    else:
      return name, args
  return "", []


def _command_destructive(name: str, args: list[str], piped: bool = False) -> bool:
  if name in _ALWAYS_CONFIRM or name.startswith("mkfs."):
    return args not in (["--help"], ["--version"])
  if name in {"chmod", "chown", "chgrp", "setfacl"}:
    return "--recursive" in args or _short_option(args, "R")
  if name in _SHELLS:
    for option, script in zip(args, args[1:]):
      if _short_option([option], "c"):
        return is_destructive(script)
    # A pipe can supply shell code the scanner cannot see.
    return piped
  if name == "find":
    if "-delete" in args:
      return True
    return any(
      _command_destructive(*_command_parts(args[index + 1:]))
      for index, arg in enumerate(args) if arg in {"-exec", "-execdir", "-ok", "-okdir"}
    )
  if name == "git":
    return _git_destructive(args)
  if name == "dd":
    return any(arg.startswith("of=") and _device_path(arg[3:]) for arg in args)
  if name == "tee":
    return any(_device_path(arg) for arg in args)
  if name in {"cp", "mv", "install", "rsync"}:
    return bool(args and _device_path(args[-1]))
  if name in {"systemctl", "loginctl"}:
    if any(arg in _SESSION_ACTIONS for arg in args):
      return True
    if name == "systemctl":
      units = {"omarchy-session.target", "omarchy-session-shutdown.target", "omarchy-hyprland.service"}
      return ("stop" in args or "restart" in args) and bool(units.intersection(args)) or (
        "start" in args and "omarchy-session-shutdown.target" in args
      )
  if name == "omarchy-system-session" or (name == "omarchy" and args[:2] == ["system", "session"]):
    return args[-1:] == ["stop"]
  if name in {"omarchy", "omarchy-system"}:
    if name == "omarchy" and args[:1] == ["system"]:
      args = args[1:]
    return bool(args and args[0] in _OMARCHY_SYSTEM_ACTIONS and not {"-h", "--help"}.intersection(args))
  if name == "uwsm":
    return "stop" in args
  if name == "hyprctl":
    return "exit" in args or any("hl.dsp.exit(" in arg for arg in args)
  if name in {"killall", "pkill"}:
    return any(os.path.basename(arg) in _SESSION_PROCESSES for arg in args)
  return name == "gio" and args[:1] == ["trash"] and "--empty" in args


def _shell_word(raw: str) -> str | None:
  # Bash removes an unquoted or double-quoted backslash-newline before parsing.
  if "\\\n" in raw:
    chars = iter(raw)
    spliced = []
    quote = ""
    for char in chars:
      if char == "\\" and quote != "'":
        escaped = next(chars, "")
        if escaped != "\n":
          spliced.extend((char, escaped))
        continue
      if char == quote:
        quote = ""
      elif not quote and char in "'\"":
        quote = char
      spliced.append(char)
    raw = "".join(spliced)
  return shlex.split(raw)[0] if raw else None


def _scan_heredocs(command: str, position: int, heredocs: list[tuple[str, bool, bool, bool]]) -> tuple[int, bool]:
  for delimiter, strip_tabs, quoted, runs_shell in heredocs:
    start = position
    while position < len(command):
      line_start = position
      end = command.find("\n", position)
      if end == -1:
        end = len(command)
      line = command[position:end]
      position = end + 1
      if (line.lstrip("\t") if strip_tabs else line) == delimiter:
        if runs_shell and is_destructive(command[start:line_start]):
          return position, True
        break
      if not quoted and ("$(" in line or "`" in line):
        return position, True
  return position, False


def is_destructive(command: str) -> bool:
  # A lexical check for common commands. Scripts and shell expansions can hide
  # side effects, so this must never be treated as a security boundary.
  words = []
  heredocs = []
  command_heredocs = []
  pipe_groups: list[tuple[str, bool]] = []
  position = 0
  piped = False
  while token := _SHELL_TOKEN.search(command, position):
    position = token.end()
    receives_pipe = piped or bool(pipe_groups and pipe_groups[-1][1])
    if token.lastgroup == "redirect":
      target = _SHELL_TOKEN.search(command, position)
      if target is None or target.lastgroup != "word":
        return True
      position = target.end()
      path = _shell_word(target[0])
      op = token[0].lstrip("0123456789")
      if path is None or (op in _OUTPUT_REDIRECTS and _device_path(path)):
        return True
      if op in {"<<", "<<-"}:
        quoted = any(char in target[0].replace("\\\n", "") for char in "\\'\"")
        command_heredocs.append((path, op == "<<-", quoted))
    elif token.lastgroup == "separator":
      name, args = _command_parts(words)
      if _command_destructive(name, args, receives_pipe and not command_heredocs):
        return True
      if command_heredocs:
        heredocs.extend((*doc, name in _SHELLS) for doc in command_heredocs)
        command_heredocs.clear()
      piped = token[0] in {"|", "|&"} or (piped and not words and token[0] == "\n")
      if token[0] == "(":
        pipe_groups.append((")", receives_pipe))
      elif token[0] == ")" and pipe_groups and pipe_groups[-1][0] == ")":
        pipe_groups.pop()
      words = []
      if token[0] == "\n" and heredocs:
        position, expanding = _scan_heredocs(command, position, heredocs)
        if expanding:
          return True
        heredocs.clear()
    elif token.lastgroup == "word":
      if token[0] == "{" and all(word in _PREFIXES or _ASSIGNMENT.match(word) for word in words):
        pipe_groups.append(("}", receives_pipe))
        continue
      elif not words and token[0] == "}" and pipe_groups and pipe_groups[-1][0] == "}":
        pipe_groups.pop()
      if (word := _shell_word(token[0])) is not None:
        words.append(word)
    elif token.lastgroup == "invalid":
      return True
  receives_pipe = piped or bool(pipe_groups and pipe_groups[-1][1])
  return _command_destructive(*_command_parts(words), receives_pipe and not command_heredocs)


def _display_command(command: str) -> str:
  display = []
  for char in command:
    if char == "\\":
      display.append("\\\\")
    elif char == "\n" or (char.isprintable() and unicodedata.category(char) not in {"Mn", "Me"}):
      display.append(char)
    else:
      display.append(ascii(char)[1:-1])
  return "".join(display)


def _confirm(command: str) -> str:
  display = _display_command(command)
  if not display.strip() or len(display) > 2048:
    return UNAVAILABLE

  ticket = "omarchy-voice-" + secrets.token_hex(12)

  def shell_reply(method: str, preview: str | None = None) -> str:
    argv = ["omarchy-shell"]
    if preview is not None:
      argv.append("--stdin")
    return subprocess.run(
      [*argv, "omarchy.polkit", method, ticket], input=preview or "",
      capture_output=True, text=True, check=True, timeout=2,
    ).stdout.strip()

  try:
    # Keep even a multi-line preview in one IPC field and out of process arguments.
    preview = {"command": display, "escaped": command != display}
    if shell_reply("expectVoice", json.dumps(preview, ensure_ascii=False) + "\n") != "ok":
      return UNAVAILABLE
    result = subprocess.run(
      ["/usr/bin/pkexec", "--disable-internal-agent", "/usr/bin/true", ticket],
      stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=120,
    )
    if result.returncode == 0 and shell_reply("takeVoiceConfirmation") == "ok":
      return ""
  except (OSError, ValueError, subprocess.SubprocessError):
    return UNAVAILABLE
  return CANCELLED if result.returncode == 126 else UNAVAILABLE


def _hook(status_path: Path | None) -> int:
  reason = UNAVAILABLE
  try:
    if status_path is not None:
      with status_path.open("a+", encoding="utf-8") as status:
        # Omarchy's polkit agent accepts one expected command label at a time.
        fcntl.flock(status, fcntl.LOCK_EX)
        status.seek(0)
        reason = status.read()
        if not reason:
          try:
            command = json.load(sys.stdin)["tool_input"]["command"]
            if not isinstance(command, str):
              raise TypeError("Bash hook command is not text")
            if is_destructive(command):
              reason = _confirm(command)
          except (ValueError, KeyError, TypeError, RecursionError):
            reason = UNAVAILABLE
          if reason:
            status.write(reason)
  except OSError:
    reason = UNAVAILABLE
  if reason:
    print(f"{reason} Do not retry this action in this turn.", file=sys.stderr)
    return 2
  return 0


if __name__ == "__main__":
  if len(sys.argv) == 3 and sys.argv[1] == "--ready":
    Path(sys.argv[2]).touch()
  else:
    sys.exit(_hook(Path(sys.argv[1]) if len(sys.argv) == 2 else None))
