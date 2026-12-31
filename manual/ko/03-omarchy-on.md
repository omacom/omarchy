# 지원 하드웨어 및 가상 머신

Intel 또는 AMD 프로세서가 탑재된 PC에서는 [Omarchy 설치하기](02-getting-started.md)에서 설명한 대로 x86 ISO로 Omarchy를 설치합니다. 이 장에서는 그 밖의 모든 경우, 즉 Omarchy가 지원하는 ARM 기기와 Mac, 가상 머신에서 사용해 보는 방법, 그리고 이를 더 확장하는 커뮤니티 프로젝트를 다룹니다.

## 지원 기기

| 기기 | 설치 방법 | 참고 |
| --- | --- | --- |
| Apple Silicon Mac (M1, M2, M3 및 MacBook Neo) | macOS에서, macOS 옆에 | [Apple Silicon용 Omarchy](05-mac-support.md#omarchy-for-apple-silicon) 참조 |
| Intel Mac | x86 ISO | macOS를 대체합니다. [Intel Mac](05-mac-support.md#intel-macs) 참조 |
| NVIDIA RTX Spark 노트북 | ARM ISO | [아래](#nvidia-rtx-spark-laptops) 참조 |
| NVIDIA DGX Spark | ARM ISO | [아래](#nvidia-dgx-spark) 참조 |
| Snapdragon 노트북 | Snapdragon ISO | [아래](#snapdragon-laptops) 참조 |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth 및 최대 1440p 디스플레이 |

### NVIDIA RTX Spark 노트북

ASUS ProArt P14와 Dell XPS 16 Creator Edition은 완전히 지원됩니다. [Omarchy 설치하기](02-getting-started.md)에서처럼 ARM ISO로 설치하세요.

먼저 노트북의 펌웨어를 업데이트하세요. 출시 전 펌웨어에서는 NVIDIA GPU가 시작되지 않아, 데스크톱이 대신 프로세서로 그려집니다.

### NVIDIA DGX Spark

DGX Spark는 전체 Omarchy 데스크톱을 실행하므로, [로컬 모델](32-ai.md#local-models)용 박스일 뿐만 아니라 일상용 컴퓨터로도 사용할 수 있습니다. ARM ISO로 설치하세요. 이 기기에서는 일시 중단과 최대 절전 모드가 꺼져 있습니다. [전원, 절전 및 최대 절전 모드](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)를 참조하세요.

### Snapdragon 노트북

Snapdragon ISO로 설치하세요. Omarchy는 사용 중인 모델에 맞는 사운드, 배터리 및 그래픽 펌웨어를 설치하므로, Windows가 한 번도 설치된 적 없는 기기에서도 작동합니다.

대표 추천 모델은 **ASUS Zenbook A14**와 **Zenbook A16**이며, 그 바로 뒤를 **Lenovo Yoga Slim 7x**가 잇습니다. 검증된 전체 모델:

| 세대 | 모델 |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) and Zenbook A16; HP OmniBook Ultra 14 and OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), and IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" and 15") and Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, and S 16, and ProArt PZ13; Dell XPS 13 9345 (including Googlebook) and Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, and OmniBook 3 (14-hz0 and 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, and IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" and 15"), Surface Pro 11, and Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" and 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

자세한 내용은 [Are We ARM Yet?](https://arewearmyet.com/)를 참조하세요.

### Raspberry Pi 4

Raspberry Pi 4 Model B는 ARM ISO로 Omarchy를 실행하며, Bluetooth와 최대 1440p 디스플레이를 지원합니다.

## 가상 머신

가상 머신(VM)을 사용하면 디스크에 아무것도 설치하지 않고도 현재 실행 중인 운영 체제 안에서 Omarchy를 사용해 볼 수 있습니다.

| 위치 | 방법 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy)는 macOS 15 이상을 실행하는 모든 Apple Silicon Mac에서 가상 머신으로 Omarchy를 실행합니다. macOS 옆에 파티션을 나누거나 설치할 필요가 없습니다 |
| VirtualBox | [그 안에서도 Omarchy를 실행할 수 있습니다](https://github.com/omacom/omarchy/discussions/176)만, 성능은 아마 그리 좋지 않을 겁니다 |
| Windows 11의 VMware Workstation | [그 안에도 Omarchy를 설치한 사례가 있습니다](https://github.com/omacom/omarchy/discussions/572) |

실제 PC에 설치하지 않고도 Omarchy를 사용해 볼 수 있습니다. [Omarchy 설치하기](02-getting-started.md)에서 설명한 대로 설치 프로그램의 시작 화면에서 `Space`를 누르세요.

## 커뮤니티 프로젝트

이 프로젝트들은 Omarchy 자체가 아니라 커뮤니티 구성원들이 만든 것입니다.

### Steam Deck

Steam Deck는 Arch를 실행하므로, Steam Deck에서 Omarchy를 실행할 수 있습니다. Altynbek Orumbayev가 [전체 설치 스크립트와 방법 설명](https://github.com/aorumbayev/deckarchy)을 제공합니다. 정말 멋지지 않나요!

### NixOS

Omarchy는 사실 Arch + Hyprland이지만, Henry Sipp가 [이 구성의 핵심을 NixOS로 포팅했습니다](https://github.com/henrysipp/omarchy-nix). 그러니 nix-pilled 상태라면 여기서 시작해 보기에 좋습니다. 최신 Omarchy 변경 사항을 계속 따라갈 수도 있고 아닐 수도 있지만, 그래도 꽤 멋집니다!

## 그 밖의 경우!

여기에 나와 있지 않은 구성에서 Omarchy를 실행하려고 한다면, [커뮤니티 Discord](https://discord.gg/tXFUdasqhY)의 #omarchy-on-other 채널에 참여하세요.
