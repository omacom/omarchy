# 토글, 유휴 상태와 화면 보호기

일상적으로 바꾸는 것들 중 상당수는 사실 설정이 아니다. 한 시간 동안 켜 두었다가 다시 끄는 모드에 가깝다. 늦게까지 일할 때 켜는 나이트 라이트, 발표 중일 때 켜는 방해 금지, 뭔가를 보는 동안 켜 두는 깨어 있기 같은 것들이다. Omarchy는 이런 것들을 토글이라고 부르며, 모두 같은 방식으로 작동한다. 단축키, 메뉴 항목, 명령이 모두 같은 스위치를 건드린다.

### 토글 메뉴

`Super + Ctrl + O`를 누르면 _Trigger > Toggle_이 바로 열리고, Omarchy 메뉴(`Super + Space`)를 통해서도 찾아갈 수 있다. 그 목록에 있는 모든 항목은 상태가 어디에 저장되는지 신경 쓰지 않고 뒤집을 수 있는 스위치다. 데스크톱의 모습과 관련된 스위치들은 바로 옆 _Appearance_ 아래에 있다.

터미널에서는 같은 스위치들을 `omarchy toggle <thing>`으로 조작한다. `omarchy toggle`만 실행하면 전체 그룹을 볼 수 있다.

| 토글 | 단축키 | 명령 |
| ------ | ------ | ------- |
| 나이트 라이트 | — | `omarchy toggle nightlight` |
| 알림 끄기 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 깨어 있기 (유휴 잠금 없음) | `Super + Ctrl + I` | `omarchy toggle idle` |
| 충돌 캡처 | — | `omarchy toggle crash-capture` |
| 화면 보호기 | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) 테마 동기화 | — | `omarchy toggle theme sync` |
| 메뉴 바 | `Super + Shift + Space` | `omarchy toggle bar` |
| 전체 화면 데스크톱 (바 없음, 간격 없음) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| 애니메이션, 블러와 그림자 | — | `omarchy toggle animations` |
| 터치패드 | `XF86TouchpadToggle` | `omarchy device touchpad` |
| 터치스크린 | — | `omarchy device touchscreen` |
| 일시 중단 | — | `omarchy toggle suspend` |
| 하이브리드 GPU | — | `omarchy device gpu hybrid` |

터치패드, 터치스크린, 하이브리드 GPU 스위치는 Toggle 아래가 아니라 _Trigger > Hardware_ (`Super + Ctrl + H`) 아래에 있다. 실제로 해당 하드웨어가 있을 때만 나타나기 때문이다. 터치패드와 터치스크린 스위치는 Hyprland를 다시 불러와도 유지된다. 비활성화된 장치의 이름이 작은 상태 파일에 저장되고, Hyprland가 시작할 때 그 파일을 읽어 다시 비활성화한다.

_Appearance_에는 메뉴 바와 애니메이션이 있고, `omarchy toggle` 명령은 아니지만 똑같이 동작하는 몇 가지 항목도 들어 있다. 바에 표시되는 배터리 백분율, 기본 작업 공간 레이아웃, 그리고 _Windows_ 아래의 창 간격(`Super + Shift + Backspace`)과 창 1개 정사각형 비율(`Super + Ctrl + Backspace`)이 그렇다.

Hyprland가 그릴 GPU가 없어서 대신 CPU로 렌더링할 때(llvmpipe), 예를 들어 GPU가 아직 지원되지 않는 Mac, 대부분의 가상 머신, 또는 그래픽 드라이버를 불러오지 못한 경우, Omarchy는 그 세션 동안 애니메이션, 블러와 그림자를 끄고 알림으로 한 번 알려준다. _Appearance > Animations On_을 선택하면 다시 켜지며, Omarchy는 이후 세션을 위해서도 그 설정을 기억한다.

이들 대부분은 `~/.local/state/omarchy/toggles/` 아래에 있는 플래그 파일일 뿐이다. 스크립트에서 그중 하나를 기준으로 분기하고 싶다면, 직접 찾아다닐 필요 없이 `omarchy-toggle-enabled`가 종료 코드를 알려준다:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

플래그는 꺼진 상태를 기준으로 이름이 붙는다. `screensaver-off`, `suspend-off`, `bar-off` 같은 식이다. 그래서 파일이 있다는 것은 해당 기능이 비활성화되어 있다는 뜻이다.

### 바의 표시기

모드가 켜지면 상단 바 가운데, 시계 옆에 작은 글리프가 나타난다. 그게 표시기 위젯이다. 화면 녹화, 대기 중인 미리 알림, 나이트 라이트, 방해 금지, 깨어 있기를 표시하고, 비밀번호 없는 sudo나 비밀번호 없는 로그인이 켜져 있거나 누군가 원격 세션에 연결되어 있을 때는 경고도 표시한다.

비활성 표시기는 숨겨진다. 활성 표시기 바로 옆, 숨겨진 표시기가 있을 자리에 마우스를 올리면 흐릿하게 서서히 나타나므로, 단축키를 몰라도 클릭해서 켤 수 있다. 활성 표시기를 클릭하면 다시 꺼진다. 전부 항상 보고 싶다면 `~/.config/omarchy/shell.json`에서 `omarchy.indicators` 항목의 `alwaysShow`를 `true`로 설정하면 된다. 바 위젯을 설정하는 방법은 [상단 바](05-the-top-bar.md)를 참고하라.

### 나이트 라이트

나이트 라이트는 화면을 4000K로 따뜻하게 만들고, 다시 토글하면 6500K로 되돌린다. 토글 메뉴(`Super + Ctrl + O`)에서 뒤집거나 `omarchy toggle nightlight`로 뒤집으면 된다. hyprsunset이 이를 구동하는데, 아직 실행 중이 아니면 토글이 대신 시작해 준다.

기본적으로 hyprsunset은 화면에 아무것도 하지 않는다. `~/.config/hypr/hyprsunset.conf`에는 항등 프로필이 기본으로 들어 있는데, 따뜻함을 요청하기 전까지는 디스플레이를 건드리지 않기 위해서다. 시계에 맞춰 전환되기를 원한다면 시간 프로필로 교체하면 된다:

```
profile {
    time = 20:00
    temperature = 4000
}
```

그런 다음 `~/.config/hypr/autostart.lua`에 `o.launch_on_start("hyprsunset")`를 추가해 로그인 시 hyprsunset이 시작되게 하면 된다. 토글이 사용하는 4000K/6500K 쌍은 고정되어 있으므로, 다른 온도를 원한다면 설정 파일을 수정해야 한다.

### 방해 금지

`Super + Ctrl + Alt + ,`를 누르면 알림이 꺼진다. 켜져 있는 동안에는 토스트가 나타나지 않고, 바에는 줄이 그어진 종 표시기가 있어 데스크톱이 왜 조용해졌는지 알려준다.

하지만 아무것도 사라지지 않는다. 꺼진 알림은 보류된다. `Super + Shift + Alt + ,`를 누르면 최근 몇 개를 다시 화면에 띄울 수 있다. 나머지는 [알림](10-notices.md)을 참고하라.

여전히 통과하는 메시지는 세 종류다. 방금 한 작업에 대한 Omarchy 자체 확인 토스트("테마가 변경됨", "스크린샷이 저장됨"), 명령줄에서 보낸 중요 알림, 그리고 인증 코드다. 눈앞에 강제로 나타나려고 모든 메시지를 중요로 표시하는 채팅 앱은 여기에 해당하지 않는다.

### 유휴 상태

Omarchy 셸이 유휴 동작을 담당하며, 타이밍은 `~/.config/omarchy/shell.json`의 최상위 `idle` 블록에 있다:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

두 숫자 모두 유휴 상태가 된 순간부터 센 초 단위 값이다. 서로를 기준으로 세는 것이 아니다. 그래서 기본값에서는 2분 30초 뒤에 화면 보호기가 나타나고, 화면 보호기가 실행되었는지와 관계없이 5분이 되면 잠금 화면이 이어받는다. 파일을 저장하면 셸이 새 타이밍을 즉시 반영한다.

잠금 기한 전에 화면 보호기를 해제하면 활동으로 간주되어 대기 중인 잠금이 취소된다. 컴퓨터를 흘끗 봤다는 이유로 잠기지는 않는다.

유휴 시 잠금을 완전히 중단하려면 `Super + Ctrl + I`를 누르거나 `omarchy toggle idle`을 실행해 깨어 있기를 켜면 되고, 바에 커피잔 표시기가 나타난다. 긴 발표를 하거나 지켜보고 싶은 빌드가 있을 때 눌러야 할 바로 그 스위치다. 다시 누르면 평소 상태로 돌아간다. 스크립트에서 필요하다면 `omarchy toggle idle status`가 현재 상태를 JSON으로 출력한다.

이것은 전원이 아니라 잠금과 화면 보호기에 관한 것이다. 일시 중단과 최대 절전 모드는 [시스템 절전](36-system-sleep.md)에 별도로 설정되어 있다.

### 화면 보호기

Omarchy의 화면 보호기는 무작위 텍스트 효과를 거치는 ASCII 아트이며, 모니터마다 하나씩 실행된다. 아무 키나 누르거나 마우스를 움직이면 종료된다.

_System > Screensaver_ (`Super + Esc`)에서 원할 때 시작할 수 있으며, 유휴 화면 보호기를 꺼 두었더라도 강제로 띄운다. 기본적으로 여기에 바인딩된 단축키는 없다.

작업하다가 바로 잠금 상태로 넘어가는 편이 좋다면 `omarchy toggle screensaver`로 유휴 화면 보호기를 끌 수 있다. 아무 키나 누르거나, 클릭하거나, 스크롤하거나, 마우스를 움직이면 닫힌다.

그리는 로고는 _Appearance > Branding > Screensaver_에서 바꿀 수 있다. png나 svg를 업로드하면 Omarchy가 ASCII로 변환한다. [브랜딩](41-branding.md)을 참고하라.

### 잠금 화면

`Super + Ctrl + L`를 누르면 컴퓨터가 잠긴다. Omarchy 셸의 잠금 화면이 실행되고, 디스플레이가 꺼지며, 키보드 레이아웃이 첫 번째 레이아웃으로 초기화되어 잘못된 문자로 비밀번호를 입력하는 일이 없고, 실행 중이라면 나가는 길에 1Password도 잠근다.

잠금 화면에서는 비밀번호를 입력할 수 있고, 지문을 설정해 두었다면 지문으로도 잠금을 해제할 수 있다. 그 방법과 다른 인증 방법은 [하드웨어 인증](37-hardware-authentication.md)에서 다룬다.
