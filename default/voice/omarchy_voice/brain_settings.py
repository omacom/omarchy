"""Voice brain preferences and cloud credentials."""

from __future__ import annotations

from dataclasses import dataclass
import getpass
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import warnings


AGENTS = {"claude": "Claude", "codex": "Codex", "agy": "Gemini"}
VOICE_AGENTS = (*AGENTS, "pi", "local")  # local is Pi on the local model
API_PROVIDERS = {
  "openrouter": ("OpenRouter", "https://openrouter.ai/api/v1"),
  "openai": ("OpenAI", "https://api.openai.com/v1"),
  "anthropic": ("Anthropic", "https://api.anthropic.com/v1"),
  "google": ("Google", "https://generativelanguage.googleapis.com/v1beta/openai"),
}
MODEL_ID = re.compile(r"[A-Za-z0-9][A-Za-z0-9_.:/@+-]{0,159}\Z")


@dataclass(frozen=True)
class BrainPreference:
  route: str = "default"  # whatever the default agent is
  provider: str = ""
  model: str = ""

  @classmethod
  def parse(cls, args: list[str]) -> BrainPreference:
    if args == ["default"]:
      return cls()
    if args == ["local"]:
      return cls("agent", "local")
    if len(args) in (2, 3) and args[0] == "agent" and args[1] in VOICE_AGENTS:
      model = args[2] if len(args) == 3 else ""
      if not model or MODEL_ID.fullmatch(model):
        return cls("agent", args[1], model)
    if len(args) == 3 and args[0] == "api" and args[1] in API_PROVIDERS and MODEL_ID.fullmatch(args[2]):
      return cls(*args)
    raise ValueError("Choose default, local, agent <claude|codex|agy|pi> [model], or api <provider> <model>.")

  @classmethod
  def load(cls, value) -> BrainPreference:
    if isinstance(value, str):
      try:
        return cls.parse(value.split())
      except ValueError:
        pass
    return cls()

  def __str__(self) -> str:
    return " ".join(part for part in (self.route, self.provider, self.model) if part)


def api_key(provider: str) -> str:
  try:
    result = subprocess.run(
      ["secret-tool", "lookup", "service", "omarchy-voice", "provider", provider],
      capture_output=True, text=True, timeout=3, check=True,
    )
    return result.stdout.strip()
  except (OSError, subprocess.SubprocessError):
    return ""


def store_api_key(provider: str) -> None:
  if provider not in API_PROVIDERS:
    raise ValueError(f"Choose a provider from {', '.join(API_PROVIDERS)}.")
  if not sys.stdin.isatty():
    raise ValueError("Run this command in a terminal to enter the API key.")
  try:
    with warnings.catch_warnings():
      warnings.simplefilter("error", getpass.GetPassWarning)
      key = getpass.getpass(f"{API_PROVIDERS[provider][0]} API key: ").strip()
  except (EOFError, getpass.GetPassWarning):
    raise ValueError("A terminal with hidden input is required to enter the API key.") from None
  if not re.fullmatch(r"[!-~]{1,4096}", key):
    raise ValueError("Enter a valid API key.")
  try:
    subprocess.run(
      ["secret-tool", "store", "--label", f"Omavoice ({provider})",
       "service", "omarchy-voice", "provider", provider],
      input=key, text=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=60, check=True,
    )
  except (OSError, subprocess.SubprocessError):
    raise ValueError("The desktop keyring could not save the API key.") from None


def agent_signed_in(provider: str) -> bool:
  if not shutil.which(provider):
    return False
  commands = {
    "claude": ["claude", "auth", "status"],
    "codex": ["codex", "login", "status"],
    "agy": ["secret-tool", "lookup", "service", "gemini", "username", "antigravity"],
  }
  if provider == "agy":
    agy_dir = Path(os.environ.get("AGY_DIR") or Path.home() / ".gemini" / "antigravity-cli")
    if (agy_dir / "antigravity-oauth-token").is_file():
      return True
  try:
    if provider == "agy":
      return subprocess.run(
        commands[provider], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
        stdin=subprocess.DEVNULL, timeout=3,
      ).returncode == 0
    status = subprocess.run(commands[provider], capture_output=True, text=True, stdin=subprocess.DEVNULL, timeout=3)
    if status.returncode:
      return False
    if provider == "claude":
      account = json.loads(status.stdout)
      return isinstance(account, dict) and account.get("loggedIn") is True and account.get("authMethod") == "claude.ai"
    return "logged in using chatgpt" in (status.stdout + status.stderr).lower()
  except (OSError, subprocess.SubprocessError, ValueError):
    return False


def brain_choices() -> dict[str, BrainPreference]:
  choices = {"Default agent": BrainPreference()}
  choices.update({
    f"{label} · Subscription": BrainPreference("agent", provider)
    for provider, label in AGENTS.items() if agent_signed_in(provider)
  })
  choices.update({
    f"{label} · API key": BrainPreference("api", provider)
    for provider, (label, _) in API_PROVIDERS.items() if api_key(provider)
  })
  return choices


def choose_brain(current: BrainPreference) -> BrainPreference | None:
  choices = brain_choices()
  selected = [label for label, item in choices.items() if (item.route, item.provider) == (current.route, current.provider)]
  command = ["omarchy-menu-select", "Omavoice Brain", *choices]
  if selected:
    command.extend(["--", "--selected", selected[0]])
  result = subprocess.run(command, capture_output=True, text=True)
  chosen = choices.get(result.stdout.strip()) if result.returncode == 0 else None
  if chosen is None:
    return None
  if chosen.route != "api":
    return current if (chosen.route, chosen.provider) == (current.route, current.provider) else chosen
  prompt = f"{API_PROVIDERS[chosen.provider][0]} model ID"
  if current.provider == chosen.provider and current.model:
    prompt += f" ({current.model})"
  result = subprocess.run(["omarchy-menu-input", prompt], capture_output=True, text=True)
  if result.returncode:
    return None
  return BrainPreference.parse(["api", chosen.provider, result.stdout.strip()])
