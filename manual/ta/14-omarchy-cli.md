# Omarchy CLI

Omarchy பொதுவாக ஹாட்கீகள் மற்றும் Omarchy மெனு (`Super + Space`) மூலம் கட்டுப்படுத்தப்படுகிறது. ஆனால் நீங்கள் அதை `omarchy` CLI மூலமும் கட்டுப்படுத்தலாம். தனிப்பயனாக்கம் அல்லது கட்டமைப்பில் ஒரு AI agent உங்களுடன் வேலை செய்யும்போது இது குறிப்பாகப் பயனுள்ளதாக இருக்கும்.

மெனு வழியாகவும் மற்றபடியும் பயன்படுத்தப்படும் அனைத்து உள் கருவிகளுக்கும் CLI அணுகலைக் கொண்டுள்ளது. முனையத்தில் `omarchy` என்பதை இயக்குவதன் மூலம் கிடைக்கக்கூடிய அனைத்தையும் நீங்கள் காணலாம்.

இது தோராயமாக இப்படித் தெரியும்:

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

கண்டறிதலுக்கு, `omarchy-debug --no-sudo --print` என்பதை நேரடியாக இயக்கவும். இது கண்டறிதல் தகவல்களை அச்சிட்டு, sudo கேட்காமல் `/tmp/omarchy-debug.log` கோப்பில் எழுதுகிறது; `omarchy debug` என்பது "Unknown Omarchy command" என்ற பிழையுடன் தோல்வியடையக்கூடிய தொகுப்பு நிறுவல்களிலும் இது பொருந்தும்.

மேலும் ஒவ்வொரு குழுவிலும் நீங்கள் ஆழமாகச் செல்லலாம்:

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

ஒவ்வொரு கட்டளையும் `--help` ஐயும் ஏற்கும்; நீங்கள் முழுக் குழுவைக் கேட்டாலும் (`omarchy capture --help`) அல்லது ஒரு தனி கட்டளையைக் கேட்டாலும் (`omarchy capture screenshot --help`) அப்படியே.

### முனையத்திலிருந்து மெனுவைத் திறத்தல்

Omarchy மெனுவையும் ஸ்கிரிப்ட் மூலம் இயக்க முடியும், இது உங்கள் சொந்த keybindings க்கு வசதியானது. `omarchy menu` அதை ரூட்டில் திறக்கிறது, மேலும் அதன் பெயரைக் குறிப்பிடுவதன் மூலம் நீங்கள் மரத்தின் எந்தப் புள்ளிக்கும் நேரடியாகச் செல்லலாம்: `omarchy menu summon appearance.theme` நேரடியாக தீம் தேர்வாளருக்குச் செல்கிறது, `omarchy menu toggle system` சிஸ்டம் மெனுவைத் திறக்கிறது, ஏற்கனவே திறந்திருந்தால் மீண்டும் மூடுகிறது, மேலும் `omarchy menu close` அதை மறைக்கிறது.
