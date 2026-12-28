# Käsk omarchy

Omarchy't juhitakse tavaliselt kiirklahvide ja Omarchy menüü kaudu (`Super + Space`). Kuid kõik, mida need teevad, on ka käsk, mille saad terminali tippida: `omarchy`, Omarchy CLI (command-line interface). See on eriti abiks skriptide puhul, oma kiirklahvide jaoks ja siis, kui AI agent töötab koos sinuga kohandamise või konfigureerimise kallal.

Kõike saadaolevat näed, kui käivitad terminalis käsu `omarchy`.

See näeb välja umbes selline:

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

Ja iga rühma saad lähemalt uurida:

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

Tegelik väljund loetleb ka valikud, mida iga käsk võtab.

Iga käsk võtab ka lipu `--help`, olenemata sellest, kas küsid kogu rühma (`omarchy capture --help`) või üksiku käsu (`omarchy capture screenshot --help`) kohta.

### Menüü avamine terminalist

Omarchy menüü on samuti skriptitav, mis on mugav oma kiirklahvide jaoks. `omarchy menu` avab selle juurtasemel ja sa saad nimetamise teel hüpata otse puu suvalisse kohta: `omarchy menu summon theme` läheb otse teemavalijasse, `omarchy menu toggle system` avab süsteemimenüü ja sulgeb selle uuesti, kui see on juba üleval, ning `omarchy menu close` paneb selle ära.

### Diagnostika

Käivita `omarchy debug --no-sudo --print`, et väljastada diagnostika ja kirjutada `/tmp/omarchy-debug.log` ilma sudo viibata. Lisateavet leiad jaotisest [tõrkeotsing](50-troubleshooting.md).
