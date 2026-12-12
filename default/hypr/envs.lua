local paths = require("default.hypr.paths")

-- Gum styling in ANSI palette colors, so it follows the terminal's theme.
require("default.hypr.gum")

-- Pick the cursor variant before Hyprland starts its Wayland and XWayland apps.
local function shellQuote(value)
  return "'" .. value:gsub("'", "'\\''") .. "'"
end

local cursorTheme = "capitaine-cursors"
local colorsFile = paths.state_home .. "/omarchy/current/theme/colors.toml"
local modeCommand = io.popen(
  "omarchy-theme-color --file " .. shellQuote(colorsFile) .. " mode 2>/dev/null"
)
if modeCommand then
  if modeCommand:read("*l") == "dark" then cursorTheme = "capitaine-cursors-light" end
  modeCommand:close()
end
hl.env("XCURSOR_THEME", cursorTheme)

-- Cursor size.
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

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
