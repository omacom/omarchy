# omarchy कमांड

Omarchy को आमतौर पर हॉटकीज़ और Omarchy मेनू (`Super + Space`) के ज़रिए नियंत्रित किया जाता है। लेकिन जो कुछ भी ये करते हैं, वो सब एक कमांड भी है जिसे आप terminal में टाइप कर सकते हैं: `omarchy`, यानी Omarchy का CLI (command-line interface)। ये ख़ास तौर पर scripts के लिए, आपकी अपनी हॉटकीज़ के लिए और तब काम आता है जब आप customization या configuration पर किसी AI agent से अपने साथ काम करवा रहे हों।

terminal में `omarchy` चलाकर आप उपलब्ध हर चीज़ देख सकते हैं।

ये कुछ इस तरह दिखता है:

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

और आप हर group में और गहराई से जा सकते हैं:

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

असली output में हर कमांड के options भी सूचीबद्ध होते हैं।

हर कमांड `--help` भी लेता है, चाहे आप पूरे group से पूछें (`omarchy capture --help`) या किसी एक कमांड से (`omarchy capture screenshot --help`)।

### terminal से मेनू खोलना

Omarchy मेनू को script भी किया जा सकता है, जो आपकी अपनी हॉटकीज़ के लिए काम आता है। `omarchy menu` इसे root पर खोलता है, और आप इसका नाम बताकर tree के किसी भी बिंदु पर सीधे जा सकते हैं: `omarchy menu summon theme` सीधे theme picker पर जाता है, `omarchy menu toggle system` system मेनू को खोलता है और अगर वो पहले से खुला हो तो उसे फिर से बंद कर देता है, और `omarchy menu close` उसे हटा देता है।

### निदान

sudo prompt के बिना diagnostics प्रिंट करने और `/tmp/omarchy-debug.log` लिखने के लिए `omarchy debug --no-sudo --print` चलाएँ। ज़्यादा जानकारी के लिए [समस्या निवारण](50-troubleshooting.md) देखें।
