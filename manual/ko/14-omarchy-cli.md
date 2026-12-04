# Omarchy CLI

Omarchy는 보통 단축키와 Omarchy 메뉴(`Super + Space`)를 통해 제어합니다. 하지만 `omarchy` CLI를 통해서도 제어할 수 있습니다. 이는 AI agent와 함께 맞춤 설정이나 구성을 작업할 때 특히 유용합니다.

CLI는 메뉴를 통해 사용되는 내부 도구는 물론 그 외의 모든 내부 도구에 접근할 수 있습니다. 터미널에서 `omarchy`를 실행하면 사용 가능한 모든 것을 확인할 수 있습니다.

대략 다음과 같은 모습입니다:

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

진단을 위해서는 `omarchy-debug --no-sudo --print`를 직접 실행하세요. sudo를 묻지 않고 진단을 출력하고 `/tmp/omarchy-debug.log`를 쓰는데, 이는 `omarchy debug`가 "Unknown Omarchy command" 오류로 실패할 수 있는 패키지 설치 환경에서도 마찬가지입니다.

그리고 각 그룹을 더 깊이 파고들 수도 있습니다:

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

모든 명령은 `--help`도 받습니다. 그룹 전체(`omarchy capture --help`)에 묻든 단일 명령(`omarchy capture screenshot --help`)에 묻든 마찬가지입니다.

### 터미널에서 메뉴 열기

Omarchy 메뉴도 스크립트로 제어할 수 있어, 직접 만든 키 바인딩에 유용합니다. `omarchy menu`는 루트에서 메뉴를 열고, 이름을 지정하면 트리의 원하는 지점으로 바로 이동할 수 있습니다: `omarchy menu summon appearance.theme`는 테마 선택기로 바로 이동하고, `omarchy menu toggle system`은 시스템 메뉴를 열며 이미 열려 있으면 다시 닫고, `omarchy menu close`는 메뉴를 닫습니다.
