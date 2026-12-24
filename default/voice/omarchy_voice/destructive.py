"""Confirmation hook for destructive commands in local Claude voice turns."""

import os
import re
import shlex
import subprocess
import unicodedata
from collections.abc import Callable
from dataclasses import dataclass, field
from functools import partial
from getopt import GetoptError, gnu_getopt
from pathlib import Path
from threading import Event

from .language import normalize_spoken_command, voice_phrase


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
_WRAPPERS = {
  "sudo", "pkexec", "env", "command", "exec", "nohup", "busybox", "xargs", "time",
  "nice", "ionice", "timeout", "stdbuf", "setsid", "chrt",
}
_WRAPPER_VALUE_OPTIONS = {
  "sudo": {
    "-u", "--user", "-g", "--group", "-C", "--close-from", "-D", "--chdir",
    "-h", "--host", "-p", "--prompt", "-r", "--role", "-t", "--type",
    "-T", "--command-timeout", "-U", "--other-user",
  },
  "pkexec": {"--user"},
  "env": {"-u", "--unset", "-C", "--chdir", "-a", "--argv0"},
  # --eof, --replace and --max-lines take a value only after "=".
  "xargs": {
    "-a", "--arg-file", "-d", "--delimiter", "-E", "-I", "-L", "-n", "--max-args",
    "-P", "--max-procs", "-s", "--max-chars", "--process-slot-var",
  },
  "nice": {"-n", "--adjustment"},
  "ionice": {"-c", "--class", "-n", "--classdata", "-p", "--pid", "-P", "--pgid", "-u", "--uid"},
  "timeout": {"-k", "--kill-after", "-s", "--signal"},
  "stdbuf": {"-i", "--input", "-o", "--output", "-e", "--error"},
  "chrt": {"-p", "--pid"},
  "time": {"-f", "--format", "-o", "--output"},
}
_SHELLS = {"bash", "sh", "zsh", "fish", "dash", "ksh"}
_POWER_ACTIONS = {
  "shutdown": "shutdown", "poweroff": "shutdown", "halt": "shutdown", "reboot": "reboot",
  "firmware": "firmware", "suspend": "suspend", "hibernate": "hibernate",
}
_ACTION_TEXT = {
  "unknown": ("omarchy-i18n voice.confirmUnknown", "run this command"),
  "trash": ("omarchy-i18n voice.confirmTrash", "empty the trash"),
  "shutdown": ("omarchy-i18n voice.confirmShutdown", "shut down"),
  "logout": ("omarchy-i18n voice.confirmLogout", "log out"),
  "reboot": ("omarchy-i18n voice.confirmReboot", "reboot"),
  "firmware": ("omarchy-i18n voice.confirmFirmware", "reboot into firmware setup"),
  "suspend": ("omarchy-i18n voice.confirmSuspend", "suspend the computer"),
  "hibernate": ("omarchy-i18n voice.confirmHibernate", "hibernate the computer"),
  "disk": ("omarchy-i18n voice.confirmDisk", "overwrite the disk %1"),
  "overwrite": ("omarchy-i18n voice.confirmOverwrite", "overwrite %1"),
  "findDelete": ("omarchy-i18n voice.confirmFindDelete", "delete matching files in %1"),
  "gitClean": ("omarchy-i18n voice.confirmGitClean", "delete untracked files with Git clean in %1"),
  "gitReset": ("omarchy-i18n voice.confirmGitReset", "discard changes with Git reset in %1"),
  "format": ("omarchy-i18n voice.confirmFormat", "format the disk %1"),
}
_MULTIPLE_PATH_ACTIONS = {
  "disk": ("omarchy-i18n voice.confirmManyDisks", "overwrite %1 disk targets"),
  "overwrite": ("omarchy-i18n voice.confirmManyOverwrites", "overwrite %1 targets"),
  "findDelete": ("omarchy-i18n voice.confirmFindRoots", "delete matching files across %1 locations"),
}
_SESSION_ACTIONS = {"exit", "logout", "terminate-session", "terminate-user", "kill-session", "kill-user"}
_OMARCHY_SYSTEM_ACTIONS = {"suspend", "hibernate", "logout", "reboot", "firmware", "shutdown"}
_ASSIGNMENT = re.compile(r"[A-Za-z_][A-Za-z_0-9]*=")
_CREDENTIAL_NAME = r"\b(?:[\w-]*[-_])?(?:password|passwd|token|api[-_]?key|secret)(?:[-_][\w-]+)?\b"
_DOUBLE_QUOTED_VALUE = r'(?:\\.|[^"\\])*'
_CREDENTIAL_WORD_PART = rf"""(?:'[^']*'|"{_DOUBLE_QUOTED_VALUE}"|\\.|[^\s'";&|()<>\\])"""
_SECRET = re.compile(
  rf"""
  (?P<label>
    (?:(?P<quote>(?P<double>")|')(?:\\.|[^\s'";&|()<>])*?)?
    (?:\b(?:authorization|x-api-key):[ \t]*(?:(?:bearer|basic)[ \t]+)?
        |\bbearer[ \t]+
        |{_CREDENTIAL_NAME}(?:=|[ \t]*:[ \t]*)
        |--{_CREDENTIAL_NAME}[ \t]+)
  )
  (?(quote)(?P<quoted>(?(double){_DOUBLE_QUOTED_VALUE}|[^']*))(?P=quote)(?P<suffix>{_CREDENTIAL_WORD_PART}*)
    |(?P<value>{_CREDENTIAL_WORD_PART}+))
  """,
  re.IGNORECASE | re.VERBOSE | re.DOTALL,
)


@dataclass(frozen=True)
class Action:
  kind: str
  targets: tuple[str, ...] = ()
  more: bool = False


UNKNOWN = Action("unknown")


def _operands(args: list[str], switches: str = "", long_switches: frozenset[str] = frozenset()) -> tuple[str, ...]:
  if "--" in args:
    options, operands = args[:args.index("--")], args[args.index("--") + 1:]
  else:
    options, operands = args, []
  targets = []
  for arg in options:
    if not arg.startswith("-") or arg == "-":
      targets.append(arg)
    elif arg.startswith("--"):
      if arg.split("=", 1)[0] not in long_switches:
        return ()
    elif not set(arg[1:]).issubset(switches):
      return ()
  return tuple(targets + operands)


def _short_option(args: list[str], letter: str) -> bool:
  return any(re.fullmatch(r"-[a-zA-Z]+", arg) and letter in arg[1:] for arg in args)


def _device_path(arg: str) -> bool:
  return arg.startswith("/dev/") and arg not in {"/dev/null", "/dev/stdout", "/dev/stderr"} and not arg.startswith("/dev/fd/")


def _git_action(args: list[str]) -> Action | None:
  # Git accepts options such as -C <dir> and -c <key=value> before the subcommand.
  directory = ""
  worktree_override = False
  while args and args[0].startswith("-"):
    option = args[0]
    if option == "-C" and len(args) > 1 and args[1]:
      directory = os.path.join(directory, args[1])
    elif option.startswith("-C") and len(option) > 2:
      directory = os.path.join(directory, option[2:])
    if option.split("=", 1)[0] in {"-c", "--git-dir", "--work-tree", "--config-env"} or (
      option.startswith("-c") and len(option) > 2
    ):
      worktree_override = True
    args = args[2:] if args[0] in {"-C", "-c", "--git-dir", "--work-tree", "--namespace", "--config-env"} else args[1:]
  if not args:
    return None
  action, *args = args
  targets = (directory,) if directory else ()
  if action == "clean":
    options = args[:args.index("--")] if "--" in args else args
    if "--dry-run" not in options and not _short_option(options, "n"):
      force = options.count("--force") + sum(arg.count("f") for arg in options if re.fullmatch(r"-[a-zA-Z]+", arg))
      more = force > 1 or any(_short_option(options, flag) for flag in "dxX")
      return UNKNOWN if worktree_override else Action("gitClean", targets, more=more)
  if action == "reset" and "--hard" in args:
    options = args[:args.index("--")] if "--" in args else args
    return UNKNOWN if worktree_override else Action("gitReset", targets, more="--recurse-submodules" in options)
  return None


def _has_short_flag(option: str, flag: str, value_opts: set[str]) -> bool:
  if option.startswith("--") or not option.startswith("-") or len(option) < 2:
    return False
  short_value_chars = {opt[1] for opt in value_opts if len(opt) == 2 and opt.startswith("-")}
  for char in option[1:]:
    if char == flag:
      return True
    if char in short_value_chars:
      return False
  return False


def _takes_next_arg(option: str, value_opts: set[str]) -> bool:
  if option in value_opts:
    return True
  if option.startswith("--") or not option.startswith("-") or len(option) <= 2:
    return False
  short_value_chars = {opt[1] for opt in value_opts if len(opt) == 2 and opt.startswith("-")}
  for index, char in enumerate(option[1:], 1):
    if char in short_value_chars:
      return index == len(option) - 1
  return False


def _env_split_string(option: str, args: list[str], value_opts: set[str]) -> tuple[str, list[str]] | None:
  if option == "--split-string":
    return (args[1], args[2:]) if len(args) > 1 else ("", [])
  if option.startswith("--split-string="):
    return option.split("=", 1)[1], args[1:]
  if option.startswith("--") or not option.startswith("-"):
    return None
  short_value_chars = {opt[1] for opt in value_opts if len(opt) == 2 and opt.startswith("-")}
  for index, char in enumerate(option[1:], 1):
    if char == "S":
      if index == len(option) - 1:
        return (args[1], args[2:]) if len(args) > 1 else ("", [])
      return option[index + 1:], args[1:]
    if char in short_value_chars:
      return None
  return None


def _command_parts(words: list[str]) -> tuple[str, list[str], bool]:
  wrapped_directory = False
  env_splits = 0
  while words:
    executable, *args = words
    name = os.path.basename(executable)
    if name in _PREFIXES or _ASSIGNMENT.match(executable):
      words = args
    elif name in _WRAPPERS:
      value_opts = _WRAPPER_VALUE_OPTIONS.get(name, set())
      if name == "xargs":
        # xargs appends stdin items, so static args are not the full target list.
        wrapped_directory = True
      chrt_pid = False
      while args and (args[0].startswith("-") or _ASSIGNMENT.match(args[0])):
        if args[0] == "--":
          args = args[1:]
          break
        if name == "command" and (_short_option(args[:1], "v") or _short_option(args[:1], "V")):
          return "", [], False
        option = args[0]
        if name == "env" and env_splits < 4 and (split := _env_split_string(option, args, value_opts)) is not None:
          env_splits += 1
          try:
            args = shlex.split(split[0]) + split[1]
          except ValueError:
            return "", [], False
          continue
        if option.split("=", 1)[0] == "--chdir" or (
          name == "env" and _has_short_flag(option, "C", value_opts)
        ) or (
          name == "sudo" and _has_short_flag(option, "D", value_opts)
        ):
          wrapped_directory = True
        if name == "chrt" and (option in {"-p", "--pid"} or _short_option([option], "p")):
          chrt_pid = True
        args = args[2:] if _takes_next_arg(option, value_opts) else args[1:]
      if name == "timeout" and args:
        args = args[1:]
      elif name == "chrt" and not chrt_pid and args and args[0].isdigit():
        args = args[1:]
      words = args
    else:
      return name, args, wrapped_directory
  return "", [], False


def _command_action(name: str, args: list[str], stdin_supplied: bool = False) -> Action | None:
  help_only = args in (["--help"], ["--version"])
  if name == "shred" and not (_short_option(args, "u") or any(arg.split("=", 1)[0] == "--remove" for arg in args)):
    return None if help_only else Action("overwrite", _operands(args, "fvxz"))
  if name in {"rm", "rmdir", "unlink", "shred"}:
    kind = "delete"
    more = False
    options = args[:args.index("--")] if "--" in args else args
    if name == "rm":
      targets = _operands(args, "dfiIrRv", frozenset({
        "--dir", "--force", "--interactive", "--no-preserve-root", "--one-file-system",
        "--preserve-root", "--recursive", "--verbose",
      }))
      more = "--no-preserve-root" in options
    elif name == "rmdir":
      targets = _operands(args, "pv", frozenset({"--parents", "--ignore-fail-on-non-empty", "--verbose"}))
      if "--parents" in options or _short_option(options, "p"):
        kind = "deleteParents"
    elif name == "shred":
      targets = _operands(args, "fuvxz", frozenset({"--remove"}))
    else:
      targets = _operands(args)
    return None if help_only else Action(kind, targets, more=more)
  if name == "btrfs":
    btrfs_args = list(args)
    while btrfs_args and btrfs_args[0].startswith("-"):
      opt = btrfs_args[0]
      if opt in {"-h", "--help", "--version"}:
        return None
      btrfs_args = btrfs_args[2:] if opt == "--format" else btrfs_args[1:]
    if len(btrfs_args) >= 2 and btrfs_args[0] in {"subvolume", "subvol"} and btrfs_args[1] in {"delete", "del"}:
      sub_args = btrfs_args[2:]
      options = sub_args[:sub_args.index("--")] if "--" in sub_args else sub_args
      if {"-h", "--help"}.intersection(options):
        return None
      more = "--recursive" in options or _short_option(options, "R")
      targets = _operands(sub_args, "cCRv", frozenset({"--commit-after", "--commit-each", "--recursive", "--verbose"}))
      return Action("delete", targets, more=more)
  if name in {"mkfs", "mkswap"} or name.startswith("mkfs."):
    return None if help_only else Action("format", _operands(args))
  if name in {"wipefs", "blkdiscard"}:
    if help_only:
      return None
    disks = _operands(args)
    return Action("disk", disks) if disks and all(map(_device_path, disks)) else UNKNOWN
  if name == "shutdown":
    if help_only:
      return None
    try:
      options, _ = gnu_getopt(args, "aFfHhKPkcrt:", ["halt", "help", "kexec", "no-wall", "poweroff", "reboot", "show"])
    except GetoptError:
      return UNKNOWN
    flags = [flag for flag, _ in options]
    if "-k" in flags or "--help" in flags:
      return None
    action = next((flag for flag in reversed(flags) if flag not in {"-a", "-f", "-F", "-t", "--no-wall"}), "")
    if action in {"-c", "--show"}:
      return None
    return Action("reboot" if action in {"-K", "--kexec", "-r", "--reboot"} else "shutdown")
  if name in _POWER_ACTIONS:
    return None if help_only else Action(_POWER_ACTIONS[name])
  if name in {"trash-empty", "empty-trash"}:
    return None if help_only else Action("trash")
  if name in _SHELLS:
    for option, script in zip(args, args[1:]):
      if _short_option([option], "c"):
        return classify(script, stdin_supplied)
    # Input on stdin can supply shell code beyond the command line.
    return UNKNOWN if stdin_supplied else None
  if name == "find":
    if "-delete" in args:
      roots = []
      roots_start = next((i for i, arg in enumerate(args) if arg not in {"-H", "-L", "-P"}), len(args))
      for arg in args[roots_start:]:
        if arg.startswith("-") or arg in {"!", "("}:
          break
        roots.append(arg)
      if not roots and args and args[roots_start:roots_start + 1] not in (["-delete"], ["-type"], ["-name"]):
        return UNKNOWN
      more = bool({"-H", "-L"}.intersection(args[:roots_start])) or "-follow" in args
      return Action("findDelete", tuple(roots), more=more)
    for index, arg in enumerate(args):
      if arg in {"-exec", "-execdir", "-ok", "-okdir"}:
        executable, operands, _ = _command_parts(args[index + 1:])
        if _command_action(executable, operands):
          return UNKNOWN
  if name == "git":
    return _git_action(args)
  if name == "omarchy" and args[:2] in (["pkg", "drop"], ["pkg", "remove"]):
    return Action("package", _operands(args[2:]), more=True)
  if name in {"omarchy-pkg-drop", "omarchy-pkg-remove"}:
    return None if help_only else Action("package", _operands(args), more=True)
  if name == "pacman" and ("--remove" in args or _short_option(args, "R")):
    options = args[:args.index("--")] if "--" in args else args
    widening = {"--recursive", "--cascade", "--nosave"}
    more = any(_short_option(options, flag) for flag in "scn") or bool(widening.intersection(options))
    targets = _operands(args, "Rnsc", frozenset({"--remove", "--recursive", "--cascade", "--nosave"}))
    return None if help_only else Action("package", targets, more=more)
  if name in {"dd", "tee"}:
    devices = tuple(arg[3:] for arg in args if arg.startswith("of=")) if name == "dd" else tuple(args)
    disks = tuple(path for path in devices if _device_path(path))
    if not disks:
      return None
    if name == "dd" and len(devices) != 1:
      return UNKNOWN
    if name == "tee" and _operands(args, "ip", frozenset({"--ignore-interrupts", "--output-error"})) != disks:
      return UNKNOWN
    return Action("disk", disks)
  if name == "uwsm" and args[:1] == ["stop"]:
    return Action("logout")
  if name in {"systemctl", "loginctl"}:
    end_options = args.index("--") if "--" in args else len(args)
    operands = []
    when = None
    dry_run = False
    option_values = iter(args[:end_options])
    for arg in option_values:
      if arg in {"-h", "--help", "--version"}:
        return None
      if arg == "--dry-run":
        dry_run = True
      elif arg == "--when":
        when = next(option_values, None)
      elif arg.startswith("--when="):
        when = arg.removeprefix("--when=")
      elif arg in {"--message", "--reboot-argument", "--host", "-H", "--machine", "-M"}:
        next(option_values, None)
      elif not arg.startswith("-"):
        operands.append(arg)
    operands.extend(args[end_options + 1:])
    if name == "systemctl" and len(operands) == 1:
      if operands[0] in {"halt", "poweroff", "reboot"} and when in {"", "cancel", "show"}:
        return None
      if operands[0] in {"exit", "halt", "poweroff", "reboot", "suspend", "hibernate"} and dry_run:
        return None
    for index, arg in enumerate(args):
      if arg in _SESSION_ACTIONS:
        return Action("logout", _operands(args[index + 1:]))
      if arg in _POWER_ACTIONS and (name == "systemctl" or arg not in {"suspend", "hibernate", "firmware", "shutdown"}):
        return Action(_POWER_ACTIONS[arg])
    if name == "systemctl":
      units = {"omarchy-session.target", "omarchy-session-shutdown.target", "omarchy-hyprland.service"}
      if ("stop" in args or "restart" in args) and units.intersection(args) or (
        "start" in args and "omarchy-session-shutdown.target" in args
      ):
        return Action("logout")
  if name == "omarchy-system-session" or (name == "omarchy" and args[:2] == ["system", "session"]):
    return Action("logout") if args[-1:] == ["stop"] else None
  if name in {"omarchy", "omarchy-system"}:
    if name == "omarchy" and args[:1] == ["system"]:
      args = args[1:]
    if args and args[0] in _OMARCHY_SYSTEM_ACTIONS and not {"-h", "--help"}.intersection(args):
      return Action(args[0])
  if name.startswith("omarchy-system-") and name.removeprefix("omarchy-system-") in _OMARCHY_SYSTEM_ACTIONS:
    return None if help_only else Action(name.removeprefix("omarchy-system-"))
  if name == "hyprctl":
    if "exit" in args or any("hl.dsp.exit(" in arg for arg in args):
      return Action("logout")
  if name == "gio" and args[:1] == ["trash"] and "--empty" in args:
    return Action("trash")
  return None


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
        if runs_shell and classify(command[start:line_start]):
          return position, True
        break
      if not quoted and ("$(" in line or "`" in line):
        return position, True
    else:
      if runs_shell and classify(command[start:]):
        return position, True
  return position, False


def classify(command: str, stdin_supplied: bool = False) -> Action | None:
  # This safety net scans common commands for honest mistakes. Scripts, expansions and complex Bash syntax can hide side effects.
  # Parsing is approximate around wrapper options, piped shell arguments, Git clean exclusions and arithmetic shifts.
  words = []
  heredocs = []
  command_heredocs = []
  pipe_groups: list[tuple[str, bool]] = []
  position = 0
  piped = False
  here_string = False
  action = None
  changes_directory = False
  while token := _SHELL_TOKEN.search(command, position):
    position = token.end()
    receives_stdin = stdin_supplied or piped or bool(pipe_groups and pipe_groups[-1][1])
    if token.lastgroup == "redirect":
      target = _SHELL_TOKEN.search(command, position)
      if target is None or target.lastgroup != "word":
        return UNKNOWN
      position = target.end()
      path = _shell_word(target[0])
      op = token[0].lstrip("0123456789")
      if path is None:
        return UNKNOWN
      if op in _OUTPUT_REDIRECTS and _device_path(path):
        action = UNKNOWN if action else Action("disk", (path,))
      if op in {"<<", "<<-"}:
        quoted = any(char in target[0].replace("\\\n", "") for char in "\\'\"")
        command_heredocs.append((path, op == "<<-", quoted))
      elif op == "<<<" and token[0].lstrip("0") == op:
        here_string = True
    elif token.lastgroup == "separator":
      name, args, wrapped_directory = _command_parts(words)
      changes_directory |= name in {"cd", "pushd", "popd"}
      if found := _command_action(name, args, here_string or (receives_stdin and not command_heredocs)):
        action = UNKNOWN if action or changes_directory or wrapped_directory else found
      if command_heredocs:
        heredocs.extend((*doc, name in _SHELLS) for doc in command_heredocs)
        command_heredocs.clear()
      piped = token[0] in {"|", "|&"} or (piped and not words and token[0] == "\n")
      if token[0] == "(":
        pipe_groups.append((")", receives_stdin))
      elif token[0] == ")" and pipe_groups and pipe_groups[-1][0] == ")":
        pipe_groups.pop()
      words = []
      here_string = False
      if token[0] == "\n" and heredocs:
        position, expanding = _scan_heredocs(command, position, heredocs)
        if expanding:
          return UNKNOWN
        heredocs.clear()
    elif token.lastgroup == "word":
      if token[0] == "{" and all(word in _PREFIXES or _ASSIGNMENT.match(word) for word in words):
        pipe_groups.append(("}", receives_stdin))
        continue
      elif not words and token[0] == "}" and pipe_groups and pipe_groups[-1][0] == "}":
        pipe_groups.pop()
      if (word := _shell_word(token[0])) is not None:
        words.append(word)
    elif token.lastgroup == "invalid":
      return UNKNOWN
  receives_stdin = stdin_supplied or piped or bool(pipe_groups and pipe_groups[-1][1])
  name, args, wrapped_directory = _command_parts(words)
  found = _command_action(name, args, here_string or (receives_stdin and not command_heredocs))
  return UNKNOWN if found and (action or changes_directory or wrapped_directory) else action or found


def _redact_secrets(text: str) -> str:
  def redact(match: re.Match) -> str:
    unquoted = match["suffix"] or match["value"] or ""
    if not match["quoted"] and re.fullmatch(r"""(?:''|"")*""", unquoted):
      return match[0]
    return match["label"] + "[redacted]" + (match["quote"] or "")

  return _SECRET.sub(redact, text)


def display_command(command: str) -> str:
  display = []
  for char in _redact_secrets(command):
    if char == "\\":
      display.append("\\\\")
    elif (
      char.isprintable() and not unicodedata.category(char).startswith("M")
      and unicodedata.bidirectional(char) not in {"R", "AL", "AN"}
      and char not in "\u115f\u1160\u2800\u3164\uffa0"
    ):
      display.append(char)
    else:
      display.append(ascii(char)[1:-1])
  return "".join(display)


def _text(invocation: str, english: str, *args: str, language: str = "") -> str:
  command, key = invocation.split()
  if language:
    value = voice_phrase(language, key, *args)
  else:
    try:
      value = subprocess.check_output([command, key, *args], text=True, timeout=1).strip()
    except (OSError, subprocess.SubprocessError):
      value = ""
  if value and value != key:
    return value
  return re.sub(r"%([1-9])", lambda match: args[int(match[1]) - 1], english)


def _spoken_path(path: Path, folder: Path, text: Callable[..., str]) -> str:
  home = Path.home()
  if path == home:
    return text("omarchy-i18n voice.confirmHome", "your home folder")
  if path.is_relative_to(home):
    path = path.relative_to(home)
  elif path != folder and path.is_relative_to(folder):
    path = path.relative_to(folder)
  return str(path)


def _describe(action: Action, directory: str, text: Callable[..., str]) -> str:
  kind, targets = action.kind, action.targets
  if any(not target.isprintable() for target in targets):
    return text(*_ACTION_TEXT["unknown"])
  if kind in {"delete", "deleteParents", "disk", "overwrite", "findDelete", "gitClean", "gitReset", "format"}:
    folder = Path(directory)
    if any(target.startswith("~") or re.search(r"[$`*?{}\[\]]", target) for target in targets):
      return text(*_ACTION_TEXT["unknown"])
    paths = tuple(folder / path for path in targets)
    if kind == "deleteParents" and len(paths) == 1:
      return text("omarchy-i18n voice.confirmDeleteParents", "delete %1 and its empty parent folders", _spoken_path(paths[0], folder, text))
    if kind == "deleteParents" and len(paths) > 1:
      return text("omarchy-i18n voice.confirmDeleteManyParents", "delete the listed paths and their empty parent folders")
    if kind == "delete" and len(paths) == 1:
      path = paths[0]
      if not path.is_symlink() and path.is_dir():
        return text("omarchy-i18n voice.confirmDeleteFolder", "delete the folder %1", _spoken_path(path, folder, text))
      return text("omarchy-i18n voice.confirmDeletePath", "delete %1", _spoken_path(path, folder, text))
    if kind == "delete" and len(paths) > 1:
      try:
        parent = Path(os.path.commonpath([path.parent for path in paths]))
      except ValueError:
        return text(*_ACTION_TEXT["unknown"])
      if len(paths) <= 32 and all(path.is_file() for path in paths):
        return text("omarchy-i18n voice.confirmDeleteFiles", "delete %1 files in %2", str(len(paths)), _spoken_path(parent, folder, text))
      return text("omarchy-i18n voice.confirmDeleteMany", "delete %1 paths in %2", str(len(paths)), _spoken_path(parent, folder, text))
    if len(paths) > 1 and kind in _MULTIPLE_PATH_ACTIONS:
      return text(*_MULTIPLE_PATH_ACTIONS[kind], str(len(paths)))
    if kind in {"findDelete", "gitClean", "gitReset"} or (
      len(paths) == 1 and (kind != "format" or _device_path(str(paths[0])))
    ):
      return text(*_ACTION_TEXT[kind], _spoken_path(paths[0] if paths else folder, folder, text))
    return text(*_ACTION_TEXT["unknown"])
  if kind == "package":
    if len(targets) > 1:
      return text("omarchy-i18n voice.confirmPackages", "remove %1 packages", str(len(targets)))
    if targets:
      return text("omarchy-i18n voice.confirmPackage", "remove the package %1", targets[0])
  if kind == "logout" and len(targets) == 1:
    return text("omarchy-i18n voice.confirmEndSession", "end the session for %1", targets[0])
  return text(*_ACTION_TEXT.get(kind if not targets else "unknown", _ACTION_TEXT["unknown"]))


def question(command: str, directory: str, language: str = "") -> str:
  text = partial(_text, language=language)
  has_secret = _redact_secrets(command) != command or _redact_secrets(directory) != directory
  action = UNKNOWN if has_secret else classify(command) or UNKNOWN
  description = _describe(action, directory, text)
  if action.more and description != text(*_ACTION_TEXT["unknown"]):
    description = text("omarchy-i18n voice.confirmAndMore", "%1 and more", description)
  if len(description) > 160 or not description.isprintable():
    description = text(*_ACTION_TEXT["unknown"])
  return text("omarchy-i18n voice.confirmQuestion", "Are you sure you want to %1? Say yes to proceed.", description)


def cancelled_reply(language: str = "") -> str:
  return _text("omarchy-i18n voice.confirmCancelled", "I cancelled the command.", language=language)


def accepts_answer(transcript: str, language: str = "") -> bool:
  english = "yes|yes please|yes confirm|confirm|confirm it"
  localized = _text("omarchy-i18n voice.confirmAnswers", english, language=language)
  answer = normalize_spoken_command(transcript)
  return bool(answer) and (answer in english.split("|") or answer in localized.casefold().split("|"))


@dataclass
class Confirmation:
  command: str
  directory: str
  cancelled: Callable[[], bool] = lambda: False
  approved: bool = False
  done: Event = field(default_factory=Event)
