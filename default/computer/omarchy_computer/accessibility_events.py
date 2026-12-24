"""Wait for what an action does: a condition on one accessible, or a whole app going quiet."""

import time

# What shows an action did something, beyond the control it pressed looking pressed or taking focus.
EFFECTS = (
  "object:children-changed", "object:state-changed:showing", "object:state-changed:checked", "object:state-changed:selected",
  "object:state-changed:expanded", "object:state-changed:enabled", "object:state-changed:sensitive",
  "object:property-change:accessible-name", "object:property-change:accessible-value", "object:text-changed",
  "object:selection-changed", "window:create", "window:destroy",
)


class Changes:
  def __init__(self, atspi, node, event: str):
    from gi.repository import GLib

    self.glib = GLib
    self.loop = GLib.MainLoop()
    self.node, self.event = node, event
    self.listener = atspi.EventListener.new(self._changed)
    self.registered = False

  def __enter__(self):
    self.registered = self.listener.register(self.event)
    return self

  def __exit__(self, *_):
    if self.registered:
      self.listener.deregister(self.event)

  def _changed(self, event, *_):
    if event.source == self.node:
      self.loop.quit()

  def _timed_out(self):
    self.loop.quit()
    return False

  def until(self, ready, seconds: float) -> bool:
    deadline = time.monotonic() + seconds
    context = self.glib.MainContext.default()
    while not ready():
      remaining = deadline - time.monotonic()
      if remaining <= 0:
        return False
      # Some toolkits update the accessible without publishing this event.
      timer = self.glib.timeout_add(max(1, round(1000 * min(0.075, remaining))), self._timed_out)
      try:
        self.loop.run()
      finally:
        if context.find_source_by_id(timer) is not None:
          self.glib.source_remove(timer)
    return True


FOCUS = "object:state-changed:focused"


class Settling:
  """An app's accessibility events from before an action until its window can be read. It returns soon after the last
  event an action caused, and waits longer only when nothing has happened yet, as for a dialog that takes a while."""

  QUIET = 0.06  # serve.py shortens it: there, what comes later is still noticed before the next action
  FIRST = 0.6
  SILENT = 0.25  # for an app that let its last action pass without a word: more waiting has not helped there
  LONGEST = 1.5

  def __init__(self, atspi):
    from gi.repository import GLib

    self.context = GLib.MainContext.default()
    self.glib = GLib
    self.began, self.first, self.windows = time.monotonic(), self.FIRST, frozenset()
    self.pids = {}  # when each app last reported an effect
    self.texts = {}  # for each app what changed its text or name, to say what the app now says
    self.focus = False
    self.silent = set()
    self.listener = atspi.EventListener.new(self._event)
    self.registered = [event for event in (*EFFECTS, FOCUS) if self._register(event)]

  def _register(self, event) -> bool:
    try:
      return self.listener.register(event)
    except self.glib.Error:
      return False

  def _event(self, event, *_):
    if event.type.startswith(FOCUS) and not self.focus:
      return  # a press focuses what it presses, which says nothing of what it did
    try:
      pid = event.source.get_process_id()
      self.pids[pid] = time.monotonic()
      if event.type.startswith(("object:text-changed", "object:property-change:accessible-name")):
        texts = self.texts.setdefault(pid, {})
        if len(texts) < 40:
          texts[event.source] = True
    except (AttributeError, self.glib.Error):
      pass  # what sent it is gone already

  def drain(self) -> None:
    until = time.monotonic() + 0.02  # an app that never stops reporting does not hold up the action
    while self.context.iteration(False) and time.monotonic() < until:
      pass

  def start(self, first: float = FIRST, windows=frozenset(), focus: bool = False) -> None:
    """Forget what came before, so only what the action does counts, moving the focus included if that is its point."""
    self.first, self.windows, self.focus = first, windows, focus
    self.drain()
    self.pids.clear()
    self.texts.clear()
    self.began = time.monotonic()

  def last(self, pid) -> float:
    self.drain()
    return self.pids.get(pid, 0)

  def wait(self, pid, opened=None) -> None:
    """Wait until pid has gone quiet after an effect, or until opened() says a window came or went."""
    began, opened_at = self.began, 0
    first = min(self.first, self.SILENT) if pid in self.silent else self.first
    while True:
      last = self.last(pid)
      if not opened_at and opened is not None and opened():
        opened_at = time.monotonic()
      now, last = time.monotonic(), max(last, opened_at)
      until = last + self.QUIET if last else began + first
      until = min(until, began + self.LONGEST)
      if now >= until:
        (self.silent.discard if last else self.silent.add)(pid)
        return
      # Hyprland says a window opened on another channel, so look at that at least this often.
      timer = self.glib.timeout_add(max(1, round(1000 * min(until - now, 0.03))), lambda: False)
      self.context.iteration(True)
      if self.context.find_source_by_id(timer) is not None:
        self.glib.source_remove(timer)

  def close(self) -> None:
    for event in self.registered:
      self.listener.deregister(event)
    self.registered = []
