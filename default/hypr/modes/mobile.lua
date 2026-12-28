-- Mobile / compact single-column window mode for Hyprland.
--
-- Enabled either by setting `_G.omarchy_form_factor = "mobile"` before
-- `require("default.hypr.omarchy")` (compact/mobile sessions) or dynamically via
-- `omarchy-toggle-mobile-mode [on|off|toggle]` (desktop / tablet / foldable).

require("default.hypr.helpers")

local M = {}

local COMPACT_MAX_WIDTH = 600
local DESKTOP_DIALOG_W = 875
local DESKTOP_DIALOG_H = 600
local DESKTOP_ABOUT_W = 920
local DESKTOP_ABOUT_H = 480

-- Compute logical (width, height) for a Hyprland monitor handle or table,
-- accounting for scale and portrait rotation (odd transforms swap width and height).
function M.logical_size(mon)
  local t = type(mon)
  if t ~= "table" and t ~= "userdata" then
    return nil, nil
  end
  local w = tonumber(mon.width)
  local h = tonumber(mon.height)
  local scale = tonumber(mon.scale) or 1
  if not w or not h or w <= 0 or h <= 0 or scale <= 0 then
    return nil, nil
  end
  local transform = tonumber(mon.transform) or 0
  if transform % 2 == 1 then
    w, h = h, w
  end
  return math.floor(w / scale), math.floor(h / scale)
end

function M.is_compact_monitor(mon)
  local lw, lh = M.logical_size(mon)
  if not lw or not lh then
    return true
  end
  return math.min(lw, lh) < COMPACT_MAX_WIDTH
end

-- Clamp floating dialog dimensions so system modals (xdg-desktop-portal-gtk,
-- btop, imv, mpv, About) never overflow a compact phone display, while keeping
-- normal desktop bounds if the device is docked to an external monitor.
function M.dialog_size(mon, max_w, max_h)
  local lw, lh = M.logical_size(mon)
  if not lw or not lh then
    return math.min(340, max_w), math.min(540, max_h)
  end
  if not M.is_compact_monitor(mon) then
    return math.min(max_w, lw), math.min(max_h, lh)
  end
  local cw = math.min(max_w, lw, math.max(240, math.floor(lw * 0.94)))
  local ch = math.min(max_h, lh, math.max(240, math.floor(lh * 0.85)))
  return cw, ch
end

local last_dialog_key = nil

local function active_monitor()
  if hl.get_active_monitor then
    return hl.get_active_monitor()
  end
  if hl.get_focused_monitor then
    return hl.get_focused_monitor()
  end
  return nil
end

function M.apply_dialog_bounds(mon)
  local target = (type(mon) == "table" or type(mon) == "userdata") and mon or active_monitor()
  local dw, dh = M.dialog_size(target, DESKTOP_DIALOG_W, DESKTOP_DIALOG_H)
  local aw, ah = M.dialog_size(target, DESKTOP_ABOUT_W, DESKTOP_ABOUT_H)
  local key = string.format("%dx%d/%dx%d", dw, dh, aw, ah)
  if key == last_dialog_key then
    return dw, dh, aw, ah
  end
  last_dialog_key = key

  if o and o.window then
    o.window({ tag = "floating-window" }, {
      name = "omarchy-mobile-floating-bounds",
      size = { dw, dh },
      max_size = { dw, dh },
    })
    o.window("org.omarchy.about", {
      name = "omarchy-mobile-about-bounds",
      size = { aw, ah },
      max_size = { aw, ah },
    })
  end
  return dw, dh, aw, ah
end

-- 1. Single-column full-width windowing with zero desktop borders or gaps.
-- Pocket-wake DPMS suppression and touchpad unbinds apply only on true mobile
-- form-factor sessions (never on Tiny or desktop/laptop toggle testing, which
-- rely on keyboard/mouse DPMS wake and laptop input keys).
local is_mobile_device = _G.omarchy_form_factor == "mobile" and not (o and o.tiny and o.tiny())

local misc_cfg = {
  disable_watchdog_warning = (hl.get_config and hl.get_config("misc.disable_watchdog_warning") ~= nil) and true or nil,
}
if is_mobile_device then
  misc_cfg.key_press_enables_dpms = false
  misc_cfg.mouse_move_enables_dpms = false
end

hl.config({
  general = {
    gaps_in = 0,
    gaps_out = 0,
    border_size = 0,
    layout = "scrolling",
  },
  scrolling = {
    column_width = 1.0,
  },
  decoration = {
    rounding = 0,
  },
  misc = misc_cfg,
  cursor = {
    hide_on_touch = true,
    inactive_timeout = 3,
  },
})

-- Avoid GTK 2x doubling on top of mobile integer compositor scaling.
_G.omarchy_mobile_mode = true
if hl.env then
  hl.env("GDK_SCALE", "1")
end

-- 2. Keep layer-shell wallpaper/sheet fades, disable heavy desktop window anims.
if hl.animation then
  hl.animation({ leaf = "windows", enabled = false })
  hl.animation({ leaf = "windowsIn", enabled = false })
  hl.animation({ leaf = "windowsOut", enabled = false })
  hl.animation({ leaf = "fade", enabled = false })
  hl.animation({ leaf = "fadeIn", enabled = false })
  hl.animation({ leaf = "fadeOut", enabled = false })
  hl.animation({ leaf = "layersIn", enabled = true, speed = 2, bezier = "linear", style = "fade" })
end

if o and o.window then
  o.window("org.quickshell", { opacity = "1.0 1.0" })
end

if hl.layer_rule then
  hl.layer_rule({ match = { namespace = "^omarchy-mobile-.*" }, no_anim = true, animation = "none" })
end

-- 3. Unbind laptop-only touchpad keys on mobile-form-factor devices (leave Lid
--    Switch intact so laptops running mobile mode still lock/clamshell on AC).
if is_mobile_device and hl.unbind then
  hl.unbind("XF86TouchpadToggle")
  hl.unbind("XF86TouchpadOn")
  hl.unbind("XF86TouchpadOff")
end

-- 4. Clamp floating dialog rules now and whenever the monitor layout changes
--    (e.g. docking a phone to an external desktop display or rotating).
M.apply_dialog_bounds()

if hl.on then
  hl.on("monitor.layout_changed", function()
    M.apply_dialog_bounds()
  end)
  hl.on("monitor.focused", function(mon)
    M.apply_dialog_bounds(mon)
  end)
end

return M
