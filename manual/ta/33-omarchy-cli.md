# omarchy கட்டளை

Omarchy வழக்கமாக விசை குறுக்குவழிகள் மற்றும் Omarchy மெனு (`Super + Space`) மூலம் கட்டுப்படுத்தப்படுகிறது. ஆனால் அவை செய்யும் அனைத்தும் டெர்மினலில் நீங்கள் தட்டச்சு செய்யக்கூடிய ஒரு கட்டளையாகவும் உள்ளது: `omarchy`, Omarchy-இன் CLI (command-line interface). ஸ்கிரிப்ட்களுக்கும், உங்கள் சொந்த விசை குறுக்குவழிகளுக்கும், தனிப்பயனாக்கம் அல்லது உள்ளமைவுக்காக ஒரு AI agent-ஐ உங்களுடன் பணிபுரிய வைக்கும்போதும் இது குறிப்பாக உதவியாக இருக்கும்.

டெர்மினலில் `omarchy` ஐ இயக்குவதன் மூலம் கிடைக்கக்கூடிய அனைத்தையும் நீங்கள் பார்க்கலாம்.

இது ஏறக்குறைய இப்படித் தோன்றும்:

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

மேலும் ஒவ்வொரு குழுவிலும் நீங்கள் இன்னும் ஆழமாகச் செல்லலாம்:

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

உண்மையான வெளியீடு ஒவ்வொரு கட்டளையும் ஏற்கும் விருப்பங்களையும் பட்டியலிடுகிறது.

நீங்கள் ஒரு முழுக் குழுவைக் கேட்டாலும் (`omarchy capture --help`) அல்லது ஒரு தனிக் கட்டளையைக் கேட்டாலும் (`omarchy capture screenshot --help`), ஒவ்வொரு கட்டளையும் `--help` ஐயும் ஏற்கிறது.

### டெர்மினலில் இருந்து மெனுவைத் திறத்தல்

Omarchy மெனுவையும் ஸ்கிரிப்ட் மூலம் இயக்கலாம், இது உங்கள் சொந்த விசை குறுக்குவழிகளுக்கு வசதியாக இருக்கும். `omarchy menu` அதை மூலத்தில் திறக்கிறது, மேலும் அதன் பெயரைக் குறிப்பிடுவதன் மூலம் மர அமைப்பில் உள்ள எந்தப் புள்ளிக்கும் நேரடியாகச் செல்லலாம்: `omarchy menu summon theme` நேரடியாக தீம் தேர்விக்குச் செல்கிறது, `omarchy menu toggle system` system மெனுவைத் திறக்கிறது, அது ஏற்கனவே திறந்திருந்தால் மீண்டும் மூடுகிறது, மேலும் `omarchy menu close` அதை மூடிவிடுகிறது.

### பிழையறிதல்

sudo கேட்காமல் பிழையறிதல் தகவல்களை அச்சிடவும் `/tmp/omarchy-debug.log` இல் எழுதவும் `omarchy debug --no-sudo --print` ஐ இயக்கவும். மேலும் விவரங்களுக்கு [பிழைதிருத்தம்](50-troubleshooting.md) ஐப் பார்க்கவும்.
