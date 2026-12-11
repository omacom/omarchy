# omarchy कमांड

Omarchy को आमतौर पर hotkeys और Omarchy menu (`Super + Space`) के ज़रिए नियंत्रित किया जाता है। लेकिन वे जो कुछ भी करते हैं, वह सब एक कमांड भी है जिसे आप terminal में type कर सकते हैं: `omarchy`, Omarchy का CLI (command-line interface)। यह scripts, आपके अपने hotkeys, और तब खास तौर पर मददगार है जब आप किसी AI agent से customization या configuration पर अपने साथ काम करवा रहे हों।

terminal में `omarchy` चलाकर आप उपलब्ध हर चीज़ देख सकते हैं।

यह कुछ इस तरह दिखता है:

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

और आप हर group में और गहराई तक जा सकते हैं:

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

हर कमांड `--help` भी लेता है, चाहे आप किसी पूरे group से पूछें (`omarchy capture --help`) या किसी एक कमांड से (`omarchy capture screenshot --help`)।

### terminal से menu खोलना

Omarchy menu भी scriptable है, जो आपके अपने hotkeys के लिए उपयोगी है। `omarchy menu` इसे root पर खोलता है, और आप इसका नाम बताकर सीधे tree के किसी भी बिंदु पर जा सकते हैं: `omarchy menu summon appearance.theme` सीधे theme picker पर जाता है, `omarchy menu toggle system` system menu खोलता है और अगर वह पहले से खुला हो तो उसे फिर से बंद कर देता है, और `omarchy menu close` इसे हटा देता है।

### निदान

sudo prompt के बिना diagnostics print करने और `/tmp/omarchy-debug.log` लिखने के लिए `omarchy debug --no-sudo --print` चलाएँ। अधिक जानकारी के लिए [समस्या निवारण](50-troubleshooting.md) देखें।
