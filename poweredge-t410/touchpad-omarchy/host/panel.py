#!/usr/bin/python3
"""Touch controls that stay visible alongside tiled desktop applications."""
import ctypes
from pathlib import Path
import shutil
import subprocess

# Load before GTK so layer-shell can initialize its Wayland support.
ctypes.CDLL("libgtk4-layer-shell.so.0")
import gi
gi.require_version("Gtk", "4.0")
gi.require_version("Gtk4LayerShell", "1.0")
from gi.repository import Gdk, Gtk, Gtk4LayerShell as Layer

from lcars_panel import add_status_pages

BASE = Path("/usr/local/lib/touchpad-omarchy")
WALLPAPER = "/usr/share/omarchy/themes/tokyo-night/backgrounds/6-oma-cityscape.jpg"


class Desktop(Gtk.Application):
    def __init__(self):
        super().__init__(application_id="org.local.TouchPadDesktop")
        self.keyboard = None
        self.connect("activate", self.open_panel)

    def layer(self, level, namespace):
        window = Gtk.ApplicationWindow(application=self)
        Layer.init_for_window(window)
        Layer.set_namespace(window, namespace)
        Layer.set_layer(window, level)
        Layer.set_keyboard_mode(window, Layer.KeyboardMode.NONE)
        for edge in (Layer.Edge.LEFT, Layer.Edge.RIGHT, Layer.Edge.TOP):
            Layer.set_anchor(window, edge, True)
        return window

    def open_panel(self, _app):
        if self.get_windows():
            return
        style = Gtk.CssProvider()
        style.load_from_string("""
            .bar { background: #151722; color: #c0caf5; }
            .bar box { padding: 5px 10px; }
            .bar button { background: #24283b; color: #c0caf5; border: none;
                          min-height: 38px; padding: 0 15px; font-size: 16px; }
            .bar button:active { background: #414868; }
            .brand { font-size: 19px; font-weight: bold; color: #7aa2f7; margin-right: 12px; }
        """)
        Gtk.StyleContext.add_provider_for_display(
            Gdk.Display.get_default(), style, Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION
        )
        background = self.layer(Layer.Layer.BACKGROUND, "touchpad-background")
        Layer.set_anchor(background, Layer.Edge.BOTTOM, True)
        Layer.set_exclusive_zone(background, -1)
        picture = Gtk.Picture.new_for_filename(WALLPAPER)
        picture.set_content_fit(Gtk.ContentFit.COVER)
        background.set_child(picture)
        background.present()

        bar = self.layer(Layer.Layer.TOP, "touchpad-panel")
        Layer.auto_exclusive_zone_enable(bar)
        bar.add_css_class("bar")
        buttons = Gtk.Box(spacing=7)
        label = Gtk.Label(label="Omarchy")
        label.add_css_class("brand")
        buttons.append(label)
        actions = [
            ("Files", ["folio"]),
            ("Web", [shutil.which("google-chrome-stable") or "chromium",
                     "--no-first-run", "--ozone-platform=wayland"]),
            ("Terminal", ["foot"]),
            ("Keyboard", None),
            ("Close window", ["hyprctl", "dispatch", "hl.dsp.window.close()"]),
        ]
        for title, command in actions:
            button = Gtk.Button(label=title)
            if command:
                button.connect("clicked", lambda _button, args=command: subprocess.Popen(args))
            else:
                button.connect("clicked", self.toggle_keyboard)
            buttons.append(button)
        stack = Gtk.Box(orientation=Gtk.Orientation.VERTICAL)
        stack.append(buttons)
        add_status_pages(stack)
        bar.set_child(stack)
        bar.present()

    def toggle_keyboard(self, _button):
        if self.keyboard and self.keyboard.poll() is None:
            self.keyboard.terminate()
        else:
            self.keyboard = subprocess.Popen([BASE / "wvkbd-deskintl", "-L", "245"])


if __name__ == "__main__":
    raise SystemExit(Desktop().run())
