# Il comando omarchy

Omarchy di solito si controlla tramite i tasti di scelta rapida e il menu di Omarchy (`Super + Space`). Ma tutto ciò che fanno è anche un comando che puoi digitare nel terminale: `omarchy`, la CLI (command-line interface) di Omarchy. È particolarmente utile per gli script, per i tuoi tasti di scelta rapida personalizzati e quando hai un agente AI che lavora con te alla personalizzazione o alla configurazione.

Puoi vedere tutto ciò che è disponibile eseguendo `omarchy` nel terminale.

Ha più o meno questo aspetto:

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

E puoi approfondire ogni gruppo:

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

L'output reale elenca anche le opzioni accettate da ciascun comando.

Anche ogni comando accetta `--help`, sia che tu lo chieda a un intero gruppo (`omarchy capture --help`) sia a un singolo comando (`omarchy capture screenshot --help`).

### Aprire il menu dal terminale

Anche il menu di Omarchy è scriptabile, il che è comodo per i tuoi tasti di scelta rapida personalizzati. `omarchy menu` lo apre alla radice, e puoi saltare direttamente a qualsiasi punto dell'albero indicandolo per nome: `omarchy menu summon appearance.theme` va dritto al selettore dei temi, `omarchy menu toggle system` apre il menu di sistema e lo richiude se è già aperto, e `omarchy menu close` lo fa sparire.

### Diagnostica

Esegui `omarchy debug --no-sudo --print` per stampare la diagnostica e scrivere `/tmp/omarchy-debug.log` senza una richiesta di sudo. Vedi [risoluzione dei problemi](50-troubleshooting.md) per saperne di più.
