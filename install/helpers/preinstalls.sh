# Restore and remove only the applications shipped on this architecture.
preinstalls=(
  aether
  cliamp
  libreoffice-fresh
  obsidian
  podman-tui
  omacut
  monologue
  omacalc
  omawrite
  hype
  signed
  fantasi
  flowtunes
)

if omarchy-hw-x86; then
  preinstalls+=(podman-desktop)
fi
