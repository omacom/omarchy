-- The agent's own browser (omarchy agent browser) keeps every window, popups included, on the agent's hidden
-- workspace, and none of them takes the person's focus.
o.window("^omarchy-browser$", { workspace = "special:agent silent", no_initial_focus = true, focus_on_activate = false })
