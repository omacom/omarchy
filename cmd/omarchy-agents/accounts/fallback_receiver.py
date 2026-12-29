# Minimal Python receiver embedded in SSH transfer bundles for older remote
# destinations that do not yet have a native omarchy-agent-account-transfer.
from __future__ import annotations

import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import uuid
from pathlib import Path
from typing import Any

accounts = sys.modules["_omarchy_account_state"]

FILES = {
  "claude": {".credentials.json", ".claude.json"},
  "codex": {"auth.json"},
  "grok": {"auth.json", "settings_cache.json"},
}
MAX_STREAM = 8 * 1024 * 1024


def login_home(provider: str, registry: dict[str, Any], account: dict[str, Any]) -> Path:
  if hasattr(accounts, "login_home"):
    return accounts.login_home(provider, registry, account)
  return accounts.account_home(provider, account)


def settle(provider: str, registry: dict[str, Any]) -> None:
  if hasattr(accounts, "settle"):
    accounts.settle(provider, registry)


def prepare_store(provider: str, account: dict[str, Any]) -> None:
  if hasattr(accounts, "prepare_store"):
    accounts.prepare_store(provider, account)


def login_files(provider: str, home: Path) -> dict[str, Any]:
  if provider == "claude":
    ident = (accounts.read_json(accounts.claude_account_file(home)) or {}).get("oauthAccount")
    cred = (accounts.read_json(home / ".credentials.json") or {}).get("claudeAiOauth")
    if ident and cred:
      return {".claude.json": {"oauthAccount": ident}, ".credentials.json": {"claudeAiOauth": cred}}
    return {}
  files = {name: accounts.read_json(home / name) for name in FILES[provider]}
  return {name: data for name, data in files.items() if isinstance(data, dict)} if files.get("auth.json") else {}


def validate(payload: Any) -> None:
  if not isinstance(payload, dict) or payload.get("version") != 1 or not isinstance(payload.get("providers"), dict):
    raise accounts.AccountError("Unsupported account transfer stream")
  for provider, registry in payload["providers"].items():
    if provider not in FILES or not isinstance(registry, dict) or not isinstance(registry.get("accounts"), list) or not registry["accounts"]:
      raise accounts.AccountError("Invalid account transfer provider")
    if not isinstance(registry.get("active"), str) or type(registry.get("threshold")) is not int or not 50 <= registry["threshold"] <= 100:
      raise accounts.AccountError("Invalid account transfer preferences")
    ids, identities = set(), set()
    for entry in registry["accounts"]:
      if not isinstance(entry, dict) or not all(isinstance(entry.get(k), str) and entry[k] for k in ("id", "label", "accountId")):
        raise accounts.AccountError("Invalid account transfer identity")
      if not re.fullmatch(r"[a-z0-9]+(?:-[a-z0-9]+)*", entry["id"]) or entry["id"] in {"next", "add", "primary", provider}:
        raise accounts.AccountError("Invalid account transfer ID")
      if type(entry.get("primary")) is not bool or entry["id"] in ids:
        raise accounts.AccountError("Invalid account transfer account")
      if entry["accountId"] in identities:
        raise accounts.AccountError("Duplicate account transfer identity")
      identities.add(entry["accountId"])
      ids.add(entry["id"])
      files = entry.get("files")
      if not isinstance(files, dict) or not files or not set(files) <= FILES[provider] or not all(isinstance(v, dict) for v in files.values()):
        raise accounts.AccountError("Invalid account transfer files")
      if provider == "claude" and (set(files) != FILES[provider] or set(files[".claude.json"]) != {"oauthAccount"} or set(files[".credentials.json"]) != {"claudeAiOauth"} or not isinstance(files[".claude.json"].get("oauthAccount"), dict) or not isinstance(files[".credentials.json"].get("claudeAiOauth"), dict)):
        raise accounts.AccountError("Invalid Claude account transfer fields")
    if registry["active"] not in ids:
      raise accounts.AccountError("Invalid active account in transfer")


def write_json(path: Path, data: Any) -> None:
  path.parent.mkdir(parents=True, exist_ok=True, mode=0o700)
  prefix = f".account-copy-{os.getpid()}-{accounts.process_start(os.getpid())}-"
  fd, tmp = tempfile.mkstemp(prefix=prefix, dir=str(path.parent))
  try:
    with os.fdopen(fd, "w", encoding="utf-8") as handle:
      json.dump(data, handle)
    os.chmod(tmp, 0o600)
    os.replace(tmp, path)
  finally:
    Path(tmp).unlink(missing_ok=True)


def file_path(provider: str, home: Path, name: str) -> Path:
  return accounts.claude_account_file(home) if provider == "claude" and name == ".claude.json" else home / name


def saved_credentials(provider: str, home: Path) -> bool:
  name = ".credentials.json" if provider == "claude" else "auth.json"
  return bool(accounts.read_json(home / name))


def cleanup_transfers(parent: Path) -> None:
  for path in parent.glob(".account-copy-*"):
    if path.is_symlink():
      continue
    if path.is_dir():
      owner = accounts.read_json(path / "owner.json") or {}
      pid, started = owner.get("pid"), owner.get("started")
      if pid and started and accounts.process_start(pid) != started:
        shutil.rmtree(path)
    else:
      match = re.match(r"\.account-copy-(\d+)-(\d+)-", path.name)
      if match and accounts.process_start(int(match[1])) != match[2]:
        path.unlink(missing_ok=True)


def home_in_use(provider: str, home: Path) -> bool:
  if accounts.home_in_use(provider, home):
    return True
  if home != accounts.primary_home(provider):
    return False
  home_key = accounts.PROVIDERS[provider]["home_env"].encode() + b"="
  pinned_key = f"OMARCHY_AGENT_{provider.upper()}_HOME=".encode()
  for proc in Path("/proc").glob("[0-9]*"):
    if proc.name == str(os.getpid()):
      continue
    try:
      env = (proc / "environ").read_bytes().split(b"\0")
      pinned = any(v.startswith(pinned_key) for v in env)
      command = (proc / "comm").read_text().strip()
      argv = (proc / "cmdline").read_bytes().split(b"\0")
      names = [Path(v.decode()).name for v in argv[:2] if v]
      native = command == provider or any(name == provider or (name.startswith(provider + "-") and "sandbox" not in name) for name in names)
      interpreter = names and (names[0] in {"node", "nodejs", "bun", "bash", "sh", "python", "python3"} or names[0].startswith("python3."))
      script = interpreter and any(provider in Path(v.decode()).parts for v in argv[1:2] if v)
      if not pinned and not native and not script:
        continue
      configured = next((v[len(home_key):].decode() for v in env if v.startswith(home_key)), "")
      selected_pin = next((v[len(pinned_key):].decode() for v in env if v.startswith(pinned_key)), "")
      process_home = next((v[5:].decode() for v in env if v.startswith(b"HOME=")), "")
      selected = Path(configured or selected_pin) if configured or selected_pin else Path(process_home) / f".{provider}"
      if selected.resolve() == home.resolve():
        return True
    except (OSError, UnicodeError):
      continue
  return False


def unique_label(registry: dict[str, Any], label: str) -> str:
  candidate, suffix = label, 2
  while any(a.get("label") == candidate for a in registry["accounts"]):
    candidate = f"{label} {suffix}"
    suffix += 1
  return candidate


def match_source_names(provider: str, registry: dict[str, Any], copied: list[tuple[dict[str, Any], dict[str, Any]]]) -> None:
  active = accounts.active(registry)
  seated = accounts.find(registry, registry["seated"]) if "seated" in registry else None
  copied_objects = {id(account) for _, account in copied}
  source_ids = {entry["id"] for entry, _ in copied}
  source_labels = {entry["label"] for entry, _ in copied}
  if desktop_dir := getattr(accounts, "desktop_dir", None):
    for account in registry["accounts"]:
      if profile := desktop_dir(provider, account):
        account["desktop"] = str(profile)
  for entry, account in copied:
    account["id"] = "copy-name-" + uuid.uuid4().hex
    account["label"] = entry["label"]
  for account in registry["accounts"]:
    if id(account) in copied_objects:
      continue
    if account["label"] in source_labels:
      account["label"] = unique_label(registry, account["label"])
    if account["id"] in source_ids:
      base = accounts.slug(account["label"]) or "account"
      candidate, suffix = base, 2
      while candidate in source_ids or candidate in accounts.RESERVED_IDS or any(
        other is not account and other["id"] == candidate for other in registry["accounts"]
      ):
        candidate, suffix = f"{base}-{suffix}", suffix + 1
      account["id"] = candidate
  for entry, account in copied:
    account["id"] = entry["id"]
  registry["active"] = active["id"]
  if seated is not None:
    registry["seated"] = seated["id"]


def import_provider(provider: str, incoming: dict[str, Any], replace: bool) -> list[str]:
  accounts.recover(provider)
  backups, backup_dirs, created, results, copied = {}, [], [], [], []
  with accounts.Locked(provider, save_on_exit=False) as registry:
    try:
      settle(provider, registry)
      launch_mode_key = getattr(accounts, "launch_mode_key", None)
      mode_keys = [(a, launch_mode_key(provider, registry, a)) for a in registry["accounts"]] if launch_mode_key else []
      for a in registry["accounts"]:
        for name in FILES[provider]:
          cleanup_transfers(file_path(provider, login_home(provider, registry, a), name).parent)
      was_empty = not any(accounts.identity(provider, login_home(provider, registry, a))["accountId"] and login_files(provider, login_home(provider, registry, a)) for a in registry["accounts"])
      for entry in incoming["accounts"]:
        existing = next((a for a in registry["accounts"] if accounts.identity(provider, login_home(provider, registry, a))["accountId"] == entry["accountId"]), None)
        if existing and login_files(provider, login_home(provider, registry, existing)) and not replace:
          copied.append((entry, existing))
          results.append(("kept", existing))
          continue
        primary = next(a for a in registry["accounts"] if a.get("primary"))
        if existing is None and entry.get("primary") and not saved_credentials(provider, login_home(provider, registry, primary)):
          existing = primary
        if existing:
          home = login_home(provider, registry, existing)
          if not home.exists():
            prepare_store(provider, existing)
          if home_in_use(provider, home):
            raise accounts.AccountError(f"Quit the running {accounts.PROVIDERS[provider]['name']} sessions for {existing['label']} before replacing its login")
          account = existing
          if was_empty and account.get("primary"):
            account["label"] = entry["label"]
        else:
          label = entry["label"]
          account_id = accounts.unique_id(provider, registry, label)
          home = accounts.accounts_root() / provider / account_id
          home.mkdir(parents=True, mode=0o700)
          created.append(home)
          accounts.link_shared(provider, home)
          accounts.carry_settings(provider, home)
          account = {"id": account_id, "label": label, "home": str(home), "primary": False}
          if provider in getattr(accounts, "DESKTOP_PROFILES", {}):
            account["desktop"] = accounts.new_desktop_dir(provider, account_id, registry)
          registry["accounts"].append(account)
          accounts.write_receipt(home, {"label": label, "owner": os.getpid(), "started": accounts.process_start(os.getpid()), "entry": dict(account, accountId=entry["accountId"])})
        for name, data in entry["files"].items():
          path = file_path(provider, home, name)
          if path not in backups and home not in created:
            if path.exists():
              folder = Path(tempfile.mkdtemp(prefix=".account-copy-backup-", dir=str(path.parent)))
              backup_dirs.append(folder)
              write_json(folder / "owner.json", {"pid": os.getpid(), "started": accounts.process_start(os.getpid())})
              backup = folder / "original"
              shutil.copyfile(path, backup)
              os.chmod(backup, 0o600)
              backups[path] = backup
            else:
              backups[path] = None
          if provider == "claude":
            current = accounts.read_json(path) or {}
            current.update(data)
            data = current
          write_json(path, data)
        found = accounts.identity(provider, home)
        if found["accountId"] != entry["accountId"] or not login_files(provider, home):
          raise accounts.AccountError("Transferred credentials do not match their account identity")
        if not account.get("primary") and home != accounts.primary_home(provider):
          accounts.link_shared(provider, home)
          accounts.carry_settings(provider, home)
        account.update(found)
        copied.append((entry, account))
        results.append(("copied", account))
      match_source_names(provider, registry, copied)
      mapped = {entry["id"]: account["id"] for entry, account in copied}
      if was_empty:
        registry["active"] = mapped.get(incoming.get("active"), registry["active"])
        registry["threshold"] = max(50, min(100, int(incoming.get("threshold", 95))))
      registry["alert"] = ""
      accounts.save(provider, registry)
    except BaseException:
      for home in created:
        shutil.rmtree(home, ignore_errors=True)
      for path, original in backups.items():
        if original is None:
          path.unlink(missing_ok=True)
        else:
          os.replace(original, path)
      for folder in backup_dirs:
        shutil.rmtree(folder)
      raise
    if mode_keys:
      accounts.move_launch_modes({key: launch_mode_key(provider, registry, a) for a, key in mode_keys})
  for home in created:
    (home / accounts.LOGIN_RECEIPT).unlink(missing_ok=True)
  for folder in backup_dirs:
    shutil.rmtree(folder)
  return [
    f"{accounts.PROVIDERS[provider]['name']}: kept {a['label']} (already present)" if action == "kept"
    else f"{accounts.PROVIDERS[provider]['name']}: copied {a['label']} ({a['email']})"
    for action, a in results
  ]


def main(args: list[str]) -> int:
  try:
    if args in (["import"], ["import", "--replace"]):
      raw = sys.stdin.buffer.read(MAX_STREAM + 1)
      if len(raw) > MAX_STREAM:
        raise accounts.AccountError("Account transfer stream is too large")
      payload = json.loads(raw)
      validate(payload)
      providers = []
      try:
        for provider, registry in payload["providers"].items():
          for result in import_provider(provider, registry, "--replace" in args):
            print(result, flush=True)
          providers.append(provider)
      finally:
        if providers:
          try:
            subprocess.Popen(["omarchy-agent-usage-update", "--force", "--limits-only", *providers], stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, start_new_session=True)
          except OSError as error:
            print(f"Accounts copied, but usage refresh could not start: {error}", file=sys.stderr)
      return 0
    raise accounts.AccountError("Usage: omarchy-agent-account-transfer import [--replace]")
  except (accounts.AccountError, OSError, ValueError, TypeError) as error:
    print(f"Account copy failed: {error}", file=sys.stderr)
    return 1
