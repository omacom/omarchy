# Polecenie omarchy

Omarchy zazwyczaj steruje się za pomocą skrótów klawiszowych i menu Omarchy (`Super + Space`). Ale wszystko, co one robią, jest też poleceniem, które możesz wpisać w terminalu: `omarchy`, CLI Omarchy (interfejs wiersza poleceń). Jest to szczególnie pomocne w skryptach, przy własnych skrótach klawiszowych oraz gdy agent AI pomaga Ci w dostosowywaniu lub konfiguracji.

Wszystko, co jest dostępne, możesz zobaczyć, uruchamiając `omarchy` w terminalu.

Wygląda to mniej więcej tak:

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

I możesz zagłębić się w każdą grupę:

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

Prawdziwe dane wyjściowe zawierają też opcje, które przyjmuje każde polecenie.

Każde polecenie przyjmuje też `--help`, niezależnie od tego, czy pytasz o całą grupę (`omarchy capture --help`), czy o pojedyncze polecenie (`omarchy capture screenshot --help`).

### Otwieranie menu z terminala

Menu Omarchy również da się skryptować, co przydaje się przy własnych skrótach klawiszowych. `omarchy menu` otwiera je na poziomie głównym, a Ty możesz przejść od razu do dowolnego miejsca w drzewie, nazywając je: `omarchy menu summon theme` przechodzi prosto do wyboru motywu, `omarchy menu toggle system` otwiera menu systemowe i zamyka je ponownie, jeśli jest już otwarte, a `omarchy menu close` je chowa.

### Diagnostyka

Uruchom `omarchy debug --no-sudo --print`, aby wypisać diagnostykę i zapisać `/tmp/omarchy-debug.log` bez monitu sudo. Zobacz [rozwiązywanie problemów](50-troubleshooting.md), aby dowiedzieć się więcej.
