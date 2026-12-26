# Perintah omarchy

Omarchy biasanya dikendalikan lewat hotkey dan menu Omarchy (`Super + Space`). Tetapi semua yang dilakukan keduanya juga merupakan perintah yang bisa kamu ketik di terminal: `omarchy`, CLI (command-line interface) milik Omarchy. Ini sangat membantu untuk skrip, untuk hotkey kamu sendiri, dan saat kamu meminta agen AI bekerja bersamamu dalam kustomisasi atau konfigurasi.

Kamu bisa melihat semua yang tersedia dengan menjalankan `omarchy` di terminal.

Tampilannya kurang lebih seperti ini:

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

Dan kamu bisa menyelami setiap grup lebih dalam:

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

Output aslinya juga mencantumkan opsi yang diterima setiap perintah.

Setiap perintah juga menerima `--help`, baik saat kamu menanyakan seluruh grup (`omarchy capture --help`) maupun satu perintah tunggal (`omarchy capture screenshot --help`).

### Membuka menu dari terminal

Menu Omarchy juga bisa diskrip, yang berguna untuk hotkey kamu sendiri. `omarchy menu` membukanya di akar, dan kamu bisa langsung melompat ke titik mana pun di pohonnya dengan menamainya: `omarchy menu summon theme` langsung menuju ke pemilih tema, `omarchy menu toggle system` membuka menu sistem dan menutupnya lagi jika sudah terbuka, dan `omarchy menu close` menutupnya.

### Diagnostik

Jalankan `omarchy debug --no-sudo --print` untuk mencetak diagnostik dan menulis `/tmp/omarchy-debug.log` tanpa prompt sudo. Lihat [pemecahan masalah](50-troubleshooting.md) untuk selengkapnya.
