# 토글, 유휴 상태 및 화면 보호기

일상적으로 바꾸는 것들 중 상당수는 사실 설정이 아니다. 한 시간 동안 켜 두었다가 다시 끄는 모드다: 늦게까지 작업할 때의 야간 조명, 발표 중일 때의 방해 금지, 무언가를 보고 있을 때의 깨어 있기. Omarchy는 이를 토글이라고 부르며, 모두 같은 방식으로 작동한다: 단축키, 메뉴 항목, 명령이 모두 같은 스위치를 누른다.

이 장에서는 자리를 비웠을 때 일어나는 일도 다룬다: 화면 보호기, 유휴 잠금, 잠금 화면이다.

### 토글 메뉴

`Super + Ctrl + O`를 누르면 _Trigger > Toggle_가 바로 열리고, Omarchy 메뉴(`Super + Space`)에서 찾아갈 수도 있다. 데스크톱의 모습에 관한 스위치는 그 옆의 _Appearance_ 아래에 있다.

터미널에서는 같은 스위치가 `omarchy toggle <thing>`이다. `omarchy toggle`만 단독으로 실행하면 전체 그룹을 볼 수 있다.

| 토글 | 단축키 | 명령 |
| ------ | ------ | ------- |
| 야간 조명 | — | `omarchy toggle nightlight` |
| 알림 무음 | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| 깨어 있기 (유휴 잠금 없음) | `Super + Ctrl + I` | `omarchy toggle idle` |
| 크래시 캡처 | — | `omarchy toggle crash-capture` |
| 화면 보호기 | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) 테마 동기화 | — | `omarchy toggle theme sync` |
| 상단 바 | `Super + Shift + Space` | `omarchy toggle bar` |
| 전체 화면 데스크톱 (바 없음, 간격 없음) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| 애니메이션, 블러 및 그림자 | — | `omarchy toggle animations` |
| 터치패드 | `Touchpad Toggle` 키 | `omarchy device touchpad` |
| 터치스크린 | — | `omarchy device touchscreen` |
| 일시 중단 | — | `omarchy toggle suspend` |
| 하이브리드 GPU | — | `omarchy device gpu hybrid` |

터치패드, 터치스크린, 하이브리드 GPU 스위치는 Toggle이 아니라 _Trigger > Hardware_ (`Super + Ctrl + H`) 아래에 있다. 해당 하드웨어가 실제로 있을 때만 나타나기 때문이다. 끈 터치패드나 터치스크린은 재시작 후에도 꺼진 상태를 유지한다.

_Appearance_에는 (_Menu Bar_ 아래의) 상단 바와 애니메이션이 있고, `omarchy toggle` 명령은 아니지만 똑같이 동작하는 몇 가지도 함께 있다: 상단 바의 배터리 백분율, 기본 워크스페이스 레이아웃, 그리고 _Windows_ 아래의 창 간격(`Super + Shift + Backspace`)과 창 1개 정사각형 비율(`Super + Ctrl + Backspace`)이다.

데스크톱이 그릴 GPU가 없어 대신 CPU로 그려야 할 때, 아직 GPU가 지원되지 않는 Mac, 대부분의 가상 머신, 또는 그래픽 드라이버를 불러오지 못한 경우, Omarchy는 해당 세션 동안 애니메이션, 블러 및 그림자를 끄고 알림으로 한 번 알려준다. _Appearance > Animations On_을 선택하면 다시 켜지며, Omarchy는 이후 세션에도 이를 기억한다.

스크립트에서 토글을 확인하려면 종료 코드로 답하는 `omarchy toggle enabled`를 사용한다:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

대부분의 토글은 `~/.local/state/omarchy/toggles/` 아래의 플래그 파일이다. 플래그는 꺼진 상태의 이름(`screensaver-off`, `suspend-off`, `bar-off`)으로 명명되므로, 파일이 있으면 해당 기능이 비활성화된 것이다.

### 상단 바의 인디케이터

모드가 켜져 있으면 시계 옆 상단 바 가운데에 작은 글리프가 표시된다. 클릭하면 모드를 다시 끌 수 있다. 각 인디케이터의 의미와 항상 표시되게 유지하는 방법은 [인디케이터](09-the-top-bar.md#indicators)를 참조하라.

### 야간 조명

야간 조명은 화면을 4000K로 따뜻하게 만들고, 다시 토글하면 6500K로 되돌린다. 토글 메뉴(`Super + Ctrl + O`)에서 또는 `omarchy toggle nightlight`로 전환한다. hyprsunset이라는 프로그램이 구동하며, 아직 실행 중이 아니면 토글이 대신 시작해 준다.

기본적으로는 따뜻하게 해 달라고 요청하기 전까지 화면은 그대로 유지된다. 시계에 맞춰 전환되기를 원한다면 _Setup > Config > Hyprsunset_을 열고 프로필을 시간 프로필로 교체한다:

```
profile {
    time = 20:00
    temperature = 4000
}
```

그런 다음 `~/.config/hypr/autostart.lua`에 `o.launch_on_start("hyprsunset")`를 추가해 로그인 시 hyprsunset이 시작되게 한다. 토글이 사용하는 4000K/6500K 쌍은 고정되어 있으므로, 다른 온도를 원할 때도 _Setup > Config > Hyprsunset_으로 가야 한다.

### 방해 금지

`Super + Ctrl + Alt + ,`를 누르면 알림이 무음으로 바뀌고, 켜져 있는 동안 상단 바에 줄이 그어진 벨 인디케이터가 표시된다. 사라지는 것은 아무것도 없다: 무음으로 바뀐 알림은 보류되고, `Super + Shift + Alt + ,`를 누르면 최근 몇 개가 다시 화면에 표시된다. 그래도 통과하는 알림은 [알림 무음](12-notices.md#silencing-notifications)을 참조하라.

### 유휴 상태

기계 사용을 중단하면 2분 30초 후 화면 보호기가 시작되고 5분 후 화면이 잠긴다. 타이밍은 `~/.config/omarchy/shell.json`의 최상위 `idle` 블록에 있다:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

두 숫자 모두 유휴 상태가 된 순간부터 센 초이며, 서로를 기준으로 하지 않는다. 따라서 기본값에서는 화면 보호기가 실행되었든 아니든 5분이 되면 잠금 화면이 표시된다. 파일을 저장하면 셸이 새 타이밍을 즉시 반영한다.

잠금 기한 전에 화면 보호기를 해제하면 활동으로 간주되어 대기 중인 잠금이 취소된다. 기계를 힐끗 봤다고 잠기는 일은 없다.

유휴 시 잠금을 완전히 중단하려면 `Super + Ctrl + I`(또는 `omarchy toggle idle`)로 깨어 있기를 켜면 상단 바에 커피잔 인디케이터가 나타난다. 긴 발표나 지켜보고 싶은 빌드를 시작하기 전에 눌러야 할 바로 그 토글이다. 다시 누르면 정상 상태로 돌아간다. 스크립트에서 필요하면 `omarchy toggle idle status`가 현재 상태를 JSON으로 출력한다.

이는 전원이 아니라 잠금과 화면 보호기에 관한 것이다. 일시 중단과 최대 절전 모드는 [시스템 절전](37-system-sleep.md)에 별도로 설정되어 있다.

### 화면 보호기

Omarchy의 화면 보호기는 무작위 텍스트 효과를 거치는 ASCII 아트이며, 모니터마다 인스턴스가 하나씩 실행된다. 키 입력, 클릭, 스크롤 또는 마우스 움직임이 있으면 종료된다.

_System > Screensaver_에서 필요할 때 시작할 수 있으며(`Super + Esc`를 누르면 System 메뉴가 열린다), 유휴 화면 보호기를 꺼 두었더라도 강제로 표시된다. 기본적으로 전용 단축키는 없다.

작업하다가 바로 잠금 상태로 가는 편을 선호한다면, 유휴 화면 보호기를 끄는 것이 바로 `omarchy toggle screensaver`이다.

그리는 로고는 _Appearance > Branding > Screensaver_에서 변경할 수 있다. png나 svg를 업로드하면 Omarchy가 ASCII로 변환한다. [브랜딩](42-branding.md)을 참조하라.

### 잠금 화면

`Super + Ctrl + L`을 누르면 기계가 잠긴다. 그러면 Omarchy 셸의 잠금 화면이 실행되고, 디스플레이가 꺼지며, 잘못된 알파벳으로 비밀번호를 입력하지 않도록 키보드 레이아웃이 첫 번째 레이아웃으로 재설정되고, 실행 중이라면 나가는 길에 1Password도 잠긴다.

잠금 화면은 비밀번호를 받으며, 지문을 설정해 두면 지문도 받는다. 이를 비롯해 다른 인증 방법은 [하드웨어 인증](38-hardware-authentication.md)에서 다룬다.
