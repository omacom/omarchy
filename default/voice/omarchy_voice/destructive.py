"""Confirmation hook for destructive commands in local Claude voice turns."""

import fcntl
import json
import os
from pathlib import Path
import re
import shlex
import subprocess
import sys
import tempfile


CANCELLED = "I cancelled the command."
UNAVAILABLE = "I couldn't get confirmation, so I left the command unrun."

_SHELL_TOKEN = re.compile(
  r"""
  (?P<comment>\#[^\n]*)
  | (?P<redirect>&>>?|[0-9]*(?:<<<|<<-?|<&|<>|<|>>|>\||>&|>))
  | (?P<separator>&&|\|\||[;&|()\n])
  | (?P<word>(?:'[^']*'|"(?:[^"\\]|\\.)*"|\\.|[^ \t\r\n;&|()<>\\'"])+)
  | (?P<invalid>\S)
  """,
  re.VERBOSE | re.DOTALL,
)
_OUTPUT_REDIRECTS = {">", ">>", ">|", ">&", "&>", "&>>", "<>"}
_PREFIXES = {"!", "{", "}", "if", "then", "else", "elif", "while", "until", "do"}
_WRAPPERS = {"sudo", "pkexec", "env", "command", "exec", "nohup", "busybox", "xargs"}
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


def _git_destructive(args: list[str]) -> bool:
  # Git accepts options such as -C <dir> and -c <key=value> before the subcommand.
  while args and args[0].startswith("-"):
    args = args[2:] if args[0] in {"-C", "-c", "--git-dir", "--work-tree", "--namespace", "--config-env"} else args[1:]
  if not args:
    return False
  action, *args = args
  if action == "clean":
    return not ("--dry-run" in args or _short_option(args, "n"))
  if action == "reset":
    return "--hard" in args
  if action == "push":
    return "--force" in args or _short_option(args, "f") or any(
      arg.startswith(("+", "--force-with-lease")) for arg in args
    )
  return (
    action in {"rebase", "rm"}
    or (action == "branch" and _short_option(args, "D"))
    or (action == "stash" and args[:1] in (["drop"], ["clear"]))
    or (action == "reflog" and args[:1] in (["expire"], ["delete"], ["drop"]))
  )


def _command_destructive(words: list[str]) -> bool:
  while words:
    executable, *args = words
    name = os.path.basename(executable)
    if name in _PREFIXES or _ASSIGNMENT.match(executable):
      words = args
    elif name in _WRAPPERS:
      if name == "command" and ("-v" in args or "-V" in args):
        return False
      while args and (args[0].startswith("-") or _ASSIGNMENT.match(args[0])):
        args = args[2:] if args[0] in {"-u", "--user", "-g", "--group", "--unset", "-C", "--chdir"} else args[1:]
      words = args
    else:
      break
  else:
    return False

  if name in _ALWAYS_CONFIRM or name.startswith("mkfs."):
    return args not in (["--help"], ["--version"])
  if name in {"chmod", "chown", "chgrp", "setfacl"}:
    return "--recursive" in args or _short_option(args, "R")
  if name in {"bash", "sh", "zsh", "fish"}:
    for option, script in zip(args, args[1:]):
      if _short_option([option], "c"):
        return is_destructive(script)
  if name == "find":
    if "-delete" in args:
      return True
    return any(
      _command_destructive(args[index + 1:])
      for index, arg in enumerate(args) if arg in {"-exec", "-execdir", "-ok", "-okdir"}
    )
  if name == "git":
    return _git_destructive(args)
  if name == "dd":
    return any(arg.startswith("of=") and _device_path(arg[3:]) for arg in args)
  if name in {"cp", "mv", "install", "tee", "rsync"}:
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


def is_destructive(command: str) -> bool:
  # A lexical check for common commands. Scripts and shell expansions can hide
  # side effects, so this must never be treated as a security boundary.
  words = []
  tokens = _SHELL_TOKEN.finditer(command)
  for token in tokens:
    if token.lastgroup == "redirect":
      target = next(tokens, None)
      if target is None or target.lastgroup != "word":
        return True
      path = _shell_word(target[0])
      if path is None or (token[0].lstrip("0123456789") in _OUTPUT_REDIRECTS and _device_path(path)):
        return True
    elif token.lastgroup == "separator":
      if _command_destructive(words):
        return True
      words = []
    elif token.lastgroup == "word":
      if (word := _shell_word(token[0])) is not None:
        words.append(word)
    elif token.lastgroup == "invalid":
      return True
  return _command_destructive(words)


def _confirm(command: str) -> str:
  display = "".join(char if char.isprintable() or char == "\n" else ascii(char)[1:-1] for char in command).strip()
  if not display or len(display) > 2048:
    return UNAVAILABLE

  def shell_reply(method: str, ticket: str) -> str:
    return subprocess.run(
      ["omarchy-shell", "omarchy.polkit", method, ticket],
      stdin=subprocess.DEVNULL, capture_output=True, text=True, check=True, timeout=2,
    ).stdout.strip()

  try:
    runtime = Path(os.environ.get("XDG_RUNTIME_DIR") or f"/run/user/{os.getuid()}")
    # The shell reads the preview before pkexec starts. Only the ticket reaches argv.
    with tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", prefix="omarchy-voice-", dir=runtime) as preview:
      ticket = Path(preview.name).name
      json.dump({"ticket": ticket, "command": display}, preview, ensure_ascii=False)
      preview.flush()
      if shell_reply("expectVoice", ticket) != "ok":
        return UNAVAILABLE
    result = subprocess.run(
      ["/usr/bin/pkexec", "--disable-internal-agent", "/usr/bin/true", ticket],
      stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=120,
    )
    if result.returncode == 0 and shell_reply("takeVoicePresentation", ticket) == "ok":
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
