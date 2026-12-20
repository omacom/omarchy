# omarchy கட்டளை

Omarchy பொதுவாக ஹாட்கீகள் மற்றும் Omarchy மெனு (`Super + Space`) வழியாகக் கட்டுப்படுத்தப்படுகிறது. ஆனால் அவை செய்யும் அனைத்தும் நீங்கள் டெர்மினலில் தட்டச்சு செய்யக்கூடிய ஒரு கட்டளையும் கூட: `omarchy`, Omarchy இன் CLI (command-line interface). இது ஸ்கிரிப்ட்களுக்கும், உங்கள் சொந்த ஹாட்கீகளுக்கும், தனிப்பயனாக்கம் அல்லது கட்டமைப்பில் ஒரு AI agent உங்களுடன் இணைந்து பணியாற்றும்போதும் குறிப்பாகப் பயனுள்ளதாக இருக்கும்.

டெர்மினலில் `omarchy` ஐ இயக்குவதன் மூலம் கிடைக்கக்கூடிய அனைத்தையும் நீங்கள் பார்க்கலாம்.

இது இதைப் போலத் தோன்றும்:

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

மேலும் ஒவ்வொரு குழுவிலும் நீங்கள் ஆழமாகச் செல்லலாம்:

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

உண்மையான வெளியீடு ஒவ்வொரு கட்டளையும் ஏற்கும் விருப்பங்களையும் பட்டியலிடும்.

நீங்கள் ஒரு முழுக் குழுவைக் கேட்டாலும் (`omarchy capture --help`) அல்லது ஒரு தனிக் கட்டளையைக் கேட்டாலும் (`omarchy capture screenshot --help`), ஒவ்வொரு கட்டளையும் `--help` ஐயும் ஏற்கும்.

### டெர்மினலில் இருந்து மெனுவைத் திறத்தல்

Omarchy மெனுவையும் ஸ்கிரிப்ட் செய்ய முடியும், இது உங்கள் சொந்த ஹாட்கீகளுக்கு வசதியாக இருக்கும். `omarchy menu` அதை மூலத்தில் திறக்கும், மேலும் அதன் பெயரைக் குறிப்பிடுவதன் மூலம் மர அமைப்பில் உள்ள எந்தப் புள்ளிக்கும் நீங்கள் நேரடியாகத் தாவலாம்: `omarchy menu summon appearance.theme` நேரடியாக தீம் தேர்வாளருக்குச் செல்லும், `omarchy menu toggle system` சிஸ்டம் மெனுவைத் திறக்கும், அது ஏற்கனவே திறந்திருந்தால் அதை மீண்டும் மூடும், மேலும் `omarchy menu close` அதை மூடிவிடும்.

### கண்டறியும் தகவல்கள்

sudo கேட்காமல் கண்டறியும் தகவல்களை அச்சிடவும் `/tmp/omarchy-debug.log` இல் எழுதவும் `omarchy debug --no-sudo --print` ஐ இயக்கவும். மேலும் விவரங்களுக்கு [பழுது நீக்குதல்](50-troubleshooting.md) ஐப் பார்க்கவும்.
