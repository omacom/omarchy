-- Preserve the pre-greetd compositor and keyboard settings for SDDM.
-- SDDM starts its own greeter after the compositor is ready.

local layout = os.getenv("OMARCHY_SPLASH_XKBLAYOUT") or "us"

hl.config({
  input = {
    kb_layout = layout,
    kb_variant = os.getenv("OMARCHY_SPLASH_XKBVARIANT") or "",
    kb_options = layout:find(",", 1, true) and "grp:alts_toggle" or "",
  },

  misc = {
    disable_hyprland_logo = true,
    disable_splash_rendering = true,
    background_color = "rgb(000000)",
    force_default_wallpaper = 0,
  },

  animations = {
    enabled = false,
  },

  -- Keep Hyprland's announcements off the login screen.
  ecosystem = {
    no_update_news = true,
    no_donation_nag = true,
  },
})
