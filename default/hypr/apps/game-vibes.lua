-- Game Vibes opens full screen, like a console. It runs either as the Studio
-- local app (/game-vibes) or, in legacy/headless URL launches, from
-- ~/Games/vibes/index.html.
o.window("^(chrome|brave|msedge)-127\\.0\\.0\\.1__game-vibes-(Default|[a-z0-9][a-z0-9-]*)$", { fullscreen = true })
o.window("^(chrome|brave|msedge)-_.*_Games_vibes_index\\.html-(Default|[a-z0-9][a-z0-9-]*)$", { fullscreen = true })
