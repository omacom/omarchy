# Mac 지원

Omarchy는 두 종류의 Mac 모두에서 실행되지만, 두 설치 방식은 공통점이 거의 없습니다:

- **[Apple Silicon Mac](#omarchy-for-apple-silicon)** (M1, M2, M3 및 MacBook Neo)은 macOS에서 설치하며, Omarchy는 macOS 옆에 함께 설치됩니다.
- **[Intel Mac](#intel-macs)**은 PC처럼 USB 스틱에서 설치하며, Omarchy가 macOS를 대체합니다.

Omarchy Mac에 대한 안내를 받으셨나요? [Omarchy Mac에서 오신 경우](#coming-from-omarchy-mac)로 이동하세요.

## Apple Silicon용 Omarchy

Apple Silicon용 Omarchy는 Omacom의 공식 솔루션입니다. macOS 옆에 설치되며, Mac이 시작될 때 둘 중 하나를 선택합니다.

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

M4 및 그 이후 Mac은 아직 지원되지 않습니다. M4 지원은 edge 채널에서 테스트 중이며 다음으로 제공됩니다. 설치 프로그램은 아무것도 변경하기 전에 사용자의 Mac을 확인합니다.

M4 및 그 이후 모델을 포함한 모든 Apple Silicon Mac에서는 [Try Omarchy](https://github.com/omacom/try-omarchy)를 이용해 가상 머신에서 Omarchy를 실행할 수 있습니다.

### 필요한 것

- macOS 15 Sequoia 이상 및 관리자 계정
- Omarchy를 위한 여유 디스크 공간. 설치 프로그램이 크기를 제안하며 변경할 수 있습니다.
- Mac 백업, 전원, 인터넷 연결. 설치 과정에서 수 기가바이트를 다운로드합니다.

### 설치하기

macOS에서 설치합니다. macOS는 디스크에 그대로 남으며 USB 드라이브는 필요하지 않습니다.

1. Omarchy 설치 프로그램을 받으세요. [Homebrew](https://brew.sh)를 이용해 설치하거나:

   ```sh
   brew install omacom/mac/omarchy
   ```

   또는 [omarchy.org](https://omarchy.org/#install)에서 다운로드해 여세요.

2. 설치 프로그램을 실행하세요. Mac을 확인하고, 계획을 보여주며, macOS 파티션을 축소해 Omarchy를 위한 공간을 마련합니다.
3. 첫 단계가 끝나면 설치 프로그램의 안내에 따라 macOS 복구에서 설정을 마무리하세요: 종료하고, "Loading startup options"가 나타날 때까지 전원 버튼을 길게 누른 뒤, Omarchy를 선택하고 단계를 따르세요.
4. 처음 부팅할 때 Omarchy 디스크를 암호화할 비밀번호를 선택하세요. 복구 키는 없습니다: 비밀번호를 잊으면 Omarchy 파일을 복구할 수 없습니다.

### Omarchy와 macOS 간 전환하기

종료한 다음, 시작 옵션이 나타날 때까지 전원 버튼을 길게 누르고 원하는 항목을 선택하세요.

### 알아두면 좋은 점

- M1 및 M2 MacBook에서는 덮개를 열거나 전원 버튼을 눌러 잠자기에서 깨우세요.
- 신규 설치는 edge [채널](47-updates.md#four-channels)에서 시작합니다. 다른 모든 Omarchy 기기와 마찬가지로 stable 채널이 있습니다: Omarchy 메뉴의 _Update > Channel_에서 전환하세요.
- Apple Silicon Mac에서는 최대 절전 모드와 Secure Boot를 사용할 수 없습니다.
- 질문이나 문제가 있으면 [Discord](https://discord.gg/tXFUdasqhY)에서 문의하세요.

[설치 프로그램의 README](https://github.com/omacom/omarchy-mac-installer#readme)에서는 릴리스 채널, 설치 프로그램 업데이트, Omarchy 제거 방법을 다룹니다.

## Intel Mac

간단한 테스트에서 2019 MacBook Pro는 Omarchy를 설치하기만 해도 성능이 36% 향상되었습니다.

![동일한 테스트 모음이 macOS에서는 396초, Omarchy에서는 253초 만에 완료되는 모습](images/macbook-omarchy.webp)

Intel Mac에서는 Omarchy가 **유일한** OS여야 합니다. 설치 과정에서 드라이브가 지워지고 macOS는 더 이상 부팅할 수 없게 됩니다. 원한다면 나중에 인터넷 복구를 통해 macOS를 다시 복원할 수 있습니다.

### Intel Mac에 설치하기

먼저 [Omarchy 설치하기](02-getting-started.md)를 읽고 x86 ISO가 담긴 USB 스틱을 준비하세요. 그다음 Mac 전용 단계가 두 가지 있습니다: Mac이 USB에서 부팅할 수 있게 하는 것과 스틱에서 시작하는 것입니다.

#### 1. Secure Boot 비활성화하기

USB 스틱과 Omarchy 자체를 모두 부팅하려면 Apple의 Secure Boot가 꺼져 있어야 합니다:

1. Mac을 끄세요.
2. Mac을 켜고 로딩 화면이 나타날 때까지 _즉시_ `Cmd + R`를 길게 누르세요.
3. 사용자를 선택하고 메시지가 나타나면 비밀번호를 입력하세요.
4. 복구 화면에 들어가면 메뉴 막대에서 _Utilities > Startup Security Utility_를 선택하세요.
5. 인증하라는 메시지가 나타나면 비밀번호를 입력하세요.
6. Secure Boot 옵션에서 **No Security**를 선택하세요.
7. External Boot 옵션에서 **Allow booting from external or removable media**를 선택하세요.

#### 2. 설치 시작하기

1. USB 스틱을 삽입하세요.
2. Mac을 재시동하고 부팅 기기 화면이 나타날 때까지 _즉시_ `Option`을 길게 누르세요.
3. 주황색 EFI Boot 기기를 선택하세요.
4. [일반적인 설치](02-getting-started.md)대로 진행하세요.

설치 프로그램은 Mac 하드웨어를 감지하고 필요한 수정을 자동으로 적용합니다:

- Broadcom Wi-Fi 드라이버 및 펌웨어.
- Broadcom 1570을 탑재한 기기의 FaceTime HD 카메라 드라이버. 설치 프로그램은 오프라인으로 동작하므로, 펌웨어는 Mac이 온라인 상태가 된 뒤 Apple에서 다운로드합니다.
- 필요한 MacBook 모델용 SPI 키보드 드라이버와 해당 모델용 NVMe 일시 중단 수정.

### 어떤 Intel Mac이 동작하고, 얼마나 잘 동작하나

무엇이 동작하는지는 주로 Mac에 어떤 Apple 보안 칩이 있는지에 따라 달라집니다.

| Mac | 모델 | 칩 | 예상되는 동작 |
| --- | --- | --- | --- |
| MacBook Pro 13-inch (2011) | A1278 (MacBookPro8,1) | None | 자동으로 설정됨 |
| MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) | A1706 | T1 | Touch Bar와 사운드가 동작하지 않음 |
| MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) | A1708 | T1 | Touch Bar와 사운드가 동작하지 않음 |
| MacBook Pro 15-inch (2016) | A1707 | T1 | Touch Bar와 사운드가 동작하지 않음 |
| iMac (Retina 5K, 27-inch, 2017) | A1419 | None | [아래](#imac-retina-5k-2017) 참조 |
| iMac Pro (2017) | A1862 | T2 | 자동으로 설정됨 |
| MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) | A1989 | T2 | 자동으로 설정됨 |
| MacBook Pro 15-inch (2018) | A1990 | T2 | 자동으로 설정됨 |
| MacBook Air (Retina, 13-inch, 2018) | A1932 | T2 | 자동으로 설정됨 |
| Mac mini (2018) | A1998 | T2 | 자동으로 설정됨 |
| MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) | A2159 | T2 | 자동으로 설정됨 |
| MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) | A2178 | T2 | 자동으로 설정됨 |
| MacBook Pro 15-inch (2019) | A1990 | T2 | 자동으로 설정됨 |
| iMac (Retina 5K, 27-inch, 2020) | A2115 (iMac20,1 and iMac20,2) | T2 | 자동으로 설정됨 |
| MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) | A2265 | T2 | 자동으로 설정됨 |
| MacBook Pro 15-inch (2020) | A1990 | T2 | 자동으로 설정됨 |

T1 칩은 2016년 말에 출시된 Touch Bar 탑재 1세대 MacBook Pro 모델에만 사용되었습니다. T2 칩은 2017년에 그 뒤를 이었고 2020년 Apple Silicon으로 전환될 때까지 사용되었습니다.

T2 모델에서는 설치 프로그램이 패치된 `linux-t2` 커널, T2 오디오 구성, Apple의 Broadcom Wi-Fi/Bluetooth 펌웨어, `t2fanrd`를 통한 팬 제어를 자동으로 설정합니다. Touch Bar는 커널에 내장된 Boot Camp 방식 지원을 이용해 동작합니다.

커뮤니티는 남은 문제들을 해결하기 위해 계속 노력하고 있으므로, 문제가 되는 부분이 있다면 [Discord](https://discord.gg/tXFUdasqhY)의 #omarchy-on-other에 참여해 최신 수정 방법이 있는지 확인하세요.

#### iMac Retina 5K (2017)

2017년형 27인치 iMac에는 T2 칩이 없으므로 설치 프로그램은 다른 Intel Mac과 마찬가지로 설정합니다. 다음과 같은 알려진 문제가 있습니다:

- 디스플레이가 기본 해상도인 5120×2880으로 동작하지 않습니다: 패널이 두 개의 타일로 이루어져 있는데 기본 드라이버는 하나만 켭니다.
- 사운드가 동작하지 않습니다.
- 밝기 조절이 효과가 없습니다.
- 잠자기에 들어가면 기기가 멈추고, 전원을 껐다 켜야만 복구됩니다.

이 모델용 커뮤니티 패처는 디스플레이, 사운드, 밝기를 수정합니다: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).

### FaceTime HD 카메라

Intel Mac의 내장 카메라에 대해 알아둘 점이 두 가지 있습니다:

**Mac이 온라인 상태가 된 뒤에야 동작합니다.** 카메라 펌웨어는 Apple에서 다운로드합니다. 다운로드는 부팅 시 시작되며 네트워크에 문제가 있는 동안 15분마다 재시도합니다; Apple의 파일이 변경된 경우에는 중단하고 Omarchy 업데이트를 기다립니다. 카메라가 나타나지 않으면:

| 명령어 | 동작 |
| --- | --- |
| `journalctl -u facetimehd-firmware-fetcher` | 다운로드가 실패한 이유를 알려줍니다 |
| `sudo systemctl restart facetimehd-firmware-fetcher` | 다운로드를 다시 시도합니다 |

다운로드가 완료되었는데도 카메라가 여전히 나타나지 않으면 재부팅해 드라이버를 로드하세요.

**최대 절전 모드로 들어가기 전에 카메라 앱을 닫으세요.** Mac이 최대 절전 모드에 들어갈 때 카메라 드라이버가 로드되어 있으면 기기가 멈추므로, Omarchy는 먼저 드라이버를 언로드하는데, 앱이 카메라를 열고 있는 동안에는 언로드할 수 없습니다. 그런 경우 최대 절전 모드가 취소되고 앱 이름을 알리는 알림이 표시됩니다: 앱을 닫고 다시 최대 절전 모드로 들어가세요. 여기에는 배터리가 부족할 때 자동으로 최대 절전 모드에 들어가는 경우와, 일시 중단 후 최대 절전 모드로 들어가는 경우도 포함되며, 후자는 일시 중단 전에 거부됩니다. 일반적인 일시 중단은 카메라가 열려 있는 동안 드라이버 자체에 의해 알림 없이 거부됩니다.

## Omarchy Mac에서 오신 경우

Apple Silicon Mac용 초기 Omarchy인 Omarchy Mac은 이제 Apple Silicon용 Omarchy의 일부가 되었으며, 이를 실행했던 모든 Mac이 지원됩니다. 현재 설치는 계속 실행되고 시스템 패키지도 계속 업데이트되지만, 더 이상 Omarchy 업데이트는 받지 못합니다.

기한은 없으며 제자리 업그레이드도 없습니다: 백업하고, 기존 설치를 제거하고, 새로 설치한 뒤 복원합니다. 2단계부터 5단계는 macOS에서 진행되므로, 재시작하기 전에 휴대전화로 이 페이지를 열어 두세요.

1. **Omarchy에서 Mac 외부로 백업하세요.** 기존 설치를 제거하면 삭제되며, macOS는 Omarchy 디스크를 읽을 수 없습니다. SSH 및 GPG 키, 브라우저 프로필, 푸시하지 않은 작업을 포함해 홈 폴더를 외장 드라이브나 다른 컴퓨터로 복사하세요. `pacman -Qqe > ~/packages.txt`로 패키지 목록을 저장하세요. 제거와 설치 모두 macOS 디스크 크기를 조정하므로 macOS도 백업하세요.
2. **macOS로 Mac을 시작하세요.** 종료하고, 시작 옵션이 나타날 때까지 전원 버튼을 길게 누른 뒤 macOS를 선택하세요.
3. [설치하기](#installing)에 나온 대로 **Omarchy 설치 프로그램을 설치하세요**.
4. **기존 설치를 제거하세요.** Omarchy 설치 프로그램을 열고 _Installation > Remove Omarchy_를 선택하세요. 삭제할 항목을 보여주고 공간을 macOS로 반환합니다. 설치를 인식하지 못하면 디스크를 변경하지 않고 중단합니다. 직접 파티션을 삭제하면 macOS까지 지워질 수 있으므로, 그렇게 하지 말고 [Discord](https://discord.gg/tXFUdasqhY)에서 도움을 요청하세요.
5. 설치 프로그램으로 **Apple Silicon용 Omarchy를 설치하세요**.
6. **파일을 복원하세요.** `~/.config` 전체를 새 기본값 위에 복사하면 이전 설정이 기본값을 덮어쓸 수 있으므로, 설정을 한 번에 하나씩 되돌리세요.
