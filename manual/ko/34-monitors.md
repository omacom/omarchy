# 모니터

화면에 관한 거의 모든 것은 한곳에서 설정합니다. 상단 바의 디스플레이 패널로, 디스플레이 아이콘을 클릭하거나 `Super + Ctrl + D`를 눌러 엽니다. 각 모니터의 배율, 밝기, 해상도, 주사율, 회전과 위치는 물론 데스크톱 전체의 텍스트 크기까지 설정합니다. 이 장에서는 패널, 패널과 함께 쓰는 단축키, 그리고 패널이 닿지 못하는 몇 가지를 위한 설정 파일을 다룹니다.

![텍스트 크기 슬라이더, 1x부터 4x까지의 배율 버튼, 모니터 두 대의 배치가 있는 디스플레이 패널](images/monitors-display-panel.webp)

### 배율

배율은 모든 것을 얼마나 크게 그릴지를 정합니다. Omarchy는 Hyprland가 모니터마다 배율을 고르게 두므로, 밀도가 낮은 디스플레이가 억지로 2x가 되지 않습니다. 27"나 32" 4K 같은 경우처럼 그 선택이 마음에 들지 않으면 바꾸면 됩니다:

- 디스플레이 패널(`Super + Ctrl + D`)에서 배율을 고르거나
- `Super + /`로 높이고 `Super + Alt + /`로 낮추면서 주요 배율(1x, 1.25x, 1.6x, 2x, 3x, 4x)을 오갑니다.

어느 쪽이든 변경은 현재 초점이 있는 모니터에만 적용되므로, 노트북 화면과 외부 디스플레이가 각자 자기 배율을 가질 수 있습니다.

패널에서의 선택은 물리 모니터별로 `~/.local/state/omarchy/monitors/settings`에 저장되므로 재부팅 뒤에도 유지되고, 다음에 그 모니터를 어느 포트나 독에 꽂든 따라갑니다.

#### 일부 앱이 너무 크게 나올 때

GTK와 X11 앱은 모니터별 배율의 예외입니다. 이 앱들은 모든 화면이 하나의 배율을 공유하는데, 이는 `GDK_SCALE`이라는 환경 변수로 설정되며, 디스플레이 패널에서 배율을 고르기 전까지는 2x 디스플레이용으로 그려진 상태로 시작합니다. 그래서 1080p나 1440p 디스플레이에서는 너무 크게 나올 수 있습니다.

해결법은 패널에서 그 모니터에 1x를 고른 뒤, 너무 크게 나온 앱을 종료했다가 다시 여는 것입니다. 변경은 그 뒤에 시작한 애플리케이션에만 닿기 때문입니다. (창을 한 번에 모두 닫으려면 `Ctrl + Alt + Del`을 쓰면 됩니다!)

배율을 한 번 고르면 `GDK_SCALE`은 가장 낮은 배율의 모니터를 따르므로, 서로 다른 화면 두 대에서는 이 앱들이 다른 쪽에서 너무 크게 나오는 대신 밀도가 더 높은 쪽에서 조금 작게 나옵니다.

### 텍스트를 더 크게 또는 더 작게 만들기

모니터 배율은 모든 것의 크기를 바꿉니다. 원하는 것이 더 크거나 더 작은 _텍스트_뿐이라면 디스플레이 패널의 텍스트 크기 슬라이더나, 그 뒤에 있는 명령을 쓰세요:

```
omarchy display text size 14
```

이는 9에서 20 사이의 픽셀 크기를 받으며, Omarchy 셸, GTK 애플리케이션, 터미널을 함께 움직여 데스크톱 전체가 비율을 유지합니다. 인수 없이 실행하면 현재 상태를 볼 수 있고, 기본값으로 돌아가려면 `omarchy display text size reset`을 실행하세요. Foot만 뒤처집니다. 설정을 다시 불러올 방법이 없어서, 실행 중인 터미널은 새 터미널을 열 때까지 예전 크기를 유지합니다.

### 밝기 제어

모니터 밝기는 밝기 올리기/내리기 전용 기능 키로 제어합니다. 이 키들을 누를 때 `Shift`를 함께 누르고 있으면 최대 또는 최소 밝기로 이동합니다. 이 키들은 현재 초점이 있는 디스플레이를 제어하므로, DDC/CI(케이블을 통해 모니터를 제어하는 표준)를 지원하는 외부 모니터도 노트북 화면과 같은 방식으로 조정됩니다.

### 노트북 디스플레이 확장과 미러링

외부 화면을 노트북에 연결하면 디스플레이가 자동으로 확장됩니다. 디스플레이 패널의 _Extend_ | _Mirror_, Omarchy 메뉴의 _Trigger > Hardware_, 또는 `Super + Ctrl + Alt + Delete`로 대신 미러링으로 바꿀 수 있습니다. 그 외부 화면이 프로젝터이고, 작업하면서 무언가를 보여주고 싶을 때 특히 유용합니다.

확장 중일 때 노트북 덮개를 닫으면 내장 화면이 자동으로 꺼지고, 덮개를 열면 다시 켜집니다. Omarchy 메뉴의 _Trigger > Hardware_나 `Super + Ctrl + Delete`를 써서 수동으로 제어할 수도 있습니다.

덮개를 닫았을 때 일어나는 일은 전원과 화면에 따라 다릅니다:

| 상황 | 덮개 닫기 |
| --- | --- |
| 전원이 연결되어 있고 외부 화면이 연결됨 | 외부 화면 연결이 잠시 끊겨도 노트북은 깨어 있습니다 |
| 전원이 연결되어 있고 외부 화면이 없음 | 노트북이 잠기지만 잠자지는 않습니다 |
| 배터리 사용 중 | 노트북이 평소대로 일시 중단됩니다 |

### 여러 화면 배열하기

디스플레이 패널은 화면들이 놓인 자리를 그려 보여줍니다. 하나를 다른 하나의 옆면으로 끌어다 놓으면 그곳으로 이동하고, 배열은 각 모니터의 다른 설정과 함께 저장됩니다.

패널이 다루지 못하는 것은 무엇이든 `~/.config/hypr/monitors.lua`에 `hl.monitor` 항목을 추가하세요. 이 파일에는 모니터를 꺼 두는 방법, 패널이 제공하지 않는 모드, 10비트 색상, 가변 주사율에 대한 주석 처리된 예제가 함께 제공되며, 나머지는 [Hyprland 모니터 문서](https://wiki.hypr.land/Configuring/Basics/Monitors/)에 있습니다. 여러 화면의 위치를 잡는 데 도움을 주는 TUI가 필요하다면 [Hyprmon](https://github.com/erans/hyprmon/)도 살펴보세요.

Omarchy는 `monitors.lua`를 절대 편집하지 않으며, 패널에서 한 선택이 그 파일에 있는 같은 모니터에 대한 어떤 규칙보다 우선합니다. 모니터를 전적으로 그 파일에서 설정하고 싶다면 그 파일에 `omarchy_monitor_panel_settings = false`를 추가하세요. 그러면 패널의 변경은 Hyprland가 다시 불러올 때까지만 유지됩니다.

### 화면 사이 이동하기

화살표 키는 배치에서 한 변을 공유하는 모니터 사이에서 작동합니다. 모서리에서만 닿거나 사이에 간격이 있는 화면은 이웃이 아니므로, 그 사이를 이동하려면 `Ctrl + Alt + Tab`을 쓰세요.

| 단축키 | 모니터 간 동작 |
| --- | --- |
| `Super + Arrow` | 그 방향에 더 이상 창이 없을 때 그쪽 모니터로 초점 이동 |
| `Super + Shift + Arrow` | 그쪽 모니터에 있는 창과 교체 |
| `Super + Alt + Arrow` | 창을 그쪽 모니터의 그룹으로 이동 |
| `Super + Shift + Ctrl + Arrow` | 창을 그쪽 모니터로, 그 모니터가 표시 중인 워크스페이스로 이동 |
| `Super + Shift + Alt + Arrow` | 워크스페이스를 그쪽 모니터로 이동하며, 비어 있으면 그 번호 유지 |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | 배치와 상관없이 다음 또는 이전 모니터로 초점 이동 |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | 현재 모니터에 머무름 |

### 모니터별 워크스페이스

모든 모니터는 각자 1부터 10까지의 워크스페이스를 가지므로, `Super + 1`은 항상 현재 있는 모니터의 첫 번째 워크스페이스를 뜻합니다.

특정 모니터를 위한 Hyprland [워크스페이스 규칙](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/)이나 창 규칙을 직접 쓸 때만 나머지가 필요합니다. 내부적으로 Hyprland는 여전히 모든 모니터에 걸쳐 워크스페이스 번호를 매깁니다. 노트북 화면(또는 첫 번째 모니터)은 1–10, 다음 모니터는 11–20을 받는 식이며, 각 모니터는 꽂을 때마다 자기 블록을 유지합니다. 규칙에는 이 번호를 쓰세요. 그러니까 워크스페이스 12는 두 번째 모니터의 두 번째 워크스페이스입니다. `~/.local/state/omarchy/monitors/workspaces`에 각 모니터가 어떤 블록을 가졌는지 나와 있습니다.

### Apple 디스플레이

Apple 디스플레이를 사용 중이라면, 그 디스플레이에 초점이 있을 때 일반 키보드 밝기 키도 자동으로 작동합니다. 이는 `asdcontrol` 명령을 통해 이뤄집니다.

Intel 기기에서는 일반 Thunderbolt 케이블로 Apple 디스플레이에 연결하세요. Thunderbolt가 없는 다른 기기에서는 보통 작동하게 하려면 [DP + USB-A -> USB-C 케이블](https://www.amazon.com/dp/B0BNX7MS6N)을 써야 합니다. 이 케이블은 Studio Display의 스피커와 웹캠을 안정적으로 작동하게 하는 것도 바로 그것입니다.

Apple 6K XDR 디스플레이를 사용 중이라면 `hyprctl monitors` 목록에 유령 화면이 보일 수 있습니다. `~/.config/hypr/monitors.lua`에 `hl.monitor({ output = "DP-2", disabled = true })` 같은 것을 넣으면 이를 끌 수 있습니다.

### 어떤 모니터를 사야 할까

Omarchy는 2x가 가능한 Retina급 디스플레이에서 가장 좋습니다. 멋지고 선명한 프로그래머용 글꼴을 얻으려면 이것이 필요하고, 고해상도 화면을 갖춘 거의 모든 새 프리미엄 노트북이 최적화된 대상도 이것입니다. 데스크톱이라면 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) 또는 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/)를 뜻합니다.
