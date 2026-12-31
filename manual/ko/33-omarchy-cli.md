# omarchy 명령어

Omarchy는 보통 단축키와 Omarchy 메뉴(`Super + Space`)로 제어합니다. 하지만 이들이 하는 모든 작업은 터미널에 입력할 수 있는 명령어이기도 합니다. 바로 Omarchy의 CLI(명령줄 인터페이스)인 `omarchy`입니다. 이는 스크립트, 나만의 단축키, 그리고 AI 에이전트와 함께 맞춤 설정이나 구성을 작업할 때 특히 유용합니다.

터미널에서 `omarchy`를 실행하면 사용 가능한 모든 항목을 볼 수 있습니다.

대략 다음과 같이 보입니다:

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

그리고 각 그룹을 더 깊이 살펴볼 수 있습니다:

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

실제 출력에는 각 명령어가 받는 옵션도 함께 표시됩니다.

모든 명령어 역시 `--help`를 받습니다. 전체 그룹(`omarchy capture --help`)에 대해 물어보든 단일 명령어(`omarchy capture screenshot --help`)에 대해 물어보든 마찬가지입니다.

### 터미널에서 메뉴 열기

Omarchy 메뉴도 스크립트로 제어할 수 있어 나만의 단축키에 활용하기 편리합니다. `omarchy menu`는 메뉴를 루트에서 열고, 이름을 지정하면 트리의 어느 지점으로든 바로 이동할 수 있습니다. `omarchy menu summon theme`는 테마 선택기로 바로 이동하고, `omarchy menu toggle system`은 시스템 메뉴를 열며 이미 열려 있으면 다시 닫고, `omarchy menu close`는 메뉴를 닫습니다.

### 진단

진단을 출력하고 sudo 프롬프트 없이 `/tmp/omarchy-debug.log`에 쓰려면 `omarchy debug --no-sudo --print`를 실행하세요. 자세한 내용은 [문제 해결](50-troubleshooting.md)을 참조하세요.
