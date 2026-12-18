-- Bitwarden's three-pane layout crowds out field copy buttons at the shared
-- 875x600 floating-window size, so float and center it directly with more room.
o.window("^([bB]itwarden)$", {
  no_screen_share = true,
  float = true,
  center = true,
  size = { "(min(1200,monitor_w*0.85))", "(min(800,monitor_h*0.85))" },
})

-- The extension's popout asks for the width set in its preferences and a height of its own,
-- so float it without the shared 875x600. The class varies by browser, profile and popup path.
o.window(".*nngceckbapebfimnlniiiahkandclblb.*", {
  no_screen_share = true,
  float = true,
  center = true,
})
