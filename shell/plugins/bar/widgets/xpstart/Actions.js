.pragma library

// Only fixed commands, never interpolated window titles or catalog strings.
const commands = {
  browser: "omarchy-launch-browser",
  mail: "xdg-open mailto:",
  computer: "omarchy-launch-about",
  documents: 'xdg-open "$(xdg-user-dir DOCUMENTS)"',
  pictures: 'xdg-open "$(xdg-user-dir PICTURES)"',
  music: 'xdg-open "$(xdg-user-dir MUSIC)"',
  network: "omarchy-menu summon setup.network",
  folder: "omarchy-launch-files",
  notepad: "omarchy-launch-editor",
  calculator: "omarchy-launch-app -- omacalc",
  player: "omarchy-launch-app -- omaview open",
  terminal: "omarchy-launch-terminal",
  remote: "omarchy-launch-app -- gliff",
  control: "omarchy-menu summon setup",
  connect: "omarchy-shell shell toggle omarchy.network '{}'",
  printer: "omarchy-launch-app -- system-config-printer",
  help: "omarchy-launch-manual",
  search: "omarchy-shell omarchy.dock apps",
  run: "omarchy-menu summon root",
  about: "omarchy-launch-about"
}
