"""Account space usage from the Dropbox HTTP API.

The desktop client keeps the account quota only in its encrypted config, so the
real allocation has to come from `users/get_space_usage`. That needs an OAuth
token from a Dropbox app the user registers (Scoped access, `account_info.read`,
redirect URI REDIRECT_URI). Authorization uses PKCE, so only the app key is
needed — no app secret. The long-lived refresh token goes to the Secret Service
keyring through `secret-tool` (or a 0600 file when it is missing); the
short-lived access token and the last reading are cached on disk.
"""

import base64
import hashlib
import http.server
import json
import os
import secrets
import shutil
import socket
import subprocess
import threading
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path


PLUGIN_ID = "omarchy.dropbox"
REDIRECT_PORT = 47823
REDIRECT_URI = f"http://localhost:{REDIRECT_PORT}/"
AUTHORIZE_URL = "https://www.dropbox.com/oauth2/authorize"
TOKEN_URL = "https://api.dropboxapi.com/oauth2/token"
SPACE_URL = "https://api.dropboxapi.com/2/users/get_space_usage"
ACCOUNT_URL = "https://api.dropboxapi.com/2/users/get_current_account"
SPACE_TTL_SEC = 600
HTTP_TIMEOUT_SEC = 8
AUTHORIZE_TIMEOUT_SEC = 300


class ApiError(Exception):
  def __init__(self, message, status=None):
    super().__init__(message)
    self.status = status


class NotConnected(ApiError):
  pass


def _xdg(name, fallback):
  value = os.environ.get(name)
  return Path(value) if value else Path.home() / fallback


def state_dir():
  return _xdg("XDG_STATE_HOME", ".local/state") / PLUGIN_ID


def cache_dir():
  return _xdg("XDG_CACHE_HOME", ".cache") / PLUGIN_ID


def _read_json(path):
  try:
    with path.open("r", encoding="utf-8") as handle:
      data = json.load(handle)
    return data if isinstance(data, dict) else {}
  except (OSError, json.JSONDecodeError):
    return {}


def _write_private(path, text):
  path.parent.mkdir(parents=True, exist_ok=True, mode=0o700)
  # One scratch file per write: every monitor runs its own helper, and two of
  # them refreshing together must not truncate or rename each other's file.
  tmp = path.with_name(f"{path.name}.{os.getpid()}.{secrets.token_hex(4)}.tmp")
  fd = os.open(tmp, os.O_WRONLY | os.O_CREAT | os.O_EXCL, 0o600)
  try:
    with os.fdopen(fd, "w", encoding="utf-8") as handle:
      handle.write(text)
    os.replace(tmp, path)
  except BaseException:
    _remove(tmp)
    raise


def _remove(path):
  try:
    path.unlink()
  except OSError:
    pass


# --- Refresh token storage -------------------------------------------------

SECRET_ATTRS = ["application", PLUGIN_ID, "kind", "refresh_token"]


def _token_file():
  return state_dir() / "refresh_token"


def load_refresh_token():
  if shutil.which("secret-tool"):
    try:
      done = subprocess.run(["secret-tool", "lookup", *SECRET_ATTRS], capture_output=True, text=True, timeout=5)
      if done.returncode == 0 and done.stdout.strip():
        return done.stdout.strip()
    except (OSError, subprocess.TimeoutExpired):
      pass
  try:
    return _token_file().read_text(encoding="utf-8").strip()
  except OSError:
    return ""


def store_refresh_token(token):
  if shutil.which("secret-tool"):
    try:
      done = subprocess.run(
        ["secret-tool", "store", "--label=Dropbox quota (Omarchy bar)", *SECRET_ATTRS],
        input=token, capture_output=True, text=True, timeout=30,
      )
      if done.returncode == 0:
        _remove(_token_file())
        return
    except (OSError, subprocess.TimeoutExpired):
      pass
  _write_private(_token_file(), token)


def clear_tokens():
  if shutil.which("secret-tool"):
    try:
      subprocess.run(["secret-tool", "clear", *SECRET_ATTRS], capture_output=True, timeout=5)
    except (OSError, subprocess.TimeoutExpired):
      pass
  _remove(_token_file())
  _remove(state_dir() / "access_token.json")
  _remove(state_dir() / "account.json")
  _remove(cache_dir() / "space.json")


# --- HTTP ------------------------------------------------------------------

def _post(url, data, headers=None):
  request = urllib.request.Request(url, data=data, headers=headers or {}, method="POST")
  try:
    with urllib.request.urlopen(request, timeout=HTTP_TIMEOUT_SEC) as response:
      return json.loads(response.read().decode("utf-8") or "null")
  except urllib.error.HTTPError as error:
    body = error.read().decode("utf-8", "replace")
    try:
      detail = json.loads(body)
      summary = detail.get("error_summary") or detail.get("error_description") or detail.get("error") or body
    except json.JSONDecodeError:
      summary = body
    raise ApiError(f"HTTP {error.code}: {str(summary).strip()[:160]}", error.code) from None
  except (urllib.error.URLError, socket.timeout, TimeoutError, OSError) as error:
    raise ApiError(f"network error: {getattr(error, 'reason', error)}") from None
  except json.JSONDecodeError:
    raise ApiError("invalid response from Dropbox") from None


def _token_request(fields):
  return _post(TOKEN_URL, urllib.parse.urlencode(fields).encode("ascii"),
               {"Content-Type": "application/x-www-form-urlencoded"})


def access_token(app_key):
  cached_path = state_dir() / "access_token.json"
  cached = _read_json(cached_path)
  if cached.get("appKey") == app_key and cached.get("token") and cached.get("expiresAt", 0) > time.time() + 60:
    return cached["token"]

  refresh = load_refresh_token()
  if not refresh:
    raise NotConnected("not connected")
  try:
    reply = _token_request({"grant_type": "refresh_token", "refresh_token": refresh, "client_id": app_key})
  except ApiError as error:
    if "invalid_grant" in str(error):
      clear_tokens()
      raise NotConnected("authorization revoked — connect again") from None
    raise
  token = reply.get("access_token") if isinstance(reply, dict) else None
  if not token:
    raise ApiError("no access token in Dropbox reply")
  expires_at = time.time() + int(reply.get("expires_in") or 3600)
  _write_private(cached_path, json.dumps({"appKey": app_key, "token": token, "expiresAt": expires_at}))
  return token


def parse_space_usage(reply):
  """(used, allocated) from a get_space_usage reply; allocated 0 when unknown."""
  if not isinstance(reply, dict):
    raise ApiError("invalid space usage reply")
  used = int(reply.get("used") or 0)
  allocation = reply.get("allocation") or {}
  tag = allocation.get(".tag")
  allocated = 0
  if tag == "individual":
    allocated = int(allocation.get("allocated") or 0)
  elif tag == "team":
    # A per-member cap, when the team sets one, is the limit that applies.
    allocated = int(allocation.get("user_within_team_space_allocated") or 0) or int(allocation.get("allocated") or 0)
  return used, allocated


def _bearer(token):
  return {"Authorization": f"Bearer {token}", "Content-Type": "application/json"}


def _call(app_key, url):
  """An argument-less API call. A rejected token is renewed once; if the renewed
  one is rejected too, the authorization is gone and the connection is dropped."""
  token = access_token(app_key)
  try:
    return _post(url, b"null", _bearer(token))
  except ApiError as error:
    if error.status != 401:
      raise
  _remove(state_dir() / "access_token.json")
  token = access_token(app_key)
  try:
    return _post(url, b"null", _bearer(token))
  except ApiError as error:
    if error.status != 401:
      raise
  clear_tokens()
  raise NotConnected("authorization revoked — connect again")


def account_identity(reply):
  """{"email", "namespaces"} from a get_current_account reply."""
  if not isinstance(reply, dict):
    raise ApiError("invalid account reply")
  root = reply.get("root_info") or {}
  namespaces = {str(root.get(key) or "") for key in ("root_namespace_id", "home_namespace_id")}
  namespaces.discard("")
  if not namespaces:
    raise ApiError("no account namespace in Dropbox reply")
  return {"email": str(reply.get("email") or ""), "namespaces": sorted(namespaces)}


def require_same_account(identity, desktop_namespace):
  if not desktop_namespace:
    raise ApiError("can't tell which account the Dropbox folder belongs to")
  if desktop_namespace not in identity["namespaces"]:
    who = identity.get("email") or "the authorized account"
    raise NotConnected(f"{who} is not the account Dropbox syncs here — connect that one")


def linked_account():
  """The identity of the account authorization was granted for."""
  return _read_json(state_dir() / "account.json")


def _linked_identity(app_key):
  linked = linked_account()
  if linked.get("namespaces"):
    return linked
  identity = account_identity(_call(app_key, ACCOUNT_URL))
  _write_private(state_dir() / "account.json", json.dumps(identity))
  return identity


def space_usage(app_key, desktop_namespace, max_age=SPACE_TTL_SEC):
  """{"used", "allocated", "fetchedAt", "stale", "error", "account"} or raises NotConnected.

  A failed fetch falls back to the last good reading, marked stale. Nothing is
  returned unless the authorized account owns desktop_namespace, the folder the
  desktop client syncs; a client since linked elsewhere drops the connection.
  """
  linked = _linked_identity(app_key)
  try:
    require_same_account(linked, desktop_namespace)
  except NotConnected:
    clear_tokens()
    raise
  account = str(linked.get("email") or "")

  cache_path = cache_dir() / "space.json"
  cached = _read_json(cache_path)
  if cached.get("appKey") != app_key:
    cached = {}
  if cached and time.time() - float(cached.get("fetchedAt", 0)) < max_age:
    return {**cached, "stale": False, "error": "", "account": account}

  try:
    used, allocated = parse_space_usage(_call(app_key, SPACE_URL))
  except NotConnected:
    raise
  except ApiError as error:
    if cached:
      return {**cached, "stale": True, "error": str(error), "account": account}
    raise

  reading = {"appKey": app_key, "used": used, "allocated": allocated, "fetchedAt": time.time()}
  _write_private(cache_path, json.dumps(reading))
  return {**reading, "stale": False, "error": "", "account": account}


# --- Authorization (PKCE + loopback redirect) --------------------------------

def _pkce_pair():
  verifier = secrets.token_urlsafe(64)[:96]
  challenge = base64.urlsafe_b64encode(hashlib.sha256(verifier.encode("ascii")).digest()).rstrip(b"=").decode("ascii")
  return verifier, challenge


def authorize(app_key, desktop_namespace, emit=print):
  """Run the browser authorization flow, then store the refresh token.

  Prints the authorize URL (the panel opens the first URL it sees) and waits
  for Dropbox to redirect back to the loopback server.
  """
  verifier, challenge = _pkce_pair()
  state = secrets.token_urlsafe(24)
  result = {}
  done = threading.Event()

  class Handler(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
      query = urllib.parse.parse_qs(urllib.parse.urlparse(self.path).query)
      if query.get("state", [""])[0] != state:
        self.send_response(400)
        self.end_headers()
        return
      result["code"] = query.get("code", [""])[0]
      result["error"] = query.get("error_description", query.get("error", [""]))[0]
      ok = bool(result["code"])
      self.send_response(200)
      self.send_header("Content-Type", "text/html; charset=utf-8")
      self.end_headers()
      message = "Dropbox authorization received. You can close this tab; the panel shows the result." if ok else "Dropbox authorization failed: " + result["error"]
      self.wfile.write(f"<!doctype html><meta charset=utf-8><title>Dropbox</title><p>{message}</p>".encode("utf-8"))
      done.set()

    def log_message(self, *args):
      pass

  class Server6(http.server.HTTPServer):
    address_family = socket.AF_INET6

  servers = []
  for cls, host in ((http.server.HTTPServer, "127.0.0.1"), (Server6, "::1")):
    try:
      servers.append(cls((host, REDIRECT_PORT), Handler))
    except OSError:
      pass
  if not servers:
    raise ApiError(f"port {REDIRECT_PORT} is busy")
  for server in servers:
    threading.Thread(target=server.serve_forever, daemon=True).start()

  try:
    url = AUTHORIZE_URL + "?" + urllib.parse.urlencode({
      "client_id": app_key,
      "response_type": "code",
      "redirect_uri": REDIRECT_URI,
      "code_challenge": challenge,
      "code_challenge_method": "S256",
      "token_access_type": "offline",
      "scope": "account_info.read",
      "state": state,
    })
    emit(url)
    if not done.wait(AUTHORIZE_TIMEOUT_SEC):
      raise ApiError("timed out waiting for Dropbox authorization")
  finally:
    for server in servers:
      server.shutdown()
      server.server_close()

  if not result.get("code"):
    raise ApiError("authorization denied: " + (result.get("error") or "no code"))

  reply = _token_request({
    "grant_type": "authorization_code",
    "code": result["code"],
    "client_id": app_key,
    "code_verifier": verifier,
    "redirect_uri": REDIRECT_URI,
  })
  refresh = reply.get("refresh_token") if isinstance(reply, dict) else None
  if not refresh:
    raise ApiError("no refresh token in Dropbox reply")
  token = reply.get("access_token")
  if not token:
    raise ApiError("no access token in Dropbox reply")
  _connect(app_key, desktop_namespace, refresh, token, int(reply.get("expires_in") or 3600))


def _connect(app_key, desktop_namespace, refresh, token, expires_in):
  """Keep a new authorization, only if it is for the account synced here."""
  identity = account_identity(_post(ACCOUNT_URL, b"null", _bearer(token)))
  require_same_account(identity, desktop_namespace)
  clear_tokens()
  store_refresh_token(refresh)
  # Remembered so every reading can be checked against the synced folder, and so
  # the panel can say whose quota it shows.
  _write_private(state_dir() / "account.json", json.dumps(identity))
  _write_private(state_dir() / "access_token.json", json.dumps({
    "appKey": app_key,
    "token": token,
    "expiresAt": time.time() + expires_in,
  }))
