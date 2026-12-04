# Omarchy CLI

Omarchy को आमतौर पर hotkeys और Omarchy menu (`Super + Space`) के ज़रिए नियंत्रित किया जाता है। लेकिन आप इसे `omarchy` CLI के ज़रिए भी नियंत्रित कर सकते हैं। यह खास तौर पर तब मददगार होता है जब आप किसी AI agent से customization या configuration पर अपने साथ काम करवा रहे हों।

CLI के पास वह सारी आंतरिक tooling उपलब्ध है जिसका इस्तेमाल menu के ज़रिए और अन्य तरीकों से भी किया जाता है। Terminal में `omarchy` चलाकर आप देख सकते हैं कि क्या-क्या उपलब्ध है।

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

निदान के लिए, सीधे `omarchy-debug --no-sudo --print` चलाएँ। यह sudo के लिए पूछे बिना निदान print करता है और `/tmp/omarchy-debug.log` लिखता है, उन package installs पर भी जहाँ `omarchy debug` "Unknown Omarchy command" के साथ विफल हो सकता है।

और आप हर group में और गहराई तक भी जा सकते हैं:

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

हर command `--help` भी लेता है, चाहे आप किसी पूरे group से पूछें (`omarchy capture --help`) या किसी एक command से (`omarchy capture screenshot --help`)।

### Terminal से menu खोलना

Omarchy menu भी scriptable है, जो आपकी अपनी keybindings के लिए काम का है। `omarchy menu` इसे root पर खोलता है, और आप इसका नाम बताकर सीधे tree के किसी भी बिंदु पर जा सकते हैं: `omarchy menu summon appearance.theme` सीधे theme picker पर जाता है, `omarchy menu toggle system` system menu खोलता है और अगर वह पहले से खुला हो तो उसे फिर से बंद कर देता है, और `omarchy menu close` उसे हटा देता है।
