# Omarchy কমান্ড

Omarchy সাধারণত হটকি এবং Omarchy মেনু (`Super + Space`) দিয়ে নিয়ন্ত্রণ করা হয়। কিন্তু এগুলো যা যা করে, তার প্রতিটিই এমন একটি কমান্ড যা আপনি টার্মিনালে লিখতে পারেন: `omarchy`, Omarchy-এর CLI (command-line interface)। এটি বিশেষভাবে কাজে লাগে স্ক্রিপ্টের জন্য, আপনার নিজের হটকির জন্য, এবং যখন আপনি কাস্টমাইজেশন বা কনফিগারেশনে আপনার সঙ্গে কাজ করার জন্য একটি AI এজেন্টকে কাজে লাগান।

টার্মিনালে `omarchy` চালিয়ে আপনি উপলব্ধ সবকিছু দেখতে পারেন।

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

আর প্রতিটি গ্রুপে আপনি আরও গভীরে যেতে পারেন:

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

আসল আউটপুটে প্রতিটি কমান্ড কোন কোন অপশন নেয়, সেগুলোর তালিকাও থাকে।

প্রতিটি কমান্ড `--help`-ও নেয়, আপনি পুরো একটি গ্রুপের জন্য চান (`omarchy capture --help`) কিংবা একটি মাত্র কমান্ডের জন্য চান (`omarchy capture screenshot --help`), দুটোই চলে।

### টার্মিনাল থেকে মেনু খোলা

Omarchy মেনুটিও স্ক্রিপ্ট করা যায়, যা আপনার নিজের হটকির জন্য সুবিধাজনক। `omarchy menu` এটিকে রুটে খোলে, আর নাম ধরে বললেই আপনি ট্রির যেকোনো জায়গায় সরাসরি চলে যেতে পারেন: `omarchy menu summon appearance.theme` সরাসরি থিম পিকারে নিয়ে যায়, `omarchy menu toggle system` সিস্টেম মেনু খোলে এবং ইতিমধ্যে খোলা থাকলে আবার বন্ধ করে দেয়, আর `omarchy menu close` এটিকে সরিয়ে ফেলে।

### ডায়াগনস্টিকস

`omarchy debug --no-sudo --print` চালালে sudo প্রম্পট ছাড়াই ডায়াগনস্টিকস প্রিন্ট হবে এবং `/tmp/omarchy-debug.log`-এ লেখা হবে। আরও জানতে [সমস্যা সমাধান](50-troubleshooting.md) দেখুন।
