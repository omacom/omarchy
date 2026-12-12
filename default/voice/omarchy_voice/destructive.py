"""Confirmation hook for destructive commands in local Claude voice turns."""

import fcntl
import json
import os
from pathlib import Path
import re
import shlex
import subprocess
import sys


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
    return any(arg in _SESSION_ACTIONS for arg in args)
  if name == "uwsm":
    return "stop" in args
  if name == "hyprctl":
    return "exit" in args or any("hl.dsp.exit(" in arg for arg in args)
  if name in {"killall", "pkill"}:
    return any(os.path.basename(arg) in _SESSION_PROCESSES for arg in args)
  return name == "gio" and args[:1] == ["trash"] and "--empty" in args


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
      if token[0].lstrip("0123456789") in _OUTPUT_REDIRECTS and _device_path(shlex.split(target[0])[0]):
        return True
    elif token.lastgroup == "separator":
      if _command_destructive(words):
        return True
      words = []
    elif token.lastgroup == "word":
      words.append(shlex.split(token[0])[0])
    elif token.lastgroup == "invalid":
      return True
  return _command_destructive(words)


def _confirm(command: str) -> str:
  # pkexec authenticates a fixed no-op. The agent's command stays an argument
  # for display and Claude can only run it later with the desktop user's rights.
  display = "".join(char if char.isprintable() else " " for char in command).strip()
  argv = ["/usr/bin/true", display]
  try:
    subprocess.run(
      ["omarchy-shell", "-q", "omarchy.polkit", "expect", " ".join(argv), "Confirm Omarchy Voice command"],
      stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=2,
    )
  except (OSError, subprocess.TimeoutExpired):
    pass
  try:
    result = subprocess.run(
      ["/usr/bin/pkexec", "--disable-internal-agent", *argv],
      stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=120,
    )
  except (OSError, subprocess.TimeoutExpired):
    return UNAVAILABLE
  if result.returncode == 0:
    return ""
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
  sys.exit(_hook(Path(sys.argv[1]) if len(sys.argv) == 2 else None))
