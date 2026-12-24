# 키보드, 마우스, 트랙패드

키보드 레이아웃과 입력 언어는 Omarchy 메뉴(`Super + Space`)에서 _설정 > 키보드_ 아래에서 선택합니다. 키 반복 속도, 포인터 감도, 자연스러운 스크롤, 트랙패드 제스처 같은 더 세밀한 항목은 _설정 > 입력_에서 설정하며, 그러면 편집기에서 입력 설정이 열립니다. 거기서 설정한 내용은 무엇이든 Omarchy의 기본값을 대체합니다.

## 키보드 레이아웃

_설정 > 키보드 > 레이아웃_ 아래에서 영어와 프랑스어처럼 입력에 사용할 레이아웃을 선택하세요. 선택지는 설치 프로그램에서 제시했던 것과 같습니다. 레이아웃이 두 개 이상이면 `Super + I`를 눌러 차례로 전환하고 `Super + Shift + I`를 눌러 되돌아가거나, 상단 바 오른쪽에 나타나는 키보드 표시기를 사용하세요.

## 키보드, 마우스, 트랙패드 조정하기

Hyprland에서는 모든 입력 장치를 아주 세밀하게 구성할 수 있습니다. 키 반복을 엄청나게 빠르게 바꾸거나 트랙패드에서 자연스러운 스크롤을 사용하게 할 수 있습니다. 다음은 _설정 > 입력_ 아래에 넣을 내용의 예입니다:

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Hyprland 위키에서 [모든 입력 옵션을 볼 수 있습니다](https://wiki.hypr.land/Configuring/Basics/Variables/#input).

### 컴포즈 키

CapsLock은 평소처럼 Caps Lock으로 동작하고, `Shift + CapsLock`은 컴포즈 키, 즉 [빠른 이모지](10-hotkeys.md#quick-emojis)와 [다른 완성 기능](10-hotkeys.md#quick-completions)을 시작하는 키입니다. 컴포즈 키를 다른 곳에 두고 싶다면 `kb_options`에서 `omarchy:shift_caps_compose`를 교체하세요. 예를 들어, 다음은 컴포즈 키를 Right Alt로 옮깁니다:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt를 Super로 사용하기

일부 키보드에서는 Windows 키나 Cmd 키를 Super로 쓰기가 불편합니다. 다음 변경으로 Alt와 바꿀 수 있습니다:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### 기능 키

랩톱 키보드의 맨 윗줄은 기본적으로 미디어 키(볼륨, 밝기 등)를 보내고, `Fn`을 누른 채로 있으면 F1-F12를 사용할 수 있습니다. `Fn + Esc`를 누르면 그 반대로 잠기며, 다시 누를 때까지 유지됩니다.

대부분의 키보드는 그 잠금 상태를 스스로 기억합니다. ASUS 랩톱과 Apple식 키보드는 Linux에 맡기는데, Linux는 부팅할 때마다 미디어 키로 시작합니다. 대신 F1-F12로 시작하게 하려면 `omarchy device keyboard toprow fnkeys`를 실행하세요(되돌리려면 `omarchy device keyboard toprow mediakeys`). 일부 랩톱에서는 재부팅한 뒤에 적용됩니다. Apple Silicon Mac은 자체 설정을 유지합니다.

## 트랙패드 제스처

트랙패드를 스와이프해 데스크톱을 이동하세요:

| 제스처 | 동작 |
| --- | --- |
| 세 손가락 왼쪽 / 오른쪽 | 이전 / 다음 워크스페이스(빈 워크스페이스 포함) |
| 세 손가락 위로 | AI 콘솔 켜기/끄기 |
| 세 손가락 아래로 | Omarchy 메뉴 열기 |
| 네 손가락 왼쪽 / 오른쪽 | 활성 창을 이전 / 다음 워크스페이스로 이동 |
| 네 손가락 아래로 | 전체 화면 켜기/끄기 |

하나를 바꾸려면 _설정 > 입력_ 아래에서 먼저 해제(unset)한 뒤 자신만의 [터치패드 제스처](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)를 추가하세요. Hyprland는 같은 손가락 수와 방향에 두 개의 제스처를 허용하지 않기 때문입니다:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy의 제스처를 모두 끄려면 Omarchy 기본값이 로드되기 전에 `~/.config/hypr/hyprland.lua` 맨 위쪽 근처에 `omarchy_default_gestures = false`를 설정하세요.

햅틱 터치패드가 있는 Dell XPS 랩톱에서는 _트리거 > 하드웨어 > 터치패드 햅틱_ 아래에서 클릭 강도를 낮음, 중간, 높음으로 설정할 수도 있습니다.

## 중국어, 일본어, 한국어로 입력하기

이 언어들은 입력 방식을 통해 입력합니다. 일반 키보드로 소리나 획을 입력하면 입력 방식이 이를 문자로 바꿉니다. Omarchy는 입력 방식을 대신 설정해 주고 모든 언어에 동일한 전환 단축키를 제공합니다.

### 설정하기

설치할 때 설치 프로그램이 키보드를 물으면 Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin), 또는 Hong Kong (Cangjie)를 선택하세요. Omarchy는 오프라인 첫 부팅 설정을 포함해 키보드와 그에 맞는 입력 방식을 자동으로 구성합니다.

| 설치 프로그램 선택 | 입력 방식 |
| --- | --- |
| Japanese | Mozc |
| Japanese (US keyboard) | US 키보드 레이아웃을 사용하는 Mozc |
| Korean | 표준 두벌식 한글 |
| Chinese (Simplified, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | Chewing, 표준 Zhuyin 배열 |
| Hong Kong (Cangjie) | Cangjie, 홍콩 문자 형태 사용 |

설치 후에는 _설정 > 키보드 > 입력 방식_ 아래에서 입력 방식을 추가하거나 제거하세요. _레이아웃_처럼, 이 선택기는 현재 선택 항목에 체크 표시가 된 상태로 Omarchy 메뉴 안에서 열립니다. 클릭하거나 `Enter`를 눌러 선택을 켜고 끄면 각 변경이 즉시 적용됩니다. 입력 방식을 선택 해제하면 제거하지 않고 전환 순서에서만 빠지며, 키보드 레이아웃은 계속 사용할 수 있습니다.

입력 언어를 선택해도 데스크톱 언어는 바뀌지 않습니다. 반대로 _설정 > 지역 > 언어_ 아래에서 일본어, 한국어, 중국어를 선택하면 아직 입력 방식이 없을 때 해당 입력 방식이 추가됩니다.

### 입력 중에 전환하기

입력은 라틴 모드에서 시작합니다.

| 키 | 동작 |
| --- | --- |
| `Super + I` | 다음 입력 방식이나 키보드 레이아웃으로 순환 |
| `Super + Shift + I` | 반대로 순환하므로, 세 개가 구성되어 있으면 이웃한 두 항목 사이를 오갈 수 있습니다 |
| `Shift`만 탭하기 | Pinyin 같은 입력 방식에서 라틴 문자로 빠져나왔다가 다음 탭에서 다시 돌아갑니다. Sogou, Microsoft Pinyin, macOS가 동작하는 방식과 같습니다. `Shift`와 문자를 함께 누르면 여전히 대문자가 입력됩니다. |
| 全角/半角 (Japanese keyboards) | 일본어 입력 켜기/끄기 |
| 変換 / 無変換 (Japanese keyboards) | 일본어 입력 켜기 / 끄기 |
| 한/영 (Korean) | 한글 켜기/끄기 |
| 한자 (Korean) | 한자로 변환 |

한국어에서는 전용 키가 있는 키보드를 쓰든, 많은 랩톱처럼 Right Alt와 Right Ctrl을 보내는 키보드를 쓰든 한/영과 한자가 동작합니다. 따라서 거기서 Right Alt와 Right Ctrl은 일반 수정자 키가 아니며, 받아쓰기는 `Alt + Space`로 켜고 끕니다.

키보드 레이아웃이나 입력 방식이 두 개 이상이면 키보드 표시기가 상단 바 오른쪽에 나타납니다. 클릭하면 입력 언어를 전환할 수 있습니다. 일본어는 히라가나를 あ로 표시합니다. 키보드 레이아웃도 여러 개라면 표시기를 마우스 오른쪽 버튼으로 클릭해 레이아웃을 순환하세요.

일본어 문자 선택지 중에서 고르려면 일본어로 전환하고 `nihongo` 같은 단어를 입력한 뒤 `Space`를 두 번 누르세요. `Enter`를 누르면 선택한 항목이 확정됩니다.

### 알아 두면 좋은 점

- Dvorak, Colemak, AZERTY로 라틴 문자를 입력할 때도 한글, Zhuyin, Cangjie 키는 표준 위치를 유지합니다. 오래된 버전의 Omarchy에서 한글 또는 Chewing을 추가한 탓에 그렇지 않다면 _설정 > 키보드 > 입력 방식_ 아래에서 선택을 해제했다가 다시 선택해 키를 그 위치로 이동하세요. Omarchy는 이미 입력에 사용 중인 엔진은 그대로 둡니다.
- `Ctrl + Space`는 Tmux와 Herdr용으로 계속 사용할 수 있고, `Shift + CapsLock`은 계속 컴포즈 키입니다.
- `Super + I`는 이미 사용하는 Fcitx 전환 키와 함께 동작하며, 사용자 지정 전환 키도 그대로 유지됩니다. 단축키는 _설정 > 키보드 > 키 바인딩_ 아래에서 재정의할 수 있습니다.
- Quick, Boshiamy, Array는 Cangjie와 같은 패키지에 들어 있으며 _입력 방식_ 선택기에 나타납니다.
- 입력 방식과 컴포즈 키는 모두 모든 세션에서 이미 실행 중인 [Fcitx5](https://fcitx-im.org/) 서비스에서 실행됩니다. 다른 엔진 레이아웃이나 키를 사용하려면 `omarchy pkg add fcitx5-configtool`로 설정 도구를 설치하고 터미널에서 실행하세요.

### 터미널에서

`omarchy setup keyboard`와 `omarchy setup input`은 메뉴와 같은 선택기를 엽니다. 언어를 하나 직접 추가하려면 `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, 또는 `cangjie5`를 사용하세요.
