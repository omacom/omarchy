local keyboard = require("default.hypr.keyboard")

-- Local model shortcuts. Recording itself stays on the dictation keys.
-- Each binding sits on the plane its action belongs to, per manual/10-hotkeys.md:
-- workspace actions on Super, apps on Super + Shift, menus on Super + Ctrl,
-- and quick notices on Super + Ctrl + Alt.
o.bind("SUPER + CTRL + Y", "Run an action by what you say", "omarchy-launch-floating-terminal-with-presentation omarchy-ml-intent")
o.bind("SUPER + CTRL + G", "Search screenshots", "omarchy-launch-floating-terminal-with-presentation 'omarchy-ml-shot search'")
o.bind("SUPER + CTRL + ALT + N", "Fold notifications", "omarchy-ml-notify-fold --notify")
o.bind("SUPER + R", "Restore workspace", "omarchy-ml-workspace restore")
o.bind("SUPER + B", "Training workspace", "omarchy-ml-workspace train")
o.bind("SUPER + P", "Park training workspace", "omarchy-ml-workspace park")
o.bind("SUPER + SHIFT + L", "Local model chat", "omarchy-ml-chat")
o.bind("SUPER + SHIFT + J", "Jupyter", "omarchy-launch-jupyter")
