# 텍스트 추출 및 받아쓰기

타이핑하지 않고 텍스트를 얻는 두 가지 방법: 화면에 보이는 모든 것에서 뽑아내거나, 말로 입력하는 것이다.

### 텍스트 추출

`Super + Ctrl + Print Screen`을 눌러 텍스트를 추출할 화면 영역을 선택한다. 그러면 오픈 소스 OCR(텍스트 인식) 엔진인 Tesseract가 그 선택 영역을 빠르게 텍스트로 변환해 클립보드에 넣어준다. 그런 다음 `Super + V`를 눌러 붙여넣기만 하면 된다. Omarchy 메뉴의 _Trigger > Capture_에도 있으며, 나머지 [캡처 도구](14-screenshots-recording.md)와 함께 있다.

이미지 푸터에 있는 주소나 웹사이트 헤드라인에 포함된 전화번호를 가져올 때 매우 유용하다.

![선택 영역의 텍스트가 클립보드에 복사됐음을 확인하는 알림](images/text-extraction.webp)

### 받아쓰기

`Right Alt`를 누른 채로 말하면, 손을 떼는 순간 받아쓴 텍스트가 포커스된 입력 영역에 나타난다. 또는 `Alt + Space`를 눌러 받아쓰기를 시작하고 다시 눌러 중단한다.

세 가지 받아쓰기 백엔드(전사를 수행하는 프로그램)가 지원되며, 모든 백엔드에서 같은 단축키가 작동한다. Omarchy 메뉴의 _Setup > Defaults > Dictation_에서 하나를 선택한다. 백엔드를 선택하면 필요할 경우 설치되고 받아쓰기의 기본값이 된다.

| 백엔드 | 작동 방식 | 설정 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 새로 설치하면 기본값이며, 오프라인 모델 다운로드 없이 클라우드 처리를 사용한다 | 자체 설정 창에서 클라우드 처리나 로컬 처리를 선택한다. `omarchy update`로 최신 상태가 유지된다 |
| [Voxtype](https://voxtype.io/) | 내 컴퓨터에서 실행된다. 150MB를 차지하는 기본 영어 모델을 불러온다 | `voxtype setup model`로 모델을 변경하고, 다른 설정은 `~/.config/voxtype/config.toml`에서 변경한다 |
| [Hex](https://anoma.ly/hex/) | 내 컴퓨터에서 실행된다. 설정 중에 음성 모델을 다운로드하고 `hex.service` 사용자 서비스로 실행된다 | 상단 바의 트레이 아이콘에서 창을 열거나 `hex`를 실행해 모델과 다른 설정을 변경한다 |

어느 것이 선택됐는지 보려면 `omarchy default dictation`을 실행한다.

키에 대해 알아둘 점 몇 가지:

- `Right Alt`는 다른 수정자 키와 함께 사용해도 받아쓰기를 시작하므로, Alt가 필요한 단축키에는 `Left Alt`를 사용한다.
- `Right Alt`가 AltGr인 키보드 레이아웃에서는, 전환해서 사용하는 레이아웃이 그런 경우를 포함해, 받아쓰기를 하려면 그 키만 잠시 누르고 있는다. AltGr를 다른 키와 함께 누르면 여전히 해당 문자가 입력된다.
- Superwhisper를 선택하면 자체 홀드 단축키가 비활성화되고 자체 토글이 `Ctrl + Alt + Space`로 설정되어 Omarchy의 녹음 키와 분리된다. Superwhisper에는 자체 녹음 단축키가 최소 하나 필요하며, 취소 단축키는 계속 사용할 수 있다. `~/.config/hypr/`에 Superwhisper 구성을 추가할 필요는 없다.
- `Alt + Space`가 기본값이 되기 전에 받아쓰기를 설정했다면, 누르고 말하기용 `F9`나 받아쓰기 토글용 `Super + Ctrl + X`가 여전히 남아 있을 수 있다. 에이전트 패널도 `Super + Ctrl + X`를 사용한다. 이 키들을 앱과 패널이 쓸 수 있도록, _Setup > Keyboard > Keybindings_에서 기존 받아쓰기 바인딩을 제거한다.

직접 단축키와 스크립트를 만들 때는 `omarchy dictation start`, `omarchy dictation stop`, `omarchy dictation toggle`을 사용한다. 선택한 백엔드가 녹음과 전사를 처리한다.

### 다른 백엔드 추가하기

추가 백엔드는 Omarchy를 변경하지 않고도 통합할 수 있다:

- `PATH`에 `omarchy-dictation-<backend>`라는 이름의 실행 파일을 제공한다. 이 파일은 `start`, `stop`, `toggle`을 받아 즉시 반환하고, 실패 시 0이 아닌 상태 코드를 반환한다. `stop`은 제공자가 유휴 상태이거나 사용할 수 없을 때도 성공해야 한다.
- 설정을 위해 `omarchy-install-dictation-<backend>`를 제공한다; `omarchy default dictation <backend>`가 이를 실행한다. 이 파일은 제공자를 구성하고 설정이 성공한 뒤 `omarchy-dictation-use <backend>`를 호출하는데, 이는 이전 백엔드를 중단하고 선택을 저장한다.
- 백엔드 이름은 소문자, 숫자, 하이픈을 사용한다.
- Omarchy 메뉴 확장을 통해 Defaults 메뉴 항목을 추가해 해당 선택기를 호출한다.
- 선택 사항인 데스크톱 통합은 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`에 둘 수 있다.
