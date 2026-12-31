-- The agent's own desktop (omarchy agent computer, desktop.go): a Hyprland inside a window on the person's agent
-- workspace, with their keyboard layout.
local env = os.getenv

hl.config({
  animations = { enabled = false },
  misc = { disable_hyprland_logo = true, disable_splash_rendering = true, disable_watchdog_warning = true },
  -- As in the person's own session: after an update these open over whatever the agent is working on.
  ecosystem = { no_update_news = true, no_donation_nag = true },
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

-- Its own output is its window, so the person closing that ends it, rather than leaving it running headless out of
-- their sight. Others may come and go (such as a headless output attached by a remote viewer). After the teardown
-- returns, as acting inside it crashes Hyprland.
hl.on("monitor.removed", function(monitor)
  if monitor and monitor.name:find("^WAYLAND") then
    hl.timer(function()
      -- Its portal crashes when the compositor goes from under it, and the person's crash watch would report that.
      os.execute([[p=$(busctl --user call org.freedesktop.DBus /org/freedesktop/DBus org.freedesktop.DBus \
        GetConnectionUnixProcessID s org.freedesktop.impl.portal.desktop.hyprland 2>/dev/null) || exit 0
        p=${p#u }; kill "$p"; for _ in $(seq 20); do kill -0 "$p" 2>/dev/null || break; sleep 0.05; done]])
      hl.dispatch(hl.dsp.exit())
    end, { type = "oneshot", timeout = 1 })
  end
end)

hl.on("hyprland.start", function()
  hl.exec_cmd("exec \"$OMARCHY_AGENT_COMPUTER\" desktop")
end)
