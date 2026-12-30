# Der omarchy-Befehl

Omarchy wird normalerweise über die Hotkeys und das Omarchy-Menü (`Super + Space`) gesteuert. Aber alles, was sie tun, ist auch ein Befehl, den du im Terminal tippen kannst: `omarchy`, Omarchys CLI (command-line interface). Das ist besonders hilfreich für Skripte, für deine eigenen Hotkeys und wenn du einen KI-Agenten mit dir an Anpassung oder Konfiguration arbeiten lässt.

Du kannst alles sehen, was verfügbar ist, indem du `omarchy` im Terminal ausführst.

Es sieht ungefähr so aus:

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

Und du kannst bei jeder Gruppe tiefer einsteigen:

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

Die tatsächliche Ausgabe listet auch die Optionen auf, die jeder Befehl entgegennimmt.

Jeder Befehl akzeptiert auch `--help`, egal, ob du eine ganze Gruppe (`omarchy capture --help`) oder einen einzelnen Befehl (`omarchy capture screenshot --help`) abfragst.

### Das Menü vom Terminal aus öffnen

Das Omarchy-Menü ist ebenfalls skriptbar, was für deine eigenen Hotkeys praktisch ist. `omarchy menu` öffnet es auf der obersten Ebene, und du kannst direkt zu jedem Punkt im Baum springen, indem du ihn benennst: `omarchy menu summon theme` geht direkt zur Theme-Auswahl, `omarchy menu toggle system` öffnet das Systemmenü und schließt es wieder, wenn es bereits geöffnet ist, und `omarchy menu close` schließt es.

### Diagnose

Führe `omarchy debug --no-sudo --print` aus, um Diagnosen auszugeben und `/tmp/omarchy-debug.log` ohne eine sudo-Abfrage zu schreiben. Siehe [Fehlerbehebung](50-troubleshooting.md) für weitere Informationen.
