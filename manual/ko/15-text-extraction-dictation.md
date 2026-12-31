# 텍스트 추출 및 받아쓰기

타이핑하지 않고 텍스트를 얻는 두 가지 방법: 화면에 있는 무엇에서든 뽑아내거나, 말로 입력하는 것이다.

### 텍스트 추출

`Super + Ctrl + Print Screen`을 눌러 화면에서 텍스트를 추출할 영역을 선택하라. 오픈 소스 OCR(문자 인식) 엔진인 Tesseract가 그 선택 영역을 빠르게 텍스트로 변환해 클립보드에 넣어준다. 그런 다음 `Super + V`만 누르면 붙여넣을 수 있다. Omarchy 메뉴의 _Trigger > Capture_ 아래에서도 다른 [캡처 도구](14-screenshots-recording.md)와 함께 찾을 수 있다.

이미지 하단에 적힌 주소나 웹사이트 헤드라인에 박혀 있는 전화번호를 가져올 때 아주 유용하다.

![선택한 영역의 텍스트가 클립보드에 복사되었음을 알려주는 알림](images/text-extraction.webp)

### 받아쓰기

`Right Alt`를 누른 채 말하면 받아쓴 텍스트가 포커스된 입력 영역에 나타난다. 또는 `Alt + Space`를 눌러 받아쓰기를 시작하고, 다시 눌러 중지할 수도 있다.

두 가지 받아쓰기 백엔드(전사를 수행하는 프로그램)가 지원되며, 같은 단축키가 둘 다에서 작동한다. Omarchy 메뉴의 _Setup > Dictation > Engine_에서 하나를 선택하라. 백엔드를 선택하면 필요할 경우 설치하고 받아쓰기의 기본값으로 설정한다.

| 백엔드 | 작동 방식 | 설정 |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | 다른 모든 언어에서는 새로 설치할 때 기본값이며, `Alt + Space`를 처음 누르면 설치된다(65MB 다운로드). 오프라인 모델 다운로드 없이 클라우드 처리를 사용한다 | 자체 설정 창에서 클라우드 처리와 로컬 처리 중 선택한다. `omarchy update`로 최신 상태가 유지된다 |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | 아랍어, 중국어, 네덜란드어, 영어, 프랑스어, 독일어, 그리스어, 이탈리아어, 일본어, 한국어, 폴란드어, 포르투갈어, 스페인어, 베트남어에서는 새로 설치할 때 기본값이며, 당신이 그중 어느 언어로 말하는지도 스스로 알아듣는다. 전적으로 당신의 컴퓨터에서 실행되며, 계정이나 백그라운드 서비스가 필요 없다. 다운로드 용량은 430MB이며, Intel Panther Lake에서는 NPU에서 실행되는데 약 440MB가 추가로 든다. "음" 같은 군말과 잘못 시작한 말도 제거한다 | 설정할 것이 없다. 중지하면 한 번에 모두 입력하거나, _Setup > Dictation > Live_를 사용하면 말하는 대로 입력한다. 받아쓰는 창의 이름이 올바르게 나오는 이유는 말하는 동안 그 창을 읽되, 아무것도 저장하거나 보내지 않기 때문이다. 틀리게 인식하는 다른 이름과 용어는 _Setup > Dictation > Words_ 아래에 한 줄에 하나씩 적어라. 듣고 있는 동안에는 음악과 동영상이 일시 정지되고, 상단 바에 마이크 아이콘이 표시되며, 창 하단을 따라 당신의 목소리를 따라 빛이 흐른다 |

어느 것이 선택되었는지 보려면 `omarchy default dictation`을 실행하라.

키에 대해 알아둘 몇 가지:

- `Right Alt`는 다른 수정자 키와 함께 사용해도 받아쓰기를 시작하므로, Alt가 필요한 단축키에는 `Left Alt`를 사용하라.
- `Right Alt`가 AltGr인 키보드 레이아웃에서는, 전환해서 사용하는 레이아웃이 그런 경우를 포함해, 받아쓰려면 잠시 단독으로 누르고 있어라. AltGr을 다른 키와 함께 누르면 여전히 그 문자가 입력된다.
- Superwhisper를 선택하면 자체 누르고 있기 단축키가 비활성화되고 자체 토글은 `Ctrl + Alt + Space`로 설정되어 Omarchy의 녹음 키와 분리된다. Superwhisper는 자체 녹음 단축키가 최소 하나는 필요하며, 취소 단축키는 계속 사용할 수 있다. `~/.config/hypr/`에 Superwhisper 설정을 넣을 필요는 없다.
- `Alt + Space`가 기본값이 되기 전에 받아쓰기를 설정했다면, 누르고 말하기용 `F9`나 받아쓰기 토글용 `Super + Ctrl + X`가 아직 남아 있을 수 있다. 에이전트 패널도 `Super + Ctrl + X`를 사용한다. 그 키들을 앱과 패널이 쓸 수 있게 비우려면 _Setup > Keyboard > Keybindings_ 아래의 기존 받아쓰기 바인딩을 모두 제거하라.

자신만의 단축키와 스크립트에서는 `omarchy dictation start`, `omarchy dictation stop`, `omarchy dictation toggle`을 사용하라. 선택한 백엔드가 녹음과 전사를 처리한다.

### 다른 백엔드 추가하기

Omarchy를 변경하지 않고도 추가 백엔드를 통합할 수 있다:

- `start`, `stop`, `toggle`을 받아 즉시 반환하고, 실패 시 0이 아닌 상태로 종료하는 `omarchy-dictation-<backend>`라는 이름의 실행 파일을 `PATH`에 제공하라. 공급자가 유휴 상태이거나 사용할 수 없을 때도 `stop`은 성공해야 한다.
- 설정을 위해 `omarchy-install-dictation-<backend>`를 제공하라. `omarchy default dictation <backend>`가 이를 실행한다. 이는 공급자를 구성하고 설정이 성공한 뒤 `omarchy-dictation-use <backend>`를 호출하는데, 이 명령은 이전 백엔드를 중지하고 선택을 저장한다.
- 백엔드 이름에는 소문자, 숫자, 하이픈을 사용한다.
- 그 선택기를 호출할 메뉴 항목을 Omarchy 메뉴 확장을 통해 `setup.dictation.engine` 아래에 추가하라.
- 선택 사항인 데스크톱 통합은 `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`에 둘 수 있다.
