# Minimal Python backend embedded in SSH transfer bundles for older remote
# destinations that do not yet have a native omarchy-agent-account-transfer.
from __future__ import annotations

import base64
import fcntl
import json
import os
import re
import shutil
import tempfile
import time
from pathlib import Path
from typing import Any

PROVIDERS = {
  "claude": {
    "name": "Claude",
    "home_env": "CLAUDE_CONFIG_DIR",
    "shared_dirs": ["projects", "skills", "agents", "commands", "plugins", "hooks", "themes", "output-styles", "file-history", "todos", "plans"],
    "shared_files": ["settings.json", "CLAUDE.md", "history.jsonl", "keybindings.json"],
    "carried_keys": ["mcpServers", "projects", "theme", "hasCompletedOnboarding", "lastOnboardingVersion", "editorMode"],
  },
  "codex": {
    "name": "Codex",
    "home_env": "CODEX_HOME",
    "shared_dirs": ["sessions", "archived_sessions", "prompts", "skills", "rules", "plugins"],
    "shared_files": ["config.toml", "AGENTS.md", "history.jsonl", "hooks.json"],
    "carried_keys": [],
  },
  "grok": {
    "name": "Grok",
    "home_env": "GROK_HOME",
    "shared_dirs": ["sessions", "skills", "agents", "plugins", "installed-plugins", "marketplace-cache", "hooks", "memory", "memory-v2", "rules", "commands", "workflows", "personas", "worktrees"],
    "shared_files": ["config.toml", "AGENTS.md", "settings.json", "lsp.json", "pager.toml", "sandbox.toml", "trusted_folders.toml", "statusline.sh", "worktrees.db"],
    "carried_keys": [],
  },
}

DEFAULT_THRESHOLD = 95
RESERVED_IDS = {"next", "add", "claude", "codex", "grok", "agy", "gemini", "primary"}
LOGIN_RECEIPT = ".omarchy-login.json"
SEATED = {"claude"}
DESKTOP_PROFILES = {"claude": "Claude", "codex": "Codex"}


class AccountError(Exception):
  pass


def state_root() -> Path:
  return Path(os.environ.get("XDG_STATE_HOME") or Path.home() / ".local" / "state") / "omarchy" / "agents"


def accounts_root() -> Path:
  return state_root() / "accounts"


def registry_path(provider: str) -> Path:
  return accounts_root() / f"{provider}.json"


def launch_modes_path() -> Path:
  return state_root() / "launch-modes.json"


def launch_mode_key(provider: str, registry: dict[str, Any], account: dict[str, Any]) -> str:
  return f"{provider}/{account['id'] if len(registry['accounts']) > 1 else 'main'}"


def move_launch_modes(moves: dict[str, str | None]) -> None:
  path = launch_modes_path()
  data = read_json(path)
  if not isinstance(data, dict):
    return
  taken = {old: data.pop(old) for old, new in moves.items() if old != new and old in data}
  if not taken:
    return
  data.update({moves[old]: value for old, value in taken.items() if moves[old]})
  try:
    fd, tmp = tempfile.mkstemp(prefix=path.name + ".", dir=str(path.parent))
  except OSError:
    return
  try:
    with os.fdopen(fd, "w", encoding="utf-8") as handle:
      json.dump(data, handle, indent=2)
      handle.write("\n")
    os.chmod(tmp, 0o600)
    os.replace(tmp, path)
  except Exception:
    Path(tmp).unlink(missing_ok=True)


def expand_launch_mode_key(provider: str, first: dict[str, Any]) -> None:
  if first["id"] != "main":
    move_launch_modes({f"{provider}/main": f"{provider}/{first['id']}"})


def primary_home(provider: str) -> Path:
  return Path.home() / f".{provider}"


def account_home(provider: str, account: dict[str, Any]) -> Path:
  home = str(account.get("home") or "")
  return Path(home) if home else primary_home(provider)


def claude_account_file(home: Path) -> Path:
  return Path.home() / ".claude.json" if home == primary_home("claude") else home / ".claude.json"


def store_home(provider: str, account: dict[str, Any]) -> Path:
  if provider in SEATED and account.get("primary"):
    return accounts_root() / provider / ".primary"
  return account_home(provider, account)


def desktop_dir(provider: str, account: dict[str, Any]) -> Path | None:
  if provider not in DESKTOP_PROFILES:
    return None
  explicit = str(account.get("desktop") or "")
  if explicit:
    return Path(explicit)
  if account.get("primary"):
    return None
  return accounts_root() / provider / ".desktop" / account["id"]


def new_desktop_dir(provider: str, base_id: str, registry: dict[str, Any] | None = None) -> str:
  root = accounts_root() / provider / ".desktop"
  taken = {str(desktop_dir(provider, a) or "") for a in (registry["accounts"] if registry else [])}
  candidate, n = base_id, 2
  while (root / candidate).exists() or str(root / candidate) in taken:
    candidate, n = f"{base_id}-{n}", n + 1
  return str(root / candidate)


def login_home(provider: str, registry: dict[str, Any], account: dict[str, Any]) -> Path:
  if provider in SEATED:
    return primary_home(provider) if account["id"] == registry["seated"] else store_home(provider, account)
  return account_home(provider, account)


def read_json(path: Path) -> Any:
  try:
    return json.loads(path.read_text(encoding="utf-8"))
  except Exception:
    return None


def plan_label(tier: str, subscription: str) -> str:
  match = re.search(r"max_(\d+x)", tier or "", re.IGNORECASE)
  if match:
    return "Max " + match.group(1)
  if subscription:
    return subscription[0].upper() + subscription[1:]
  return ""


def jwt_claims(token: str) -> dict[str, Any]:
  try:
    payload = token.split(".")[1]
    payload += "=" * (-len(payload) % 4)
    claims = json.loads(base64.urlsafe_b64decode(payload.encode("ascii")))
    return claims if isinstance(claims, dict) else {}
  except Exception:
    return {}


def identity(provider: str, home: Path) -> dict[str, str]:
  if provider == "claude":
    account = (read_json(claude_account_file(home)) or {}).get("oauthAccount") or {}
    login = (read_json(home / ".credentials.json") or {}).get("claudeAiOauth") or {}
    return {
      "accountId": str(account.get("accountUuid") or ""),
      "email": str(account.get("emailAddress") or ""),
      "org": str(account.get("organizationName") or ""),
      "plan": plan_label(str(login.get("rateLimitTier") or ""), str(login.get("subscriptionType") or "")),
    }
  if provider == "grok":
    auth = read_json(home / "auth.json") or {}
    login = next((v for v in auth.values() if isinstance(v, dict)), {}) if isinstance(auth, dict) else {}
    try:
      settings = json.loads((read_json(home / "settings_cache.json") or {}).get("payload") or "{}").get("settings") or {}
    except Exception:
      settings = {}
    return {
      "accountId": str(login.get("user_id") or ""),
      "email": str(login.get("email") or ""),
      "org": "",
      "plan": str((settings if isinstance(settings, dict) else {}).get("subscription_tier_display") or ""),
    }
  auth = read_json(home / "auth.json") or {}
  tokens = auth.get("tokens") or {}
  claims = jwt_claims(str(tokens.get("id_token") or ""))
  openai = claims.get("https://api.openai.com/auth") or {}
  plan = str(openai.get("chatgpt_plan_type") or "")
  return {
    "accountId": str(tokens.get("account_id") or openai.get("chatgpt_account_id") or ""),
    "email": str(claims.get("email") or ""),
    "org": "",
    "plan": plan[0].upper() + plan[1:] if plan else "",
  }


def slug(label: str) -> str:
  return re.sub(r"[^a-z0-9]+", "-", label.lower()).strip("-")


def empty_registry(provider: str) -> dict[str, Any]:
  seated = {"seated": ""} if provider in SEATED else {}
  return {"active": "main", "threshold": DEFAULT_THRESHOLD, "alert": "", "held": "", "accounts": []} | seated


def primary_entry(provider: str) -> dict[str, Any]:
  entry = {"id": "main", "label": "Main", "home": "", "primary": True}
  entry.update(identity(provider, primary_home(provider)))
  return entry


def normalized(provider: str, data: Any) -> dict[str, Any]:
  registry = empty_registry(provider)
  if isinstance(data, dict):
    registry.update({key: data[key] for key in registry if key in data})
  accounts = [a for a in registry["accounts"] if isinstance(a, dict) and a.get("id")]
  if not any(a.get("primary") for a in accounts):
    accounts.insert(0, primary_entry(provider))
  registry["accounts"] = accounts
  try:
    registry["threshold"] = max(50, min(100, int(registry["threshold"])))
  except Exception:
    registry["threshold"] = DEFAULT_THRESHOLD
  if not find(registry, registry["active"]):
    registry["active"] = accounts[0]["id"]
  if provider in SEATED and not any(a["id"] == registry["seated"] for a in accounts):
    registry["seated"] = next(a for a in accounts if a.get("primary"))["id"]
  return registry


def load(provider: str) -> dict[str, Any]:
  return normalized(provider, read_json(registry_path(provider)))


def save(provider: str, registry: dict[str, Any]) -> None:
  if provider in SEATED:
    for account in registry["accounts"]:
      account["login"] = str(login_home(provider, registry, account))
  path = registry_path(provider)
  path.parent.mkdir(parents=True, exist_ok=True)
  os.chmod(path.parent, 0o700)
  fd, tmp = tempfile.mkstemp(prefix=path.name + ".", dir=str(path.parent))
  try:
    with os.fdopen(fd, "w", encoding="utf-8") as handle:
      json.dump(registry, handle, indent=2)
      handle.write("\n")
    os.chmod(tmp, 0o600)
    os.replace(tmp, path)
  except Exception:
    Path(tmp).unlink(missing_ok=True)
    raise


class Locked:
  def __init__(self, provider: str, save_on_exit: bool = True):
    self.provider = provider
    self.save_on_exit = save_on_exit

  def __enter__(self) -> dict[str, Any]:
    accounts_root().mkdir(parents=True, exist_ok=True)
    self.handle = open(accounts_root() / f".{self.provider}.lock", "w")
    fcntl.flock(self.handle, fcntl.LOCK_EX)
    self.registry = load(self.provider)
    return self.registry

  def __exit__(self, kind, value, traceback) -> None:
    try:
      if kind is None and self.save_on_exit:
        save(self.provider, self.registry)
    finally:
      fcntl.flock(self.handle, fcntl.LOCK_UN)
      self.handle.close()


def find(registry: dict[str, Any], account_id: str) -> dict[str, Any] | None:
  for account in registry["accounts"]:
    if account.get("id") == account_id:
      return account
  if account_id == "primary":
    for account in registry["accounts"]:
      if account.get("primary"):
        return account
  return None


def active(registry: dict[str, Any]) -> dict[str, Any]:
  return find(registry, registry["active"]) or registry["accounts"][0]


def link_shared(provider: str, home: Path) -> None:
  spec = PROVIDERS[provider]
  primary = primary_home(provider)
  home.mkdir(parents=True, exist_ok=True)
  os.chmod(home, 0o700)
  for name in spec["shared_dirs"]:
    shared = primary / name
    if shared.is_symlink() and not shared.exists():
      try:
        shared.resolve(strict=True)
      except FileNotFoundError:
        continue
    shared.mkdir(parents=True, exist_ok=True)
  for name in spec["shared_dirs"] + spec["shared_files"]:
    target = home / name
    if target.exists() or target.is_symlink():
      continue
    target.symlink_to(primary / name)


def carry_settings(provider: str, home: Path) -> None:
  keys = PROVIDERS[provider]["carried_keys"]
  if not keys:
    return
  source = read_json(claude_account_file(primary_home(provider))) or {}
  path = claude_account_file(home)
  data = read_json(path) or {}
  for key in keys:
    if key in source and key not in data:
      data[key] = source[key]
  fd, tmp = tempfile.mkstemp(prefix=path.name + ".", dir=str(path.parent))
  with os.fdopen(fd, "w", encoding="utf-8") as handle:
    json.dump(data, handle, indent=2)
  os.chmod(tmp, 0o600)
  os.replace(tmp, path)


def process_start(pid: int) -> str:
  try:
    return Path(f"/proc/{pid}/stat").read_text().rsplit(")", 1)[1].split()[19]
  except (OSError, IndexError):
    return ""


def write_receipt(home: Path, receipt: dict[str, Any]) -> None:
  path = home / LOGIN_RECEIPT
  fd, tmp = tempfile.mkstemp(prefix=LOGIN_RECEIPT, dir=str(home))
  try:
    with os.fdopen(fd, "w", encoding="utf-8") as handle:
      json.dump(receipt, handle)
    os.chmod(tmp, 0o600)
    os.replace(tmp, path)
  finally:
    Path(tmp).unlink(missing_ok=True)


def unique_id(provider: str, registry: dict[str, Any], label: str, keep: dict[str, Any] | None = None) -> str:
  base = slug(label) or "account"
  taken_desktops = {str(desktop_dir(provider, a) or "") for a in registry["accounts"] if a is not keep}
  account_id, n = base, 2
  while True:
    taken = find(registry, account_id)
    if account_id not in RESERVED_IDS and (taken is None or taken is keep):
      desktop_path = accounts_root() / provider / ".desktop" / account_id
      if keep is not None or (
        not (accounts_root() / provider / account_id).exists()
        and not desktop_path.exists()
        and str(desktop_path) not in taken_desktops
      ):
        return account_id
    account_id, n = f"{base}-{n}", n + 1


def home_users(provider: str, home: Path) -> list[int]:
  wanted = f"{PROVIDERS[provider]['home_env']}=".encode()
  resolved = home.resolve()
  users = []
  for environ in Path("/proc").glob("[0-9]*/environ"):
    pid = int(environ.parent.name)
    if pid == os.getpid():
      continue
    try:
      entries = environ.read_bytes().split(b"\0")
    except OSError:
      continue
    for entry in entries:
      if entry.startswith(wanted) and Path(entry[len(wanted):].decode(errors="replace")).resolve() == resolved:
        users.append(pid)
        break
  return users


def home_in_use(provider: str, home: Path) -> bool:
  return bool(home_users(provider, home))


def oauth(home: Path) -> dict[str, Any]:
  login = (read_json(home / ".credentials.json") or {}).get("claudeAiOauth")
  return login if isinstance(login, dict) else {}


def prepare_store(provider: str, account: dict[str, Any]) -> Path:
  home = store_home(provider, account)
  fresh = not home.exists()
  link_shared(provider, home)
  if fresh:
    carry_settings(provider, home)
  return home


def write_private(path: Path, text: str) -> None:
  path = path.resolve()
  fd, tmp = tempfile.mkstemp(prefix=path.name + ".", dir=str(path.parent))
  try:
    with os.fdopen(fd, "w", encoding="utf-8") as handle:
      handle.write(text)
    os.chmod(tmp, 0o600)
    os.replace(tmp, path)
  except BaseException:
    Path(tmp).unlink(missing_ok=True)
    raise


def account_config(path: Path) -> dict[str, Any]:
  if not path.exists():
    return {}
  data = read_json(path)
  if not isinstance(data, dict):
    raise AccountError(f"{path} can't be read, so no login was moved.")
  return data


def claude_locks(homes: list[Path]) -> list[tuple[Path, float]]:
  locks = []
  for home in dict.fromkeys(homes):
    locks += [(home / ".oauth_refresh.lock", 60), (Path(f"{home.resolve()}.lock"), 60)]
  return locks + [(Path(f"{claude_account_file(primary_home('claude'))}.lock"), 10)]


class LockDirs:
  def __init__(self, locks: list[tuple[Path, float]], wait: float = 15):
    self.locks = locks
    self.wait = wait
    self.held: list[Path] = []

  def __enter__(self) -> None:
    deadline = time.monotonic() + self.wait
    try:
      for path, stale in self.locks:
        while True:
          try:
            path.mkdir()
            self.held.append(path)
            break
          except FileExistsError:
            pass
          try:
            if time.time() - path.lstat().st_mtime > stale:
              path.rmdir()
              continue
          except FileNotFoundError:
            continue
          except OSError:
            pass
          if time.monotonic() > deadline:
            raise AccountError("A Claude session is renewing its sign-in. Try again in a moment.")
          time.sleep(0.2)
    except BaseException:
      self.__exit__(None, None, None)
      raise

  def __exit__(self, kind, value, traceback) -> None:
    for path in reversed(self.held):
      try:
        path.rmdir()
      except OSError:
        pass
    self.held = []


def settle(provider: str, registry: dict[str, Any]) -> None:
  if provider not in SEATED:
    return
  primary = primary_home(provider)
  login = oauth(primary)
  holder = next((a for a in registry["accounts"] if login and oauth(store_home(provider, a)) == login), None)
  if holder is None:
    return
  store = store_home(provider, holder)
  profile = account_config(claude_account_file(store)).get("oauthAccount")
  path = claude_account_file(primary)
  config = account_config(path)
  if isinstance(profile, dict) and (config.get("oauthAccount") or {}).get("accountUuid") != profile.get("accountUuid"):
    with LockDirs(claude_locks([])):
      config = account_config(path)
      config["oauthAccount"] = profile
      write_private(path, json.dumps(config, indent=2))
  if registry["seated"] != holder["id"]:
    registry["seated"] = holder["id"]
    save(provider, registry)
  if not home_in_use(provider, store):
    (store / ".credentials.json").unlink(missing_ok=True)


def recover(provider: str) -> list[dict[str, Any]]:
  recovered = []
  root = accounts_root() / provider
  pending = root / ".pending"
  candidates = [
    *[p for p in sorted(pending.glob("login-*")) if p.is_dir()],
    *[p for p in sorted(root.glob("*/")) if p.is_dir() and not p.name.startswith(".")],
  ]
  for home in candidates:
    receipt = read_json(home / LOGIN_RECEIPT)
    if not isinstance(receipt, dict):
      continue
    owner = receipt.get("owner")
    if owner and receipt.get("started") and process_start(owner) == receipt["started"]:
      continue
    if home_in_use(provider, home):
      continue
    found = identity(provider, home)
    if not found["accountId"]:
      continue
    if provider in SEATED and not oauth(home):
      continue
    with Locked(provider, save_on_exit=False) as registry:
      receipt = read_json(home / LOGIN_RECEIPT)
      if not home.is_dir() or not isinstance(receipt, dict):
        continue
      owner = receipt.get("owner")
      if owner and receipt.get("started") and process_start(owner) == receipt["started"]:
        continue
      if home_in_use(provider, home):
        continue
      found = identity(provider, home)
      if not found["accountId"] or (provider in SEATED and not oauth(home)):
        continue
      if any(account_home(provider, a) == home for a in registry["accounts"]):
        (home / LOGIN_RECEIPT).unlink(missing_ok=True)
        continue
      if home.parent == pending:
        label = str(receipt.get("label") or "").strip() or found.get("email") or "account"
        if any(identity(provider, login_home(provider, registry, a))["accountId"] == found["accountId"] for a in registry["accounts"]):
          shutil.rmtree(home, ignore_errors=True)
          continue
        carry_settings(provider, home)
        account_id = unique_id(provider, registry, label)
        dest = root / account_id
        entry = {"id": account_id, "label": label, "home": str(dest), "primary": False}
        if provider in DESKTOP_PROFILES:
          entry["desktop"] = new_desktop_dir(provider, account_id, registry)
        entry.update(found)
        write_receipt(home, {**receipt, "entry": dict(entry)})
        os.replace(home, dest)
        registry["accounts"].append(entry)
        try:
          save(provider, registry)
        except BaseException:
          registry["accounts"].pop()
          try:
            os.replace(dest, home)
          except OSError:
            pass
          raise
        if len(registry["accounts"]) == 2:
          expand_launch_mode_key(provider, registry["accounts"][0])
        (dest / LOGIN_RECEIPT).unlink(missing_ok=True)
        recovered.append(entry)
        continue
      entry = receipt.get("entry")
      if not isinstance(entry, dict) or entry.get("home") != str(home) or entry.get("id") != home.name:
        continue
      if any(identity(provider, login_home(provider, registry, a))["accountId"] == found["accountId"] for a in registry["accounts"]):
        shutil.rmtree(home)
        continue
      if find(registry, entry["id"]) is not None:
        entry["id"] = unique_id(provider, registry, entry["label"])
      entry.update(found)
      registry["accounts"].append(entry)
      save(provider, registry)
      if len(registry["accounts"]) == 2:
        expand_launch_mode_key(provider, registry["accounts"][0])
      (home / LOGIN_RECEIPT).unlink(missing_ok=True)
      recovered.append(entry)
  return recovered
