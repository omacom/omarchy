-- Game Vibes opens full screen, like a console. It runs either as the Studio
-- local app (/game-vibes) or, in legacy/headless URL launches, from
-- ~/Games/vibes/index.html, in whichever browser opens web apps.
o.window("^[a-z0-9]+-127\\.0\\.0\\.1__game-vibes-Default$", { fullscreen = true })
o.window("^[a-z0-9]+-_.*_Games_vibes_index\\.html-Default$", { fullscreen = true })
