# Omarchy를 이런 환경에서도

### Apple Silicon Macs

Apple Silicon용 Omarchy는 M1, M2, M3 Mac과 MacBook Neo에서 실행되며 macOS 옆에 설치됩니다. Mac 지원 챕터의 [Apple Silicon용 Omarchy](44-mac-support.md#omarchy-for-apple-silicon)를 참고하세요.

### Mac에서 Omarchy 체험하기

[Try Omarchy](https://github.com/omacom/try-omarchy)는 macOS 15 이상을 실행하는 모든 Apple Silicon Mac의 가상 머신에서 Omarchy를 실행하므로, macOS 옆에 파티션을 나누거나 설치할 필요가 전혀 없습니다.

### NVIDIA RTX Spark 노트북

ASUS ProArt P14와 Dell XPS 16 Creator Edition이 완벽하게 지원됩니다. [시작하기](02-getting-started.md)에서처럼 ARM ISO로 설치하세요. 먼저 노트북의 펌웨어를 업데이트하세요: 출시 전 펌웨어에서는 NVIDIA GPU가 시작되지 않아 데스크톱이 대신 프로세서로 그려집니다.

### NVIDIA DGX Spark

DGX Spark는 전체 Omarchy 데스크톱을 실행하므로 [로컬 모델](17-ai.md#local-models)용 박스인 동시에 일상용 컴퓨터로도 사용할 수 있습니다. ARM ISO로 설치하세요.

### Snapdragon 노트북

Snapdragon ISO로 설치하세요. ASUS Zenbook A14와 Zenbook A16이 가장 잘 지원되고, Lenovo Yoga Slim 7x가 그 뒤를 바짝 잇습니다. 다음 기종도 사용할 수 있습니다: ASUS Zenbook 14, Vivobook S 15와 S 16, ProArt PZ13; Lenovo IdeaPad Slim 5x와 IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, Surface Pro 11; HP OmniBook X 14와 OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip. 자세한 내용은 [Are We ARM Yet?](https://arewearmyet.com/)을 참고하세요.

Omarchy는 사용 중인 모델에 맞는 사운드, 배터리, 그래픽 펌웨어를 설치하므로 Windows가 한 번도 설치된 적 없는 컴퓨터에서도 작동합니다.

### Raspberry Pi 4

Raspberry Pi 4 Model B는 ARM ISO로 Omarchy를 실행하며, Bluetooth와 최대 1440p 디스플레이를 지원합니다.

### VirtualBox

VirtualBox는 인기 있는 VM 실행 도구입니다. [거기서도 Omarchy를 실행할 수 있습니다](https://github.com/omacom/omarchy/discussions/176). 하지만 성능은 아마 그리 좋지 않을 겁니다.

### Windows 11의 VMware Workstation

Windows용으로 인기 있는 또 다른 VM 실행 도구입니다. [Omarchy를 거기에 설치한 사례도 있습니다](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

Steam Deck은 Arch를 실행하므로 Steam Deck에서 Omarchy를 실행할 수 있습니다. Altynbek Orumbayev가 [그 방법을 설명하는 전체 설정 스크립트와 설명](https://github.com/aorumbayev/deckarchy)을 만들었습니다. 정말 멋지지 않나요!

### NixOS

Omarchy는 사실 Arch + Hyprland이지만, Henry Sipp가 [그 설정의 정수를 NixOS로 포팅했습니다](https://github.com/henrysipp/omarchy-nix). 그러니 Nix에 푹 빠졌다면 좋은 출발점이 될 겁니다. 최신 Omarchy 변경 사항을 따라갈 수도 있고 못 따라갈 수도 있지만, 어쨌든 꽤 멋집니다!

### 그 밖에 다른 환경!

기본값이 아닌 구성에서 Omarchy를 실행하려고 한다면 [저희 커뮤니티 Discord](https://discord.gg/tXFUdasqhY)의 #omarchy-on-other 채널에 참여하세요.
