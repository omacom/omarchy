# Omarchy CLI

সাধারণত হটকি আর Omarchy মেনু (`Super + Space`) দিয়েই Omarchy নিয়ন্ত্রণ করা হয়। কিন্তু আপনি `omarchy` CLI দিয়েও এটি নিয়ন্ত্রণ করতে পারেন। কাস্টমাইজেশন বা কনফিগারেশনে কোনো AI এজেন্টকে সঙ্গে নিয়ে কাজ করার সময় এটি বিশেষভাবে কাজে লাগে।

মেনু দিয়ে এবং অন্যান্যভাবে ব্যবহৃত সব অভ্যন্তরীণ টুলিংয়েই CLI-র অ্যাক্সেস আছে। টার্মিনালে `omarchy` চালিয়ে আপনি কী কী পাওয়া যাচ্ছে তার সবই দেখতে পারেন।

এটি দেখতে অনেকটা এরকম:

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

ডায়াগনস্টিকের জন্য, সরাসরি `omarchy-debug --no-sudo --print` চালান। এটি sudo চাওয়া ছাড়াই ডায়াগনস্টিক প্রিন্ট করে এবং `/tmp/omarchy-debug.log` লেখে, প্যাকেজ ইনস্টলের ক্ষেত্রেও, যেখানে `omarchy debug` "Unknown Omarchy command" দিয়ে ব্যর্থ হতে পারে।

আর প্রতিটি গ্রুপে আপনি আরও গভীরে যেতে পারেন:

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

প্রতিটি কমান্ড `--help`-ও নেয়, আপনি পুরো একটি গ্রুপকে জিজ্ঞাসা করুন (`omarchy capture --help`) কিংবা একটি মাত্র কমান্ডকে (`omarchy capture screenshot --help`)।

### টার্মিনাল থেকে মেনু খোলা

Omarchy মেনুটাও স্ক্রিপ্ট করা যায়, যা আপনার নিজের কিবাইন্ডিংয়ের জন্য কাজে লাগে। `omarchy menu` এটিকে রুটে খোলে, আর আপনি নাম ধরে গাছের যেকোনো জায়গায় সরাসরি চলে যেতে পারেন: `omarchy menu summon appearance.theme` সরাসরি থিম পিকারে যায়, `omarchy menu toggle system` সিস্টেম মেনু খোলে এবং ইতিমধ্যে খোলা থাকলে আবার বন্ধ করে দেয়, আর `omarchy menu close` এটিকে সরিয়ে দেয়।
