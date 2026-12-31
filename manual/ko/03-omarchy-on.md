# 지원 하드웨어 및 가상 머신

Intel 또는 AMD 프로세서가 탑재된 PC에서는 [Omarchy 설치하기](02-getting-started.md)에 설명된 대로 x86 ISO로 Omarchy를 설치합니다. 이 장에서는 그 밖의 모든 것을 다룹니다: Omarchy가 지원하는 ARM 기기와 Mac, 가상 머신에서 시도하는 방법, 그리고 이를 더 확장하는 커뮤니티 프로젝트입니다.

## 지원 기기

| 기기 | 설치 방법 | 참고 |
| --- | --- | --- |
| Apple Silicon Macs (M1, M2, M3, and the MacBook Neo) | macOS에서, macOS 옆에 설치 | [Apple Silicon용 Omarchy](05-mac-support.md#omarchy-for-apple-silicon) 참조 |
| Intel Macs | x86 ISO | macOS를 대체합니다. [Intel Macs](05-mac-support.md#intel-macs) 참조 |
| NVIDIA RTX Spark laptops | ARM ISO | [아래](#nvidia-rtx-spark-laptops) 참조 |
| NVIDIA DGX Spark | ARM ISO | [아래](#nvidia-dgx-spark) 참조 |
| Snapdragon laptops | Snapdragon ISO | [아래](#snapdragon-laptops) 참조 |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth 및 최대 1440p 디스플레이 |

### NVIDIA RTX Spark laptops

ASUS ProArt P14와 Dell XPS 16 Creator Edition은 완전히 지원됩니다. [Omarchy 설치하기](02-getting-started.md)에서와 같이 ARM ISO로 설치하세요.

먼저 노트북의 펌웨어를 업데이트하세요: 프리릴리스 펌웨어에서는 NVIDIA GPU가 시작되지 않아, 프로세서가 대신 데스크톱을 그립니다.

### NVIDIA DGX Spark

DGX Spark는 전체 Omarchy 데스크톱을 실행하므로, [로컬 모델](32-ai.md#local-models)용 박스인 동시에 일상용 컴퓨터로도 사용할 수 있습니다. ARM ISO로 설치하세요. 이 기기에서는 절전과 최대 절전이 꺼져 있습니다. [전원, 절전 및 최대 절전](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)을 참조하세요.

### Snapdragon laptops

Snapdragon ISO로 설치하세요. Omarchy는 사용 중인 모델에 맞는 사운드, 배터리, 그래픽 펌웨어를 설치하므로, Windows가 한 번도 설치된 적 없는 기기에서도 작동합니다.

대표 추천 모델은 **ASUS Zenbook A14**와 **Zenbook A16**이며, **Lenovo Yoga Slim 7x**가 바로 그 뒤를 잇습니다. 검증된 모든 모델:

| 세대 | 모델 |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) 및 Zenbook A16; HP OmniBook Ultra 14 및 OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 및 Yoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" 및 15") 및 Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, 및 S 16, 및 ProArt PZ13; Dell XPS 13 9345 (Googlebook 포함) 및 Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, 및 OmniBook 3; Lenovo Yoga Slim 7x, ThinkPad T14s Gen 6, IdeaPad Slim 5x, 및 IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" 및 15"), Surface Pro 11, 및 Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" 및 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

자세한 내용은 [Are We ARM Yet?](https://arewearmyet.com/)를 참조하세요.

### Raspberry Pi 4

Raspberry Pi 4 Model B는 ARM ISO로 Omarchy를 실행하며, Bluetooth와 최대 1440p 디스플레이를 지원합니다.

## 가상 머신

가상 머신(VM)을 사용하면 디스크에 아무것도 설치하지 않고, 이미 실행 중인 운영 체제 안에서 Omarchy를 시도할 수 있습니다.

| 환경 | 방법 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy)는 macOS 15 이상을 실행하는 모든 Apple Silicon Mac에서 가상 머신으로 Omarchy를 실행하며, macOS 옆에 파티션을 나누거나 설치할 필요가 없습니다 |
| VirtualBox | [그 안에서도 Omarchy를 실행할 수](https://github.com/omacom/omarchy/discussions/176) 있지만, 성능은 아마 좋지 않을 겁니다 |
| Windows 11의 VMware Workstation | [그 안에도 Omarchy가 설정된 적이 있습니다](https://github.com/omacom/omarchy/discussions/572) |

실제 PC에서도 설치하지 않고 Omarchy를 시도할 수 있습니다: [Omarchy 설치하기](02-getting-started.md)에 설명된 대로 설치 프로그램의 환영 화면에서 `Space`를 누르세요.

## 커뮤니티 프로젝트

이 프로젝트들은 Omarchy 자체가 아니라 커뮤니티 구성원들이 만든 것입니다.

### Steam Deck

Steam Deck은 Arch를 실행하므로, Steam Deck에서 Omarchy를 실행할 수 있다는 뜻입니다. Altynbek Orumbayev가 [전체 설정 스크립트와 그 방법을 설명한 글](https://github.com/aorumbayev/deckarchy)을 공개했습니다. 얼마나 멋진 일인가요!

### NixOS

Omarchy는 사실 Arch + Hyprland이지만, Henry Sipp가 [이 설정의 핵심을 NixOS로 포팅](https://github.com/henrysipp/omarchy-nix)했습니다. 그러니 nix에 푹 빠졌다면, 여기가 좋은 출발점입니다. 최신 Omarchy 변경 사항을 따라갈 수도 있고 그렇지 않을 수도 있지만, 그래도 꽤 멋집니다!

## 그 밖의 경우!

여기서 다루지 않은 구성에서 Omarchy를 실행하려고 한다면, [커뮤니티 Discord](https://discord.gg/tXFUdasqhY)의 #omarchy-on-other 채널에 참여하세요.
