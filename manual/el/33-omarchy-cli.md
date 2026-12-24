# Η εντολή omarchy

Το Omarchy ελέγχεται συνήθως μέσω των πλήκτρων συντόμευσης και του μενού Omarchy (`Super + Space`). Αλλά ό,τι κάνουν είναι επίσης μια εντολή που μπορείτε να πληκτρολογήσετε στο τερματικό: `omarchy`, το CLI (command-line interface) του Omarchy. Αυτό είναι ιδιαίτερα χρήσιμο για scripts, για τις δικές σας συντομεύσεις πληκτρολογίου και όταν έχετε έναν AI agent να συνεργάζεται μαζί σας για προσαρμογή ή διαμόρφωση.

Μπορείτε να δείτε όλα όσα είναι διαθέσιμα εκτελώντας το `omarchy` στο τερματικό.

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

Και μπορείτε να εμβαθύνετε σε κάθε ομάδα:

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

Κάθε εντολή δέχεται επίσης το `--help`, είτε ρωτάτε ολόκληρη ομάδα (`omarchy capture --help`) είτε μία μεμονωμένη εντολή (`omarchy capture screenshot --help`).

### Άνοιγμα του μενού από το τερματικό

Το μενού Omarchy είναι επίσης scriptable, πράγμα βολικό για τις δικές σας συντομεύσεις πληκτρολογίου. Το `omarchy menu` το ανοίγει στη ρίζα και μπορείτε να μεταβείτε απευθείας σε οποιοδήποτε σημείο του δέντρου ονομάζοντάς το: το `omarchy menu summon appearance.theme` πηγαίνει κατευθείαν στον επιλογέα θέματος, το `omarchy menu toggle system` ανοίγει το μενού συστήματος και το κλείνει ξανά αν είναι ήδη ανοιχτό και το `omarchy menu close` το κλείνει.

### Διαγνωστικά

Εκτελέστε το `omarchy debug --no-sudo --print` για να εκτυπώσετε διαγνωστικά και να γράψετε το `/tmp/omarchy-debug.log` χωρίς προτροπή sudo. Δείτε την [αντιμετώπιση προβλημάτων](50-troubleshooting.md) για περισσότερα.
