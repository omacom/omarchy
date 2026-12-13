# omarchy Komutu

Omarchy genellikle kısayol tuşları ve Omarchy menüsü (`Super + Space`) üzerinden kontrol edilir. Ama bunların yaptığı her şey aynı zamanda terminalde yazabileceğiniz bir komuttur: `omarchy`, Omarchy'nin CLI'sı (command-line interface). Bu özellikle script'ler için, kendi kısayol tuşlarınız için ve bir AI agent ile birlikte özelleştirme veya yapılandırma üzerinde çalışırken faydalıdır.

Terminalde `omarchy` çalıştırarak mevcut olan her şeyi görebilirsiniz.

Görünümü şöyle bir şeydir:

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

Ve her grubun daha derinine de inebilirsiniz:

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

Gerçek çıktı, her komutun aldığı seçenekleri de listeler.

Her komut `--help` de kabul eder; ister bütün bir grubu (`omarchy capture --help`) ister tek bir komutu (`omarchy capture screenshot --help`) sorun.

### Menüyü terminalden açma

Omarchy menüsü de script'lenebilir; bu da kendi kısayol tuşlarınız için kullanışlıdır. `omarchy menu` onu kökte açar ve adını vererek ağacın herhangi bir noktasına doğrudan atlayabilirsiniz: `omarchy menu summon appearance.theme` doğrudan tema seçiciye gider, `omarchy menu toggle system` sistem menüsünü açar ve zaten açıksa tekrar kapatır, `omarchy menu close` ise onu kaldırır.

### Tanılama

Tanılamayı yazdırmak ve sudo istemi olmadan `/tmp/omarchy-debug.log` dosyasını yazmak için `omarchy debug --no-sudo --print` çalıştırın. Daha fazlası için bkz. [sorun giderme](50-troubleshooting.md).
