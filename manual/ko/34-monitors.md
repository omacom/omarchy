# 모니터

화면에 관한 거의 모든 것은 한 곳에서 설정합니다. 바로 상단 바의 디스플레이 패널로, 디스플레이 아이콘을 클릭하거나 `Super + Ctrl + D`를 눌러 엽니다. 각 모니터의 배율, 밝기, 해상도, 주사율, 회전과 위치는 물론 전체 데스크톱의 텍스트 크기까지 여기서 설정합니다. 이 장에서는 패널과 함께 쓰는 단축키, 그리고 패널이 닿지 못하는 몇 가지에 쓰는 설정 파일을 다룹니다.

![텍스트 크기 슬라이더, 1x부터 4x까지의 배율 버튼, 모니터 두 대의 레이아웃을 보여주는 디스플레이 패널](images/monitors-display-panel.webp)

### 배율

배율은 모든 것이 얼마나 크게 그려지는지를 정합니다. Omarchy는 Hyprland가 모니터마다 배율을 고르게 두므로, 밀도가 낮은 디스플레이가 강제로 2x가 되지 않습니다. 27"나 32" 4K에서처럼 고른 결과가 마음에 들지 않으면 이렇게 바꾸세요.

- 디스플레이 패널(`Super + Ctrl + D`)에서 배율을 고르거나,
- `Super + /`로 높이고 `Super + Alt + /`로 낮추면서 주요 배율(1x, 1.25x, 1.6x, 2x, 3x, 4x)을 단계별로 오가세요.

어느 쪽으로 바꾸든 변경은 포커스가 있는 모니터에만 적용되므로, 노트북 화면과 외부 디스플레이가 각자 자기 배율을 가질 수 있습니다.

패널에서 고른 값은 물리 모니터별로 `~/.local/state/omarchy/monitors/settings`에 저장되므로 재부팅 뒤에도 유지되고, 다음에 어떤 포트나 독에 꽂든 그 모니터를 따라갑니다.

#### 일부 앱이 지나치게 크게 나올 때

GTK와 X11 앱은 모니터별 배율의 예외입니다. 이 앱들은 모든 화면이 하나의 배율을 공유하는데, 이는 `GDK_SCALE`이라는 환경 변수로 정해지며, 디스플레이 패널에서 배율을 고르기 전까지는 2x 디스플레이용으로 그려진 상태로 시작합니다. 그래서 1080p나 1440p 디스플레이에서는 지나치게 크게 나올 수 있습니다.

해결법은 패널에서 그 모니터에 1x를 고른 뒤, 지나치게 크게 나온 앱을 종료하고 다시 여는 것입니다. 변경은 그 뒤에 시작한 애플리케이션에만 닿기 때문입니다. (창을 한 번에 모두 닫으려면 `Ctrl + Alt + Del`을 쓰면 됩니다!)

배율을 한 번 고르면 `GDK_SCALE`은 가장 낮은 배율의 모니터를 따르므로, 서로 다른 화면 두 대에서는 이 앱들이 다른 쪽에서 지나치게 커지는 대신 밀도가 높은 쪽에서 조금 작게 나옵니다.

### 텍스트를 더 크게 또는 더 작게 만들기

모니터 배율은 모든 것의 크기를 바꿉니다. 원하는 것이 더 크거나 더 작은 _텍스트_뿐이라면 디스플레이 패널의 텍스트 크기 슬라이더를 쓰거나, 그 뒤에 있는 명령을 쓰세요.

```
omarchy display text size 14
```

이는 9부터 20 사이의 픽셀 크기를 받으며 Omarchy 셸, GTK 애플리케이션, 터미널을 함께 움직이므로 전체 데스크톱의 비율이 유지됩니다. 인자 없이 실행하면 현재 값을 알 수 있고, `omarchy display text size reset`을 실행하면 기본값으로 돌아갑니다. Foot은 유일하게 뒤처지는 앱입니다. 설정을 다시 불러올 방법이 없어서, 실행 중인 터미널은 새 터미널을 열 때까지 예전 크기를 유지합니다.

### 밝기 제어

모니터 밝기는 밝기 올리기/내리기 전용 기능 키로 제어합니다. 이 키를 누를 때 `Shift`를 함께 누르면 최대 또는 최소 밝기로 이동합니다. 키는 포커스가 있는 디스플레이를 제어하므로, 외부 모니터도 노트북 화면과 같은 방식으로 조정됩니다. 모니터가 노출하는 커널 백라이트를 통하거나, DDC/CI(케이블을 통해 모니터를 제어하는 표준)를 통해서 조정합니다.

### 노트북 화면 확장 및 미러링

외부 화면을 노트북에 연결하면 디스플레이가 자동으로 확장됩니다. 디스플레이 패널의 _Extend_ | _Mirror_, Omarchy 메뉴의 _Trigger > Hardware_, 또는 `Super + Ctrl + Alt + Delete`를 써서 대신 미러링으로 바꿀 수 있습니다. 그 외부 화면이 프로젝터이고, 작업하면서 무언가를 보여주고 싶을 때 특히 유용합니다.

확장 중일 때 노트북 덮개를 닫으면 내부 화면이 자동으로 꺼지고, 덮개를 열면 다시 켜집니다. Omarchy 메뉴의 _Trigger > Hardware_나 `Super + Ctrl + Delete`를 써서 수동으로 제어할 수도 있습니다.

덮개를 닫으면 어떻게 되는지는 전원과 화면에 따라 달라집니다.

| 상황 | 덮개를 닫으면 |
| --- | --- |
| 전원 연결됨, 외부 화면 연결됨 | 외부 화면 연결이 잠깐 끊겨도 노트북이 깨어 있는 상태를 유지합니다 |
| 전원 연결됨, 외부 화면 없음 | 노트북이 잠기지만 잠자지는 않습니다 |
| 배터리 사용 중 | 노트북이 평소대로 절전 모드로 들어갑니다 |

### 여러 화면 배치하기

디스플레이 패널은 화면이 앉아 있는 위치대로 그려줍니다. 한 화면을 다른 화면의 옆면에 끌어다 대면 그곳으로 이동하고, 배치는 각 모니터의 다른 설정과 함께 저장됩니다.

패널이 다루지 못하는 것에 대해서는 `~/.config/hypr/monitors.lua`에 `hl.monitor` 항목을 추가하세요. 이 파일에는 모니터를 꺼 두는 것, 패널이 제공하지 않는 모드, 10비트 색상, 가변 주사율에 대한 주석 처리된 예제가 들어 있으며, 나머지는 [Hyprland 모니터 문서](https://wiki.hypr.land/Configuring/Basics/Monitors/)에 있습니다. 여러 화면의 위치 잡기를 도와주는 TUI가 필요하다면 [Hyprmon](https://github.com/erans/hyprmon/)도 살펴보세요.

Omarchy는 `monitors.lua`를 절대로 편집하지 않으며, 패널에서 한 선택이 그 파일에 있는 같은 모니터에 대한 어떤 규칙보다 우선합니다. 모니터를 전적으로 그 파일에서 설정하고 싶다면 그 파일에 `omarchy_monitor_panel_settings = false`를 추가하세요. 그러면 패널의 변경은 Hyprland가 다시 불러올 때까지만 유지됩니다.

### 화면 간 이동

방향 키는 레이아웃에서 한 변을 공유하는 모니터 사이에서 동작합니다. 모서리에서만 닿거나 사이에 간격이 있는 화면은 이웃이 아니므로, 그 사이를 오가려면 `Ctrl + Alt + Tab`을 쓰세요.

| 단축키 | 모니터 사이에서 |
| --- | --- |
| `Super + Arrow` | 그 방향에 더 이상 창이 없을 때 그쪽 모니터로 포커스를 이동합니다 |
| `Super + Shift + Arrow` | 그쪽 모니터에 있는 창과 교체합니다 |
| `Super + Alt + Arrow` | 창을 그쪽 모니터에 있는 그룹으로 이동합니다 |
| `Super + Shift + Ctrl + Arrow` | 창을 그쪽 모니터로, 그 모니터가 표시 중인 워크스페이스로 이동합니다 |
| `Super + Shift + Alt + Arrow` | 워크스페이스를 그쪽 모니터로 이동하며, 번호가 비어 있으면 그 번호를 유지합니다 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 레이아웃과 상관없이 다음 또는 이전 모니터로 포커스를 이동합니다 |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | 현재 모니터에 그대로 머뭅니다 |

### 모니터별 워크스페이스

모든 모니터는 각자 1부터 10까지의 워크스페이스를 가지므로, `Super + 1`은 언제나 현재 있는 모니터의 첫 번째 워크스페이스를 뜻합니다.

이하 내용은 특정 모니터에 대한 Hyprland [워크스페이스 규칙](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/)이나 창 규칙을 쓸 때만 필요합니다. 내부적으로 Hyprland는 여전히 모든 모니터에 걸쳐 워크스페이스 번호를 매깁니다. 노트북 화면(또는 첫 번째 모니터)은 1–10을, 다음 모니터는 11–20을 받는 식이며, 각 모니터는 꽂을 때마다 자기 블록을 유지합니다. 규칙에는 그 번호를 쓰세요. 예를 들어 워크스페이스 12는 두 번째 모니터의 두 번째 워크스페이스입니다. `~/.local/state/omarchy/monitors/workspaces`에는 각 모니터가 어떤 블록을 가졌는지가 나열되어 있습니다.

### Apple 디스플레이

Apple 디스플레이를 사용 중이라면, 포커스가 그 디스플레이에 있을 때 일반 키보드 밝기 키도 자동으로 동작합니다. 디스플레이가 커널 백라이트를 노출하면 이를 통해, 그렇지 않으면 `asdcontrol` 명령을 통해 이루어집니다.

Intel 컴퓨터에서는 일반 Thunderbolt 케이블을 사용해 Apple 디스플레이에 연결하세요. Thunderbolt가 없는 다른 컴퓨터에서는 보통 [DP + USB-A -> USB-C 케이블](https://www.amazon.com/dp/B0BNX7MS6N)을 써야 동작합니다. 이 케이블은 Studio Display의 스피커와 웹캠이 안정적으로 동작하게 해주는 것이기도 합니다.

Apple 6K XDR 디스플레이를 사용 중이라면 `hyprctl monitors` 목록에 유령 화면이 보일 수 있습니다. `~/.config/hypr/monitors.lua`에 `hl.monitor({ output = "DP-2", disabled = true })` 같은 것을 넣으면 이를 끌 수 있습니다.

### 어떤 모니터를 사야 할까

Omarchy는 2x가 가능한 레티나급 디스플레이에서 가장 좋습니다. 멋지고 선명한 프로그래머용 폰트를 얻으려면 이것이 필요하고, 고해상도 화면을 단 거의 모든 새 프리미엄 노트북이 최적화된 대상도 이것입니다. 데스크톱에서는 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/)나 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/)를 뜻합니다.
