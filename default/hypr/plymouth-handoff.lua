-- The native TTFX Plymouth splash hands its last frame to the desktop
-- (docs/plymouth-ttfx.md): omarchy-plymouth-handoff starts a continuity client
-- that shows it as an overlay layer until the desktop is ready.
local continuity = "omarchy-plymouth-continuity"

-- Above the shell's own startup cover (a lower order draws on top), and drawn
-- at once, with no fade in.
hl.layer_rule({ match = { namespace = "^" .. continuity .. "$" }, no_anim = true, animation = "none", order = -100 })

-- The monitorAdded animation zooms a display's first frames in over the boot
-- frame, displays plugged in later too.
hl.animation({ leaf = "monitorAdded", enabled = false })

local function path_exists(path)
  local f = io.open(path, "r")
  if f then
    f:close()
    return true
  end
  return false
end

local frame_path = os.getenv("OMARCHY_PLYMOUTH_HANDOFF_FRAME") or "/run/omarchy-plymouth-handoff.raw"
local launcher_path = os.getenv("OMARCHY_PLYMOUTH_CONTINUITY_LAUNCHER") or "/usr/lib/omarchy/plymouth/omarchy-plymouth-continuity-run"

-- Only take over startup_hold_layer when this session will actually launch the
-- Plymouth continuity client; otherwise leave Hyprland's existing target
-- (overlay:omarchy-background) intact for omarchy-splash and first-boot setup.
if path_exists(frame_path) and path_exists(launcher_path) then
  if hl.get_config("misc.startup_hold_layer") ~= nil then
    hl.config({ misc = { startup_hold_layer = "overlay:" .. continuity } })
  end
  if hl.get_config("cursor.hide_at_startup") ~= nil then
    hl.config({ cursor = { hide_at_startup = true } })
  end
end
