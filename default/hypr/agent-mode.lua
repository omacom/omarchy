-- Agent mode (omarchy-agent-mode): the machine given to an agent, with
-- Hyprland alone so the memory goes to the work, such as a local model.
-- Hyprland stays whole (hyprctl, keybindings, real windows, screenshots), but
-- without animations, blur or shadows, and without Xwayland: browsers,
-- Omarchy's apps and agents' tools are all Wayland. At start it shows only its
-- background, the logo with AGENT beneath it (agent-mode.pam, made with
-- ImageMagick from the Omarchy font's logo glyph); autostart.lua and
-- o.exec_on_start start nothing else. Loads after the theme and before
-- ~/.config/hypr.

if o.agent_mode() then
  require("default.hypr.toggles.no-animations")
  hl.config({
    xwayland = {
      enabled = false,
    },
  })

  local image = require("default.hypr.paths").omarchy_path .. "/default/hypr/agent-mode.pam"
  hl.on("hyprland.start", function()
    hl.exec_cmd(o.launch("omarchy-tiny-background " .. o.shell_quote(image)))
    -- The local model agent mode keeps served, if it was given one.
    hl.exec_cmd(o.launch("omarchy-agent-mode serve"))
  end)
end
