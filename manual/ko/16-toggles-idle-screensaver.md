# 토글, 유휴 상태 및 화면 보호기

일상적으로 바꾸는 것들 상당수는 엄밀히 말하면 설정이 아니다. 한 시간 동안 켰다가 다시 끄는 모드에 가깝다. 늦게까지 일할 때 켜는 야간 모드, 발표할 때 켜는 방해 금지, 무언가를 보는 동안 켜는 깨어 있기 같은 것들이다. Omarchy는 이를 토글이라고 부르며, 모두 같은 방식으로 동작한다. 단축키, 메뉴 항목, 명령이 모두 같은 스위치를 건드린다.

이 장에서는 자리를 비울 때 일어나는 일, 즉 화면 보호기, 유휴 잠금, 잠금 화면도 다룬다.

### 토글 메뉴

`Super + Ctrl + O`를 누르면 _Trigger > Toggle_이 바로 열리고, Omarchy 메뉴(`Super + Space`)에서 찾아가도 된다. 데스크톱의 겉모습에 관한 스위치는 그 옆의 _Appearance_ 아래에 있다.

터미널에서는 같은 스위치를 `omarchy toggle <thing>`으로 조작한다. `omarchy toggle`만 실행하면 전체 그룹을 볼 수 있다.

| 토글 | 단축키 | 명령 |
| ------ | ------ | ------- |
| 야간 모드 | — | `omarchy toggle nightlight` |
| 알림 음소거 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 깨어 있기 (유휴 잠금 없음) | `Super + Ctrl + I` | `omarchy toggle idle` |
| 충돌 캡처 | — | `omarchy toggle crash-capture` |
| 화면 보호기 | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) 테마 동기화 | — | `omarchy toggle theme sync` |
| 상단 바 | `Super + Shift + Space` | `omarchy toggle bar` |
| 전체 화면 데스크톱 (바 없음, 간격 없음) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| 애니메이션, 블러 및 그림자 | — | `omarchy toggle animations` |
| 터치패드 | `Touchpad Toggle` 키 | `omarchy device touchpad` |
| 터치스크린 | — | `omarchy device touchscreen` |
| 일시 중단 | — | `omarchy toggle suspend` |
| 하이브리드 GPU | — | `omarchy device gpu hybrid` |

터치패드, 터치스크린, 하이브리드 GPU 스위치는 Toggle 아래가 아니라 _Trigger > Hardware_ (`Super + Ctrl + H`) 아래에 있다. 해당 하드웨어가 실제로 있을 때만 나타나기 때문이다. 끈 터치패드나 터치스크린은 재시작한 뒤에도 꺼진 상태를 유지한다.

_Appearance_에는 상단 바(_Menu Bar_ 아래)와 애니메이션, 그리고 `omarchy toggle` 명령은 아니지만 똑같이 동작하는 몇 가지가 들어 있다. 상단 바의 배터리 백분율, 기본 워크스페이스 레이아웃, 그리고 _Windows_ 아래의 창 간격(`Super + Shift + Backspace`)과 1개 창 정사각형 비율(`Super + Ctrl + Backspace`)이다.

데스크톱에 그릴 GPU가 없어 대신 CPU로 그려야 할 때, 예를 들어 GPU가 아직 지원되지 않는 Mac, 대부분의 가상 머신, 또는 그래픽 드라이버를 불러오지 못했을 때, Omarchy는 그 세션에서 애니메이션, 블러, 그림자를 끄고 알림으로 한 번 알려준다. _Appearance > Animations On_을 선택하면 다시 켜지며, Omarchy는 이후 세션에서도 이를 기억한다.

스크립트에서 토글 상태를 확인하려면 종료 코드로 답하는 `omarchy toggle enabled`를 사용한다:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

대부분의 토글은 `~/.local/state/omarchy/toggles/` 아래의 플래그 파일이다. 플래그는 꺼진 상태를 나타내는 이름(`screensaver-off`, `suspend-off`, `bar-off`)을 사용하므로, 파일이 존재하면 해당 기능이 비활성화된 것이다.

### 상단 바의 표시등

모드가 켜져 있으면 상단 바 가운데의 시계 옆에 작은 글리프가 표시된다. 이를 클릭하면 모드가 다시 꺼진다. 각 표시등의 의미와 항상 보이게 유지하는 방법은 [표시등](09-the-top-bar.md#indicators)을 참고하라.

### 야간 모드

야간 모드는 화면을 4000K로 따뜻하게 만들고, 다시 토글하면 6500K로 되돌린다. 토글 메뉴(`Super + Ctrl + O`)에서 켜거나 `omarchy toggle nightlight`를 사용한다. hyprsunset이라는 프로그램이 이를 구동하며, 아직 실행 중이 아니면 토글이 대신 시작해 준다.

기본적으로는 따뜻하게 해 달라고 요청하기 전까지 화면은 그대로 유지된다. 시간에 따라 자동으로 전환하고 싶다면 _Setup > Config > Hyprsunset_을 열고 프로필을 시간 프로필로 교체한다:

```
profile {
    time = 20:00
    temperature = 4000
}
```

그런 다음 `~/.config/hypr/autostart.lua`에 `o.launch_on_start("hyprsunset")`를 추가해 로그인 시 hyprsunset이 시작되게 한다. 토글이 사용하는 4000K/6500K 쌍은 고정되어 있으므로, 다른 온도를 원할 때도 _Setup > Config > Hyprsunset_에서 설정한다.

### 방해 금지

`Super + Ctrl + Alt + ,`를 누르면 알림이 음소거되고, 켜져 있는 동안 상단 바에 줄이 그어진 종 표시등이 표시된다. 사라지는 것은 없다. 음소거된 알림은 보류되며, `Super + Shift + Alt + ,`를 누르면 최근 몇 개가 다시 화면에 표시된다. 그래도 통과하는 알림은 [알림 음소거](12-notices.md#silencing-notifications)를 참고하라.

### 유휴 상태

컴퓨터 사용을 멈추면 2분 30초 뒤에 화면 보호기가 시작되고 5분 뒤에 화면이 잠긴다. 이 시간은 `~/.config/omarchy/shell.json`의 최상위 `idle` 블록에서 설정한다:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

두 숫자 모두 유휴 상태가 시작된 순간부터 세는 초 단위 값이며, 서로를 기준으로 하지 않는다. 따라서 기본값에서는 화면 보호기가 실행됐는지와 관계없이 5분이 되면 잠금 화면이 표시된다. 파일을 저장하면 셸이 새 시간을 즉시 반영한다.

잠금 마감 시간 전에 화면 보호기를 닫으면 활동으로 간주되어 예정된 잠금이 취소된다. 컴퓨터를 잠깐 쳐다봤다고 잠기는 일은 없다.

유휴 상태에서의 잠금을 완전히 중단하려면 `Super + Ctrl + I`(또는 `omarchy toggle idle`)로 깨어 있기를 켜면 상단 바에 커피잔 표시등이 나타난다. 긴 발표를 하거나 지켜보고 싶은 빌드가 있을 때 누르면 된다. 다시 누르면 원래 상태로 돌아간다. 스크립트에서 필요하다면 `omarchy toggle idle status`가 현재 상태를 JSON으로 출력한다.

이는 전원이 아니라 잠금과 화면 보호기에 관한 것이다. 일시 중단과 최대 절전 모드는 [시스템 절전](37-system-sleep.md)에서 따로 설정한다.

### 화면 보호기

Omarchy의 화면 보호기는 무작위 텍스트 효과를 거치는 ASCII 아트이며, 모니터마다 하나씩 실행된다. 아무 키나 누르거나, 클릭하거나, 스크롤하거나, 마우스를 움직이면 종료된다.

_System > Screensaver_에서 원할 때 시작할 수 있으며(`Super + Esc`를 누르면 System 메뉴가 열린다), 유휴 화면 보호기를 꺼 두었더라도 강제로 표시된다. 기본적으로 전용 단축키는 없다.

작업하다가 바로 잠금 상태로 넘어가는 편이 낫다면 `omarchy toggle screensaver`로 유휴 화면 보호기를 끌 수 있다.

그리는 로고는 _Appearance > Branding > Screensaver_에서 직접 바꿀 수 있다. png 또는 svg를 업로드하면 Omarchy가 ASCII로 변환한다. [브랜딩](42-branding.md)을 참고하라.

그것은 Terminal Effects라고 하며 기본값이지만 유일한 선택지는 아니다. 테마 색상으로 빛을 향해 헤엄치는 반투명한 해파리를 보려면 _Appearance > Screensaver_에서 _Medusa_를 선택한다. 선택하면 즉시 표시된다.

목록 아래의 _Install_은 git 저장소에서 화면 보호기를 추가한다(`omarchy screensaver install <url>`). 직접 만든 화면 보호기가 생기면 _Update_와 _Remove_가 나타난다. 아니면 에이전트에게 처음부터 만들어 달라고 해도 된다. 날아다니는 토스터, 별이 가득한 하늘, 또는 그리운 무엇이든 요청하면 omarchy-make-screensaver 스킬이 이어서 처리한다. 다른 사람이 만든 화면 보호기는 [플러그인](46-shell-plugins.md)처럼 내 컴퓨터에서 실행되는 코드이므로, 신뢰하는 사람이 만든 것만 설치하라. 대부분의 가상 머신처럼 그릴 GPU가 없는 컴퓨터에서는 무엇을 선택했든 Omarchy가 Terminal Effects를 표시한다.

### 잠금 화면

`Super + Ctrl + L`를 누르면 컴퓨터가 잠긴다. 그러면 Omarchy 셸의 잠금 화면이 실행되고, 디스플레이가 꺼지며, 잘못된 알파벳으로 비밀번호를 입력하지 않도록 키보드 레이아웃이 첫 번째 레이아웃으로 초기화되고, 실행 중이라면 나가는 길에 1Password도 잠긴다.

잠금 화면에서는 비밀번호를 입력할 수 있고, 지문을 설정해 두면 지문도 사용할 수 있다. 그 방법과 다른 인증 방법은 [하드웨어 인증](38-hardware-authentication.md)에서 다룬다.
