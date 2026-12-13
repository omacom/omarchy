"""Touch navigation for the four LCARS status cards."""

from pathlib import Path
import time

try:
    import cairo
except ImportError:
    cairo = None

from gi.repository import GLib, Gtk

from lcars_status import DEVICE_INTERVAL, INTERVAL, PAGE_NAMES, StatusReader


class StatusIcon(Gtk.DrawingArea):
    def __init__(self):
        super().__init__(content_width=96, content_height=56)
        self.sheets = {}
        self.sheet = None
        self.frame = 0
        self.timer = None
        if cairo is not None:
            self.set_draw_func(self.draw_frame)

    def draw_frame(self, _widget, ctx, width, height):
        if self.sheet is None:
            return
        scale = min(width / 192, height / 112)
        ctx.translate((width - scale * 192) / 2, (height - scale * 112) / 2)
        ctx.scale(scale, scale)
        ctx.rectangle(0, 0, 192, 112)
        ctx.clip()
        ctx.set_source_surface(self.sheet, -self.frame * 192, 0)
        ctx.paint()

    def tick(self):
        self.frame = (self.frame + 1) % 12
        self.queue_draw()
        return GLib.SOURCE_CONTINUE

    def update_icon(self, page, fresh):
        if cairo is not None and page and page not in self.sheets:
            path = Path("/usr/local/share/touchpad-omarchy/lcars") / (page.lower() + ".png")
            try:
                sheet = cairo.ImageSurface.create_from_png(str(path))
                if (sheet.get_width(), sheet.get_height()) == (2304, 112):
                    self.sheets[page] = sheet
            except (OSError, cairo.Error):
                pass
        sheet = self.sheets.get(page)
        if sheet is not self.sheet or not fresh:
            self.frame = 0
        self.sheet = sheet
        self.set_visible(sheet is not None)
        if sheet is not None and fresh:
            if self.timer is None:
                self.timer = GLib.timeout_add(250, self.tick)
        elif self.timer is not None:
            GLib.source_remove(self.timer)
            self.timer = None
        self.queue_draw()


def add_status_pages(stack):
    reader = StatusReader()
    active = None
    anchor = time.monotonic()
    first_group = displayed_group = 0
    nav = Gtk.Box(spacing=4, homogeneous=True)
    nav.add_css_class("row")
    pane = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=6)
    pane.add_css_class("readout")
    header = Gtk.Box(spacing=6)
    title = Gtk.Label(xalign=0, hexpand=True)
    title.add_css_class("section")
    body = Gtk.Label(xalign=0, wrap=True)
    body.add_css_class("values")
    icon = StatusIcon()
    stamp = Gtk.Label(xalign=0)
    stamp.add_css_class("source")

    def render():
        nonlocal displayed_group
        if active:
            frame = reader.read()
            title.set_text("LCARS  /  " + active)
            lines = frame["pages"][active]
            count = frame["device_page_count"]
            paging = active == "DEVICES" and count > 1
            previous.set_visible(paging)
            following.set_visible(paging)
            if active == "DEVICES":
                steps = int((time.monotonic() - anchor) // DEVICE_INTERVAL)
                displayed_group = (first_group + steps) % count
                lines = frame["device_pages"][displayed_group]
            body.set_text("\n".join(lines))
            stamp.set_text(frame["page_stamps"][active])
            icon.update_icon(active, frame["page_fresh"][active])
        else:
            icon.update_icon(None, False)
        return GLib.SOURCE_CONTINUE

    def select(_button, name):
        nonlocal active, first_group, anchor
        active = name
        first_group = 0
        anchor = time.monotonic()
        pane.set_visible(active is not None)
        nav.set_visible(active is None)
        render()

    def change_group(_button, delta):
        nonlocal first_group, anchor
        first_group = displayed_group + delta
        anchor = time.monotonic()
        render()

    for name in PAGE_NAMES:
        button = Gtk.Button(label=name)
        button.set_size_request(-1, 54)
        button.add_css_class("aux")
        button.connect("clicked", select, name)
        nav.append(button)
    header.append(title)
    header.append(icon)
    previous = Gtk.Button(label="PREV")
    following = Gtk.Button(label="NEXT")
    for button, delta in ((previous, -1), (following, 1)):
        button.set_size_request(78, 48)
        button.connect("clicked", change_group, delta)
        header.append(button)
    refresh = Gtk.Button(label="REFRESH")
    refresh.set_size_request(120, 48)
    refresh.connect("clicked", lambda _button: render())
    header.append(refresh)
    back = Gtk.Button(label="BACK")
    back.set_size_request(120, 48)
    back.connect("clicked", select, None)
    header.append(back)
    pane.append(header)
    pane.append(body)
    pane.append(stamp)
    stack.append(nav)
    stack.append(pane)
    select(None, "DEVICES")
    GLib.timeout_add_seconds(INTERVAL, render)
