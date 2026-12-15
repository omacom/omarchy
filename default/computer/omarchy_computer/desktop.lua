-- The agent's own desktop (omarchy agent computer, desktop.py): a Hyprland inside a window on the person's agent
-- workspace, with their keyboard layout.
local env = os.getenv

hl.config({
  animations = { enabled = false },
  misc = { disable_hyprland_logo = true, disable_splash_rendering = true },
  input = {
    kb_layout = env("OMARCHY_AGENT_KB_LAYOUT") ~= "" and env("OMARCHY_AGENT_KB_LAYOUT") or "us",
    kb_variant = env("OMARCHY_AGENT_KB_VARIANT") or "",
    kb_model = env("OMARCHY_AGENT_KB_MODEL") or "",
    kb_options = env("OMARCHY_AGENT_KB_OPTIONS") or "",
  },
})

-- The window's size in pixels, which the person's Hyprland scales with their screen, so scale 1 keeps its
-- coordinates theirs. 8-bit, since a deeper buffer may be one their Hyprland cannot take from a nested one.
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1, bitdepth = 8 })

hl.on("hyprland.start", function()
  hl.exec_cmd("env PYTHONPATH=\"$OMARCHY_AGENT_COMPUTER\" python3 -m omarchy_computer.desktop")
end)
