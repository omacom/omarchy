"""Wait for a condition on one accessible, waking on its events or at the deadline."""

import time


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
