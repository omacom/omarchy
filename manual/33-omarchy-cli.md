# The omarchy Command

Omarchy is usually controlled through the hotkeys and the Omarchy menu (`Super + Space`). But everything they do is also a command you can type in the terminal: `omarchy`, Omarchy's CLI (command-line interface). This is particularly helpful for scripts, for your own hotkeys, and when you're having an AI agent work with you on customization or configuration.

You can see everything that's available by running `omarchy` in the terminal.

It looks something like this:

```
~ ❯ omarchy
Omarchy command center

Usage:
  omarchy <command> [args...]
  omarchy commands [--all] [--json] [--check]
  omarchy <group> --help
  omarchy <group> <command> --help

Common commands:
  omarchy update              Update Omarchy and system packages
  omarchy theme list          List available themes
  omarchy theme set <name>    Apply a theme
  omarchy font list           List available fonts
  omarchy screenshot          Take a screenshot
  omarchy-debug               Print debugging information

Groups:
  agent          AI coding agents, their usage, and subscription accounts
  ascii          Text drawn as ASCII art
  audio          Audio input and output controls
  bar            Omarchy shell bar layout and settings
  battery        Battery status helpers
  bluetooth      Bluetooth device controls
  boot           Boot loader, boot images and snapshot boot entries
  branding       About and screensaver branding
  brightness     Display and keyboard brightness
  camera         Webcam relay and image tuning
  capture        Screenshots and screen recording
  channel        Omarchy release channel management
  cmd            Command and shortcut helpers
  crash          Crash notification controls
  ...
```

And you can dive deeper on every group:

```
~ ❯ omarchy capture
Capture commands — Screenshots and screen recording:
  omarchy capture color              Pick a color from the screen and copy it to the clipboard
  omarchy capture qr                 Decode a QR code from a screenshot region
  omarchy capture screenrecording    Start or stop screen recording
  omarchy capture screenshot         Take a screenshot
  omarchy capture text               Extract text from a screenshot region with OCR
  omarchy capture webcam resize      Resize the active webcam recording overlay
  ...
```

The real output also lists the options each command takes.

Every command takes `--help` too, whether you ask a whole group (`omarchy capture --help`) or a single command (`omarchy capture screenshot --help`).

### Opening the menu from the terminal

The Omarchy menu is scriptable as well, which is handy for your own hotkeys. `omarchy menu` opens it at the root, and you can jump straight to any point in the tree by naming it: `omarchy menu summon appearance.theme` goes right to the theme picker, `omarchy menu toggle system` opens the system menu and closes it again if it's already up, and `omarchy menu close` puts it away.

### Diagnostics

When something is wrong and you're asked for debugging information, run `omarchy-debug --no-sudo --print` directly. It prints diagnostics and writes `/tmp/omarchy-debug.log` without prompting for sudo. Use that hyphenated form, since `omarchy debug` can fail with "Unknown Omarchy command" on package installs. See [troubleshooting](50-troubleshooting.md) for more.
