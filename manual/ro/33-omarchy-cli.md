# Comanda omarchy

Omarchy este de obicei controlat prin tastele rapide și meniul Omarchy (`Super + Space`). Dar tot ce fac acestea este și o comandă pe care o poți tasta în terminal: `omarchy`, CLI-ul (command-line interface) al Omarchy. Acest lucru este deosebit de util pentru scripturi, pentru propriile tale taste rapide și atunci când ai un agent AI care lucrează cu tine la personalizare sau configurare.

Poți vedea tot ce este disponibil rulând `omarchy` în terminal.

Arată cam așa:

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

Și poți aprofunda fiecare grup:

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

Ieșirea reală listează și opțiunile pe care le acceptă fiecare comandă.

Fiecare comandă acceptă și `--help`, indiferent dacă întrebi un grup întreg (`omarchy capture --help`) sau o singură comandă (`omarchy capture screenshot --help`).

### Deschiderea meniului din terminal

Meniul Omarchy poate fi folosit și în scripturi, ceea ce este util pentru propriile tale taste rapide. `omarchy menu` îl deschide la rădăcină și poți sări direct în orice punct al arborelui numindu-l: `omarchy menu summon appearance.theme` merge direct la selectorul de teme, `omarchy menu toggle system` deschide meniul de sistem și îl închide din nou dacă este deja deschis, iar `omarchy menu close` îl închide.

### Diagnosticare

Rulează `omarchy debug --no-sudo --print` pentru a afișa informațiile de diagnosticare și a scrie `/tmp/omarchy-debug.log` fără o solicitare sudo. Vezi [depanare](50-troubleshooting.md) pentru mai multe detalii.
