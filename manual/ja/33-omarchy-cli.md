# omarchy コマンド

Omarchy は通常、ホットキーと Omarchy メニュー (`Super + Space`) で操作します。でも、それらが行うことはすべて、ターミナルで入力できるコマンドでもあります。それが `omarchy`、Omarchy の CLI (command-line interface) です。これは特に、スクリプトや、独自のホットキー、そしてカスタマイズや設定を AI エージェントに手伝ってもらうときに役立ちます。

利用できるものをすべて見るには、ターミナルで `omarchy` を実行します。

見た目はこんな感じです:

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

そして、すべてのグループをさらに深く掘り下げられます:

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

実際の出力には、各コマンドが受け取るオプションも一覧表示されます。

すべてのコマンドは `--help` も受け付けます。グループ全体 (`omarchy capture --help`) でも、単一のコマンド (`omarchy capture screenshot --help`) でも同じです。

### ターミナルからメニューを開く

Omarchy メニューもスクリプト化できるので、独自のホットキーに便利です。`omarchy menu` はルートでメニューを開きます。名前を指定すれば、ツリー内の任意の場所へ直接ジャンプできます。`omarchy menu summon theme` はテーマピッカーへまっすぐ移動し、`omarchy menu toggle system` はシステムメニューを開き、すでに開いている場合は閉じます。そして `omarchy menu close` はメニューを閉じます。

### 診断

`omarchy debug --no-sudo --print` を実行すると、sudo プロンプトなしで診断情報を出力し、`/tmp/omarchy-debug.log` に書き込みます。詳細は[トラブルシューティング](50-troubleshooting.md)を参照してください。
