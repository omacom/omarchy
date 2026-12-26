# Η εντολή omarchy

Το Omarchy συνήθως ελέγχεται μέσω των συντομεύσεων πληκτρολογίου και του μενού Omarchy (`Super + Space`). Όμως ό,τι κάνουν είναι επίσης μια εντολή που μπορείς να πληκτρολογήσεις στο τερματικό: `omarchy`, το CLI (command-line interface) του Omarchy. Αυτό είναι ιδιαίτερα χρήσιμο για scripts, για τις δικές σου συντομεύσεις και όταν έχεις έναν agent AI να συνεργάζεται μαζί σου για προσαρμογή ή διαμόρφωση.

Μπορείς να δεις όλα όσα είναι διαθέσιμα εκτελώντας `omarchy` στο τερματικό.

Μοιάζει κάπως έτσι:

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

Και μπορείς να εμβαθύνεις σε κάθε ομάδα:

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

Η πραγματική έξοδος παραθέτει επίσης τις επιλογές που δέχεται κάθε εντολή.

Κάθε εντολή δέχεται και `--help`, είτε ρωτήσεις μια ολόκληρη ομάδα (`omarchy capture --help`) είτε μια μεμονωμένη εντολή (`omarchy capture screenshot --help`).

### Άνοιγμα του μενού από το τερματικό

Το μενού Omarchy μπορεί επίσης να κληθεί από script, κάτι που είναι βολικό για τις δικές σου συντομεύσεις. Το `omarchy menu` το ανοίγει στη ρίζα και μπορείς να μεταβείς κατευθείαν σε οποιοδήποτε σημείο του δέντρου ονομάζοντάς το: το `omarchy menu summon theme` σε πηγαίνει απευθείας στον επιλογέα θέματος, το `omarchy menu toggle system` ανοίγει το μενού συστήματος και το κλείνει ξανά αν είναι ήδη ανοιχτό, και το `omarchy menu close` το απομακρύνει.

### Διαγνωστικά

Εκτέλεσε `omarchy debug --no-sudo --print` για να εκτυπώσεις διαγνωστικά και να γράψεις το `/tmp/omarchy-debug.log` χωρίς προτροπή sudo. Δες την [αντιμετώπιση προβλημάτων](50-troubleshooting.md) για περισσότερα.
