local paths = require("default.hypr.paths")

-- Gum styling in ANSI palette colors, so it follows the terminal's theme.
require("default.hypr.gum")

-- Restore the chosen cursor before clients inherit the session environment.
local function cursor_choice(name)
  local file = io.open(paths.home .. "/.local/state/omarchy/current/cursors." .. name, "r")
  if not file then return "" end
  local value = file:read("*l") or ""
  file:close()
  return value
end

local picked_size = cursor_choice("size")
if not picked_size:match("^[1-9]%d%d?$") or tonumber(picked_size) < 12 or tonumber(picked_size) > 128 then
  picked_size = nil
end

local function set_cursor_size(size)
  hl.env("XCURSOR_SIZE", size)
  hl.env("HYPRCURSOR_SIZE", size)
end
set_cursor_size(picked_size or "24")

local restored_size = paths.home .. "/.local/state/omarchy/current/cursors.active-size"
hl.on("hyprland.start", function()
  os.remove(restored_size)
end)

hl.on("config.reloaded", function()
  if picked_size then
    set_cursor_size(picked_size)
  else
    hl.exec_cmd("dbus-update-activation-environment --systemd XCURSOR_SIZE HYPRCURSOR_SIZE")
    hl.exec_cmd('if [[ -f "' .. restored_size .. '" ]]; then echo "$XCURSOR_SIZE $HYPRCURSOR_SIZE" >"' .. restored_size .. '"; fi')
  end
end)

local cursor_theme = cursor_choice("theme")
if #cursor_theme <= 100 and cursor_theme:match("^%w[%w%._%+%-]*$") then
  hl.env("XCURSOR_THEME", cursor_theme)
  hl.env("HYPRCURSOR_THEME", cursor_theme)
end

-- Force all apps to use Wayland.
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qtengine")
hl.env("MOZ_ENABLE_WAYLAND", "1")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "wayland")
hl.env("OZONE_PLATFORM", "wayland")
hl.env("XDG_SESSION_TYPE", "wayland")

-- Allow better support for screen sharing (Google Meet, Discord, etc).
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- Use XCompose file.
hl.env("XCOMPOSEFILE", paths.home .. "/.XCompose")

-- hyprctl setenv doesn't reach keybind dispatcher env; use hl.env.
hl.env("OMARCHY_PATH", paths.omarchy_path)

local bin_dir = paths.omarchy_path .. "/bin"
local kept = {}
for entry in (os.getenv("PATH") or "/usr/local/bin:/usr/bin"):gmatch("[^:]+") do
  if entry ~= bin_dir then table.insert(kept, entry) end
end
table.insert(kept, 1, bin_dir)
hl.env("PATH", table.concat(kept, ":"))

-- Hardware-specific environment.
require("default.hypr.nvidia")

hl.config({
  xwayland = {
    force_zero_scaling = true,
  },

  ecosystem = {
    no_update_news = true,
    no_donation_nag = true,
  },
})
