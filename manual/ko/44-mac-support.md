# Mac 지원

## Apple Silicon용 Omarchy

Apple Silicon용 Omarchy는 공식 Omacom 솔루션이며, Omarchy 4.5와 함께 처음 출시되었습니다. macOS 옆에 설치되며, Mac이 시작될 때 둘 중 하나를 선택합니다.

Omarchy Mac에 관한 알림을 받으셨나요? [Omarchy Mac에서 전환하기](#coming-from-omarchy-mac)로 이동하세요.

다음 Mac에서 실행됩니다:

| Mac | 칩 |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

M4 및 그 이후 Mac은 아직 지원되지 않습니다. M4 지원은 edge 채널에서 테스트 중이며 다음으로 제공됩니다. 설치 프로그램은 아무것도 변경하기 전에 사용 중인 Mac을 확인합니다.

M4 및 그 이후를 포함해 모든 Apple Silicon Mac에서는 [Try Omarchy](https://github.com/omacom/try-omarchy)를 사용해 가상 머신에서 Omarchy를 실행할 수 있습니다.

### 필요한 것

- macOS 15 Sequoia 이상, 그리고 관리자 계정
- Omarchy를 위한 여유 디스크 공간. 설치 프로그램이 크기를 제안하고 변경할 수 있게 합니다.
- Mac 백업, 전원, 인터넷 연결. 설치 과정에서 수 기가바이트를 다운로드합니다.

### 설치하기

macOS에서 설치합니다. [Homebrew](https://brew.sh)로 Omarchy Installer를 설치하세요:

```sh
brew install omacom/mac/omarchy
```

또는 [omarchy.org](https://omarchy.org/#install)에서 Omarchy Installer를 다운로드해 여세요.

설치 프로그램이 사용 중인 Mac을 확인하고, 계획을 보여주며, macOS 파티션을 축소해 Omarchy를 위한 공간을 만듭니다. macOS는 디스크에 그대로 남고 USB 드라이브는 필요하지 않습니다. 첫 단계가 완료되면 macOS Recovery에서 설정을 마치는 과정을 안내합니다: 종료하고, "Loading startup options"가 나타날 때까지 전원 버튼을 길게 누른 뒤, Omarchy를 선택하고 단계를 따르세요.

첫 부팅 시 Omarchy는 디스크를 암호화할 비밀번호를 요청합니다. 복구 키는 없습니다: 비밀번호를 잊으면 Omarchy 파일을 복구할 수 없습니다.

나중에 Omarchy와 macOS 사이에서 전환하려면 종료한 뒤, 시작 옵션이 나타날 때까지 전원 버튼을 길게 누르고 하나를 선택하세요.

### Omarchy Mac에서 전환하기

Omarchy Mac은 이제 Apple Silicon용 Omarchy의 일부가 되었으며, 이를 실행했던 모든 Mac이 지원됩니다. 현재 설치는 계속 실행되고 시스템 패키지도 계속 업데이트되지만, 더 이상 Omarchy 업데이트는 제공되지 않습니다. 마감 기한도, 제자리 업그레이드도 없습니다: 백업하고, 기존 설치를 제거하고, 새로 설치한 뒤, 복원합니다. 2단계부터 5단계까지는 macOS에서 진행되므로, 재시작하기 전에 이 페이지를 휴대폰에서 열어 두세요.

1. **Omarchy에서 Mac 외부로 백업하세요.** 기존 설치를 제거하면 삭제되며, macOS는 Omarchy 디스크를 읽을 수 없습니다. SSH 및 GPG 키, 브라우저 프로필, 푸시하지 않은 작업을 포함해 홈 폴더를 외장 드라이브나 다른 컴퓨터로 복사하세요. `pacman -Qqe > ~/packages.txt`로 패키지 목록을 저장하세요. 제거와 설치 모두 디스크 크기를 조정하므로 macOS도 백업하세요.
2. **macOS로 Mac을 시작하세요.** 종료하고, 시작 옵션이 나타날 때까지 전원 버튼을 길게 누른 뒤, macOS를 선택하세요.
3. [설치하기](#installing)에 나와 있는 대로 **Omarchy Installer를 설치하세요**.
4. **기존 설치를 제거하세요.** Omarchy Installer를 열고 Installation > Remove Omarchy를 선택하세요. 삭제할 항목을 보여주고 공간을 macOS로 반환합니다. 설치를 인식하지 못하면 디스크를 변경하지 않고 중단합니다. 직접 파티션을 삭제하면 macOS까지 지워질 수 있으니, 그렇게 하지 말고 [Discord](https://discord.gg/tXFUdasqhY)에서 도움을 요청하세요.
5. 설치 프로그램으로 **Apple Silicon용 Omarchy를 설치하세요**.
6. **파일을 복원하세요.** 오래된 설정이 새 기본값을 덮어쓸 수 있으니, `~/.config` 전체를 새 기본값 위에 복사하지 말고 설정을 조금씩 되돌리세요.

### 알아두면 좋은 점

- M1 및 M2 MacBook에서는 덮개를 열거나 전원 버튼을 눌러 잠자기에서 깨우세요.
- Apple Silicon용 Omarchy에도 다른 모든 Omarchy 기기와 마찬가지로 stable 채널이 있습니다. Omarchy 메뉴의 _Update > Channel_에서 전환하세요.
- 질문이나 문제가 있으면 [Discord](https://discord.gg/tXFUdasqhY)에서 문의하세요.

[설치 프로그램의 README](https://github.com/omacom/omarchy-mac-installer#readme)에서는 릴리스 채널, 설치 프로그램 업데이트, Omarchy 제거를 다룹니다.

## Intel Mac

간단한 테스트에서 2019 MacBook Pro에 Omarchy를 설치하는 것만으로 36%의 성능 향상을 얻을 수 있었습니다.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### Mac에 Omarchy 설치하기

Omarchy는 현재 **유일한** OS로 설치되는 경우만 지원합니다. 설치 과정에서 드라이브가 지워지고 MacOS는 더 이상 부팅할 수 없게 됩니다.

원하면 나중에 Internet Recovery를 통해 복원할 수는 있습니다.

이 부분에서는 이미 [시작하기](02-getting-started.md)를 검토했고 USB 드라이브를 준비했다고 가정하겠습니다. 아직 하지 않았다면 지금 하세요.

#### Secure Boot 비활성화

부팅 가능한 USB와 OS로 부팅하려면 Apple의 Secure Boot를 비활성화해야 합니다. 비활성화하려면 다음을 수행하세요:

1. Mac을 끄세요
2. Mac을 켜고 로딩 화면이 나타날 때까지 _즉시_ Command-R을 길게 누르세요
3. 사용자를 선택하고 메시지가 나타나면 비밀번호를 입력하세요
4. 복구 화면에 들어가면 메뉴 막대에서 **Utilities > Startup Security Utility**를 선택하세요
5. 인증하라는 메시지가 나타나면 비밀번호를 입력하세요
6. Secure Boot 옵션에서 "No Security"를 선택하세요
7. External Boot 옵션에서 "Allow booting from external or removable media"를 선택하세요

#### 설치 시작하기

1. USB 드라이브를 삽입하세요
2. Mac을 재시작하고 부팅 장치 화면이 나타날 때까지 _즉시_ Option을 길게 누르세요
3. 주황색 EFI Boot 장치를 선택하세요
4. [일반적인 설치](02-getting-started.md)대로 진행하세요

설치 프로그램은 Mac 하드웨어를 감지하고 필요한 수정 사항을 자동으로 적용합니다: Broadcom Wi-Fi 드라이버와 펌웨어, Broadcom 1570이 탑재된 기기의 FaceTime HD 카메라 드라이버(설치 프로그램은 오프라인으로 작동하므로, 펌웨어는 Mac이 온라인 상태가 되면 Apple에서 다운로드됩니다), 필요한 MacBook 모델의 SPI 키보드 드라이버, 그리고 동일한 모델을 위한 NVMe 일시 중단 수정 사항입니다.

### 알려진 제한 사항

커뮤니티 구성원들이 이러한 문제에 대한 해결책을 계속 찾고 있으니, 문제가 된다면 [Discord](https://discord.gg/tXFUdasqhY)의 #omarchy-on-other에 참여해 최신 해결 방법이 있는지 확인하세요.

#### FaceTime HD Camera

카메라 드라이버는 Mac이 최대 절전 모드로 전환될 때 로드되어 있으면 기기를 멈추게 하므로, 먼저 언로드됩니다. 앱이 카메라를 열고 있는 동안에는 언로드할 수 없으므로, 해당 앱 이름을 표시하는 알림과 함께 최대 절전 모드가 취소됩니다: 앱을 닫고 다시 최대 절전 모드로 전환하세요. 여기에는 배터리가 부족할 때 자동으로 최대 절전 모드로 전환하는 경우와, 일시 중단 전에 거부되는 suspend-then-hibernate가 포함됩니다. 일반적인 일시 중단은 카메라가 열려 있는 동안 드라이버 자체가 알림 없이 거부합니다.

카메라 펌웨어는 Apple에서 다운로드되므로, 카메라는 Mac이 온라인 상태가 된 이후에만 작동합니다. 다운로드는 부팅 시 시작되며 네트워크가 문제인 동안 15분마다 재시도됩니다; Apple의 파일이 변경되었다면 중단하고 Omarchy 업데이트를 기다립니다. 카메라가 나타나지 않으면 `journalctl -u facetimehd-firmware-fetcher`가 이유를 알려주고, `sudo systemctl restart facetimehd-firmware-fetcher`가 다시 시도하며, 다운로드가 완료되었는데도 카메라가 여전히 나타나지 않으면 재부팅하면 드라이버가 로드됩니다.

#### T1 칩이 탑재된 기기

Apple T1 칩은 2016년 말에 도입되었으며 Touch Bar를 탑재한 1세대 MacBook Pro 모델에만 사용되었습니다.
- MacBook Pro 13인치 (2016, Thunderbolt 3 포트 2개) – Model: A1706
- MacBook Pro 13인치 (2016, Thunderbolt 3 포트 4개) – Model: A1708
- MacBook Pro 15인치 (2016) – Model: A1707

#### 알려진 문제

- Touch Bar가 작동하지 않습니다
- 사운드가 작동하지 않습니다

#### T2 칩이 탑재된 기기

Apple T2 Security Chip은 2017년에 도입되었습니다. T2 칩은 2020년부터 시작된 Apple silicon(M 시리즈 칩)으로의 전환과 함께 단종되었습니다.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13인치 (2018, Thunderbolt 3 포트 4개) – Model: A1989
- MacBook Pro 15인치 (2018) – Model: A1990
- MacBook Air (Retina, 13인치, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13인치 (2019, Thunderbolt 3 포트 2개) – Model: A2159
- MacBook Pro 13인치 (2019, Thunderbolt 3 포트 4개) – Model: A2178
- MacBook Pro 15인치 (2019) – Model: A1990
- iMac (Retina 5K, 27인치, 2020) – Model: A2115 (iMac20,1 및 iMac20,2)
- MacBook Pro 13인치 (2020, Thunderbolt 3 포트 2개) – Model: A2265
- MacBook Pro 15인치 (2020) – Model: A1990

이러한 모델에서는 설치 프로그램이 패치된 `linux-t2` 커널, T2 오디오 구성, Apple의 Broadcom Wi-Fi/Bluetooth 펌웨어, 그리고 `t2fanrd`를 통한 팬 제어를 자동으로 설정합니다. Touch Bar는 커널에 내장된 Boot Camp 방식 지원으로 실행됩니다.

#### iMac Retina 5K (2017)

2017년형 27인치 iMac에는 T2 칩이 없으므로, 설치 프로그램은 다른 Intel Mac과 마찬가지로 설정합니다.

- iMac (Retina 5K, 27인치, 2017) – Model: A1419

#### 알려진 문제

- 디스플레이가 기본 해상도인 5120×2880으로 실행되지 않습니다: 패널은 두 개의 타일로 구성되어 있는데 기본 드라이버는 하나만 켭니다
- 사운드가 작동하지 않습니다
- 밝기 제어가 효과가 없습니다
- 잠자기가 기기를 멈추게 합니다; 전원을 껐다 켜는 것만으로 복구됩니다

이 모델용 커뮤니티 패처는 디스플레이, 사운드, 밝기를 수정합니다: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
