# 모니터

화면에 관한 거의 모든 설정은 한곳에 있다: 상단 바의 디스플레이 패널이다. 디스플레이 아이콘을 클릭하거나 `Super + Ctrl + D`를 눌러 연다. 각 모니터의 배율, 밝기, 해상도, 주사율, 회전, 위치는 물론 데스크톱 전체의 텍스트 크기까지 여기서 설정한다. 이 장에서는 패널과 함께 쓰는 단축키, 그리고 패널이 닿지 못하는 몇 가지를 위한 설정 파일을 다룬다.

![텍스트 크기 슬라이더, 1x부터 4x까지의 배율 버튼, 두 대의 모니터 레이아웃이 있는 디스플레이 패널](images/monitors-display-panel.webp)

### 배율

배율은 모든 것을 얼마나 크게 그릴지를 정한다. Omarchy는 Hyprland가 모니터마다 배율을 고르게 두므로, 밀도가 낮은 디스플레이가 억지로 2x가 되지 않는다. 27"나 32" 4K 같은 화면에서 고른 값이 마음에 들지 않으면 이렇게 바꾸면 된다:

- 디스플레이 패널(`Super + Ctrl + D`)에서 배율을 고르거나
- `Super + /`로 더 크게, `Super + Alt + /`로 더 작게 주요 배율(1x, 1.25x, 1.5x, 2x, 3x, 4x)을 오간다.

어느 쪽이든 변경은 포커스가 있는 모니터에만 적용되므로, 노트북 화면과 외부 디스플레이가 각자 다른 배율을 가질 수 있다.

패널에서 고른 값은 물리 모니터별로 `~/.local/state/omarchy/monitors/settings`에 저장되므로 재부팅 뒤에도 유지되고, 다음에 그 모니터를 어느 포트나 독에 꽂든 따라간다.

#### 일부 앱이 너무 크게 나올 때

GTK와 X11 앱은 모든 화면에서 하나의 배율을 공유한다. Omarchy는 디스플레이 패널을 열기도 전에, 연결된 모니터 중 가장 낮은 배율을 정수로 반올림해 `GDK_SCALE`을 설정한다. 서로 다른 두 화면에서는 그 앱들이 밀도가 더 높은 쪽에서 조금 작아 보일 수 있다.

자동 배율이 디스플레이에 맞지 않으면 패널에서 배율을 고르고, 잘못 보이는 앱을 다시 시작하라. 런처에서 연 앱이 여전히 이전 배율을 쓰면 로그아웃했다가 다시 로그인하라. `~/.config/hypr/monitors.lua`에 `hl.env("GDK_SCALE", "1")` 같은 줄을 넣어 `GDK_SCALE`을 직접 설정할 수도 있다. 연결된 모니터에 대해 패널에 저장된 배율이 우선한다.

### 텍스트 키우거나 줄이기

모니터 배율은 모든 것의 크기를 바꾼다. _텍스트_만 키우거나 줄이고 싶다면 디스플레이 패널의 텍스트 크기 슬라이더나, 그 뒤에 있는 명령을 쓰면 된다:

```
omarchy display text size 14
```

9부터 20 사이의 픽셀 크기를 받으며, Omarchy 셸, GTK 애플리케이션, 터미널을 함께 움직여 데스크톱 전체의 비율이 유지된다. 인수 없이 실행하면 현재 값을 알 수 있고, `omarchy display text size reset`을 실행하면 기본값으로 돌아간다. Foot 하나만 뒤처진다: 설정을 다시 불러올 방법이 없어서, 실행 중인 터미널은 새 터미널을 열 때까지 예전 크기를 유지한다.

### 밝기 조절

모니터 밝기는 밝기 올리기/내리기 전용 기능 키로 조절한다. 키를 누를 때 `Shift`를 함께 누르면 최대 또는 최소 밝기로 간다. 키는 포커스가 있는 디스플레이를 제어하므로, 외부 모니터도 노트북 화면과 똑같이 조절된다. 모니터가 노출하는 커널 백라이트를 통하거나, DDC/CI(케이블을 통해 모니터를 제어하는 표준)를 통한다.

### 노트북 디스플레이 확장 및 미러링

외부 화면을 노트북에 연결하면 디스플레이가 자동으로 확장된다. 디스플레이 패널의 _Extend_ | _Mirror_, Omarchy 메뉴의 _Trigger > Hardware_, 또는 `Super + Ctrl + Alt + Delete`로 미러링으로 바꿀 수 있다. 특히 외부 화면이 프로젝터이고, 작업하면서 무언가를 보여주고 싶을 때 유용하다.

확장 중일 때 노트북 뚜껑을 닫으면 내장 화면이 자동으로 꺼지고, 뚜껑을 열면 다시 켜진다. Omarchy 메뉴의 _Trigger > Hardware_나 `Super + Ctrl + Delete`로 수동으로 제어할 수도 있다.

뚜껑을 닫았을 때 어떻게 되는지는 전원과 화면 상황에 따라 다르다:

| 상황 | 뚜껑을 닫으면 |
| --- | --- |
| 전원 연결됨, 외부 화면 연결됨 | 외부 화면이 잠시 끊겨도 노트북은 깨어 있는 상태를 유지한다 |
| 전원 연결됨, 외부 화면 없음 | 노트북이 잠기지만 절전 모드로 들어가지 않는다 |
| 배터리 사용 중 | 노트북이 평소처럼 일시 중단된다 |

### 여러 화면 배열하기

디스플레이 패널은 화면들이 놓인 위치 그대로 그려준다: 하나를 다른 하나의 옆면에 끌어다 붙이면 그곳으로 이동하고, 배열은 각 모니터의 다른 설정과 함께 저장된다.

패널이 다루지 못하는 것은 `~/.config/hypr/monitors.lua`에 `hl.monitor` 항목을 추가하면 된다. 이 파일에는 모니터를 꺼 두는 방법, 패널이 제공하지 않는 모드, 10비트 색상, 가변 주사율에 대한 주석 예시가 들어 있으며, 나머지는 [Hyprland 모니터 문서](https://wiki.hypr.land/Configuring/Basics/Monitors/)에 있다. 여러 화면의 위치를 잡는 데 도움을 주는 TUI가 필요하다면 [Hyprmon](https://github.com/erans/hyprmon/)도 살펴보라.

Omarchy는 `monitors.lua`를 절대 편집하지 않으며, 패널에서 한 선택은 그 파일에 있는 같은 모니터에 대한 어떤 규칙보다 우선한다. 모니터를 전적으로 그 파일에서 설정하고 싶다면 `omarchy_monitor_panel_settings = false`를 추가하면 된다. 그러면 패널의 변경은 Hyprland가 다시 불러올 때까지만 유지된다.

### 화면 사이 이동

방향 키는 레이아웃에서 한 변을 공유하는 모니터 사이에서 동작한다. 한 모서리에서만 닿거나 사이에 간격이 있는 화면은 이웃이 아니므로, 그 사이를 오가려면 `Ctrl + Alt + Tab`을 써야 한다.

| 단축키 | 모니터 간 동작 |
| --- | --- |
| `Super + Arrow` | 그 방향에 더 이상 창이 없을 때 그쪽 모니터로 포커스를 이동한다 |
| `Super + Shift + Arrow` | 그쪽 모니터에 있는 창과 맞바꾼다 |
| `Super + Alt + Arrow` | 창을 그쪽 모니터에 있는 그룹으로 이동한다 |
| `Super + Shift + Ctrl + Arrow` | 창을 그쪽 모니터로, 그 모니터가 보여주는 작업 공간 위로 이동한다 |
| `Super + Shift + Alt + Arrow` | 작업 공간을 그쪽 모니터로 이동하며, 번호가 비어 있으면 그 번호를 유지한다 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 레이아웃과 상관없이 다음 또는 이전 모니터로 포커스를 이동한다 |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | 현재 모니터에 머무른다 |

### 모니터별 작업 공간

모든 모니터는 각자 1부터 10까지의 작업 공간을 가지므로, `Super + 1`은 항상 현재 모니터의 첫 번째 작업 공간을 뜻한다.

특정 모니터에 대한 Hyprland [작업 공간 규칙](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/)이나 창 규칙을 직접 쓸 때만 나머지가 필요하다. 내부적으로 Hyprland는 여전히 모든 모니터에 걸쳐 작업 공간에 번호를 매긴다: 노트북 화면(또는 첫 번째 모니터)은 1–10, 다음 모니터는 11–20을 받는 식이며, 각 모니터는 꽂을 때마다 그 블록을 유지한다. 규칙에서는 그 번호를 써야 한다. 따라서 작업 공간 12는 두 번째 모니터의 두 번째 작업 공간이다. `~/.local/state/omarchy/monitors/workspaces`에 각 모니터가 어떤 블록을 가졌는지가 나열되어 있다.

### Apple 디스플레이

Apple 디스플레이를 쓰고 있다면, 포커스가 그 디스플레이에 있을 때 일반 키보드 밝기 키도 자동으로 동작한다. 디스플레이가 커널 백라이트를 노출하면 그것을 통해, 그렇지 않으면 `asdcontrol` 명령을 통해 동작한다.

Intel 기기에서는 일반 Thunderbolt 케이블로 Apple 디스플레이에 연결하라. Thunderbolt가 없는 다른 기기에서는 보통 [DP + USB-A -> USB-C 케이블](https://www.amazon.com/dp/B0BNX7MS6N)을 써야 동작한다. 그 케이블은 Studio Display의 스피커와 웹캠이 안정적으로 동작하게 해주는 것이기도 하다.

Apple 6K XDR 디스플레이를 쓰고 있다면 `hyprctl monitors` 목록에 유령 화면이 보일 수 있다. `~/.config/hypr/monitors.lua`에 `hl.monitor({ output = "DP-2", disabled = true })` 같은 것을 넣어 끌 수 있다.

### 어떤 모니터를 사야 할까

Omarchy는 2x가 가능한 레티나급 디스플레이에서 가장 좋다. 멋지고 선명한 프로그래머용 폰트를 얻으려면 이게 필요하고, 고해상도 화면을 단 거의 모든 새 프리미엄 노트북이 최적화되어 있는 것도 이쪽이다. 데스크톱에서는 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) 또는 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/)를 뜻한다.
