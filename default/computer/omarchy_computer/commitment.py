"""Require the person to approve a consequential control, then give them time to cancel."""

from contextlib import suppress
import html
import os
import re
from secrets import token_hex
import unicodedata

from .errors import ComputerError

DELETE = re.compile(
  r"^(?:permanently|irreversibly) (?:delete|remove|erase|destroy)\b|"
  r"^delete$|^(?:delete|remove) .*\b(?:permanently|irreversibly|forever|for good|account|all records)\b|"
  r"^(?:purge|wipe|erase|empty (?:the )?(?:trash|recycle bin)|format (?:the )?(?:disk|drive))\b"
)
SEND = re.compile(r"^send(?:$| (?:now|(?:an? |the |this )?(?:message|email|mail|reply|invitation|invite))\b)|"
                  r"^(?:post|publish)(?:$| (?:now|(?:an? |the |this )?(?:message|reply|comment|article))\b)")
BUY = re.compile(r"^(?:buy|purchase|pay|donate|transfer money|complete checkout|place (?:the |your )?order|"
                 r"confirm (?:purchase|payment|booking)|submit (?:payment|order)|book now)\b")
INFORMATION = re.compile(r"\b(?:history|settings|attention|help|guide)\b")
NOTIFICATIONS = "org.freedesktop.Notifications"
NOTIFICATION_PATH = "/org/freedesktop/Notifications"


def consequence(label: str) -> str | None:
  words = " ".join(re.findall(r"\w+", unicodedata.normalize("NFKC", label).casefold()))
  words = re.sub(r"^(?:are you sure you want to|do you want to|confirm that you want to) ", "", words)
  if DELETE.search(words):
    return "This may permanently erase data, including the only copy."
  if SEND.match(words):
    return "This may send or publish content to other people."
  if BUY.match(words) and not INFORMATION.search(words):
    return "This may spend money or place a binding order."
  return None


class Confirmation:
  def __init__(self, requested: bool = False, host_bus: str | None = None):
    self.requested = requested
    self.host_bus = host_bus or os.environ.get("OMARCHY_AGENT_HOST_BUS")

  def check(self, label: str, *, action: str | None = None) -> bool:
    """Return whether we paused, so callers can revalidate the target before acting."""
    loss = consequence(label)
    if loss is None and not self.requested:
      return False
    label = " ".join((action or label).split())[:180] or "this control"
    loss = loss or "This may commit a change you cannot undo."
    if not self.requested:
      raise ComputerError(f'"{label}" needs your confirmation. {loss} Ask the person first, then use --confirm '
                          "to show them the action on their desktop", confirmation_required=True)
    try:
      confirmed = _confirm(label, loss, self.host_bus)
    except (ImportError, OSError, RuntimeError) as error:
      raise ComputerError(f"Could not show the confirmation on the person's desktop: {error}") from error
    if not confirmed:
      raise ComputerError("The person did not confirm the action or cancelled it")
    return True


def _confirm(label: str, loss: str, address: str | None) -> bool:
  from gi.repository import Gio, GLib

  if address:
    bus = Gio.DBusConnection.new_for_address_sync(
      address, Gio.DBusConnectionFlags.AUTHENTICATION_CLIENT | Gio.DBusConnectionFlags.MESSAGE_BUS_CONNECTION, None, None,
    )
  else:
    bus = Gio.bus_get_sync(Gio.BusType.SESSION)

  loop = GLib.MainLoop()
  notification = 0
  decision = None
  failure = None
  seconds_left = 3
  approving = True
  nonce = token_hex(8)
  proceed, cancel = "continue-" + nonce, "cancel-" + nonce

  def call(method, args, reply=None):
    return bus.call_sync(NOTIFICATIONS, NOTIFICATION_PATH, NOTIFICATIONS, method, args, reply,
                         Gio.DBusCallFlags.NONE, 2000, None)

  def notify(head, actions, replacement=0):
    body = f"{html.escape(label)}\n{html.escape(loss)}"
    hints = {"urgency": GLib.Variant("y", 1), "resident": GLib.Variant("b", True)}
    timeout = 22000 if approving else 5000
    args = GLib.Variant("(susssasa{sv}i)", ("omarchy-action", replacement, "", head, body, actions, hints, timeout))
    ident = call("Notify", args, GLib.VariantType.new("(u)")).unpack()[0]
    if replacement and ident != replacement:
      with suppress(GLib.Error):
        call("CloseNotification", GLib.Variant("(u)", (ident,)))
      raise RuntimeError("The approval notification closed before the countdown could finish")
    return ident

  def signal(_bus, _sender, _path, _interface, name, params):
    nonlocal decision
    ident, action = params.unpack()
    if ident == notification and (name == "NotificationClosed" or action == cancel or approving and action == proceed):
      decision = name == "ActionInvoked" and action == proceed
      loop.quit()

  def expire():
    loop.quit()
    return False

  def tick():
    nonlocal notification, decision, seconds_left, failure
    seconds_left -= 1
    if seconds_left == 0:
      decision = True
      loop.quit()
      return False
    try:
      notification = notify(f"Agent continues in {seconds_left}s", [cancel, "Cancel"], notification)
      return True
    except (GLib.Error, RuntimeError) as error:
      failure = error
      loop.quit()
      return False

  subscriptions = [bus.signal_subscribe(NOTIFICATIONS, NOTIFICATIONS, name, NOTIFICATION_PATH, None,
                                        Gio.DBusSignalFlags.NONE, signal)
                   for name in ("ActionInvoked", "NotificationClosed")]
  timer = 0
  try:
    capabilities = call("GetCapabilities", None, GLib.VariantType.new("(as)")).unpack()[0]
    if "actions" not in capabilities:
      raise RuntimeError("the desktop's notification server cannot accept a confirmation")
    notification = notify("Confirm agent action", [proceed, "Continue", cancel, "Cancel"])
    timer = GLib.timeout_add_seconds(20, expire)
    loop.run()
    if GLib.MainContext.default().find_source_by_id(timer) is not None:
      GLib.source_remove(timer)
    timer = 0
    if decision is not True:
      return False
    approving = False
    notification = notify(f"Agent continues in {seconds_left}s", [cancel, "Cancel"], notification)
    decision = None
    timer = GLib.timeout_add(1000, tick)
    loop.run()
    if failure is not None:
      raise failure
    return decision is True
  except GLib.Error as error:
    raise RuntimeError(error.message) from error
  finally:
    if timer and GLib.MainContext.default().find_source_by_id(timer) is not None:
      GLib.source_remove(timer)
    for subscription in subscriptions:
      bus.signal_unsubscribe(subscription)
    if notification:
      with suppress(GLib.Error):
        call("CloseNotification", GLib.Variant("(u)", (notification,)))
