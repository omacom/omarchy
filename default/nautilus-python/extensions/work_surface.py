import shutil

from gi import require_version

require_version("Nautilus", "4.1")

from gi.repository import GObject, Gio, Nautilus


class OpenInWorkSurfaceAction(GObject.GObject, Nautilus.MenuProvider):
    """Opens a folder in the agentic work surface chosen under Setup > Defaults."""

    def _folder_path(self, file):
        location = file.get_location()
        if not file.is_directory() or not location:
            return None
        return location.get_path()

    def _make_item(self, name, path):
        item = Nautilus.MenuItem(
            name=f"WorkSurfaceNautilus::{name}",
            label="Open in Agentic Work Surface",
            icon="utilities-terminal",
        )
        item.connect("activate", self._on_activate, path)
        return item

    def _on_activate(self, _menu, path):
        launcher = shutil.which("omarchy-launch-work-surface")
        if not launcher:
            return

        process = Gio.Subprocess.new(
            [launcher, "--", path], Gio.SubprocessFlags.STDERR_PIPE
        )
        process.communicate_utf8_async(None, None, self._on_finished)

    # Files shows no output, so a project that didn't open says why on screen.
    def _on_finished(self, process, result):
        _ok, _stdout, stderr = process.communicate_utf8_finish(result)
        if process.get_exit_status() == 0:
            return

        notify = shutil.which("omarchy-notification-send")
        if notify:
            reason = (stderr or "").strip() or "The project didn't open."
            Gio.Subprocess.new(
                [notify, "-u", "critical", "Couldn't open the project", reason],
                Gio.SubprocessFlags.NONE,
            )

    def get_file_items(self, *args):
        files = args[0] if len(args) == 1 else args[1]
        if len(files) != 1:
            return []

        path = self._folder_path(files[0])
        if not path or not shutil.which("omarchy-launch-work-surface"):
            return []

        return [self._make_item("open_folder", path)]

    def get_background_items(self, *args):
        folder = args[0] if len(args) == 1 else args[1]
        path = self._folder_path(folder)
        if not path or not shutil.which("omarchy-launch-work-surface"):
            return []

        return [self._make_item("open_current", path)]
