-- App-specific tweaks (listed directly so Hyprland reloads avoid shelling out).
local modules = {
  "1password",
  "agent",
  "battlenet",
  "bitwarden",
  "browser",
  "captive-portal",
  "davinci-resolve",
  "game-vibes",
  "games",
  "geforce",
  "hermes",
  "inkscape",
  "jetbrains",
  "localsend",
  "moonlight",
  "omarchy-shell",
  "pip",
  "retroarch",
  "scrcpy",
  "screenshot-selection",
  "steam",
  "system",
  "telegram",
  "terminals",
  "unreal-editor",
  "webcam-overlay",
}

for _, name in ipairs(modules) do
  require("default.hypr.apps." .. name)
end
