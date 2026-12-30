# 텍스트 추출 & 받아쓰기

타이핑하지 않고 텍스트를 얻는 두 가지 방법: 화면에 있는 모든 것에서 뽑아내거나, 말로 입력하는 것이다.

### 텍스트 추출

`Super + Ctrl + Print Screen`을 눌러 텍스트를 추출할 화면 영역을 선택한다. 그러면 오픈 소스 OCR (텍스트 인식) 엔진인 Tesseract가 그 선택 영역을 빠르게 텍스트로 변환해 클립보드에 넣어준다. 이후에는 `Super + V`를 눌러 붙여넣기만 하면 된다. 이 기능은 Omarchy 메뉴의 _Trigger > Capture_ 아래에도 있으며, 나머지 [캡처 도구](14-screenshots-recording.md)와 함께 있다.

이 기능은 이미지 하단의 주소나 웹사이트 헤드라인에 포함된 전화번호를 가져올 때 매우 유용하다.

![선택 영역의 텍스트가 클립보드에 복사되었음을 확인하는 알림](images/text-extraction.webp)

### 받아쓰기

`Right Alt`를 누른 채로 말하면 받아쓴 텍스트가 포커스된 입력 영역에 나타난다. 또는 `Alt + Space`를 눌러 받아쓰기를 시작하고, 다시 눌러 중지한다.

받아쓰기 백엔드 (전사를 수행하는 프로그램)는 네 가지가 지원되며, 동일한 단축키가 모든 백엔드에서 작동한다. Omarchy 메뉴의 _Setup > Defaults > Dictation_에서 하나를 선택한다. 백엔드를 선택하면 필요할 경우 설치되고 받아쓰기의 기본값으로 설정된다.

| 백엔드 | 작동 방식 | 설정 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 나열된 언어 이외의 모든 언어에서 신규 설치 시 기본값이며, 오프라인 모델 다운로드 없이 클라우드 처리를 사용한다 | 자체 설정 창에서 클라우드 처리 또는 로컬 처리를 선택한다. `omarchy update`로 최신 상태가 유지된다 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 아랍어, 중국어, 네덜란드어, 영어, 프랑스어, 독일어, 그리스어, 이탈리아어, 일본어, 한국어, 폴란드어, 포르투갈어, 스페인어, 베트남어에서 신규 설치 시 기본값이며, 그중 어떤 언어로 말하는지 스스로 알아듣는다. 전적으로 사용자의 컴퓨터에서 실행되며, 계정이나 백그라운드 서비스가 필요 없다. 다운로드 용량은 430MB이며, NPU에서 실행되는 Intel Panther Lake에서는 약 440MB가 추가로 필요하다. "음" 같은 군말과 잘못 시작한 말도 제거한다 | 설정할 것이 없다. 멈추면 한 번에 입력하거나, `omarchy dictation live on`을 사용하면 말하는 대로 입력한다. 듣는 동안에는 음악과 동영상이 일시 정지되고, 상단 바에 마이크 아이콘이 표시되며, 창 하단을 따라 목소리를 따라 움직이는 빛 효과가 나타난다 |
| [Voxtype](https://voxtype.io/) | 사용자의 컴퓨터에서 실행된다. 150MB를 차지하는 기본 영어 모델을 불러온다 | `voxtype setup model`로 모델을 변경하고, 다른 설정은 `~/.config/voxtype/config.toml`에서 변경한다 |
| [Hex](https://anoma.ly/hex/) | 사용자의 컴퓨터에서 실행된다. 설정 중에 음성 모델을 다운로드하고 `hex.service` 사용자 서비스로 실행된다 | 상단 바의 트레이 아이콘에서 창을 열거나 `hex`를 실행해 모델과 다른 설정을 변경한다 |

어느 백엔드가 선택되었는지 확인하려면 `omarchy default dictation`을 실행한다.

키와 관련해 알아둘 몇 가지 사항:

- `Right Alt`는 다른 수정자 키와 함께 사용해도 받아쓰기를 시작하므로, Alt가 필요한 단축키에는 `Left Alt`를 사용한다.
- `Right Alt`가 AltGr인 키보드 레이아웃에서는, 전환해서 사용하는 레이아웃이 그런 경우를 포함해, 받아쓰기를 하려면 그 키만 잠시 누르고 있는다. AltGr를 다른 키와 함께 누르면 여전히 그 문자가 입력된다.
- Superwhisper를 선택하면 자체 길게 누르기 단축키가 비활성화되고 자체 토글이 `Ctrl + Alt + Space`로 설정되어 Omarchy의 녹음 키와 분리된다. Superwhisper는 자체 녹음 단축키가 최소 하나는 필요하며, 취소 단축키는 계속 사용할 수 있다. `~/.config/hypr/`에서 Superwhisper를 설정할 필요는 없다.
- `Alt + Space`가 기본값이 되기 전에 받아쓰기를 설정했다면, 누르고 말하기용 `F9`나 받아쓰기 전환용 `Super + Ctrl + X`가 여전히 남아 있을 수 있다. 에이전트 패널도 `Super + Ctrl + X`를 사용한다. 그 키들을 앱과 패널에서 사용할 수 있도록 비우려면, _Setup > Keyboard > Keybindings_ 아래의 기존 받아쓰기 바인딩을 모두 제거한다.

사용자 단축키와 스크립트에서는 `omarchy dictation start`, `omarchy dictation stop`, `omarchy dictation toggle`을 사용한다. 선택된 백엔드가 녹음과 전사를 처리한다.

### 다른 백엔드 추가하기

추가 백엔드는 Omarchy를 변경하지 않고도 통합할 수 있다:

- `PATH`에 `omarchy-dictation-<backend>`라는 이름의 실행 파일을 제공한다. 이 파일은 `start`, `stop`, `toggle`을 받아 즉시 반환하고, 실패 시 0이 아닌 상태 코드를 반환한다. 제공자가 유휴 상태이거나 사용할 수 없을 때도 `stop`은 성공해야 한다.
- 설정을 위해 `omarchy-install-dictation-<backend>`를 제공하며, `omarchy default dictation <backend>`가 이를 실행한다. 이 파일은 제공자를 구성하고 설정이 성공한 뒤 `omarchy-dictation-use <backend>`를 호출하는데, 이 명령은 이전 백엔드를 중지하고 선택을 저장한다.
- 백엔드 이름에는 소문자, 숫자, 하이픈을 사용한다.
- Omarchy 메뉴 확장을 통해 해당 선택기를 호출하는 Defaults 메뉴 항목을 추가한다.
- 선택적인 데스크톱 통합은 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`에 둘 수 있다.
