"""Prepare one local voice reply before the end of the turn."""

from __future__ import annotations

import http.client
import queue
import socket
import threading
from typing import Callable
import urllib.parse

from . import hearing, speech
from .brain import SpokenProseChunker, iter_sse_chunks
from .client import VoiceAPIClient
from .computer import answered


class VoiceTurnPreview:
  """Keep speculative model output private until the committed request matches."""

  def __init__(
    self, brain, endpoint, prepare_pcm, rate, history, voice, speed, accept_text,
    language="", stt_language="", muted: Callable[[], bool] = lambda: False,
  ):
    self._brain = brain
    self._client = hearing.hearing() if endpoint is hearing.ENDPOINT else VoiceAPIClient(endpoint)
    self._voice = voice
    self._speed = speed
    self._muted = muted
    self._language = language
    self._stt_language = stt_language or language
    self._cancelled = threading.Event()
    self._lines: queue.Queue[bytes | None] = queue.Queue(maxsize=64)
    self._request = None
    self._response_ready = threading.Event()
    self._response_ok = False
    self._brain_socket = None
    self._cancel_check = None
    self._taken = False
    self._error = None
    self._clause = None
    self._audio = None
    self._audio_done = threading.Event()
    self._tts_thread = None
    self._worker = threading.Thread(
      target=self._prepare, args=(brain, prepare_pcm, rate, history, accept_text), daemon=True
    )
    self._worker.start()

  @property
  def busy(self) -> bool:
    return self._worker.is_alive() or (self._tts_thread is not None and self._tts_thread.is_alive())

  def cancel(self) -> None:
    self._cancelled.set()
    self._client.abort_all()
    sock = self._brain_socket
    if sock is not None:
      try:
        sock.shutdown(socket.SHUT_RDWR)
      except OSError:
        pass

  def cancel_speech(self) -> None:
    """Stop speaking what was prepared, and go on with the reply."""
    self._client.cancel_speech()

  def take(self, brain, request, cancel_check):
    if (self._cancelled.is_set() or self._brain is not brain or self._request != request
        or not self._response_ready.wait(timeout=0.04)
        or not self._response_ok or self._error is not None):
      self.cancel()
      return None
    self._taken = True
    self._cancel_check = cancel_check
    return self

  def __enter__(self):
    return self

  def __exit__(self, *_args):
    if self._cancel_check and self._cancel_check():
      self.cancel()

  def __iter__(self):
    while not self._cancelled.is_set():
      if self._cancel_check and self._cancel_check():
        self.cancel()
        return
      try:
        line = self._lines.get(timeout=0.05)
      except queue.Empty:
        continue
      if line is None:
        if self._error is not None:
          raise self._error
        return
      yield line

  def _put(self, line):
    while not self._cancelled.is_set():
      try:
        self._lines.put(line, timeout=0.05)
        return
      except queue.Full:
        continue

  def _prepare(self, brain, prepare_pcm, rate, history, accept_text):
    try:
      pcm = prepare_pcm()
      if not pcm or self._cancelled.is_set():
        return
      if hasattr(self._client, "transcribe_with_language"):
        text = self._client.transcribe_with_language(pcm, sample_rate=rate, language=self._stt_language)[0]
      else:
        text = self._client.transcribe(pcm, sample_rate=rate)
      if not text or self._cancelled.is_set() or not accept_text(text):
        return
      self._request = brain._reply_request(text, history, language=self._language)
      if self._read(brain, self._request):  # it is to be answered, so what to say comes next
        url, messages, *how = self._request
        self._read(brain, (url, [*messages, *answered()], *how))
    except Exception as error:
      self._error = error
    finally:
      self._response_ready.set()
      self._put(None)

  def _read(self, brain, request) -> bool:
    """Pass on what comes of a request, unless that is only the call to answer."""
    req = brain._stream_request(*request)
    url = urllib.parse.urlsplit(req.full_url)
    conn = http.client.HTTPConnection(url.hostname, url.port, timeout=1)
    try:
      conn.connect()
      self._brain_socket = conn.sock
      if self._cancelled.is_set():
        return False
      conn.sock.settimeout(60)
      conn.request(req.get_method(), req.selector, body=req.data, headers=dict(req.header_items()))
      chunker = SpokenProseChunker()
      held, called = [], set()
      with conn.getresponse() as response:
        if response.status != 200:
          return False
        for line in response:
          if self._cancelled.is_set():
            return False
          if not self._response_ok or self._clause is None:
            for delta in iter_sse_chunks(iter((line,))):
              content, calls = delta.get("content"), delta.get("tool_calls")
              called.update(call["function"]["name"] for call in calls or () if call.get("function", {}).get("name"))
              if not self._response_ok and called != {"answer"} and (content or calls or delta.get("reasoning") or delta.get("reasoning_content")):
                self._response_ok = True
                self._response_ready.set()
              if self._clause is None and isinstance(content, str):
                for clause in chunker.feed(content):
                  self._render(clause)
          held.append(line)
          if called != {"answer"}:  # which may yet be followed by another
            for one in held:
              self._put(one)
            held.clear()
      if called == {"answer"}:
        return True
      if self._clause is None:
        for clause in chunker.flush():
          self._render(clause)
      return False
    finally:
      conn.close()
      self._brain_socket = None

  def _render(self, clause: str) -> None:
    if self._clause is not None or self._cancelled.is_set() or self._muted():
      return
    self._clause = clause
    if speech.speaks(self._voice, self._language):  # which is quick enough to wait until it is to be said
      return

    def synthesize():
      try:
        kwargs = {"language": self._language} if self._language else {}
        self._audio = self._client.synthesize(clause, voice=self._voice, speed=self._speed, **kwargs)
      except Exception:
        pass
      finally:
        self._audio_done.set()

    self._tts_thread = threading.Thread(target=synthesize, daemon=True)
    self._tts_thread.start()

  def speech(self, text, voice, speed, cancelled, language=""):
    if (self._cancelled.is_set() or not self._taken
        or (text, voice, speed, language) != (self._clause, self._voice, self._speed, self._language)):
      return None
    # The verified clause is already rendering on the same server. Wait for
    # that request's ordinary TTS deadline so we do not render it twice.
    while not self._audio_done.wait(timeout=0.05):
      if cancelled() or self._cancelled.is_set():
        return b"", 24000
    if cancelled() or self._cancelled.is_set():
      return b"", 24000
    return self._audio


class PreviewSpeechClient:
  """Feed matching prepared audio through the regular speech path."""

  def __init__(self, client, preview, cancelled):
    self._client = client
    self._preview = preview
    self._cancelled = cancelled

  def synthesize(self, text, voice, speed, language=""):
    prepared = self._preview.speech(text, voice, speed, self._cancelled, language=language)
    if prepared is not None:
      return prepared
    kwargs = {"language": language} if language else {}
    return self._client.synthesize(text, voice=voice, speed=speed, **kwargs)
