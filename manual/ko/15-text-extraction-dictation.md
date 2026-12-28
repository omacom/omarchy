# 텍스트 추출 및 받아쓰기

타이핑하지 않고 텍스트를 얻는 두 가지 방법이 있습니다. 화면에 있는 어떤 것에서든 텍스트를 뽑아내거나, 말로 입력하는 것입니다.

### 텍스트 추출

`Super + Ctrl + Print Screen`을 눌러 텍스트를 추출할 화면 영역을 선택하세요. 오픈 소스 OCR(텍스트 인식) 엔진인 Tesseract가 그 선택 영역을 빠르게 텍스트로 변환해 클립보드에 넣어줍니다. 그런 다음 `Super + V`를 누르면 붙여넣을 수 있습니다. 이 기능은 Omarchy 메뉴의 _Trigger > Capture_ 아래에도 있으며, 나머지 [캡처 도구](14-screenshots-recording.md)와 함께 있습니다.

이 기능은 이미지 하단의 주소나 웹사이트 헤드라인에 포함된 전화번호를 가져올 때 매우 유용합니다.

![선택 영역의 텍스트가 클립보드에 복사되었음을 확인하는 알림](images/text-extraction.webp)

### 받아쓰기

`Right Alt`를 누른 채로 말하면, 키를 놓을 때 받아쓴 텍스트가 포커스된 입력 영역에 나타납니다. 또는 `Alt + Space`를 눌러 받아쓰기를 시작하고, 다시 눌러 중지할 수도 있습니다.

네 가지 받아쓰기 백엔드(전사를 수행하는 프로그램)가 지원되며, 동일한 단축키가 모든 백엔드에서 작동합니다. Omarchy 메뉴의 _Setup > Defaults > Dictation_에서 하나를 선택하세요. 백엔드를 선택하면 필요할 경우 설치되고 받아쓰기의 기본값으로 설정됩니다.

| 백엔드 | 작동 방식 | 설정 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 새로 설치했을 때의 기본값으로, 오프라인 모델 다운로드 없이 클라우드 처리를 사용합니다 | 클라우드 처리 또는 로컬 처리를 선택할 수 있는 자체 설정 창이 있습니다. `omarchy update`를 통해 최신 상태로 유지됩니다 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 계정이나 백그라운드 서비스 없이 전적으로 사용자의 기기에서 실행됩니다. 420MB를 다운로드합니다. 영어에서만 "음"과 같은 말더듬도 제거합니다 | 설정할 것이 없습니다. 듣고 있는 동안 상단 바에 마이크 아이콘이 표시됩니다 |
| [Voxtype](https://voxtype.io/) | 사용자의 기기에서 실행됩니다. 150MB를 차지하는 기본 영어 모델을 로드합니다 | `voxtype setup model`로 모델을 변경하고, `~/.config/voxtype/config.toml`에서 다른 설정을 변경합니다 |
| [Hex](https://anoma.ly/hex/) | 사용자의 기기에서 실행됩니다. 설정 중에 음성 모델을 다운로드하고 `hex.service` 사용자 서비스로 실행됩니다 | 상단 바의 트레이 아이콘에서 창을 열거나 `hex`를 실행해 모델과 다른 설정을 변경합니다 |

`omarchy default dictation`을 실행하면 어떤 백엔드가 선택되어 있는지 확인할 수 있습니다.

키에 대해 알아둘 사항이 몇 가지 있습니다:

- `Right Alt`는 다른 수정자 키와 함께 사용할 때도 받아쓰기를 시작하므로, Alt가 필요한 단축키에는 `Left Alt`를 사용하세요.
- `Right Alt`가 AltGr인 키보드 레이아웃에서는, 전환해서 사용하는 레이아웃이 그런 경우를 포함해, 받아쓰기를 하려면 키를 단독으로 잠시 누르고 있어야 합니다. AltGr을 다른 키와 함께 누르면 여전히 해당 문자가 입력됩니다.
- Superwhisper를 선택하면 Superwhisper 자체의 홀드 단축키가 비활성화되고 자체 토글 단축키가 `Ctrl + Alt + Space`로 설정되어, Omarchy의 녹음 키와 분리된 상태로 유지됩니다. Superwhisper에는 자체 녹음 단축키가 최소 하나는 필요하며, 취소 단축키는 계속 사용할 수 있습니다. `~/.config/hypr/`에서 Superwhisper를 구성할 필요는 없습니다.
- `Alt + Space`가 기본값이 되기 전에 받아쓰기를 설정했다면, 푸시 투 토크용 `F9`나 받아쓰기 토글용 `Super + Ctrl + X`가 여전히 남아 있을 수 있습니다. 에이전트 패널도 `Super + Ctrl + X`를 사용합니다. 앱과 패널에서 이 키들을 사용할 수 있도록, _Setup > Keyboard > Keybindings_ 아래의 기존 받아쓰기 바인딩을 제거하세요.

자신만의 단축키와 스크립트에서는 `omarchy dictation start`, `omarchy dictation stop`, `omarchy dictation toggle`을 사용하세요. 선택된 백엔드가 녹음과 전사를 처리합니다.

### 다른 백엔드 추가

Omarchy를 변경하지 않고도 추가 백엔드를 통합할 수 있습니다:

- `PATH`에 `omarchy-dictation-<backend>`라는 이름의 실행 파일을 제공하고, 이 파일이 `start`, `stop`, `toggle`을 받아 즉시 반환하며, 실패 시 0이 아닌 상태 코드를 반환하도록 하세요. 공급자가 유휴 상태이거나 사용할 수 없을 때도 `stop`은 성공해야 합니다.
- 설정을 위해 `omarchy-install-dictation-<backend>`를 제공하세요. `omarchy default dictation <backend>`가 이를 실행합니다. 이 파일은 공급자를 구성하고 설정이 성공한 뒤 `omarchy-dictation-use <backend>`를 호출하는데, 이 명령은 이전 백엔드를 중지하고 선택 사항을 저장합니다.
- 백엔드 이름에는 소문자, 숫자, 하이픈을 사용합니다.
- 해당 선택기를 호출하는 Defaults 메뉴 항목을 Omarchy 메뉴 확장을 통해 추가하세요.
- 선택 사항인 데스크톱 통합은 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`에 둘 수 있습니다.
