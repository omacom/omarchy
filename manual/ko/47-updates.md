# 업데이트

메뉴 항목 하나로 모든 것을 최신 상태로 유지할 수 있습니다: Omarchy 메뉴(`Super + Space`)의 _Update > Omarchy_, 또는 터미널의 `omarchy update`입니다. Omarchy 자체와 시스템의 모든 패키지를 업데이트하고, 먼저 [스냅샷](48-system-snapshots.md)을 찍어 두므로, 업데이트가 잘못되어도 재시작 한 번이면 되돌릴 수 있습니다.

새 릴리스가 나오면 시계 오른쪽에 원형 화살표 아이콘이 나타납니다. 클릭하면 업데이트 과정이 시작됩니다.

![상단 바의 시계 옆 업데이트 아이콘](images/update-available.webp)

### 업데이트가 하는 일

Omarchy 자체는 [Omarchy Package Repository](https://github.com/omacom-io/omarchy-pkgs)에서 일반 pacman 패키지(pacman은 Arch의 패키지 관리자입니다)로 설치됩니다. 업데이트는 다음을 수행합니다:

1. 현재 상태 그대로 시스템 스냅샷을 찍습니다.
2. [최신 Omarchy 릴리스](https://github.com/omacom/omarchy/releases)를 설치하고 [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror)에서 모든 시스템 패키지를 업데이트합니다.
3. 보류 중인 마이그레이션을 실행합니다. 마이그레이션은 기존 설정을 새 릴리스에 맞게 조정하는 작은 스크립트입니다.
4. 설치한 것이 있으면 [AUR](https://aur.archlinux.org/)의 패키지를 업데이트합니다.

### pacman이나 yay로 직접 업데이트하지 마세요

이미 Arch에 익숙하다면 `pacman -Syu`나 `yay -Syu`를 직접 실행하고 싶을 수 있습니다. 하지만 그러면 Omarchy가 새 패키지와 함께 실행하는 스냅샷, 마이그레이션, 설정 업데이트를 놓치게 됩니다. 그래서 Omarchy는 직접적인 시스템 업그레이드를 막고 대신 `omarchy update`를 사용하라고 안내합니다. (정말로 자신이 무엇을 하는지 안다면, 가드가 단일 트랜잭션에 한해 이를 우회하는 방법을 알려줄 것입니다.)

### 잘못된 업데이트 롤백하기

업데이트 후 문제가 생기면, 업데이트 직전에 찍은 스냅샷으로 시스템을 롤백하세요. Omarchy 메뉴에서 _System > Snapshots_를 선택하거나, 컴퓨터가 시작될 때 `Space`를 누른 채로 업데이트 전 스냅샷을 선택하세요. Limine으로 부팅하는 구형 설치에서는 Limine이 시작될 때 아무 키나 누르고 거기서 스냅샷을 선택하세요. 컴퓨터가 전혀 시작되지 않을 때 해야 할 일을 포함한 전체 절차는 [시스템 스냅샷](48-system-snapshots.md)을 참조하세요.

업데이트가 아니라 설정 파일이 깨진 것이라면 [기본값으로 재설정하기](44-dotfiles.md#resetting-to-the-defaults)를 참조하세요.

### 펌웨어 업데이트

오래되는 것은 패키지만이 아닙니다. 많은 노트북과 주변 기기는 Linux Vendor Firmware Service를 통해 BIOS, SSD, 도크 펌웨어를 제공하며, Omarchy 메뉴의 _Update > Firmware_는 하드웨어에 대기 중인 펌웨어를 가져와 설치합니다. 처음 실행할 때 `fwupd`를 설치합니다. 많은 펌웨어는 재부팅 중에만 쓸 수 있으므로, 재부팅을 요청받아도 놀라지 마세요.

BIOS 자체의 설정을 변경해야 할 때는 시스템 메뉴(`Super + Escape`)에서 `Alt`를 누르고 있으면 _Reboot_가 _Reboot to BIOS_로 바뀌며, 부팅 시 적절한 키를 눌러 잡을 필요 없이 펌웨어 설정으로 바로 재시작합니다. 터미널에서는 `omarchy system firmware`입니다.

### 네 가지 채널

채널은 업데이트가 얼마나 최신인지를 결정합니다. 대부분의 사람은 stable에 머물러야 합니다.

| 채널 | 받는 것 | 대상 |
| --- | --- | --- |
| stable | [공식 릴리스](https://github.com/omacom/omarchy/releases/), 그리고 최신 Arch 패키지보다 한 달 뒤처져 새로운 비호환성을 문제가 되기 전에 잡아내는 [stable Omarchy Arch mirror](https://github.com/omacom-io/omarchy-mirror) | 모든 사람. 신규 설치는 여기서 시작합니다(Apple Silicon에서는 edge로 시작하며, _Update > Channel_에서 stable을 선택할 수 있습니다). |
| RC | 다음 주요 릴리스의 릴리스 후보, 최종 검증용 | 최종 다듬질을 돕고 싶은 사람 누구나. Discord의 #omarchy-release-candidates에 와서 함께하세요. |
| edge | 최신 Omarchy 개발 빌드, 그리고 제공되는 즉시 최신 Arch 패키지 | 문제가 생긴 시스템을 복구할 줄 알며 문제를 조기에 발견하는 데 돕고 싶은, Linux 경험이 있는 사람. |
| dev | `~/omarchy`의 소스 코드 git 체크아웃에 직접 연결된 Omarchy, edge 패키지와 결합 | Omarchy를 직접 개발하며 깨짐을 감수할 의향이 있는 숙련된 Linux 사용자. |

Omarchy 메뉴의 _Update > Channel_을 사용하거나 터미널에서 `omarchy channel set <stable|rc|edge|dev>`로 채널을 전환하고, `omarchy channel current`로 현재 위치를 확인하세요.

### 커널 전환하기

커널은 Linux의 핵심으로, 하드웨어와 통신하는 부분입니다. Omarchy는 자체 `linux-omarchy` 커널로 부팅하지만, 기본 Arch `linux` 커널이나 테스트 중인 실험 빌드 같은 다른 커널을 나란히 설치해 둘 수 있습니다.

하나 이상 있을 때 Omarchy 메뉴의 _Update > Kernel_은 기본으로 부팅되는 커널 옆에 체크 표시와 함께 커널 목록을 보여줍니다. 다른 커널을 선택하고 비밀번호를 한 번 입력하면 다음 재시작 후 그 커널로 부팅됩니다. 다른 커널은 부팅 메뉴에 남아 있으므로, 새 기본 커널에 문제가 생기면 여전히 수동으로 하나를 선택할 수 있습니다.

터미널에서는:

- `omarchy kernel`은 현재 기본값을 보여줍니다.
- `omarchy kernel list`는 설치된 것을 보여줍니다.
- `omarchy kernel set <kernel>`로 전환합니다.
