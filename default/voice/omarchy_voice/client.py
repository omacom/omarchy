"""Zero-config stdlib client for omarchy-local-ai voice servers (local loopback or paired Tailnet)."""

from __future__ import annotations

from contextlib import suppress
from dataclasses import dataclass
import fcntl
import http.client
import json
import os
from pathlib import Path
import select
import shutil
import signal
import socket
import subprocess
import sys
import tempfile
import threading
import time
import urllib.parse
import uuid

from .language import language_code, language_matches, name_as_said, voice_phrase


@dataclass(frozen=True)
class VoiceEndpoint:
  recipe: str
  endpoint: str  # base URL including /v1 (e.g. http://127.0.0.1:11435/v1)
  api_key: str
  unit: str
  remote: bool = False
  host: str = ""


def _voice_languages(value: object) -> tuple[str, ...]:
  if isinstance(value, list):
    return tuple(code for item in value if (code := language_code(item)))
  return ("en",)


def _advertised_languages(value: object) -> dict[str, str]:
  if not isinstance(value, list):
    return {}
  return {code: item for item in value if (code := language_code(item))}


def _endpoint_language(language: str, advertised: dict[str, str]) -> str:
  code = language_code(language)
  for candidate in (code, code.split("-")[0], *advertised):
    if candidate in advertised and language_matches((candidate,), code):
      return advertised[candidate]
  return language


def local_ai_state_dir() -> Path:
  """Matches omarchy-local-ai's state_dir() (~/.local/state/omarchy/agent-local)."""
  return Path.home() / ".local" / "state" / "omarchy" / "agent-local"


def local_ai_config_dir() -> Path:
  """Matches omarchy-local-ai's config_dir() (~/.config/omarchy/agent-local)."""
  return Path.home() / ".config" / "omarchy" / "agent-local"


def _voice_cache_path() -> Path:
  xdg = os.environ.get("XDG_STATE_HOME", "").strip()
  base = Path(xdg) if xdg else Path.home() / ".local" / "state"
  return base / "omarchy" / "voice-voices.json"


def cache_voice_names(recipe: str, voices: object) -> None:
  """Persist advertised server voices so `omarchy voice voice --list` works while the server sleeps."""
  if not recipe or not isinstance(voices, list):
    return
  clean = [v.strip() for v in voices if isinstance(v, str) and v.strip()]
  if not clean:
    return
  path = _voice_cache_path()
  data = _load_json(path) or {}
  if data.get(recipe) == clean:
    return
  data[recipe] = clean
  try:
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_name(f".{path.name}.{os.getpid()}.tmp")
    tmp.write_text(json.dumps(data), encoding="utf-8")
    os.chmod(tmp, 0o600)
    os.replace(tmp, path)
  except OSError as exc:
    print(f"omarchy-voice: couldn't cache voice names for {recipe}: {exc}", file=sys.stderr)


def cached_voice_names(recipe: str) -> list[str]:
  if not recipe:
    return []
  data = _load_json(_voice_cache_path()) or {}
  names = data.get(recipe)
  if not isinstance(names, list):
    return []
  return [v.strip() for v in names if isinstance(v, str) and v.strip()]


def _read_text(path: Path) -> str:
  try:
    return path.read_text(encoding="utf-8").strip()
  except OSError:
    return ""


def _load_json(path: Path) -> dict | None:
  try:
    data = json.loads(path.read_text(encoding="utf-8"))
    return data if isinstance(data, dict) else None
  except Exception:
    return None


def installed_voice_languages():
  for path in (local_ai_state_dir() / "models").glob("*.json"):
    manifest = _load_json(path) or {}
    recipe = manifest.get("recipe")
    if isinstance(recipe, dict) and recipe.get("kind") == "voice":
      yield _voice_languages(recipe.get("voice_languages"))


def _is_safe_local_endpoint(url: str) -> bool:
  parsed = urllib.parse.urlsplit(url)
  return parsed.scheme == "http" and parsed.hostname in ("127.0.0.1", "localhost") and parsed.port is not None


def _is_verified_remote_endpoint(url: str, host: str, config_dir: Path) -> bool:
  """Verify a paired remote endpoint is HTTPS and matches the saved pairing record's DNS name."""
  if not host or "/" in host or "\\" in host or host in (".", ".."):
    return False
  record = _load_json(config_dir / "remotes" / f"{host}.json")
  if not record:
    return False
  expected_dns = str(record.get("dns") or "").strip().lower().rstrip(".")
  if not expected_dns:
    return False
  parsed = urllib.parse.urlsplit(url)
  actual_host = (parsed.hostname or "").strip().lower().rstrip(".")
  return parsed.scheme == "https" and actual_host == expected_dns


def discover_voice_model(language: str = "en", *, allow_remote: bool = True) -> VoiceEndpoint | None:
  """Locate an omarchy-local-ai `kind == "voice"` model from status.json or network.json.

  Priority:
  1. Active local loopback voice model
  2. Installed-but-stopped local voice model that fits (auto-started on demand)
  3. Active paired remote HTTPS voice model (DNS verified against remotes/<host>.json)
  4. Installed local voice model that does not currently fit (so Omi can explain why)
  """
  state_dir = local_ai_state_dir()
  config_dir = local_ai_config_dir()
  local_key = _read_text(config_dir / "key")

  local_active: list[VoiceEndpoint] = []
  local_stopped: list[VoiceEndpoint] = []
  local_unfit: list[VoiceEndpoint] = []

  status = _load_json(state_dir / "status.json")
  models = status.get("models") if status else None
  if isinstance(models, dict):
    voices = [(recipe, entry) for recipe, entry in models.items() if isinstance(entry, dict) and entry.get("kind") == "voice"]
    # One for the region, such as es-MX, comes before one for the language.
    for recipe, entry in sorted(voices, key=lambda voice: language not in _voice_languages(voice[1].get("voice_languages"))):
      if not language_matches(_voice_languages(entry.get("voice_languages")), language):
        continue
      unit = str(entry.get("unit") or "")
      if unit in ("installing", "removing"):
        continue
      endpoint = str(entry.get("endpoint") or "").strip().rstrip("/")
      if not _is_safe_local_endpoint(endpoint):
        continue
      ve = VoiceEndpoint(recipe=recipe, endpoint=endpoint, api_key=local_key, unit=unit, remote=False)
      if unit == "active":
        local_active.append(ve)
      elif entry.get("fits") is False:
        local_unfit.append(ve)
      else:
        local_stopped.append(ve)
  if local_active:
    return local_active[0]

  # A local voice model put to sleep on idle must stay preferred over a paired remote
  # so microphone audio never silently leaves the machine.
  if local_stopped:
    return local_stopped[0]

  if not allow_remote:
    return local_unfit[0] if local_unfit else None

  network = _load_json(state_dir / "network.json")
  net_models = network.get("models") if network else None
  if isinstance(net_models, dict):
    for full_id, entry in net_models.items():
      if not isinstance(entry, dict) or entry.get("kind") != "voice":
        continue
      if not language_matches(_voice_languages(entry.get("voice_languages")), language):
        continue
      if not entry.get("paired") or entry.get("offline") or entry.get("unit") != "active":
        continue
      host = str(entry.get("host") or "")
      endpoint = str(entry.get("endpoint") or "").strip().rstrip("/")
      if not _is_verified_remote_endpoint(endpoint, host, config_dir):
        continue
      remote_key = _read_text(config_dir / "remotes" / f"{host}.key")
      return VoiceEndpoint(
        recipe=full_id, endpoint=endpoint, api_key=remote_key, unit="active", remote=True, host=host
      )

  return local_unfit[0] if local_unfit else None


def _models_binary() -> str:
  return shutil.which("omarchy-models") or shutil.which("omarchy-local-ai") or ""


def _unit_state(recipe: str) -> tuple[str, str]:
  """Return (ActiveState, InvocationID) for a local model's systemd user unit."""
  try:
    res = subprocess.run(
      ["systemctl", "--user", "show", f"omarchy-agent-local-model-{recipe}.service", "-p", "ActiveState", "-p", "InvocationID"],
      stdin=subprocess.DEVNULL,
      stdout=subprocess.PIPE,
      stderr=subprocess.DEVNULL,
      text=True,
      timeout=3.0,
      check=False,
    )
    if res.returncode != 0:
      return "inactive", ""
    state, inv = "inactive", ""
    for line in res.stdout.splitlines():
      if line.startswith("ActiveState="):
        state = line.split("=", 1)[1].strip() or "inactive"
      elif line.startswith("InvocationID="):
        inv = line.split("=", 1)[1].strip()
    return state, inv
  except (OSError, subprocess.TimeoutExpired):
    return "inactive", ""


def is_model_shared(recipe: str) -> bool:
  """Return True when the local model is shared with paired machines over Tailnet."""
  status = _load_json(local_ai_state_dir() / "status.json") or {}
  models = status.get("models")
  if not isinstance(models, dict):
    return False
  entry = models.get(recipe)
  return isinstance(entry, dict) and entry.get("shared") is True


def _owner_marker_path(recipe: str, owner_dir: str | None) -> Path | None:
  if not owner_dir or not recipe:
    return None
  safe = "".join(ch if ch.isalnum() or ch in "-_." else "_" for ch in recipe)
  return Path(owner_dir) / f"owned-{safe}"


def _read_owner_id(path: Path | None) -> str:
  if path is None:
    return ""
  return _read_text(path)


def _write_owner_id(path: Path | None, inv_id: str) -> None:
  if path is None:
    return
  try:
    if not inv_id:
      path.unlink(missing_ok=True)
      return
    path.parent.mkdir(parents=True, exist_ok=True)
    tmp = path.with_name(f".{path.name}.{os.getpid()}.tmp")
    tmp.write_text(inv_id + "\n", encoding="utf-8")
    os.chmod(tmp, 0o600)
    os.replace(tmp, path)
  except OSError:
    pass


def _other_holders_exist(hold_file: Path) -> bool:
  """Non-blocking probe for whether another process currently holds LOCK_SH on hold_file."""
  try:
    with open(hold_file, "a", encoding="utf-8") as probe:
      try:
        fcntl.flock(probe.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
        return False
      except BlockingIOError:
        return True
  except OSError:
    return True


def hold_server_main(recipe: str, sock_path: str | None = None, owner_dir: str | None = None) -> int:
  """Out-of-scope server keeper: holds flock, starts model, and stops Omi-owned unshared models on EOF.

  Protocol over Unix socket (when launched via systemd-run --no-block) or stdin/stdout:
    1. Acquire shared flock on ~/.local/state/omarchy/agent-local/holds/<recipe>
       (waits out any stop --unless-used currently holding LOCK_EX).
    2. Determine ownership via systemd InvocationID: Omi owns the server if it was
       inactive or its live InvocationID matches the marker saved by an earlier Omi
       session (preserving ownership across rapid re-opens while leaving manually
       started servers running).
    3. Emit "held\n" so Omi knows it is safe to poll /props.
    4. Spawn `omarchy-models start <recipe>` without inheriting the lock fd; emit
       "started\n" on rc=0 or "failed <reason>\n" on failure.
    5. Block until EOF on the control channel (session end, crash, SIGKILL, or scope stop).
    6. Release the shared flock. If Omi owns the server and it is not shared over Tailnet,
       run `omarchy-models stop --unless-used <recipe>` (twice if EOF arrived during start).
  """
  for sig in (signal.SIGPIPE, signal.SIGHUP):
    with suppress(OSError, ValueError):
      signal.signal(sig, signal.SIG_IGN)

  sock: socket.socket | None = None
  if sock_path:
    sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    try:
      sock.connect(sock_path)
    except OSError:
      sock.close()
      return 1

  write_lock = threading.Lock()

  def emit(line: str) -> bool:
    payload = (line + "\n").encode("utf-8", errors="replace")
    with write_lock:
      try:
        if sock is not None:
          sock.sendall(payload)
        else:
          sys.stdout.buffer.write(payload)
          sys.stdout.buffer.flush()
        return True
      except OSError:
        return False

  def wait_eof() -> None:
    try:
      if sock is not None:
        while sock.recv(64):
          pass
      else:
        while sys.stdin.buffer.read(64):
          pass
    except OSError:
      pass

  models_bin = _models_binary()
  holds_dir = local_ai_state_dir() / "holds"
  holds_dir.mkdir(parents=True, exist_ok=True)
  hold_file = holds_dir / recipe
  hold_fp = open(hold_file, "a", encoding="utf-8")
  hold_closed = False
  owner_marker = _owner_marker_path(recipe, owner_dir)
  owned = False
  owned_inv = ""
  start_proc: subprocess.Popen[str] | None = None

  def release_hold() -> None:
    nonlocal hold_closed
    if not hold_closed:
      hold_closed = True
      with suppress(OSError):
        hold_fp.close()

  def stop_unless_used() -> None:
    if not models_bin or not owned or is_model_shared(recipe):
      return
    for attempt in range(2):
      try:
        res = subprocess.run(
          [models_bin, "stop", "--unless-used", recipe],
          stdin=subprocess.DEVNULL,
          stdout=subprocess.PIPE,
          stderr=subprocess.STDOUT,
          text=True,
          close_fds=True,
          check=False,
        )
        if res.returncode == 0:
          return
        detail = (res.stdout or "").strip()
        print(f"omarchy-voice: stop --unless-used {recipe} failed (rc={res.returncode}): {detail}", file=sys.stderr, flush=True)
      except OSError as exc:
        print(f"omarchy-voice: stop --unless-used {recipe} error: {exc}", file=sys.stderr, flush=True)
      if attempt == 0:
        time.sleep(0.5)

  try:
    fcntl.flock(hold_fp.fileno(), fcntl.LOCK_SH)
    unit_state, live_inv = _unit_state(recipe)
    if unit_state not in ("active", "activating"):
      owned = True
    else:
      saved_inv = _read_owner_id(owner_marker)
      owned = bool(saved_inv and live_inv and saved_inv == live_inv)
      if owned:
        owned_inv = live_inv

    if not emit("held"):
      release_hold()
      stop_unless_used()
      return 0

    if not models_bin:
      emit(f"failed Voice model {recipe} is stopped and omarchy-models is not in PATH")
      wait_eof()
      release_hold()
      return 0

    start_proc = subprocess.Popen(
      [models_bin, "start", recipe],
      stdin=subprocess.DEVNULL,
      stdout=subprocess.PIPE,
      stderr=subprocess.STDOUT,
      text=True,
      close_fds=True,
    )

    def _watch_start() -> None:
      nonlocal owned_inv
      assert start_proc is not None
      out, _ = start_proc.communicate()
      if start_proc.returncode == 0:
        if owned:
          _, new_inv = _unit_state(recipe)
          if new_inv:
            owned_inv = new_inv
            _write_owner_id(owner_marker, new_inv)
        emit("started")
      else:
        lines = [ln.strip() for ln in (out or "").splitlines() if ln.strip()]
        reason = lines[-1] if lines else "failed"
        emit(f"failed {reason}")

    watcher = threading.Thread(target=_watch_start, daemon=True)
    watcher.start()

    wait_eof()
    cut_short = start_proc.poll() is None
    if owned and owned_inv:
      _, current_inv = _unit_state(recipe)
      if current_inv and current_inv != owned_inv:
        # Another instance replaced the unit mid-session (e.g. manual restart); do not stop it.
        owned = False
    release_hold()
    if cut_short and owned and not is_model_shared(recipe) and not _other_holders_exist(hold_file):
      with suppress(OSError):
        start_proc.terminate()
    stop_unless_used()
    if cut_short:
      with suppress(Exception):
        start_proc.wait(timeout=35.0)
      stop_unless_used()
    if owned and not is_model_shared(recipe) and not _other_holders_exist(hold_file):
      _write_owner_id(owner_marker, "")
    return 0
  finally:
    release_hold()
    if sock is not None:
      with suppress(OSError):
        sock.close()


class LocalServer:
  """Asynchronous lifecycle manager for a local (or remote) voice server.

  Starts the out-of-scope keeper immediately, waits for "held" before polling
  GET /props every 50 ms, and releases the keeper on close so idle memory returns
  to 0 MB.
  """

  def __init__(
    self,
    endpoint: VoiceEndpoint,
    runtime_dir: Path | None = None,
    poll_interval: float = 0.05,
    remote_timeout: float = 10.0,
    post_start_timeout: float = 30.0,
  ) -> None:
    self.endpoint = endpoint
    self._runtime_dir = runtime_dir
    self._poll_interval = max(0.01, float(poll_interval))
    self._remote_timeout = max(0.05, float(remote_timeout))
    self._post_start_timeout = max(0.05, float(post_start_timeout))
    self._lock = threading.Lock()
    self._held_event = threading.Event()
    self._ready_event = threading.Event()
    self._failed_event = threading.Event()
    self._released = threading.Event()
    self._started_at: float | None = None
    self._client: VoiceAPIClient | None = None
    self._error = ""
    self._started = False
    self._srv_sock: socket.socket | None = None
    self._conn_sock: socket.socket | None = None
    self._sock_path: Path | None = None
    self._tmp_dir: Path | None = None
    self._proc: subprocess.Popen[bytes] | None = None

  @property
  def failed(self) -> bool:
    return self._failed_event.is_set()

  @property
  def error(self) -> str:
    return self._error

  def ready_client(self) -> VoiceAPIClient | None:
    if not self._ready_event.is_set() or self._released.is_set():
      return None
    with self._lock:
      return self._client

  def _set_failed(self, reason: str) -> None:
    with self._lock:
      if not self._error:
        self._error = reason or f"Voice model {self.endpoint.recipe} failed to start"
    self._failed_event.set()

  def _launch_keeper_systemd(self, sock_path: Path) -> bool:
    if os.environ.get("OMARCHY_VOICE_NO_SYSTEMD_RUN") == "1":
      return False
    pkg_dir = str(Path(__file__).resolve().parent.parent)
    py_path = os.environ.get("PYTHONPATH", "")
    full_py_path = f"{pkg_dir}:{py_path}" if py_path else pkg_dir
    cmd = ["systemd-run", "--user", "--collect", "--quiet", "--no-block", "--expand-environment=no"]
    for key in ("HOME", "PATH", "OMARCHY_PATH", "XDG_STATE_HOME", "XDG_CONFIG_HOME", "XDG_RUNTIME_DIR"):
      val = os.environ.get(key)
      if val:
        cmd.append(f"--setenv={key}={val}")
    cmd.append(f"--setenv=PYTHONPATH={full_py_path}")
    cmd.extend([
      sys.executable, "-m", "omarchy_voice", "hold-server", self.endpoint.recipe,
      "--socket", str(sock_path), "--owner-dir", str(sock_path.parent),
    ])
    try:
      res = subprocess.run(
        cmd,
        stdin=subprocess.DEVNULL,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        timeout=5.0,
        check=False,
      )
      return res.returncode == 0
    except (OSError, subprocess.TimeoutExpired):
      return False

  def _launch_keeper_direct(self, owner_dir: Path) -> subprocess.Popen[bytes]:
    pkg_dir = str(Path(__file__).resolve().parent.parent)
    env = os.environ.copy()
    py_path = env.get("PYTHONPATH", "")
    env["PYTHONPATH"] = f"{pkg_dir}:{py_path}" if py_path else pkg_dir
    return subprocess.Popen(
      [sys.executable, "-m", "omarchy_voice", "hold-server", self.endpoint.recipe, "--owner-dir", str(owner_dir)],
      stdin=subprocess.PIPE,
      stdout=subprocess.PIPE,
      stderr=subprocess.DEVNULL,
      env=env,
      start_new_session=True,
    )

  def start(self) -> "LocalServer":
    with self._lock:
      if self._started or self._released.is_set():
        return self
      self._started = True

    if not self.endpoint.endpoint:
      self._set_failed(f"Voice model {self.endpoint.recipe} has no endpoint")
      return self

    if self.endpoint.remote:
      self._held_event.set()
      threading.Thread(target=self._poll_ready, daemon=True).start()
      return self

    threading.Thread(target=self._run_local_keeper, daemon=True).start()
    return self

  def _run_local_keeper(self) -> None:
    if self._runtime_dir is not None:
      base_dir = self._runtime_dir
      base_dir.mkdir(parents=True, exist_ok=True)
      with suppress(OSError):
        os.chmod(base_dir, 0o700)
    elif xdg_rt := os.environ.get("XDG_RUNTIME_DIR", "").strip():
      base_dir = Path(xdg_rt) / "omarchy-voice"
      base_dir.mkdir(parents=True, exist_ok=True)
      with suppress(OSError):
        os.chmod(base_dir, 0o700)
    else:
      base_dir = Path(tempfile.mkdtemp(prefix="omarchy-voice-"))
      os.chmod(base_dir, 0o700)
      with self._lock:
        self._tmp_dir = base_dir
    sock_path = base_dir / f"keeper-{os.getpid()}-{uuid.uuid4().hex[:8]}.sock"
    conn: socket.socket | None = None
    proc: subprocess.Popen[bytes] | None = None

    try:
      srv = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
      try:
        srv.bind(str(sock_path))
        os.chmod(sock_path, 0o600)
        srv.listen(1)
        srv.settimeout(3.0)
        with self._lock:
          if self._released.is_set():
            srv.close()
            return
          self._srv_sock = srv
          self._sock_path = sock_path
        if self._launch_keeper_systemd(sock_path):
          try:
            conn, _ = srv.accept()
          except OSError:
            conn = None
      except OSError:
        conn = None
      finally:
        with self._lock:
          self._srv_sock = None
        with suppress(OSError):
          srv.close()
        with suppress(OSError):
          sock_path.unlink()

      if self._released.is_set():
        if conn is not None:
          with suppress(OSError):
            conn.close()
        return

      if conn is not None:
        with self._lock:
          if self._released.is_set():
            with suppress(OSError):
              conn.close()
            return
          self._conn_sock = conn
        rfile = conn.makefile("rb")
      else:
        proc = self._launch_keeper_direct(base_dir)
        with self._lock:
          if self._released.is_set():
            if proc.stdin:
              with suppress(OSError):
                proc.stdin.close()
            return
          self._proc = proc
        assert proc.stdout is not None
        rfile = proc.stdout

      poller_started = False
      while not self._released.is_set():
        raw = rfile.readline()
        if not raw:
          if not self._ready_event.is_set() and not self._failed_event.is_set() and not self._released.is_set():
            self._set_failed(f"Voice server keeper exited before {self.endpoint.recipe} became ready")
          break
        line = raw.decode("utf-8", errors="replace").strip()
        if line == "held":
          self._held_event.set()
          if not poller_started:
            poller_started = True
            threading.Thread(target=self._poll_ready, daemon=True).start()
        elif line == "started":
          with self._lock:
            self._started_at = time.monotonic()
        elif line.startswith("failed "):
          self._set_failed(line[7:].strip())
          break
    except OSError as exc:
      if not self._released.is_set():
        self._set_failed(str(exc))

  def _poll_ready(self) -> None:
    # Never poll /props before the shared flock is held, or we could connect to a stopping server.
    while not self._held_event.is_set():
      if self._released.is_set() or self._failed_event.is_set():
        return
      self._held_event.wait(timeout=0.05)

    probe = VoiceAPIClient(self.endpoint)
    remote_deadline = time.monotonic() + self._remote_timeout if self.endpoint.remote else None
    try:
      while not self._released.is_set() and not self._failed_event.is_set():
        try:
          probe.connect()
        except VoiceAuthError as exc:
          probe.close()
          self._set_failed(str(exc))
          return
        except Exception as exc:
          now = time.monotonic()
          if remote_deadline is not None and now >= remote_deadline:
            probe.close()
            self._set_failed(f"Remote voice server {self.endpoint.recipe} did not respond: {exc}")
            return
          with self._lock:
            started_at = self._started_at
          if started_at is not None and (now - started_at) >= self._post_start_timeout:
            probe.close()
            self._set_failed(f"Voice server {self.endpoint.recipe} did not become ready after start: {exc}")
            return
          if self._released.wait(timeout=self._poll_interval):
            break
          continue
        with self._lock:
          if self._released.is_set():
            probe.close()
            return
          self._client = probe
        self._ready_event.set()
        return
      probe.close()
    except Exception as exc:
      probe.close()
      if not self._released.is_set():
        self._set_failed(str(exc))

  def wait_ready(
    self,
    timeout: float | None = None,
    cancel: threading.Event | None = None,
  ) -> VoiceAPIClient | None:
    self.start()
    deadline = None if timeout is None else time.monotonic() + max(0.0, timeout)
    while True:
      if self._ready_event.is_set():
        return self.ready_client()
      if self._failed_event.is_set() or self._released.is_set():
        return None
      if cancel is not None and cancel.is_set():
        return None
      if deadline is not None:
        rem = deadline - time.monotonic()
        if rem <= 0:
          return None
        step = min(0.05, rem)
      else:
        step = 0.05
      self._ready_event.wait(timeout=step)

  def abort_all(self) -> None:
    client = self._client
    if client is not None:
      with suppress(Exception):
        client.abort_all()

  def release(self) -> None:
    if self._released.is_set():
      return
    self._released.set()
    with self._lock:
      srv = self._srv_sock
      self._srv_sock = None
      conn = self._conn_sock
      self._conn_sock = None
      proc = self._proc
      self._proc = None
      sock_path = self._sock_path
      self._sock_path = None
      tmp_dir = self._tmp_dir
      self._tmp_dir = None
      client = self._client
      self._client = None
    if srv is not None:
      with suppress(OSError):
        srv.close()
    if conn is not None:
      with suppress(OSError):
        conn.shutdown(socket.SHUT_RDWR)
      with suppress(OSError):
        conn.close()
    if proc is not None and proc.stdin is not None:
      with suppress(OSError):
        proc.stdin.close()
    if sock_path is not None:
      with suppress(OSError):
        sock_path.unlink()
    if tmp_dir is not None:
      with suppress(OSError):
        shutil.rmtree(tmp_dir, ignore_errors=True)
    if client is not None:
      with suppress(Exception):
        client.close()

  def __enter__(self) -> "LocalServer":
    return self.start()

  def __exit__(self, *_exc) -> None:
    self.release()


class _KeepAliveChannel:
  """Thread-locked persistent HTTP/1.1 connection with TCP_NODELAY and immediate socket cancel."""

  def __init__(self, base_root: str, api_key: str, timeout: float = 30.0) -> None:
    parsed = urllib.parse.urlsplit(base_root)
    if parsed.scheme not in ("http", "https"):
      raise ValueError(f"unsupported voice endpoint scheme: {parsed.scheme!r}")
    self._scheme = parsed.scheme
    self._host = parsed.hostname or "127.0.0.1"
    self._port = parsed.port or (443 if self._scheme == "https" else 80)
    self._prefix = parsed.path.rstrip("/")
    self._api_key = api_key
    self._timeout = timeout
    self._conn: http.client.HTTPConnection | None = None
    self._active_sock: socket.socket | None = None
    self._last_used = 0.0
    self._aborted = False
    self._closed = False
    self._lock = threading.Lock()

  def _connect(self) -> http.client.HTTPConnection:
    conn: http.client.HTTPConnection = (
      http.client.HTTPSConnection(self._host, self._port, timeout=self._timeout)
      if self._scheme == "https"
      else http.client.HTTPConnection(self._host, self._port, timeout=self._timeout)
    )
    conn.connect()
    if conn.sock is not None:
      try:
        conn.sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
      except OSError:
        pass
    self._active_sock = conn.sock
    return conn

  def abort_inflight(self, permanent: bool = False) -> None:
    """Interrupt any blocking in-flight read without waiting on the channel lock."""
    if permanent:
      self._closed = True
    self._aborted = True
    sock = self._active_sock
    if sock is not None:
      try:
        sock.shutdown(socket.SHUT_RDWR)
      except OSError:
        pass
      try:
        sock.close()
      except OSError:
        pass

  def _reset_conn_locked(self) -> None:
    if self._conn is not None:
      try:
        self._conn.close()
      except Exception:
        pass
      self._conn = None
    self._active_sock = None

  def close(self) -> None:
    self.abort_inflight(permanent=True)
    with self._lock:
      self._reset_conn_locked()

  def _conn_is_stale_locked(self) -> bool:
    if self._conn is None or self._conn.sock is None:
      return True
    if self._last_used > 0 and (time.monotonic() - self._last_used) >= 4.0:
      return True
    try:
      # On an idle HTTP/1.1 keep-alive socket, readability before sending means EOF/close from peer.
      readable, _, _ = select.select([self._conn.sock], [], [], 0)
      return bool(readable)
    except (OSError, ValueError):
      return True

  def request(
    self,
    method: str,
    path: str,
    body: bytes | None = None,
    headers: dict[str, str] | None = None,
    retry: bool = True,
  ) -> tuple[int, dict[str, str], bytes]:
    if self._closed:
      raise RuntimeError(f"voice client closed before {method} {path}")
    full_path = f"{self._prefix}{path}"
    req_headers = dict(headers or {})
    if self._api_key:
      req_headers["Authorization"] = f"Bearer {self._api_key}"

    attempts = 2 if retry else 1
    with self._lock:
      if self._aborted:
        self._aborted = False
        self._reset_conn_locked()
      last_err: Exception | None = None
      tries = 0
      while tries < attempts:
        if self._closed:
          raise RuntimeError(f"voice client closed during {method} {path}")
        if self._conn is not None and self._conn_is_stale_locked():
          self._reset_conn_locked()
        try:
          if self._conn is None:
            self._conn = self._connect()
          self._active_sock = self._conn.sock
          self._conn.request(method, full_path, body=body, headers=req_headers)
          resp = self._conn.getresponse()
          data = resp.read()
          self._last_used = time.monotonic()
          resp_headers = {k.lower(): v for k, v in resp.getheaders()}
          if resp_headers.get("connection", "").lower() == "close":
            self._reset_conn_locked()
          return resp.status, resp_headers, data
        except (http.client.HTTPException, OSError) as exc:
          last_err = exc
          self._reset_conn_locked()
          if self._aborted:
            break
          tries += 1
      raise RuntimeError(f"voice server request {method} {path} failed: {last_err}")


class VoiceAuthError(RuntimeError):
  """Voice server rejected authentication (401/403)."""


class VoiceServerBusy(RuntimeError):
  """Voice Lite had no inference slot for the request."""


class VoiceAPIClient:
  """Authenticated HTTP client for an omarchy-local-ai voice server.

  Uses independent channels for VAD/turn, STT, and TTS so barge-in never waits
  on a cancelled synthesis request.
  """

  def __init__(self, endpoint: VoiceEndpoint) -> None:
    self.endpoint = endpoint
    root = endpoint.endpoint.rstrip("/")
    if root.endswith("/v1"):
      root = root[:-3]
    # Keep VAD/turn timeout short (<1.5s) so shutdown cleanup always finishes well before stop_session's SIGKILL deadline.
    self._props_chan = _KeepAliveChannel(root, endpoint.api_key, timeout=3.0)
    self._vad_chan = _KeepAliveChannel(root, endpoint.api_key, timeout=1.5)
    self._stt_chan = _KeepAliveChannel(root, endpoint.api_key, timeout=30.0)
    self._tts_chan = _KeepAliveChannel(root, endpoint.api_key, timeout=30.0)
    self._session_id = uuid.uuid4().hex[:12]
    self._has_vad = False
    self._has_turn = False
    self.tts_languages = ("en",)
    self._stt_language_aliases: dict[str, str] = {}
    self._tts_language_aliases: dict[str, str] = {}
    self._speech_presets: dict[str, tuple[str, ...]] = {}
    self._energy_vad = EnergyVAD()

  @property
  def has_turn(self) -> bool:
    return self._has_turn

  def cancel_speech(self) -> None:
    """Abort an in-flight TTS request immediately on barge-in or shutdown."""
    self._tts_chan.abort_inflight()

  def abort_all(self) -> None:
    """Abort all in-flight props, VAD/turn, STT, and TTS requests without locking."""
    self._props_chan.abort_inflight(permanent=True)
    self._vad_chan.abort_inflight(permanent=True)
    self._stt_chan.abort_inflight(permanent=True)
    self._tts_chan.abort_inflight(permanent=True)

  def close(self) -> None:
    self._props_chan.close()
    self._vad_chan.close()
    self._stt_chan.close()
    self._tts_chan.close()

  def connect(self) -> dict:
    """Verify server auth & discover optional VAD/turn capabilities."""
    status, _, data = self._props_chan.request("GET", "/props", retry=False)
    if status in (401, 403):
      raise VoiceAuthError(f"Voice server rejected authentication ({status})")
    if status != 200:
      raise RuntimeError(f"Voice server /props returned {status}")
    props = json.loads(data.decode("utf-8", errors="replace"))
    models = props.get("models") if isinstance(props, dict) else {}
    if isinstance(models, dict):
      self._has_vad = bool(models.get("vad"))
      self._has_turn = bool(models.get("turn"))
    if isinstance(props, dict):
      self.tts_languages = _voice_languages(props.get("tts_languages"))
      self._stt_language_aliases = _advertised_languages(props.get("stt_languages"))
      self._tts_language_aliases = _advertised_languages(props.get("tts_languages"))
      presets = props.get("tts_presets")
      if isinstance(presets, dict):
        self._speech_presets = {
          language_code(code): tuple(voice.strip() for voice in voices if isinstance(voice, str) and voice.strip())
          for code, voices in presets.items()
          if language_code(code) and isinstance(voices, list)
        }
      if props.get("voices") and self.endpoint.recipe:
        cache_voice_names(self.endpoint.recipe, props.get("voices"))
      return props
    return {}

  def is_speech(self, pcm_s16: bytes, threshold: float = 0.5) -> bool:
    if not self._has_vad:
      return self._energy_vad.is_speech(pcm_s16)
    try:
      status, _, data = self._vad_chan.request(
        "POST",
        "/v1/audio/vad",
        body=pcm_s16,
        headers={
          "Content-Type": "application/octet-stream",
          "X-Voice-Session": self._session_id,
        },
        # Never retry non-idempotent recurrent VAD frames.
        retry=False,
      )
      if status != 200:
        return False
      payload = json.loads(data.decode("utf-8", errors="replace"))
      return float(payload.get("prob", 0.0)) >= threshold
    except Exception:
      return self._energy_vad.is_speech(pcm_s16)

  def reset_vad(self) -> None:
    if not self._has_vad:
      return
    try:
      self._vad_chan.request(
        "POST",
        "/v1/audio/vad?reset=1",
        body=b"",
        headers={"X-Voice-Session": self._session_id},
        retry=False,
      )
    except Exception:
      pass

  def turn_complete(self, pcm_s16: bytes, threshold: float = 0.55) -> bool | None:
    if not self._has_turn:
      return None
    try:
      status, _, data = self._vad_chan.request(
        "POST",
        f"/v1/audio/turn?threshold={threshold:.3f}",
        body=pcm_s16,
        headers={"Content-Type": "application/octet-stream"},
        retry=False,
      )
      if status != 200:
        return None
      return bool(json.loads(data.decode("utf-8", errors="replace")).get("complete"))
    except Exception:
      return None

  def transcribe(self, pcm_s16: bytes, sample_rate: int = 16000) -> str:
    return self.transcribe_with_language(pcm_s16, sample_rate)[0]

  def stt_language(self, language: str) -> str:
    return _endpoint_language(language, self._stt_language_aliases)

  def transcribe_with_language(self, pcm_s16: bytes, sample_rate: int = 16000,
                               language: str = "") -> tuple[str, str]:
    if not pcm_s16:
      return "", ""
    params = {"sample_rate": int(sample_rate)}
    if language:
      params["language"] = self.stt_language(language)
    status, _, data = self._stt_chan.request(
      "POST",
      "/v1/audio/transcriptions?" + urllib.parse.urlencode(params),
      body=pcm_s16,
      headers={"Content-Type": "application/octet-stream"},
    )
    if status != 200:
      detail = data.decode("utf-8", errors="replace")
      if status == 503:
        try:
          busy = json.loads(detail) == {"error": "server busy"}
        except ValueError:
          busy = False
        if busy:
          raise VoiceServerBusy(f"STT failed ({status}): {detail}")
      raise RuntimeError(f"STT failed ({status}): {detail}")
    result = json.loads(data.decode("utf-8", errors="replace"))
    return str(result.get("text", "")).strip(), language_code(result.get("language"))

  def synthesize(self, text: str, voice: str = "af_heart", speed: float = 1.08,
                 language: str = "") -> tuple[bytes, int]:
    cleaned = text.strip()
    if not cleaned:
      return b"", 24000
    resolved = _endpoint_language(language, self._tts_language_aliases) if language else ""
    code = language_code(resolved)
    base_code = code.split("-")[0]
    presets = self._speech_presets.get(code) or self._speech_presets.get(base_code, ())
    if base_code not in ("", "en") and language_matches(self.tts_languages, code) and presets:
      voice = next((preset for preset in presets if preset.casefold() == voice.casefold()), presets[0])
    payload = {"input": name_as_said(cleaned, language), "voice": voice, "speed": speed, "response_format": "pcm"}
    if language:
      payload["language"] = resolved
    status, headers, data = self._tts_chan.request(
      "POST",
      "/v1/audio/speech",
      body=json.dumps(payload).encode("utf-8"),
      headers={"Content-Type": "application/json"},
      retry=False,
    )
    if status != 200:
      raise RuntimeError(f"TTS failed ({status}): {data.decode('utf-8', errors='replace')}")
    try:
      sr = int(headers.get("x-sample-rate", "24000"))
    except ValueError:
      sr = 24000
    return data, sr


class EnergyVAD:
  """Tiny stdlib RMS fallback VAD used in tests or when a server omits /v1/audio/vad."""

  def __init__(self, threshold: float = 0.015) -> None:
    self.threshold = threshold

  def is_speech(self, pcm_s16: bytes) -> bool:
    from .audio import pcm_rms

    return pcm_rms(pcm_s16) >= self.threshold
