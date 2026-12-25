# 키보드, 마우스, 트랙패드

키보드 레이아웃과 입력 언어는 Omarchy 메뉴(`Super + Space`)에서 _설정 > 키보드_ 아래에서 선택합니다. 키 반복 속도, 포인터 감도, 자연 스크롤, 트랙패드 제스처처럼 더 세밀한 항목은 모두 _설정 > 하드웨어 > 입력_ 아래에서 설정하며, 여기서 입력 설정이 편집기로 열립니다. 거기에 설정한 내용은 Omarchy의 기본값을 대체합니다.

## 키보드 레이아웃

_설정 > 키보드 > 레이아웃_ 아래에서 영어와 프랑스어처럼 입력에 사용할 레이아웃을 선택하세요. 선택지는 설치 프로그램에서 제공했던 것과 같습니다. 레이아웃이 두 개 이상이면 `Super + I`를 눌러 차례로 순환하고 `Super + Shift + I`를 눌러 거꾸로 이동하거나, 상단 바 오른쪽에 나타나는 키보드 표시기를 사용하세요.

## 키보드, 마우스, 트랙패드 조정하기

Hyprland에서는 모든 입력을 아주 세밀하게 구성할 수 있습니다. 키보드 반복을 초음속으로 빠르게 바꾸거나 트랙패드가 자연 스크롤을 사용하도록 할 수 있습니다. _설정 > 하드웨어 > 입력_ 아래에 넣을 내용의 예시는 다음과 같습니다:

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

Hyprland 위키에서 [모든 입력 옵션을 볼](https://wiki.hypr.land/Configuring/Basics/Variables/#input) 수 있습니다.

### Compose 키

CapsLock은 일반적인 Caps Lock으로 작동하고, `Shift + CapsLock`은 Compose 키입니다. 이 키는 [빠른 이모지](10-hotkeys.md#quick-emojis)와 [기타 완성 기능](10-hotkeys.md#quick-completions)을 시작하는 키입니다. Compose 키를 다른 위치에 두고 싶다면 `kb_options`에서 `omarchy:shift_caps_compose`를 바꾸세요. 예를 들어, 다음은 Compose 키를 Right Alt로 옮깁니다:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt를 Super로 사용하기

일부 키보드에서는 Windows 키나 Cmd 키를 Super로 쓰기가 편하지 않습니다. 다음 변경으로 이를 Alt와 바꿀 수 있습니다:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### 기능 키

노트북 키보드의 맨 윗줄은 기본적으로 미디어 키(볼륨, 밝기 등)를 보내고, `Fn`을 누른 채로 있으면 F1-F12가 됩니다. `Fn + Esc`를 누르면 그 반대 방식으로 잠기고, 다시 누를 때까지 유지됩니다.

대부분의 키보드는 그 잠금 상태를 스스로 기억합니다. ASUS 노트북과 Apple 스타일 키보드는 Linux에 이를 맡기는데, Linux는 부팅할 때마다 미디어 키로 시작합니다. 대신 F1-F12로 시작하게 하려면 `omarchy device keyboard toprow fnkeys`를 실행하세요(되돌리려면 `omarchy device keyboard toprow mediakeys`). 일부 노트북에서는 재부팅한 뒤에 적용됩니다. Apple Silicon Mac은 자체 설정을 유지합니다.

## 트랙패드 제스처

트랙패드를 스와이프해서 데스크톱을 돌아다니세요:

| 제스처 | 동작 |
| --- | --- |
| 세 손가락 왼쪽 / 오른쪽 | 빈 워크스페이스를 포함해 이전 / 다음 워크스페이스로 이동 |
| 세 손가락 위로 | AI 콘솔 토글 |
| 세 손가락 아래로 | Omarchy 메뉴 열기 |
| 네 손가락 왼쪽 / 오른쪽 | 활성 창을 이전 / 다음 워크스페이스로 이동 |
| 네 손가락 아래로 | 전체 화면 토글 |

하나를 바꾸려면 먼저 _설정 > 하드웨어 > 입력_ 아래에서 해당 제스처를 해제한 뒤에 자신만의 [터치패드 제스처](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)를 추가하세요. Hyprland는 같은 손가락 수와 같은 방향에 제스처 두 개를 허용하지 않기 때문입니다:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy의 모든 제스처를 끄려면 Omarchy의 기본값이 로드되기 전인 `~/.config/hypr/hyprland.lua`의 상단 부근에 `omarchy_default_gestures = false`를 설정하세요.

햅틱 터치패드가 있는 Dell XPS 노트북에서는 _트리거 > 하드웨어 > 터치패드 햅틱_ 아래에서 클릭 강도를 낮음, 중간, 높음 중에서 설정할 수도 있습니다.

## 중국어, 일본어, 한국어 입력하기

이러한 언어는 입력 방식을 통해 입력합니다. 일반 키보드로 소리나 획을 입력하면 입력 방식이 이를 문자로 변환합니다. Omarchy가 입력 방식을 설정해 주며, 모든 언어에 같은 전환 단축키를 제공합니다.

### 설정하기

설치할 때 설치 프로그램이 키보드를 물을 때 일본어, 한국어, 중국어(간체, Pinyin), 대만(Zhuyin) 또는 홍콩(Cangjie)을 선택하세요. Omarchy는 키보드와 그에 맞는 입력 방식을 자동으로 구성합니다. 오프라인 최초 부팅 설정 중에도 마찬가지입니다.

| 설치 프로그램 선택 항목 | 입력 방식 |
| --- | --- |
| 일본어 | Mozc |
| 일본어(미국식 키보드) | 미국식 키보드 레이아웃을 사용하는 Mozc |
| 한국어 | 표준 두벌식 한글 |
| 중국어(간체, Pinyin) | Pinyin |
| 대만(Zhuyin) | 표준 Zhuyin 배열의 Chewing |
| 홍콩(Cangjie) | 홍콩 문자 형태를 사용하는 Cangjie |

설치한 뒤에는 _설정 > 키보드 > 입력 방식_ 아래에서 입력 방식을 추가하거나 제거하세요. _레이아웃_과 마찬가지로, 선택기는 현재 선택된 항목에 체크가 표시된 상태로 Omarchy 메뉴 안에 열립니다. 선택 항목을 클릭하거나 `Enter`를 눌러 전환하세요. 각 변경은 즉시 적용됩니다. 입력 방식을 선택 해제하면 설치를 제거하지 않고 순환 목록에서만 제거되며, 키보드 레이아웃은 계속 사용할 수 있습니다.

입력 언어를 선택해도 데스크톱 언어는 바뀌지 않습니다. 반대로 _설정 > 지역 > 언어_ 아래에서 일본어, 한국어 또는 중국어를 선택하면, 아직 입력 방식이 없을 때 그 입력 방식이 추가됩니다.

### 입력 중 전환하기

입력은 라틴 모드에서 시작합니다.

| 키 | 동작 |
| --- | --- |
| `Super + I` | 다음 입력 방식이나 키보드 레이아웃으로 순환 |
| `Super + Shift + I` | 거꾸로 순환하므로, 세 개가 구성되어 있으면 이웃한 두 항목 사이를 오갈 수 있습니다 |
| `Shift`를 단독으로 탭하기 | Pinyin 같은 입력 방식에서 라틴 문자로 빠져나오고, 다시 탭하면 돌아옵니다. Sogou, Microsoft Pinyin, macOS가 작동하는 방식과 같습니다. `Shift`와 문자를 함께 누르면 여전히 대문자가 입력됩니다. |
| 全角/半角(일본어 키보드) | 일본어 입력 토글 |
| 変換 / 無変換(일본어 키보드) | 일본어 입력 켜기 / 끄기 |
| 한/영(한국어) | 한글 켜기와 끄기 전환 |
| 한자(한국어) | 한자로 변환 |

한국어에서는 키보드에 전용 키가 있어 한/영과 한자를 보내든, 많은 노트북처럼 Right Alt와 Right Ctrl을 보내든 둘 다 작동합니다. 따라서 한국어 입력에서는 Right Alt와 Right Ctrl이 단순한 수정자 키가 아니며, 받아쓰기는 대신 `Alt + Space`로 전환됩니다.

키보드 레이아웃이나 입력 방식이 두 개 이상일 때 상단 바 오른쪽에 키보드 표시기가 나타납니다. 클릭하면 입력 언어를 전환할 수 있습니다. 일본어는 히라가나를 あ로 표시합니다. 키보드 레이아웃도 여러 개라면 표시기를 마우스 오른쪽 버튼으로 클릭해 레이아웃을 순환하세요.

일본어 문자 선택지를 고르려면 일본어로 전환하고 `nihongo` 같은 단어를 입력한 다음 `Space`를 두 번 누르세요. `Enter`를 누르면 선택이 확정됩니다.

### 알아 두면 좋은 점

- Dvorak, Colemak 또는 AZERTY로 라틴 문자를 입력할 때도 한글, Zhuyin, Cangjie 키는 표준 위치를 유지합니다. 여러분의 키가 그렇지 않다면 이전 버전의 Omarchy에서 한글이나 Chewing을 추가했기 때문일 수 있으니, _설정 > 키보드 > 입력 방식_ 아래에서 선택을 해제했다가 다시 선택해 키를 그 위치로 옮기세요. Omarchy는 이미 입력에 쓰고 있는 엔진은 그대로 둡니다.
- `Ctrl + Space`는 Tmux와 Herdr용으로 계속 사용할 수 있고, `Shift + CapsLock`은 계속 Compose 키입니다.
- `Super + I`는 이미 사용 중인 Fcitx 전환 키와 함께 작동하며, 사용자 지정 전환 키도 보존됩니다. 단축키는 _설정 > 키보드 > 키 바인딩_ 아래에서 재정의할 수 있습니다.
- Quick, Boshiamy, Array는 Cangjie와 같은 패키지에 들어 있으며 _입력 방식_ 선택기에 나타납니다.
- 입력 방식과 Compose 키는 모두 모든 세션에서 이미 실행 중인 [Fcitx5](https://fcitx-im.org/) 서비스에서 실행됩니다. 대체 엔진 레이아웃이나 키를 사용하려면 `omarchy pkg add fcitx5-configtool`로 그 설정 도구를 설치하고 터미널에서 실행하세요.

### 터미널에서

`omarchy setup keyboard`와 `omarchy setup input`은 메뉴에서와 같은 선택기를 엽니다. 언어 하나를 직접 추가하려면 `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` 또는 `cangjie5`를 사용하세요.
