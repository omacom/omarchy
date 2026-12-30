# 텍스트 추출 및 받아쓰기

타이핑하지 않고 텍스트를 얻는 방법은 두 가지입니다: 화면에 표시된 무엇에서든 텍스트를 뽑아내거나, 말로 입력하는 것입니다.

### 텍스트 추출

`Super + Ctrl + Print Screen`을 눌러 텍스트를 추출할 화면 영역을 선택하세요. 오픈 소스 OCR(텍스트 인식) 엔진인 Tesseract가 선택한 영역을 빠르게 텍스트로 변환해 클립보드에 넣습니다. 그런 다음 `Super + V`만 누르면 붙여넣을 수 있습니다. 이 기능은 Omarchy 메뉴의 _Trigger > Capture_ 아래에도 있으며, 나머지 [캡처 도구](14-screenshots-recording.md)와 함께 있습니다.

이미지 하단에 있는 주소를 가져오거나 웹사이트 헤드라인에 포함된 전화번호를 가져올 때 매우 유용합니다.

![선택 영역의 텍스트가 클립보드에 복사되었음을 확인하는 알림](images/text-extraction.webp)

### 받아쓰기

`Right Alt`를 누른 채 말하면 받아쓴 텍스트가 포커스된 입력 영역에 나타납니다. 또는 `Alt + Space`를 눌러 받아쓰기를 시작하고, 다시 눌러 중지합니다.

네 가지 받아쓰기 백엔드(전사를 수행하는 프로그램)가 지원되며, 모든 백엔드에서 동일한 단축키가 작동합니다. Omarchy 메뉴의 _Setup > Defaults > Dictation_에서 하나를 선택하세요. 백엔드를 선택하면 필요할 경우 설치되고 받아쓰기의 기본값으로 설정됩니다.

| 백엔드 | 작동 방식 | 설정 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 다른 모든 언어에서 신규 설치 시 기본값이며, 오프라인 모델 다운로드 없이 클라우드 처리를 사용합니다 | 자체 설정 창에서 클라우드 처리 또는 로컬 처리를 선택합니다. `omarchy update`로 최신 상태로 유지됩니다 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 아랍어, 중국어, 네덜란드어, 영어, 프랑스어, 독일어, 그리스어, 이탈리아어, 일본어, 한국어, 폴란드어, 포르투갈어, 스페인어, 베트남어에서 신규 설치 시 기본값이며, 사용자가 말하는 언어가 그 중 어떤 언어인지 스스로 알아듣습니다. 계정이나 백그라운드 서비스 없이 전적으로 사용자의 컴퓨터에서 실행됩니다. 다운로드 용량은 430MB이며, NPU에서 실행되는 Intel Panther Lake에서는 약 440MB가 추가로 필요합니다. "음" 같은 군말과 잘못 시작한 말도 제거합니다 | 설정할 것이 없습니다. 말하는 도중 멈출 때마다 입력합니다. 듣고 있는 동안에는 음악과 동영상이 일시 중지되고, 상단 바에 마이크 아이콘이 표시되며, 창 하단을 따라 목소리를 쫓는 글로우가 나타납니다 |
| [Voxtype](https://voxtype.io/) | 사용자의 컴퓨터에서 실행됩니다. 150MB를 차지하는 기본 영어 모델을 로드합니다 | `voxtype setup model`로 모델을 변경하고, `~/.config/voxtype/config.toml`에서 다른 설정을 변경합니다 |
| [Hex](https://anoma.ly/hex/) | 사용자의 컴퓨터에서 실행됩니다. 설치 과정에서 음성 모델을 다운로드하고 `hex.service` 사용자 서비스로 실행됩니다 | 상단 바의 트레이 아이콘에서 창을 열거나 `hex`를 실행해 모델과 다른 설정을 변경합니다 |

어떤 백엔드가 선택되었는지 확인하려면 `omarchy default dictation`을 실행하세요.

키에 대해 알아둘 점이 몇 가지 있습니다:

- `Right Alt`는 다른 수정자 키와 함께 사용할 때도 받아쓰기를 시작하므로, Alt가 필요한 단축키에는 `Left Alt`를 사용하세요.
- 키보드 레이아웃에서 `Right Alt`가 AltGr인 경우(전환해 사용하는 레이아웃이 그런 경우 포함)에는, 받아쓰려면 잠시 그 키만 누르고 있어야 합니다. AltGr를 다른 키와 함께 누르면 여전히 해당 문자가 입력됩니다.
- Superwhisper를 선택하면 자체 길게 누르기 단축키가 비활성화되고 자체 토글 단축키가 `Ctrl + Alt + Space`로 설정되어 Omarchy의 녹음 키와 분리됩니다. Superwhisper에는 자체 녹음 단축키가 최소 하나 필요하며, 취소 단축키는 계속 사용할 수 있습니다. `~/.config/hypr/`에 Superwhisper를 구성할 필요는 없습니다.
- `Alt + Space`가 기본값이 되기 전에 받아쓰기를 설정했다면, 눌러서 말하기용 `F9` 또는 받아쓰기 토글용 `Super + Ctrl + X`가 여전히 남아 있을 수 있습니다. 에이전트 패널도 `Super + Ctrl + X`를 사용합니다. 앱과 패널에서 이 키들을 사용할 수 있도록 하려면 _Setup > Keyboard > Keybindings_ 아래의 기존 받아쓰기 바인딩을 모두 제거하세요.

자체 단축키와 스크립트에서는 `omarchy dictation start`, `omarchy dictation stop`, `omarchy dictation toggle`을 사용하세요. 선택한 백엔드가 녹음과 전사를 처리합니다.

### 다른 백엔드 추가하기

Omarchy를 변경하지 않고도 추가 백엔드를 통합할 수 있습니다:

- `PATH`에 `omarchy-dictation-<backend>`라는 이름의 실행 파일을 제공하세요. 이 파일은 `start`, `stop`, `toggle`을 받아들이고 즉시 반환하며, 실패 시 0이 아닌 상태 코드를 반환합니다. 제공자가 유휴 상태이거나 사용할 수 없을 때도 `stop`은 성공해야 합니다.
- 설치용으로 `omarchy-install-dictation-<backend>`를 제공하세요. `omarchy default dictation <backend>`가 이를 실행합니다. 이 파일은 제공자를 구성하고, 설치가 성공한 뒤 `omarchy-dictation-use <backend>`를 호출합니다. 그러면 이전 백엔드가 중지되고 선택이 저장됩니다.
- 백엔드 이름에는 소문자, 숫자, 하이픈을 사용합니다.
- Omarchy 메뉴 확장을 통해 Defaults 메뉴 항목을 추가해 해당 선택기를 호출하세요.
- 선택적인 데스크톱 통합은 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`에 둘 수 있습니다.
