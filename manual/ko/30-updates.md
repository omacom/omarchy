# 업데이트

Omarchy와 패키지는 Omarchy 메뉴(`Super + Space`)의 _업데이트 > Omarchy_를 통해 최신 상태로 유지됩니다.

Omarchy 자체는 [Omarchy 패키지 저장소](https://github.com/omacom-io/omarchy-pkgs)에서 일반 pacman 패키지로 설치되므로, 업데이트를 하면 [최신 Omarchy 릴리스](https://github.com/omacom/omarchy/releases)가 설치되고, 시스템을 최신 상태와 동기화하기 위한 보류 중인 마이그레이션이 실행되며, [Omarchy Arch 미러](https://github.com/omacom-io/omarchy-mirror)와 [AUR](https://aur.archlinux.org/)(AUR 패키지를 설치한 경우)에서 모든 시스템 패키지가 업데이트됩니다.

새 릴리스가 나오면 시계 오른쪽에 원형 화살표 아이콘이 나타납니다. 이를 클릭하면 업데이트 과정이 시작됩니다.

![update-available](images/update-available.webp)

### 네 가지 채널

Omarchy는 stable, RC, edge, dev라는 네 가지 채널을 통해 업데이트됩니다. 새로 설치하면 stable 채널에서 시작하며(Apple Silicon에서는 edge이며, _업데이트 > 채널_에서 stable을 선택할 수 있습니다), 이 채널은 [공식 릴리스](https://github.com/omacom/omarchy/releases/)와, 최신보다 한 달 뒤처져 실행되는 [stable Omarchy Arch 미러](https://github.com/omacom-io/omarchy-mirror)를 따릅니다. 덕분에 사람들에게 문제를 일으키기 전에 설정 변경이 필요한 새로운 비호환성을 잡아낼 수 있습니다.

하지만 그런 잠재적인 문제를 찾는 데 도움을 주고 싶다면 edge 채널로 실행할 수 있습니다. 그러면 Omarchy 패키지가 최신 개발 빌드를 따르게 되고, Arch 패키지가 제공되는 즉시 최신 버전으로 업데이트할 수 있습니다. Linux에 익숙하고 문제가 생긴 시스템을 복구하는 방법을 아는 경우에만 이렇게 하세요.

새로운 메이저 릴리스가 나오기 전에는 RC 채널을 사용해 최종 검증을 할 예정입니다. 최종 다듬질에 도움을 주고 싶다면 Discord의 #omarchy-release-candidates에 놀러 오세요.

마지막으로 dev 채널이 있습니다. 이 채널은 Omarchy를 `~/omarchy`에 있는 소스 코드의 git 체크아웃에 직접 연결하고 edge 패키지와 결합합니다. 숙련된 Linux 사용자이고, Omarchy를 직접 개발하고 있으며, 고장이 생겨도 감수할 의향이 있는 경우에만 이 채널을 사용하세요.

Omarchy 메뉴의 _업데이트 > 채널_(또는 터미널에서 `omarchy channel set <stable|rc|edge|dev>`, 현재 채널 확인은 `omarchy channel current`)을 사용해 채널을 전환할 수 있습니다.

### 커널 전환

Omarchy는 자체 `linux-omarchy` 커널로 부팅하지만, 기본 Arch `linux` 커널이나 테스트 중인 실험 빌드처럼 다른 커널을 함께 설치해 둘 수 있습니다. 커널이 두 개 이상 있으면 Omarchy 메뉴의 _업데이트 > 커널_에 목록이 표시되고 기본으로 부팅되는 커널 옆에 체크 표시가 나타납니다. 다른 커널을 선택하고 비밀번호를 한 번 입력하면 다음 재시작 후 그 커널로 부팅됩니다. 다른 커널은 부팅 메뉴에 남아 있으므로 새 기본값에 문제가 생기면 수동으로 하나를 선택할 수도 있습니다. 터미널에서는 현재 기본값을 보려면 `omarchy kernel`, 설치된 커널을 보려면 `omarchy kernel list`, 전환하려면 `omarchy kernel set <kernel>`을 사용합니다.

### 펌웨어 업데이트

패키지만 낡는 것이 아닙니다. 많은 노트북과 주변 기기는 Linux Vendor Firmware Service를 통해 BIOS, SSD, 도크 펌웨어를 제공하며, Omarchy 메뉴의 _업데이트 > 펌웨어_를 사용하면 하드웨어가 기다리고 있는 업데이트를 가져와 설치할 수 있습니다. 처음 실행할 때 `fwupd`가 설치됩니다. 상당수 펌웨어는 재부팅 중에만 쓸 수 있으니 재부팅을 요청받아도 놀라지 마세요.

BIOS 자체에서 설정을 변경해야 할 때는 시스템 메뉴(`Super + Escape`)에서 `Alt`를 누르고 있으면 _재부팅_이 _BIOS로 재부팅_으로 바뀌어 부팅할 때 알맞은 키를 눌러 잡을 필요 없이 펌웨어 설정으로 바로 재시작합니다. 터미널에서는 `omarchy system firmware`를 사용합니다.

### pacman/yay 직접 업데이트에 대한 경고

Arch에 이미 익숙하다면 직접 `pacman -Syu`나 `yay -Syu`를 실행하고 싶을 수 있지만, 그렇게 하면 Omarchy가 새 패키지와 함께 실행하는 스냅샷, 마이그레이션, 설정 업데이트를 놓치게 됩니다. 그래서 Omarchy는 직접 시스템 업그레이드를 실제로 중단하고 대신 `omarchy update`를 사용하도록 안내합니다. (정말로 자신이 무엇을 하고 있는지 안다면 가드가 단일 트랜잭션에 대해 이를 우회하는 방법을 알려줄 것입니다.)

### 잘못된 업데이트 롤백

업데이트 후 문제가 생긴 적이 있다면 업데이트 전에 찍은 스냅샷으로 시스템을 롤백할 수 있습니다. 새로 설치한 경우 Omarchy 메뉴에서 _시스템 > 스냅샷_을 선택하거나, 컴퓨터가 시작될 때 `Space`를 누르고 있다가 업데이트 전의 스냅샷을 선택하세요. Limine으로 부팅하는 오래된 설치에서는 Limine이 시작될 때 아무 키나 누르고 거기서 스냅샷을 선택하세요. 스냅샷을 다시 내 시스템으로 만드는 방법은 [시스템 스냅샷](47-system-snapshots.md)을 참조하세요.

![bootloader](images/bootloader.webp)

어떻게든 설정 파일이 손상되었다면 터미널에서 `omarchy reinstall`를 사용해 Omarchy를 재설치할 수도 있습니다. 이렇게 하면 모든 기본 Omarchy 패키지가 재설치되고, stable(Apple Silicon에서는 edge)로 전환되며, 너무 새로운 패키지는 다운그레이드되고, 모든 설정 파일이 초기화됩니다. 이렇게 하면 Omarchy 기본값에 대한 사용자의 모든 설정 변경 사항이 덮어씌워진다는 점에 유의하세요!
