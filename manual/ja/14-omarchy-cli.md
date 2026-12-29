# Omarchy CLI

Omarchy は通常、ホットキーと Omarchy メニュー（`Super + Space`）で操作する。だが、`omarchy` CLI から操作することもできる。AI エージェントにカスタマイズや設定を手伝ってもらうときにとくに便利だ。

CLI は、メニュー経由でもそれ以外でも使われる内部ツールすべてにアクセスできる。利用可能なものはすべて、ターミナルで `omarchy` を実行すれば確認できる。

こんな感じだ：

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

診断には、`omarchy-debug --no-sudo --print` を直接実行すること。sudo のプロンプトを表示せずに診断情報を出力し、`/tmp/omarchy-debug.log` に書き込む。`omarchy debug` が "Unknown Omarchy command" で失敗することがあるパッケージインストール時でも使える。

そして、すべてのグループをさらに深く掘り下げることができる：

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

すべてのコマンドで `--help` も使える。グループ全体（`omarchy capture --help`）でも、単一のコマンド（`omarchy capture screenshot --help`）でも同じだ。

### ターミナルからメニューを開く

Omarchy メニューはスクリプトからも操作でき、独自のキーバインドに便利だ。`omarchy menu` はルートでメニューを開き、名前を指定すればツリー内の任意の場所に直接ジャンプできる：`omarchy menu summon appearance.theme` はテーマピッカーに直行し、`omarchy menu toggle system` はシステムメニューを開き、すでに開いている場合は閉じ、`omarchy menu close` はメニューを閉じる。
