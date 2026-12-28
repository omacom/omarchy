# 토글, 유휴 상태 및 화면 보호기

매일 바꾸는 것 중 상당수는 사실 설정이 아닙니다. 한 시간 동안 켜 두었다가 다시 끄는 모드입니다: 늦게까지 작업할 때 켜는 야간 모드, 발표할 때 켜는 방해 금지, 무언가를 시청할 때 켜는 깨어 있기 같은 것들입니다. Omarchy에서는 이를 토글이라고 부르며, 모두 같은 방식으로 작동합니다: 단축키, 메뉴 항목, 명령어가 모두 같은 스위치를 건드립니다.

이 장에서는 자리를 비울 때 일어나는 일, 즉 화면 보호기, 유휴 잠금, 잠금 화면도 다룹니다.

### 토글 메뉴

`Super + Ctrl + O`를 누르면 _Trigger > Toggle_이 바로 열리고, Omarchy 메뉴(`Super + Space`)에서 찾아 들어갈 수도 있습니다. 데스크톱의 모습과 관련된 스위치는 그 옆의 _Appearance_ 아래에 있습니다.

터미널에서는 같은 스위치를 `omarchy toggle <thing>`으로 조작합니다. `omarchy toggle`만 단독으로 실행하면 전체 그룹을 볼 수 있습니다.

| 토글 | 단축키 | 명령어 |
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

터치패드, 터치스크린, 하이브리드 GPU 스위치는 Toggle 아래가 아니라 _Trigger > Hardware_(`Super + Ctrl + H`) 아래에 있습니다. 해당 하드웨어가 실제로 있을 때만 나타나기 때문입니다. 끈 터치패드나 터치스크린은 재시작한 뒤에도 꺼진 상태로 유지됩니다.

_Appearance_에는 상단 바(_Menu Bar_ 아래)와 애니메이션, 그리고 `omarchy toggle` 명령어는 아니지만 같은 방식으로 동작하는 몇 가지 항목이 있습니다: 상단 바의 배터리 백분율, 기본 워크스페이스 레이아웃, 그리고 _Windows_ 아래의 창 간격(`Super + Shift + Backspace`)과 창 1개 정사각형 비율(`Super + Ctrl + Backspace`)입니다.

아직 GPU가 지원되지 않는 Mac, 대부분의 가상 머신, 또는 그래픽 드라이버를 불러오지 못한 경우처럼, 데스크톱이 그릴 GPU가 없어서 대신 CPU로 그려야 할 때, Omarchy는 해당 세션에서 애니메이션, 블러, 그림자를 끄고 알림으로 한 번 알려줍니다. _Appearance > Animations On_을 선택하면 다시 켜지며, Omarchy는 이후 세션에서도 이를 기억합니다.

스크립트에서 토글을 확인하려면 종료 코드로 답하는 `omarchy toggle enabled`를 사용하세요:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

대부분의 토글은 `~/.local/state/omarchy/toggles/` 아래의 플래그 파일입니다. 플래그는 꺼진 상태를 나타내는 이름(`screensaver-off`, `suspend-off`, `bar-off`)을 사용하므로, 파일이 있으면 해당 기능이 비활성화된 것입니다.

### 상단 바의 표시 아이콘

모드가 켜져 있으면 시계 옆 상단 바 가운데에 작은 글리프가 나타납니다. 이를 클릭하면 모드가 다시 꺼집니다. 각 아이콘이 무엇을 의미하는지와 항상 표시되게 유지하는 방법은 [표시 아이콘](09-the-top-bar.md#indicators)을 참조하세요.

### 야간 모드

야간 모드는 화면을 4000K로 따뜻하게 만들고, 다시 토글하면 6500K로 되돌립니다. 토글 메뉴(`Super + Ctrl + O`)에서 전환하거나 `omarchy toggle nightlight`를 사용하세요. 이는 hyprsunset이라는 프로그램으로 구동되며, 아직 실행 중이 아니면 토글이 대신 실행해 줍니다.

기본적으로 화면은 따뜻하게 해 달라고 요청하기 전까지는 그대로 유지됩니다. 시계에 맞춰 전환되기를 원한다면 _Setup > Config > Hyprsunset_을 열고 프로필을 시간 프로필로 교체하세요:

```
profile {
    time = 20:00
    temperature = 4000
}
```

그런 다음 `~/.config/hypr/autostart.lua`에 `o.launch_on_start("hyprsunset")`를 추가해 로그인할 때 hyprsunset이 시작되게 하세요. 토글이 사용하는 4000K/6500K 쌍은 고정되어 있으므로, 다른 온도를 원할 때도 _Setup > Config > Hyprsunset_으로 가면 됩니다.

### 방해 금지

`Super + Ctrl + Alt + ,`를 누르면 알림이 음소거되고, 켜져 있는 동안 상단 바에 줄이 그어진 종 아이콘이 나타납니다. 아무것도 사라지지 않습니다: 음소거된 알림은 보류되며, `Super + Shift + Alt + ,`를 누르면 마지막 몇 개가 다시 화면에 표시됩니다. 그래도 통과하는 알림이 무엇인지는 [알림 음소거](12-notices.md#silencing-notifications)를 참조하세요.

### 유휴 상태

기계 사용을 멈추면 2분 30초 뒤에 화면 보호기가 시작되고 5분 뒤에 화면이 잠깁니다. 타이밍은 `~/.config/omarchy/shell.json`에 있는 최상위 `idle` 블록에 있습니다:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

두 숫자 모두 서로가 아니라 유휴 상태가 된 순간부터 센 초 단위 값입니다. 따라서 기본값에서는 화면 보호기가 실행되었든 아니든 5분이 되면 잠금 화면이 나타납니다. 파일을 저장하면 셸이 새 타이밍을 즉시 적용합니다.

잠금 마감 시간 전에 화면 보호기를 해제하면 활동으로 간주되어 보류 중인 잠금이 취소됩니다. 잠깐 기계를 흘끗 본 것 때문에 잠기는 일은 없습니다.

유휴 상태에서의 잠금을 완전히 중단하려면 `Super + Ctrl + I`(또는 `omarchy toggle idle`)를 눌러 깨어 있기를 켜세요. 그러면 상단 바에 커피잔 아이콘이 나타납니다. 긴 발표를 하거나 지켜보고 싶은 빌드가 시작되기 전에 눌러야 할 바로 그 토글입니다. 다시 누르면 정상 상태로 돌아갑니다. 스크립트에서 필요하다면 `omarchy toggle idle status`가 현재 상태를 JSON으로 출력합니다.

이는 전원이 아니라 잠금과 화면 보호기에 관한 것입니다. 일시 중단과 최대 절전 모드는 [시스템 절전](37-system-sleep.md)에 별도로 설정되어 있습니다.

### 화면 보호기

Omarchy의 화면 보호기는 무작위 텍스트 효과를 거치는 ASCII 아트이며, 모니터마다 하나씩 실행됩니다. 아무 키, 클릭, 스크롤, 마우스 움직임으로도 닫힙니다.

_System > Screensaver_에서 필요할 때 시작할 수 있으며(`Super + Esc`를 누르면 System 메뉴가 열립니다), 유휴 화면 보호기를 꺼 두었더라도 강제로 표시됩니다. 기본적으로 전용 단축키는 없습니다.

작업하다가 바로 잠긴 상태로 넘어가는 편이 좋다면, 유휴 화면 보호기를 끄는 것이 `omarchy toggle screensaver`입니다.

그리는 로고는 _Appearance > Branding > Screensaver_에서 여러분이 바꿀 수 있습니다. png나 svg를 업로드하면 Omarchy가 ASCII로 변환합니다. [브랜딩](42-branding.md)을 참조하세요.

그것은 Terminal Effects라고 불리며 기본값이지만, 유일한 선택지는 아닙니다. _Appearance > Screensaver_에서 _Medusa_를 선택하면 테마 색상으로 빛을 향해 헤엄치는 반투명한 해파리를 볼 수 있습니다. 하나를 선택하면 즉시 표시됩니다.

목록 아래의 _Install_은 git 저장소에서 하나를 추가하고(`omarchy screensaver install <url>`), 직접 만든 것이 생기면 _Update_와 _Remove_가 나타납니다. 아니면 에이전트에게 처음부터 하나 만들어 달라고 하세요: 날아다니는 토스터, 별이 빛나는 하늘, 또는 fondly 기억하는 무엇이든 요청하면 omarchy-make-screensaver 스킬이 거기서부터 맡아줍니다. 다른 사람이 만든 화면 보호기는 [플러그인](46-shell-plugins.md)처럼 여러분의 기계에서 실행되는 코드이므로, 신뢰하는 사람의 것만 설치하세요. 대부분의 가상 머신처럼 그릴 GPU가 없는 기계에서는 무엇을 선택했든 Omarchy가 Terminal Effects를 표시합니다.

### 잠금 화면

`Super + Ctrl + L`을 누르면 기계가 잠깁니다. 그러면 Omarchy 셸의 잠금 화면이 실행되고, 디스플레이가 비워지고, 잘못된 알파벳으로 비밀번호를 입력하지 않도록 키보드 레이아웃이 첫 번째 레이아웃으로 재설정되며, 실행 중이라면 나가는 길에 1Password도 잠깁니다.

잠금 화면은 비밀번호를 받으며, 설정해 두었다면 지문도 받습니다. 그 방법과 다른 인증 방법은 [하드웨어 인증](38-hardware-authentication.md)에서 다룹니다.

`omarchy lock screen layout`은 모양을 선택합니다: 비밀번호 필드만 표시하는 `field`, 그 위에 큰 시계를 표시하는 `clock`, 구석에 작은 시계를 표시하는 `corner`, 드라이브 잠금을 해제하는 화면과 같은 화면인 `splash` 중 하나입니다. `omarchy lock screen blur off`는 배경화면을 선명하게 유지하고, `omarchy-shell lock preview`는 잠그지 않고 결과를 보여줍니다. 일부 테마는 자체 잠금 화면을 가져오며, 다음 테마로 전환하면 여러분의 잠금 화면이 돌아옵니다.
