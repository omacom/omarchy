# 시스템 절전

Omarchy는 기본적으로 일시 중단을 활성화하고, 최대 절전은 설정이 끝나면 활성화하지만, 사용 중인 기기에서 둘 중 하나라도 문제가 발생하면 꺼둘 수 있습니다.

NVIDIA GB10 기기, 예를 들어 DGX Spark와 ASUS Ascent GX10에서는 NVIDIA의 DGX OS에서와 마찬가지로 일시 중단과 최대 절전이 꺼져 있는데, 이는 해당 하드웨어에서 절전이 아직 제대로 동작하는 것으로 확인되지 않았기 때문입니다. 거기에서는 일시 중단 전환과 최대 절전 설정이 적용되지 않습니다. 절전을 다시 켜려면 `sudo rm`으로 `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf`를 삭제하세요. 그러면 메뉴에 일시 중단이 다시 나타나고, 다른 기기에서와 마찬가지로 최대 절전을 설정할 수 있습니다. `sudo omarchy apply hardware --install-user "$USER"`를 실행하면 파일이 다시 생성됩니다.

### 전원 프로필

노트북에서는 Omarchy가 전원에 연결된 상태와 배터리로 실행 중인 상태에 대해 전원 프로필을 따로 기억하고, 전원을 연결하거나 분리할 때마다 두 상태 사이를 전환합니다. 기본값은 AC에서는 performance, 배터리에서는 balanced입니다.

가장 빠르게 변경하는 방법은 상단 바의 전원 패널(`Super + Ctrl + P`)로, 사용 중인 기기가 제공하는 프로필 목록을 보여줍니다. 지원되는 노트북에서는 충전 제한도 설정하며, 여행할 때를 위해 100%까지 충전하는 기능도 제공합니다.

`omarchy powerprofiles list`로 사용 중인 기기가 제공하는 프로필을 확인할 수 있고, `omarchy powerprofiles set autodetect power-saver`로 현재 있는 상태에 원하는 프로필을 설정할 수 있습니다. 아무것도 분리하지 않고 다른 상태를 설정하려면 직접 이름을 지정하세요: `omarchy powerprofiles set battery power-saver`. 선택한 프로필은 다음에 그 상태가 될 때 다시 적용됩니다.

### 일시 중단 전환

터미널에서 `omarchy toggle suspend`를 실행해 일시 중단을 전환합니다. 이는 _System_(또는 `Super + Esc`) 아래의 옵션을 표시하거나 숨길 뿐이며, 그다음 사용 중인 시스템에서 일관되게 동작하는지 확인할 수 있습니다. 그렇지 않다면 같은 명령으로 다시 숨길 수 있습니다.

### 최대 절전 전환

터미널에서 `omarchy hibernation setup`을 실행해 최대 절전을 설정합니다(Apple Silicon Mac에서는 사용할 수 없습니다). 최대 절전은 부팅 드라이브에 실제 RAM 용량과 같은 크기의 /swap 서브볼륨을 생성하므로, 여유 공간이 충분한지 확인하세요. 32GB 기기에서는 이 볼륨을 위해 항상 32GB 이상의 여유 공간이 필요합니다. 최대 절전은 systemd-boot와 Limine 모두에서 동작하지만, [보안 부팅](48-security.md#secure-boot)이 켜져 있는 동안에는 동작하지 않습니다.

설정이 끝나면 _System_(또는 `Super + Esc`) 아래에 최대 절전 옵션이 표시되며, 그다음 사용 중인 시스템에서 일관되게 동작하는지 확인할 수 있습니다. 그렇지 않다면 `omarchy hibernation remove`를 실행해 다시 제거할 수 있습니다.
