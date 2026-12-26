# 전원, 절전 및 최대 절전 모드

이 장에서는 컴퓨터가 전력을 절약하는 방법을 다룹니다. 실행 중인 전원 프로필, 일시 중단(세션을 메모리에 유지한 채로 잠드는 절전), 그리고 최대 절전 모드(세션을 디스크에 저장하고 컴퓨터 전원을 끄는 방식)입니다. 일시 중단은 기본적으로 켜져 있습니다. 최대 절전 모드는 명령어 하나로 설정할 수 있습니다. 둘 중 하나라도 사용 중인 하드웨어에서 제대로 동작하지 않으면 끌 수 있습니다.

### 전원 프로필

전원 프로필은 성능과 배터리 수명 사이의 균형을 맞춥니다. 노트북에서는 Omarchy가 전원에 연결된 상태와 배터리로 실행 중인 상태의 프로필을 따로 기억하고, 전원을 연결하거나 뽑을 때 두 프로필 사이를 전환합니다. 기본값은 AC 전원에서는 성능, 배터리에서는 균형입니다.

가장 빠르게 변경하는 방법은 상단 바의 전원 패널(`Super + Ctrl + P`)입니다. 여기에는 컴퓨터가 제공하는 프로필이 나열됩니다. 지원하는 노트북에서는 충전 제한도 설정할 수 있으며, 여행할 때를 위해 100%까지 충전할 수도 있습니다.

![배터리 충전량, 상태, 하루치 배터리 기록과 세 가지 전원 프로필을 보여주는 전원 패널](images/power-panel.webp)

터미널에서:

| 명령어 | 하는 일 |
| --- | --- |
| `omarchy powerprofiles list` | 컴퓨터가 제공하는 프로필을 표시합니다 |
| `omarchy powerprofiles set autodetect power-saver` | 현재 상태에 대한 프로필을 설정합니다 |
| `omarchy powerprofiles set battery power-saver` | 아무것도 뽑지 않고 이름으로 상태를 지정해 프로필을 설정합니다 |

무엇을 선택하든 다음에 해당 상태가 되면 그 프로필이 다시 적용됩니다.

메모리가 매우 적은 컴퓨터나, 가진 모든 자원을 하나의 작업에 쏟아부어야 하는 컴퓨터에서는 상단 바, 패널, 애니메이션을 아예 없이 Omarchy를 실행할 수 있습니다. [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it)를 참조하세요.

### 일시 중단 전환

일시 중단은 시스템 메뉴에 있으며, Omarchy 메뉴의 _System_ 아래 또는 `Super + Esc`에 있습니다. 배터리 사용 중 노트북 덮개를 닫아도 일시 중단됩니다(전원에 연결된 상태에서 덮개가 어떻게 동작하는지는 [모니터](34-monitors.md#extending-and-mirroring-laptop-displays)를 참조하세요).

컴퓨터에서 일시 중단이 일관되게 동작하지 않으면 터미널에서 `omarchy toggle suspend`를 실행해 시스템 메뉴에서 해당 옵션을 숨기세요. 같은 명령어로 다시 표시할 수 있습니다.

### 최대 절전 모드 전환

최대 절전 모드는 직접 요청하기 전까지는 설정되지 않습니다:

1. 디스크 공간이 충분한지 확인하세요. 최대 절전 모드는 부팅 드라이브에 RAM 크기와 같은 크기의 `/swap` 볼륨을 만들므로, 32GB 컴퓨터에서는 항상 32GB 이상의 여유 공간이 필요합니다.
2. 터미널에서 `omarchy hibernation setup`을 실행하세요.
3. 시스템 메뉴(_System_ 또는 `Super + Esc`)에서 최대 절전 모드 옵션을 찾아보고, 시스템에서 일관되게 동작하는지 확인하세요.

동작하지 않으면 `omarchy hibernation remove`로 다시 제거하세요.

최대 절전 모드는 두 부트로더(systemd-boot 또는 Limine) 모두에서 동작하지만, [Secure Boot](49-security.md#secure-boot)가 켜져 있는 동안에는 동작하지 않으며, Apple Silicon Mac에서는 사용할 수 없습니다.

### NVIDIA DGX Spark 및 기타 GB10 컴퓨터

DGX Spark와 ASUS Ascent GX10 같은 NVIDIA GB10 컴퓨터에서는 NVIDIA의 DGX OS에서와 마찬가지로 일시 중단과 최대 절전 모드가 꺼져 있습니다. 해당 하드웨어에서 절전이 동작한다는 것이 아직 입증되지 않았기 때문입니다. 일시 중단 전환과 최대 절전 모드 설정은 거기에 적용되지 않습니다.

그래도 절전을 다시 켜려면 `sudo rm`으로 `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`를 제거하세요. 그러면 일시 중단이 메뉴로 돌아오고, 다른 컴퓨터에서처럼 최대 절전 모드를 설정할 수 있습니다. `sudo omarchy apply hardware --install-user "$USER"`를 실행하면 파일이 다시 생깁니다.
