# Perintah omarchy

Omarchy biasanya dikawal melalui kekunci pintas dan menu Omarchy (`Super + Space`). Tetapi semua yang dilakukannya juga merupakan perintah yang boleh anda taip dalam terminal: `omarchy`, CLI (command-line interface) Omarchy. Ini amat berguna untuk skrip, untuk kekunci pintas anda sendiri, dan apabila anda membiarkan ejen AI bekerja dengan anda dalam penyesuaian atau konfigurasi.

Anda boleh melihat semua yang tersedia dengan menjalankan `omarchy` dalam terminal.

Ia kelihatan lebih kurang seperti ini:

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

Dan anda boleh menyelami setiap kumpulan dengan lebih mendalam:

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

Output sebenar turut menyenaraikan pilihan yang diterima oleh setiap perintah.

Setiap perintah turut menerima `--help`, sama ada anda bertanya kepada keseluruhan kumpulan (`omarchy capture --help`) atau satu perintah sahaja (`omarchy capture screenshot --help`).

### Membuka menu daripada terminal

Menu Omarchy juga boleh diskrip, yang berguna untuk kekunci pintas anda sendiri. `omarchy menu` membukanya pada akar, dan anda boleh melompat terus ke mana-mana titik dalam pepohon dengan menamakannya: `omarchy menu summon appearance.theme` terus pergi ke pemilih tema, `omarchy menu toggle system` membuka menu sistem dan menutupnya semula jika ia sudah dipaparkan, dan `omarchy menu close` menyimpannya.

### Diagnostik

Jalankan `omarchy debug --no-sudo --print` untuk mencetak diagnostik dan menulis `/tmp/omarchy-debug.log` tanpa gesaan sudo. Lihat [penyelesaian masalah](50-troubleshooting.md) untuk maklumat lanjut.
