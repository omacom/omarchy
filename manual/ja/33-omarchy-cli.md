# omarchy コマンド

Omarchy は通常、ホットキーと Omarchy メニュー（`Super + Space`）で操作します。しかし、それらで行えることはすべて、ターミナルで入力できるコマンドでもあります：`omarchy`、Omarchy の CLI (command-line interface) です。これは特に、スクリプト用、自分専用のホットキー用、そして AI エージェントにカスタマイズや設定を手伝ってもらうときに役立ちます。

ターミナルで `omarchy` を実行すれば、利用できるものすべてが表示されます。

大体こんな感じです：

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

そして、すべてのグループについてさらに詳しく見られます：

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

実際の出力には、各コマンドが受け付けるオプションも一覧表示されます。

すべてのコマンドは `--help` も受け付けます。グループ全体を指定する場合（`omarchy capture --help`）でも、個別のコマンドを指定する場合（`omarchy capture screenshot --help`）でも使えます。

### ターミナルからメニューを開く

Omarchy メニューはスクリプトからも操作でき、自分専用のホットキーに便利です。`omarchy menu` はルートで開きます。名前を指定すれば、ツリー内の任意の場所に直接移動できます：`omarchy menu summon appearance.theme` はテーマピッカーに直接移動し、`omarchy menu toggle system` はシステムメニューを開き、すでに開いている場合は閉じます。そして `omarchy menu close` で片付けられます。

### 診断

`omarchy debug --no-sudo --print` を実行すると、sudo プロンプトなしで診断情報を表示し、`/tmp/omarchy-debug.log` に書き込みます。詳しくは [トラブルシューティング](50-troubleshooting.md) を参照してください。
