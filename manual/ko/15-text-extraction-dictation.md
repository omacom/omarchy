# 텍스트 추출 & 음성 받아쓰기

타이핑하지 않고 텍스트를 얻는 두 가지 방법: 화면에 보이는 모든 것에서 텍스트를 뽑아내거나, 말로 입력하는 것이다.

### 텍스트 추출

`Super + Ctrl + Print Screen`을 눌러 텍스트를 추출할 화면 영역을 선택하세요. 그러면 오픈 소스 OCR(텍스트 인식) 엔진인 Tesseract가 그 선택 영역을 빠르게 텍스트로 변환해 클립보드에 넣습니다. 그런 다음 `Super + V`를 누르면 붙여넣을 수 있습니다. 이 기능은 Omarchy 메뉴의 _Trigger > Capture_ 아래에도 있으며, 나머지 [캡처 도구](14-screenshots-recording.md)와 함께 있습니다.

이미지 하단에 있는 주소나 웹사이트 헤드라인에 포함된 전화번호를 가져올 때 매우 유용합니다.

![선택한 영역의 텍스트가 클립보드에 복사되었음을 확인하는 알림](images/text-extraction.webp)

### 음성 받아쓰기

`Right Alt`를 누른 채 말하면 받아쓴 텍스트가 포커스된 입력 영역에 나타납니다. 또는 `Alt + Space`를 눌러 받아쓰기를 시작하고 다시 눌러 중지합니다.

네 가지 받아쓰기 백엔드(전사를 담당하는 프로그램)가 지원되며, 모든 백엔드에서 같은 단축키가 작동합니다. Omarchy 메뉴의 _Setup > Dictation > Engine_에서 하나를 선택하세요. 백엔드를 선택하면 필요할 경우 설치하고 받아쓰기의 기본값으로 설정합니다.

| 백엔드 | 작동 방식 | 설정 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 다른 모든 언어에서는 새로 설치했을 때의 기본값이며, 오프라인 모델을 다운로드하지 않고 클라우드 처리를 사용합니다 | 자체 설정 창에서 클라우드 처리나 로컬 처리를 선택합니다. `omarchy update`로 최신 상태로 유지됩니다 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 아랍어, 중국어, 네덜란드어, 영어, 프랑스어, 독일어, 그리스어, 이탈리아어, 일본어, 한국어, 폴란드어, 포르투갈어, 스페인어, 베트남어로 새로 설치했을 때의 기본값이며, 이 중 어떤 언어로 말하는지 스스로 듣고 구분합니다. 계정이나 백그라운드 서비스 없이 전적으로 사용자의 컴퓨터에서 실행됩니다. 430MB 다운로드에 더해, NPU에서 실행되는 Intel Panther Lake에서는 약 440MB가 더 필요합니다. "음" 같은 망설임과 잘못 시작한 말도 제거합니다 | 설정할 것이 없습니다. 중지하면 한 번에 모두 입력하거나, _Setup > Dictation > Live_를 사용하면 말하는 대로 입력합니다. 받아쓰는 창의 이름은 정확하게 나옵니다. 말하는 동안 창을 읽지만 아무것도 저장하거나 전송하지는 않기 때문입니다. 잘못 인식하는 다른 이름과 용어는 _Setup > Dictation > Words_ 아래에 한 줄에 하나씩 나열하세요. 듣는 동안에는 음악과 동영상이 일시 중지되고, 상단 바에 마이크 아이콘이 표시되며, 창 하단을 따라 목소리를 따라 빛이 움직입니다 |
| [Voxtype](https://voxtype.io/) | 사용자의 컴퓨터에서 실행됩니다. 150MB를 차지하는 기본 영어 모델을 로드합니다 | `voxtype setup model`로 모델을 변경하고, 그 밖의 설정은 `~/.config/voxtype/config.toml`에서 변경합니다 |
| [Hex](https://anoma.ly/hex/) | 사용자의 컴퓨터에서 실행됩니다. 설정 중에 음성 모델을 다운로드하고 `hex.service` 사용자 서비스로 실행됩니다 | 상단 바의 트레이 아이콘에서 창을 열거나 `hex`를 실행해 모델과 그 밖의 설정을 변경합니다 |

어떤 백엔드가 선택되어 있는지 보려면 `omarchy default dictation`을 실행하세요.

키에 대해 알아둘 몇 가지 사항:

- `Right Alt`는 다른 수식 키와 함께 사용할 때도 받아쓰기를 시작하므로, Alt가 필요한 단축키에는 `Left Alt`를 사용하세요.
- `Right Alt`가 AltGr인 키보드 레이아웃에서는, 전환해서 사용하는 레이아웃이 그런 경우를 포함해, 받아쓰기를 하려면 잠시 단독으로 누르고 계세요. AltGr를 다른 키와 함께 누르면 여전히 해당 문자가 입력됩니다.
- Superwhisper를 선택하면 자체 길게 누르기 단축키가 비활성화되고 자체 토글이 `Ctrl + Alt + Space`로 설정되어 Omarchy의 녹음 키와 분리된 상태로 유지됩니다. Superwhisper는 자체 녹음 단축키가 최소 하나는 필요하며, 취소 단축키는 계속 사용할 수 있습니다. `~/.config/hypr/`에는 Superwhisper 구성이 필요 없습니다.
- `Alt + Space`가 기본값이 되기 전에 받아쓰기를 설정했다면, 누르고 말하기용 `F9`나 받아쓰기 토글용 `Super + Ctrl + X`가 여전히 있을 수 있습니다. 에이전트 패널도 `Super + Ctrl + X`를 사용합니다. 앱과 패널을 위해 이 키들을 비우려면 _Setup > Keyboard > Keybindings_ 아래의 기존 받아쓰기 바인딩을 제거하세요.

자신만의 단축키와 스크립트에는 `omarchy dictation start`, `omarchy dictation stop`, `omarchy dictation toggle`을 사용하세요. 선택한 백엔드가 녹음과 전사를 처리합니다.

### 다른 백엔드 추가

추가 백엔드는 Omarchy를 변경하지 않고도 통합할 수 있습니다:

- `start`, `stop`, `toggle`을 허용하고 즉시 반환하며 실패 시 0이 아닌 상태를 반환하는 `omarchy-dictation-<backend>`라는 이름의 실행 파일을 `PATH`에 제공하세요. 공급자가 유휴 상태이거나 사용할 수 없을 때 `stop`은 성공해야 합니다.
- 설정을 위해 `omarchy-install-dictation-<backend>`를 제공하세요. `omarchy default dictation <backend>`가 이를 실행합니다. 이는 공급자를 구성하고 설정이 성공한 뒤 `omarchy-dictation-use <backend>`를 호출하는데, 이 명령은 이전 백엔드를 중지하고 선택을 저장합니다.
- 백엔드 이름은 소문자, 숫자, 하이픈을 사용합니다.
- Omarchy 메뉴 확장을 통해 `setup.dictation.engine` 아래에 해당 선택기를 호출하는 메뉴 항목을 추가하세요.
- 선택적 데스크톱 통합은 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`에 둘 수 있습니다.
