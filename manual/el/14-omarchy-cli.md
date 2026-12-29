# Omarchy CLI

Το Omarchy συνήθως ελέγχεται μέσω των συντομεύσεων πληκτρολογίου και του μενού Omarchy (`Super + Space`). Μπορείς όμως να το ελέγχεις και μέσω του `omarchy` CLI. Αυτό είναι ιδιαίτερα χρήσιμο όταν έχεις έναν AI agent να συνεργάζεται μαζί σου σε προσαρμογές ή ρυθμίσεις.

Το CLI έχει πρόσβαση σε όλα τα εσωτερικά εργαλεία που χρησιμοποιούνται τόσο μέσω του μενού όσο και διαφορετικά. Μπορείς να δεις όλα όσα είναι διαθέσιμα τρέχοντας `omarchy` στο τερματικό.

Μοιάζει κάπως σαν αυτό:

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

Για διαγνωστικά, τρέξε απευθείας το `omarchy-debug --no-sudo --print`. Τυπώνει διαγνωστικά και γράφει το `/tmp/omarchy-debug.log` χωρίς να ζητήσει sudo, ακόμη και σε εγκαταστάσεις πακέτων όπου το `omarchy debug` μπορεί να αποτύχει με "Unknown Omarchy command".

Και μπορείς να εμβαθύνεις σε κάθε ομάδα:

```
~ ❯ omarchy capture
Capture commands — Screenshots and screen recording:
  omarchy capture color                                                                                                                                                                                                    Pick a color from the screen and copy it to the clipboard
  omarchy capture qr                                                                                                                                                                                                       Decode a QR code from a screenshot region
  omarchy capture screenrecording [--fullscreen] [--with-desktop-audio] [--with-microphone-audio] [--with-webcam] [--webcam-device=<device>] [--webcam-size=<small|medium|large>] [--resolution=<size>] [--stop-recording] [--status]  Start or stop screen recording
  omarchy capture screenrecording with webcam                                                                                                                                                                              Pick a webcam and start a screen recording with it
  omarchy capture screenshot [smart|region|windows|fullscreen|scroll] [copy|save]                                                                                                                                          Take a screenshot
  omarchy capture text                                                                                                                                                                                                     Extract text from a screenshot region with OCR
  omarchy capture webcam resize <smaller|larger|reset|small|medium|large>                                                                                                                                                  Resize the active webcam recording overlay
```

Κάθε εντολή δέχεται επίσης `--help`, είτε ρωτήσεις μια ολόκληρη ομάδα (`omarchy capture --help`) είτε μια μεμονωμένη εντολή (`omarchy capture screenshot --help`).

### Άνοιγμα του μενού από το τερματικό

Το μενού Omarchy υποστηρίζει και scripting, κάτι που είναι βολικό για τις δικές σου συντομεύσεις πληκτρολογίου. Το `omarchy menu` το ανοίγει στη ρίζα, και μπορείς να πηδήξεις κατευθείαν σε οποιοδήποτε σημείο του δέντρου κατονομάζοντάς το: το `omarchy menu summon appearance.theme` σε πηγαίνει κατευθείαν στον επιλογέα θεμάτων, το `omarchy menu toggle system` ανοίγει το μενού συστήματος και το κλείνει ξανά αν είναι ήδη ανοιχτό, και το `omarchy menu close` το κλείνει.
