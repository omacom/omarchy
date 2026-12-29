"""Zero-config stdlib client for omarchy-local-ai voice servers (local loopback or paired Tailnet)."""

from __future__ import annotations

from dataclasses import dataclass
import errno
import http.client
import io
import json
import os
from pathlib import Path
import select
import shutil
import socket
import stat
import subprocess
import threading
import time
import urllib.parse
import uuid
import wave

from .language import language_code, language_matches, stt_language_code, voice_phrase


@dataclass(frozen=True)
class VoiceEndpoint:
  recipe: str
  endpoint: str  # base URL including /v1 (e.g. http://127.0.0.1:11435/v1)
  api_key: str
  unit: str
  remote: bool = False
  host: str = ""


@dataclass(frozen=True)
class ExternalSTTEndpoint:
  """Optional local OpenAI-compatible STT endpoint (e.g. Voxtype [api])."""

  endpoint: str
  api_key: str = ""
  model: str = "whisper-1"


_MAX_KEY_FILE_BYTES = 16384
_EXTERNAL_STT_LANGUAGE_ALIASES = {"fil": "tl"}


def _is_valid_header_token(value: str) -> bool:
  return bool(value) and all(0x21 <= ord(ch) <= 0x7E for ch in value)


def _read_private_key_file(raw_path: str) -> tuple[str, str]:
  """Read a regular user-owned key file safely without following symlinks or blocking on FIFOs."""
  if not raw_path:
    return "", ""
  flags = os.O_RDONLY | getattr(os, "O_NOFOLLOW", 0) | getattr(os, "O_NONBLOCK", 0)
  try:
    path = Path(raw_path).expanduser()
    fd = os.open(path, flags)
  except (OSError, ValueError, RuntimeError) as exc:
    if isinstance(exc, OSError) and exc.errno == errno.ELOOP:
      return "", "stt_api_key_file must not be a symlink"
    return "", "stt_api_key_file could not be read"
  try:
    st = os.fstat(fd)
    if not stat.S_ISREG(st.st_mode):
      return "", "stt_api_key_file is not a regular file"
    if st.st_uid != os.getuid():
      return "", "stt_api_key_file must be owned by the current user"
    if st.st_size > _MAX_KEY_FILE_BYTES:
      return "", "stt_api_key_file is too large"
    chunks: list[bytes] = []
    total = 0
    while True:
      chunk = os.read(fd, _MAX_KEY_FILE_BYTES + 1 - total)
      if not chunk:
        break
      chunks.append(chunk)
      total += len(chunk)
      if total > _MAX_KEY_FILE_BYTES:
        return "", "stt_api_key_file is too large"
  except OSError:
    return "", "stt_api_key_file could not be read"
  finally:
    os.close(fd)
  try:
    key = b"".join(chunks).decode("utf-8").strip()
  except UnicodeDecodeError:
    return "", "stt_api_key_file must contain valid UTF-8 text"
  if not key:
    return "", "stt_api_key_file is empty"
  if not _is_valid_header_token(key):
    return "", "stt_api_key_file must contain a single-line ASCII key"
  return key, ""


def _normalize_external_stt_url(raw_url: str) -> str:
  cleaned = raw_url.strip()
  if not cleaned:
    return ""
  try:
    parsed = urllib.parse.urlsplit(cleaned)
    port = parsed.port
  except ValueError:
    return ""
  if (
    parsed.scheme != "http"
    or parsed.hostname not in ("127.0.0.1", "localhost")
    or not port
    or parsed.username is not None
    or parsed.password is not None
    or parsed.query
    or parsed.fragment
  ):
    return ""
  path = parsed.path.rstrip("/") or "/v1"
  if not _is_valid_header_token(path):
    return ""
  return f"http://{parsed.hostname}:{port}{path}"


def _sanitize_endpoint_for_display(raw_url: str) -> str:
  """Format a configured URL for doctor output without leaking credentials or query strings."""
  try:
    parsed = urllib.parse.urlsplit(raw_url.strip())
  except ValueError:
    return "(invalid URL)"
  host = parsed.hostname or ""
  if not parsed.scheme or not host:
    return "(invalid URL)"
  if ":" in host:
    host = f"[{host}]"
  try:
    port = parsed.port
  except ValueError:
    return f"{parsed.scheme}://{host}:(invalid-port)"
  port_part = f":{port}" if port is not None else ""
  return f"{parsed.scheme}://{host}{port_part}{parsed.path or ''}"


def describe_external_stt(
  config: dict | None = None,
  *,
  remote_voice: bool = False,
  in_process_hearing: bool = False,
) -> dict | None:
  """Report configured external STT metadata for doctor (never includes credentials)."""
  cfg = config if isinstance(config, dict) else {}
  raw_url = (os.environ.get("OMARCHY_VOICE_STT_URL") or str(cfg.get("stt_endpoint") or "")).strip()
  if not raw_url:
    return None
  normalized = _normalize_external_stt_url(raw_url)
  model = (os.environ.get("OMARCHY_VOICE_STT_MODEL") or str(cfg.get("stt_model") or "whisper-1")).strip() or "whisper-1"
  if not normalized:
    return {
      "endpoint": _sanitize_endpoint_for_display(raw_url),
      "model": model,
      "active": False,
      "has_key": False,
      "warning": "ignored: stt_endpoint must be a loopback http:// URL with an explicit port and no credentials or query",
    }
  if remote_voice:
    return {
      "endpoint": normalized,
      "model": model,
      "active": False,
      "has_key": False,
      "warning": "skipped for remote voice server",
    }
  if in_process_hearing:
    return {
      "endpoint": normalized,
      "model": model,
      "active": False,
      "has_key": False,
      "warning": "skipped: in-process English hearing (omarchy-dictation) is active",
    }
  key_file = (os.environ.get("OMARCHY_VOICE_STT_API_KEY_FILE") or str(cfg.get("stt_api_key_file") or "")).strip()
  key, warning = _read_private_key_file(key_file)
  return {
    "endpoint": normalized,
    "model": model,
    "active": True,
    "has_key": bool(key),
    "warning": warning,
  }


def discover_external_stt(config: dict | None = None) -> ExternalSTTEndpoint | None:
  """Resolve an optional loopback-only external OpenAI STT endpoint from env or voice.json."""
  cfg = config if isinstance(config, dict) else {}
  raw_url = (os.environ.get("OMARCHY_VOICE_STT_URL") or str(cfg.get("stt_endpoint") or "")).strip()
  if not raw_url:
    return None
  normalized = _normalize_external_stt_url(raw_url)
  if not normalized:
    return None
  key_file = (os.environ.get("OMARCHY_VOICE_STT_API_KEY_FILE") or str(cfg.get("stt_api_key_file") or "")).strip()
  key, _ = _read_private_key_file(key_file)
  model = (os.environ.get("OMARCHY_VOICE_STT_MODEL") or str(cfg.get("stt_model") or "whisper-1")).strip() or "whisper-1"
  return ExternalSTTEndpoint(endpoint=normalized, api_key=key, model=model)


def _pcm_s16_to_wav(pcm_s16: bytes, sample_rate: int = 16000) -> bytes:
  even = len(pcm_s16) - (len(pcm_s16) % 2)
  buf = io.BytesIO()
  with wave.open(buf, "wb") as wf:
    wf.setnchannels(1)
    wf.setsampwidth(2)
    wf.setframerate(int(sample_rate))
    wf.writeframes(pcm_s16[:even])
  return buf.getvalue()


def _external_stt_language(language: str) -> str:
  base = language_code(language).split("-")[0] if language else ""
  return _EXTERNAL_STT_LANGUAGE_ALIASES.get(base, base)


def _build_wav_multipart(
  wav_bytes: bytes, *, model: str = "whisper-1", language: str = "", response_format: str = "verbose_json"
) -> tuple[bytes, str]:
  boundary = f"omarchy-voice-{uuid.uuid4().hex}"
  parts: list[bytes] = []
  fields = [("model", model), ("response_format", response_format)]
  if language:
    fields.append(("language", language))
  for name, value in fields:
    parts.append(
      f"--{boundary}\r\n"
      f'Content-Disposition: form-data; name="{name}"\r\n\r\n'
      f"{value}\r\n".encode("utf-8")
    )
  parts.append(
    (
      f"--{boundary}\r\n"
      f'Content-Disposition: form-data; name="file"; filename="audio.wav"\r\n'
      f"Content-Type: audio/wav\r\n\r\n"
    ).encode("utf-8")
    + wav_bytes
    + b"\r\n"
    + f"--{boundary}--\r\n".encode("utf-8")
  )
  return b"".join(parts), f"multipart/form-data; boundary={boundary}"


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
  try:
    parsed = urllib.parse.urlsplit(url)
    port = parsed.port
  except ValueError:
    return False
  return (
    parsed.scheme == "http"
    and parsed.hostname in ("127.0.0.1", "localhost")
    and bool(port)
    and parsed.username is None
    and parsed.password is None
    and not parsed.query
    and not parsed.fragment
    and (not parsed.path or _is_valid_header_token(parsed.path))
  )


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
  2. Active paired remote HTTPS voice model (DNS verified against remotes/<host>.json)
  3. Installed-but-stopped local voice model (auto-started on demand)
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
    for recipe, entry in models.items():
      if not isinstance(entry, dict) or entry.get("kind") != "voice":
        continue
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
  # The last choice, but still found, so that Omi can say what it's missing.
  local_stopped += local_unfit

  if local_active:
    return local_active[0]

  if not allow_remote:
    return local_stopped[0] if local_stopped else None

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

  return local_stopped[0] if local_stopped else None


def ensure_voice_model_running(language: str, found: VoiceEndpoint | None) -> VoiceEndpoint:
  """Return an active VoiceEndpoint, starting an installed local voice model if stopped."""
  if found is None:
    raise RuntimeError(voice_phrase(language, "voice.speechUnavailable", language))
  if found.unit == "active":
    return found
  if found.remote:
    raise RuntimeError(f"Remote voice model {found.recipe} is not active")

  models_bin = shutil.which("omarchy-models") or shutil.which("omarchy-local-ai")
  if not models_bin:
    raise RuntimeError(f"Voice model {found.recipe} is stopped and omarchy-models is not in PATH")

  proc = subprocess.run([models_bin, "start", found.recipe], capture_output=True, text=True, check=False)
  if proc.returncode != 0:
    msg = (proc.stderr or proc.stdout).strip().splitlines()
    raise RuntimeError(f"Couldn't start voice model {found.recipe}: {msg[-1] if msg else 'failed'}")

  refreshed = discover_voice_model(language, allow_remote=False)
  if refreshed is None or refreshed.unit != "active":
    raise RuntimeError(f"Voice model {found.recipe} did not become active after start")
  return refreshed


class ModelHold:
  """Holds a local omarchy-models recipe as in-use for the duration of a voice session."""

  def __init__(self, endpoint: VoiceEndpoint) -> None:
    self._endpoint = endpoint
    self._proc: subprocess.Popen | None = None

  def __enter__(self) -> "ModelHold":
    if self._endpoint.endpoint and not self._endpoint.remote:
      models_bin = shutil.which("omarchy-models") or shutil.which("omarchy-local-ai")
      if models_bin:
        try:
          self._proc = subprocess.Popen(
            [models_bin, "hold", self._endpoint.recipe],
            stdin=subprocess.PIPE,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
          )
        except OSError:
          self._proc = None
    return self

  def __exit__(self, *_exc) -> None:
    if self._proc is not None:
      try:
        if self._proc.stdin:
          self._proc.stdin.close()
        self._proc.wait(timeout=2.0)
      except Exception:
        self._proc.kill()
      self._proc = None


class _InvalidAPIKeyError(RuntimeError):
  """Configured API key contains characters illegal in an HTTP header."""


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
      if not _is_valid_header_token(self._api_key):
        raise _InvalidAPIKeyError("Invalid API key header value")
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
          if self._aborted or isinstance(exc, (TimeoutError, ConnectionRefusedError)):
            break
          tries += 1
      raise RuntimeError(f"voice server request {method} {path} failed: {last_err}")


class VoiceServerBusy(RuntimeError):
  """Voice Lite had no inference slot for the request."""


class VoiceAPIClient:
  """Authenticated HTTP client for an omarchy-local-ai voice server.

  Uses independent channels for VAD/turn, STT, and TTS so barge-in never waits
  on a cancelled synthesis request.
  """

  _EXT_STT_TIMEOUT = 15.0
  _EXT_STT_COOLDOWN = 30.0

  def __init__(self, endpoint: VoiceEndpoint, *, external_stt: ExternalSTTEndpoint | None = None) -> None:
    self.endpoint = endpoint
    self.external_stt = external_stt
    root = endpoint.endpoint.rstrip("/")
    if root.endswith("/v1"):
      root = root[:-3]
    # Keep VAD/turn timeout short (<1.5s) so shutdown cleanup always finishes well before stop_session's SIGKILL deadline.
    self._vad_chan = _KeepAliveChannel(root, endpoint.api_key, timeout=1.5)
    self._stt_chan = _KeepAliveChannel(root, endpoint.api_key, timeout=30.0)
    self._tts_chan = _KeepAliveChannel(root, endpoint.api_key, timeout=30.0)
    self._ext_stt_chan: _KeepAliveChannel | None = None
    if external_stt is not None and _is_safe_local_endpoint(external_stt.endpoint):
      ext_root = external_stt.endpoint.rstrip("/")
      if ext_root.endswith("/v1"):
        ext_root = ext_root[:-3]
      self._ext_stt_chan = _KeepAliveChannel(ext_root, external_stt.api_key, timeout=self._EXT_STT_TIMEOUT)
    self._ext_stt_cooldown_until = 0.0
    self._ext_stt_response_format = "verbose_json"
    self._session_id = uuid.uuid4().hex[:12]
    self._has_stt = True
    self._has_vad = False
    self._has_turn = False
    self.tts_languages = ("en",)
    self._stt_language_aliases: dict[str, str] = {}
    self._tts_language_aliases: dict[str, str] = {}
    self._speech_presets: dict[str, tuple[str, ...]] = {}
    self._energy_vad = EnergyVAD()

  @property
  def has_stt(self) -> bool:
    return self._has_stt

  @property
  def has_turn(self) -> bool:
    return self._has_turn

  def cancel_speech(self) -> None:
    """Abort an in-flight TTS request immediately on barge-in or shutdown."""
    self._tts_chan.abort_inflight()

  def abort_all(self) -> None:
    """Abort all in-flight VAD/turn, STT, and TTS requests without locking."""
    self._vad_chan.abort_inflight(permanent=True)
    self._stt_chan.abort_inflight(permanent=True)
    if self._ext_stt_chan is not None:
      self._ext_stt_chan.abort_inflight(permanent=True)
    self._tts_chan.abort_inflight(permanent=True)

  def close(self) -> None:
    self._vad_chan.close()
    self._stt_chan.close()
    if self._ext_stt_chan is not None:
      self._ext_stt_chan.close()
    self._tts_chan.close()

  def connect(self) -> dict:
    """Verify server auth & discover optional VAD/turn capabilities."""
    status, _, data = self._stt_chan.request("GET", "/props")
    if status in (401, 403):
      raise RuntimeError(f"Voice server rejected authentication ({status})")
    if status != 200:
      raise RuntimeError(f"Voice server /props returned {status}")
    props = json.loads(data.decode("utf-8", errors="replace"))
    models = props.get("models") if isinstance(props, dict) else {}
    if isinstance(models, dict):
      if "stt" in models:
        self._has_stt = bool(models.get("stt"))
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

  def transcribe_with_language(self, pcm_s16: bytes, sample_rate: int = 16000,
                               language: str = "") -> tuple[str, str]:
    if not pcm_s16:
      return "", ""
    if (
      self._ext_stt_chan is not None
      and self.external_stt is not None
      and (not self._has_stt or time.monotonic() >= self._ext_stt_cooldown_until)
    ):
      wav_bytes = _pcm_s16_to_wav(pcm_s16, sample_rate=sample_rate)
      ext_lang = _external_stt_language(language)
      fmt = self._ext_stt_response_format
      transport_failed = False
      while True:
        body, ctype = _build_wav_multipart(
          wav_bytes, model=self.external_stt.model, language=ext_lang, response_format=fmt
        )
        try:
          status, _, data = self._ext_stt_chan.request(
            "POST",
            "/v1/audio/transcriptions",
            body=body,
            headers={"Content-Type": ctype},
            retry=True,
          )
        except _InvalidAPIKeyError:
          raise
        except RuntimeError:
          if self._ext_stt_chan._closed or self._ext_stt_chan._aborted:
            raise
          if not self._has_stt:
            raise
          transport_failed = True
          self._ext_stt_cooldown_until = time.monotonic() + self._EXT_STT_COOLDOWN
          status, data = 503, b""
          break
        if status in (400, 422) and fmt == "verbose_json":
          fmt = "json"
          continue
        break
      if status == 200:
        self._ext_stt_response_format = fmt
        self._ext_stt_cooldown_until = 0.0
        try:
          result = json.loads(data.decode("utf-8", errors="replace"))
        except ValueError as exc:
          raise RuntimeError("External STT returned invalid JSON") from exc
        if not isinstance(result, dict):
          raise RuntimeError("External STT returned invalid JSON")
        return str(result.get("text") or "").strip(), stt_language_code(result.get("language"))
      if status in (401, 403):
        raise RuntimeError(f"External STT rejected authentication ({status})")
      if status in (429, 503) and not transport_failed and not self._has_stt:
        raise VoiceServerBusy(f"External STT busy ({status})")
      if status not in (429, 500, 502, 503, 504) or (not transport_failed and not self._has_stt):
        detail = data.decode("utf-8", errors="replace")
        raise RuntimeError(f"External STT failed ({status}): {detail}")
    params = {"sample_rate": int(sample_rate)}
    if language:
      params["language"] = _endpoint_language(language, self._stt_language_aliases)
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
    code = language_code(language)
    base_code = code.split("-")[0]
    presets = self._speech_presets.get(code) or self._speech_presets.get(base_code, ())
    if base_code not in ("", "en") and language_matches(self.tts_languages, code) and presets:
      voice = next((preset for preset in presets if preset.casefold() == voice.casefold()), presets[0])
    payload = {"input": cleaned, "voice": voice, "speed": speed, "response_format": "pcm"}
    if language:
      payload["language"] = _endpoint_language(language, self._tts_language_aliases)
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
