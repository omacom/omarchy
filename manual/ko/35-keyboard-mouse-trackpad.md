# 키보드, 마우스, 트랙패드

키보드 레이아웃과 입력 언어는 Omarchy 메뉴(`Super + Space`)에서 _Setup > Keyboard_ 아래에서 선택한다. 키 반복 속도, 포인터 감도, 자연스러운 스크롤, 트랙패드 제스처 같은 더 세밀한 설정은 _Setup > Input_ 아래에서 설정하며, 여기서 입력 설정이 편집기로 열린다. 여기서 설정한 내용은 무엇이든 Omarchy의 기본값을 대체한다.

## 키보드 레이아웃

English와 French처럼 입력에 사용하는 레이아웃은 _Setup > Keyboard > Keyboard Inputs_ 아래에서 선택한다. 선택지는 설치 프로그램에서 제공한 것과 같다. 레이아웃이 두 개 이상이면 `Super + I`를 눌러 차례로 전환하고 `Super + Shift + I`를 눌러 거꾸로 전환하거나, 상단 바 오른쪽에 나타나는 키보드 인디케이터를 사용하면 된다.

## 키보드, 마우스, 트랙패드 조정하기

Hyprland에서는 모든 입력 장치를 아주 세밀하게 설정할 수 있다. 키보드 반복을 엄청나게 빠르게 바꾸거나 트랙패드에서 자연스러운 스크롤을 사용하게 할 수 있다. _Setup > Input_ 아래에 넣을 내용의 예시는 다음과 같다:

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

Hyprland 위키에서 [모든 입력 옵션 보기](https://wiki.hypr.land/Configuring/Basics/Variables/#input)를 확인할 수 있다.

### 컴포즈 키

CapsLock은 평소에는 일반적인 Caps Lock으로 작동하고, `Shift + CapsLock`은 컴포즈 키, 즉 [빠른 이모지](10-hotkeys.md#quick-emojis)와 [다른 완성 기능](10-hotkeys.md#quick-completions)을 시작하는 키이다. 컴포즈 키를 다른 곳에 두고 싶다면 `kb_options`에서 `omarchy:shift_caps_compose`를 바꾸면 된다. 예를 들어, 다음은 컴포즈 키를 Right Alt로 옮긴다:

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Alt를 Super로 사용하기

일부 키보드에서는 Windows 키나 Cmd 키를 Super로 쓰는 것이 편하지 않다. 다음 변경으로 Alt와 맞바꿀 수 있다:

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### 기능 키

노트북 키보드의 맨 윗줄은 기본적으로 미디어 키(볼륨, 밝기 등)를 보내고, `Fn`을 누르고 있으면 F1-F12가 된다. `Fn + Esc`를 누르면 그 반대 방식으로 고정되며, 다시 누를 때까지 유지된다.

대부분의 키보드는 그 고정 상태를 스스로 기억한다. ASUS 노트북과 Apple 스타일 키보드는 이를 Linux에 맡기는데, Linux는 부팅할 때마다 미디어 키로 시작한다. 대신 F1-F12로 시작하게 하려면 `omarchy device keyboard toprow fnkeys`를 실행한다(되돌리려면 `omarchy device keyboard toprow mediakeys`). 일부 노트북에서는 재부팅한 뒤에 적용된다. Apple Silicon Mac은 자체 설정을 유지한다.

## 트랙패드 제스처

트랙패드에서 스와이프하여 데스크톱을 이동한다:

| 제스처 | 동작 |
| --- | --- |
| 세 손가락 왼쪽 / 오른쪽 | 이전 / 다음 워크스페이스(빈 워크스페이스 포함) |
| 세 손가락 위 | AI 콘솔 토글 |
| 세 손가락 아래 | Omarchy 메뉴 열기 |
| 네 손가락 왼쪽 / 오른쪽 | 활성 창을 이전 / 다음 워크스페이스로 이동 |
| 네 손가락 아래 | 전체 화면 토글 |

하나를 바꾸려면 먼저 _Setup > Input_ 아래에서 해제(unset)한 뒤 자신만의 [touchpad gesture](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/)를 추가한다. Hyprland는 같은 손가락 개수와 같은 방향에 제스처 두 개를 허용하지 않기 때문이다:

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Omarchy의 제스처를 모두 끄려면, Omarchy의 기본값이 로드되기 전인 `~/.config/hypr/hyprland.lua`의 상단 근처에 `omarchy_default_gestures = false`를 설정한다.

햅틱 터치패드가 있는 Dell XPS 노트북에서는 _Trigger > Hardware > Touchpad Haptics_ 아래에서 클릭 강도를 low, mid, high 중에서 설정할 수도 있다.

## 중국어, 일본어, 한국어로 입력하기

이 언어들은 입력 방식을 통해 입력한다: 일반 키보드로 소리나 획을 입력하면 입력 방식이 이를 문자로 변환한다. Omarchy는 입력 방식을 설정해 주고 모든 언어에 동일한 전환 단축키를 제공한다.

### 설정하기

설치할 때, 설치 프로그램이 키보드를 물으면 Japanese, Korean, Chinese (Simplified, Pinyin), Taiwan (Zhuyin), 또는 Hong Kong (Cangjie)을 선택한다. Omarchy는 키보드와 그에 맞는 입력 방식을 자동으로 설정하며, 오프라인 첫 부팅 설정 중에도 마찬가지이다.

| 설치 프로그램 선택 | 입력 방식 |
| --- | --- |
| 일본어 | Mozc |
| 일본어(미국 키보드) | 미국 키보드 레이아웃을 사용하는 Mozc |
| 한국어 | 표준 두벌식 한글 |
| 중국어(간체, Pinyin) | Pinyin |
| Taiwan (Zhuyin) | 표준 Zhuyin 배열의 Chewing |
| Hong Kong (Cangjie) | Hong Kong 문자 형식을 사용하는 Cangjie |

설치한 뒤에는 _Setup > Keyboard > Input Methods_ 아래에서 입력 방식을 추가하거나 제거한다. _Keyboard Inputs_와 마찬가지로, 이 선택 도구는 현재 선택 항목이 체크된 상태로 Omarchy 메뉴 안에 열린다. 클릭하거나 `Enter`를 눌러 선택을 토글하면 각 변경이 즉시 적용된다. 입력 방식을 선택 해제하면 제거하지 않고 전환 순서에서만 빠지며, 키보드 레이아웃은 계속 사용할 수 있다.

입력 언어를 선택해도 데스크톱 언어는 바뀌지 않는다. 반대로 _Setup > Region > Language_ 아래에서 Japanese, Korean, Chinese를 선택하면, 아직 입력 방식이 없을 때 해당 입력 방식이 추가된다.

### 입력 중 전환하기

입력은 Latin 모드에서 시작한다.

| 키 | 동작 |
| --- | --- |
| `Super + I` | 다음 입력 방식이나 키보드 레이아웃으로 전환 |
| `Super + Shift + I` | 거꾸로 전환하므로, 세 개가 설정되어 있으면 이웃한 두 항목 사이를 오갈 수 있다 |
| `Shift`만 단독으로 탭 | Pinyin 같은 입력 방식에서 빠져나와 Latin 문자로 전환하고, 다음 탭에서 다시 돌아간다. Sogou, Microsoft Pinyin, macOS가 작동하는 방식과 같다. `Shift`와 문자를 함께 누르면 여전히 대문자가 입력된다. |
| 全角/半角(일본어 키보드) | 일본어 입력 토글 |
| 変換 / 無変換(일본어 키보드) | 일본어 입력 켜기 / 끄기 |
| 한/영 (Korean) | 한글 켜기/끄기 전환 |
| 한자 (Korean) | 한자로 변환 |

한국어의 경우, 키보드에 전용 키가 있어 한/영과 한자를 보내든, 많은 노트북처럼 그 키가 Right Alt와 Right Ctrl을 보내든 둘 다 작동한다. 따라서 그곳에서는 Right Alt와 Right Ctrl이 일반적인 수정자 키가 아니며, 받아쓰기는 대신 `Alt + Space`로 토글된다.

키보드 레이아웃이나 입력 방식이 두 개 이상이 되면 키보드 인디케이터가 상단 바 오른쪽에 나타난다. 이를 클릭하여 입력 언어를 전환한다; 일본어는 히라가나를 나타내는 あ를 표시한다. 키보드 레이아웃도 여러 개라면 인디케이터를 마우스 오른쪽 버튼으로 클릭하여 레이아웃을 차례로 전환한다.

일본어 문자 후보 중에서 선택하려면 일본어로 전환하고 `nihongo` 같은 단어를 입력한 뒤 `Space`를 두 번 누른다. `Enter`를 눌러 선택을 확정한다.

### 알아두면 좋은 점

- Hangul, Zhuyin, Cangjie 키는 Dvorak, Colemak, AZERTY로 Latin 문자를 입력할 때도 표준 위치를 유지한다. 이전 버전의 Omarchy에서 Hangul이나 Chewing을 추가한 탓에 그렇지 않다면, _Setup > Keyboard > Input Methods_ 아래에서 선택을 해제했다가 다시 선택하여 키를 그 위치로 이동시킨다. Omarchy는 이미 입력에 사용하고 있는 엔진은 그대로 둔다.
- `Ctrl + Space`는 Tmux와 Herdr에서 계속 사용할 수 있고, `Shift + CapsLock`은 계속 컴포즈 키이다.
- `Super + I`는 이미 사용 중인 Fcitx 전환 키와 함께 작동하고, 사용자 지정 전환 키는 그대로 보존된다. 단축키는 _Setup > Keyboard > Keybindings_ 아래에서 재정의할 수 있다.
- Quick, Boshiamy, Array는 Cangjie와 같은 패키지에 포함되어 _Input Methods_ 선택 도구에 나타난다.
- 입력 방식과 컴포즈 키는 모두 모든 세션에서 이미 실행 중인 [Fcitx5](https://fcitx-im.org/) 서비스에서 실행된다. 대체 엔진 레이아웃이나 키를 사용하려면 `omarchy pkg add fcitx5-configtool`로 설정 도구를 설치하고 터미널에서 실행한다.

### 터미널에서

`omarchy setup keyboard`와 `omarchy setup input`은 메뉴와 같은 선택 도구를 연다. 언어를 하나 직접 추가하려면 `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing`, `cangjie5`를 사용한다.
