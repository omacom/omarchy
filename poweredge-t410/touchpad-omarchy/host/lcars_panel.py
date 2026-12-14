"""Home Assistant station selector and energy flow display on the TouchPad desktop."""

import math
from pathlib import Path

try:
    import cairo
except ImportError:
    cairo = None

from gi.repository import Gdk, GLib, Gtk, Pango

from lcars_status import GROUP_SIZE, INTERVAL, STATIONS, STATION_SECONDS, StatusReader, format_reading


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


class SolarFlow(Gtk.DrawingArea):
    """Each track follows one meter on the AC bus; opposite directions are independent."""

    tracks = (
        ("production", "#ffb87c", ((177, 35), (249, 35), (315, 75), (357, 75))),
        ("import", "#8cbbde", ((177, 122), (247, 122), (306, 87), (357, 87))),
        ("export", "#8cbbde", ((357, 100), (310, 100), (252, 136), (177, 136))),
        ("charge", "#c6a5da", ((423, 75), (467, 75), (527, 35), (595, 35))),
        ("discharge", "#c6a5da", ((595, 49), (532, 49), (470, 89), (423, 89))),
        ("load", "#f1cc85", ((423, 101), (467, 101), (529, 137), (595, 137))),
    )

    def __init__(self):
        super().__init__(hexpand=True, vexpand=True, content_height=165)
        self.values = {}
        self.phase = 0.0
        self.timer = None
        self.fresh = False
        if cairo is not None:
            self.set_draw_func(self.draw_flow)

    def set_values(self, values, fresh):
        self.values = values or {}
        self.fresh = fresh
        moving = any(self.active(key) for key, _, _ in self.tracks)
        if moving and self.timer is None:
            self.timer = GLib.timeout_add(125, self.tick)
        elif not moving and self.timer is not None:
            GLib.source_remove(self.timer)
            self.timer = None
        self.queue_draw()

    def active(self, key):
        reading = self.values.get(key) or {}
        return self.fresh and reading.get("live") and (reading.get("value") or 0) > 0

    def tick(self):
        self.phase = (self.phase + 4.0) % 36
        self.queue_draw()
        return GLib.SOURCE_CONTINUE

    def display(self, key):
        sample = self.values.get(key) or {}
        value = sample.get("value")
        if value is None:
            return "—"
        if key == "soc":
            label = f"{value:g}%"
        elif abs(value) >= 1000:
            label = f"{value / 1000:.2f} kW"
        else:
            label = f"{value:g} W"
        return label if self.fresh and sample.get("live") else label + " last"

    def draw_flow(self, _widget, ctx, width, height):
        scale = min(width / 780, height / 170)
        ctx.translate((width - 780 * scale) / 2, (height - 170 * scale) / 2)
        ctx.scale(scale, scale)
        ctx.set_line_cap(cairo.LINE_CAP_ROUND)
        ctx.set_line_join(cairo.LINE_JOIN_ROUND)

        def ink(color, alpha=1):
            ctx.set_source_rgba(*(int(color[i:i + 2], 16) / 255 for i in (1, 3, 5)), alpha)

        def text(x, y, size, value, color, centered=False):
            ink(color)
            ctx.select_font_face("Liberation Sans Narrow", cairo.FONT_SLANT_NORMAL, cairo.FONT_WEIGHT_BOLD)
            ctx.set_font_size(size)
            if centered:
                x -= ctx.text_extents(value).x_advance / 2
            ctx.move_to(x, y)
            ctx.show_text(value)

        for key, color, path in self.tracks:
            moving = self.active(key)
            ink(color, 0.55 if moving else 0.27)
            ctx.set_line_width(4)
            ctx.move_to(*path[0])
            for point in path[1:]:
                ctx.line_to(*point)
            ctx.stroke_preserve()
            if moving:
                ink(color)
                ctx.set_dash([6, 30], -self.phase)
                ctx.stroke()
                ctx.set_dash([])
            ctx.new_path()

        for radius, color in ((32, "#796584"), (25, "#e6af8e")):
            ink(color)
            ctx.set_line_width(3)
            ctx.arc(390, 87, radius, 0, math.tau)
            ctx.stroke()
        text(390, 83, 15, "AC", "#ffcd96", centered=True)
        text(390, 98, 14, "BUS", "#d5bbd8", centered=True)

        def node(x, y, name, color, lines):
            ink(color)
            ctx.rectangle(x, y, 5, 42)
            ctx.fill()
            text(x + 12, y + 13, 15, name, color)
            for row, value in enumerate(lines):
                text(x + 12, y + 34 + 16 * row, 15, value, "#f4e6d7")

        node(3, 14, "SOLAR ARRAY", "#ffb87c", [self.display("production")])
        node(3, 102, "UTILITY GRID", "#8cbbde", ["Import  " + self.display("import"),
                                                    "Export  " + self.display("export")])
        node(603, 9, "BATTERY   " + self.display("soc"), "#c6a5da",
             ["Charge  " + self.display("charge"), "Discharge  " + self.display("discharge")])
        node(603, 116, "HOUSE LOAD", "#f1cc85", [self.display("load")])


def add_status_pages(stack):
    reader = StatusReader()
    active = "DEVICES"
    group = 0
    open_panel = True
    cycle_timer = None
    held = False

    # The private household launcher and the portable launcher both host this widget.
    style = Gtk.CssProvider()
    style.load_from_string("""
        .bar box.ha-station, .bar .ha-station box { padding: 0; }
        .bar box.ha-station { background: #08090d; padding: 6px 10px 5px; }
        .ha-station label { color: #f4dcc9; font-family: 'Liberation Sans Narrow', sans-serif; }
        .bar .ha-station button label { color: #20151c; }
        .ha-station label.ha-title { color: #ffbc88; font-size: 23px; font-weight: bold; }
        .ha-station label.ha-counter { color: #ffce9a; font-size: 27px; font-weight: bold; }
        .ha-station label.ha-caption { color: #baa3cf; font-size: 13px; font-weight: bold; }
        .ha-station label.ha-body { font-size: 18px; }
        .ha-station label.ha-identity { color: #f5bb91; font-size: 17px; font-weight: bold; }
        .ha-station label.ha-foot { color: #cdb3d8; font-size: 13px; }
        .ha-station .ha-rule { background: #af99cd; min-height: 4px; }
        .bar .ha-station button { background: #c6a3cc; color: #20151c; min-height: 43px;
            padding: 0 10px; border: 0; border-radius: 0; font-size: 15px; font-weight: bold; }
        .bar .ha-station button.ha-selected { background: #ffc487; }
        .bar .ha-station button.ha-top { border-top-left-radius: 23px; }
        .bar .ha-station button.ha-bottom { border-bottom-left-radius: 23px; }
        .bar .ha-station button.ha-control { background: #e4a38a; border-radius: 18px; }
        .bar .ha-station button:disabled { background: #4a3c48; color: #c5b8bb; }
    """)
    Gtk.StyleContext.add_provider_for_display(
        Gdk.Display.get_default(), style, Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION + 1
    )

    def label(css, value="", **kwargs):
        item = Gtk.Label(label=value, xalign=0, **kwargs)
        item.add_css_class(css)
        return item

    def button(text, callback, *args):
        widget = Gtk.Button(label=text)
        widget.connect("clicked", callback, *args)
        return widget

    panel = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=4)
    panel.add_css_class("ha-station")
    stack.append(panel)

    # The household panel uses a non-resizable window. Request its monitor width so
    # the changing text in a device row cannot change the width of the control bar.
    def fit_monitor(widget):
        surface = widget.get_native().get_surface()
        monitor = widget.get_display().get_monitor_at_surface(surface)
        if monitor is not None:
            stack.set_size_request(monitor.get_geometry().width, -1)

    panel.connect("map", fit_monitor)
    header = Gtk.Box(spacing=12)
    header.set_size_request(-1, 56)
    panel.append(header)
    header.append(label("ha-title", "HOME ASSISTANT", hexpand=True))
    icon = StatusIcon()
    header.append(icon)
    counters = {}
    for key, caption in (("total", "DEVICES"), ("reported", "REPORTED"), ("unavailable", "UNAVAILABLE")):
        tile = Gtk.Box(orientation=Gtk.Orientation.VERTICAL)
        tile.set_size_request(99, -1)
        counters[key] = label("ha-counter")
        tile.append(counters[key])
        tile.append(label("ha-caption", caption))
        header.append(tile)

    def toggle(_button):
        nonlocal open_panel
        open_panel = not open_panel
        content.set_visible(open_panel)
        toggle_button.set_label("HIDE" if open_panel else "SHOW")
        schedule_cycle()
        render()

    toggle_button = button("HIDE", toggle)
    toggle_button.add_css_class("ha-control")
    toggle_button.set_size_request(72, -1)
    header.append(toggle_button)
    rule = Gtk.Separator()
    rule.add_css_class("ha-rule")
    panel.append(rule)
    content = Gtk.Box(spacing=12)
    panel.append(content)
    nav = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=2, homogeneous=True)
    nav.set_size_request(140, -1)
    content.append(nav)
    tabs = {}

    def schedule_cycle():
        nonlocal cycle_timer
        if cycle_timer is not None:
            GLib.source_remove(cycle_timer)
            cycle_timer = None
        if open_panel and not held:
            cycle_timer = GLib.timeout_add(STATION_SECONDS * 1000, advance)

    def advance():
        nonlocal cycle_timer, group
        cycle_timer = None
        next_name = STATIONS[(STATIONS.index(active) + 1) % len(STATIONS)]
        if next_name == "DEVICES":
            group += 1
        select(None, next_name)
        return GLib.SOURCE_REMOVE

    def toggle_hold(_button):
        nonlocal held
        held = not held
        schedule_cycle()
        render()

    def select(touched, name):
        nonlocal active, held
        active = name
        if touched is not None:
            held = True
        schedule_cycle()
        for target, tab in tabs.items():
            if target == active:
                tab.add_css_class("ha-selected")
            else:
                tab.remove_css_class("ha-selected")
        render()

    for index, name in enumerate(STATIONS):
        tabs[name] = button(name, select, name)
        if index == 0:
            tabs[name].add_css_class("ha-top")
        elif index == len(STATIONS) - 1:
            tabs[name].add_css_class("ha-bottom")
        nav.append(tabs[name])

    instrument = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, spacing=4, hexpand=True)
    content.append(instrument)
    # Fixed height and scroll on overflow keep controls aligned, including on a long alert.
    view = Gtk.ScrolledWindow(hexpand=True, vexpand=True)
    view.set_policy(Gtk.PolicyType.NEVER, Gtk.PolicyType.AUTOMATIC)
    view.set_min_content_height(128)
    instrument.append(view)
    device_grid = Gtk.Grid(column_spacing=12, row_spacing=2, row_homogeneous=True)
    cells = []
    for slot in range(GROUP_SIZE):
        name = label("ha-identity", wrap=True, wrap_mode=Pango.WrapMode.WORD_CHAR)
        name.set_size_request(176, 40)
        name.set_max_width_chars(21)
        values = label("ha-body", hexpand=True, wrap=True, wrap_mode=Pango.WrapMode.WORD_CHAR)
        device_grid.attach(name, 0, slot, 1, 1)
        device_grid.attach(values, 1, slot, 1, 1)
        cells.append((name, values))
    detail = label("ha-body", wrap=True, wrap_mode=Pango.WrapMode.WORD_CHAR, valign=Gtk.Align.START)
    pages = Gtk.Stack(hhomogeneous=False, vhomogeneous=False)
    pages.add_named(device_grid, "devices")
    pages.add_named(detail, "detail")
    solar = SolarFlow()
    pages.add_named(solar, "solar")
    view.set_child(pages)
    foot = Gtk.Box(spacing=8)
    instrument.append(foot)
    info = Gtk.Box(orientation=Gtk.Orientation.VERTICAL, hexpand=True)
    selection = label("ha-caption")
    source = label("ha-foot")
    info.append(selection)
    info.append(source)
    foot.append(info)

    hold = button("HOLD", toggle_hold)
    hold.add_css_class("ha-control")
    hold.set_size_request(92, -1)
    foot.append(hold)

    def change_group(_button, delta):
        nonlocal group, held
        held = True
        schedule_cycle()
        group += delta
        render()

    arrows = []
    for caption, delta in (("PREV", -1), ("NEXT", 1)):
        arrow = button(caption, change_group, delta)
        arrow.set_size_request(75, -1)
        arrow.add_css_class("ha-control")
        foot.append(arrow)
        arrows.append(arrow)

    def render():
        nonlocal group
        frame = reader.read()
        console = frame.get("console", {})
        counts = console.get("counts", {})
        for key, counter in counters.items():
            value = frame["device_count"] if key == "total" else counts.get(key)
            counter.set_text("—" if value is None else str(value))
        hold.set_label("RESUME" if held else "HOLD")
        sprite = active if active in ("DEVICES", "OPERATIONS", "POWER", "ENGINEERING") else None
        icon.update_icon(sprite if open_panel else None, frame["page_fresh"].get(active, False))
        solar_visible = open_panel and active == "SOLAR" and cairo is not None
        solar.set_values(console.get("solar") if solar_visible else None,
                         solar_visible and console.get("ha_status") == "SAMPLED")
        if not open_panel:
            return GLib.SOURCE_CONTINUE
        devices = active == "DEVICES"
        count = frame["device_page_count"]
        group %= count
        for arrow in arrows:
            arrow.set_sensitive(devices and count > 1)
        pages.set_visible_child_name("devices" if devices else "solar" if solar_visible else "detail")
        if devices:
            card = frame["device_pages"][group]
            selection.set_text(card[0])
            first = group * GROUP_SIZE
            rows = console["devices"][first:first + GROUP_SIZE]
            for index, (name, values) in enumerate(cells):
                if index < len(rows):
                    device = rows[index]
                    name.set_text(device["label"])
                    readings = [format_reading(r, console["now"]) for r in device["readings"]]
                    values.set_text("   ·   ".join([device["availability"], *readings]))
                else:
                    name.set_text("")
                    values.set_text("")
        else:
            caption = active
            if solar_visible and not any((v or {}).get("value") is not None
                                         for v in solar.values.values()):
                caption = "SOLAR   /   No meter readings"
            selection.set_text(caption)
            if not solar_visible:
                detail.set_text("\n".join(frame["pages"].get(active, ["No telemetry available."])))
        source.set_text(frame["page_stamps"][active].replace("   ", " "))
        return GLib.SOURCE_CONTINUE

    select(None, active)
    GLib.timeout_add_seconds(INTERVAL, render)
