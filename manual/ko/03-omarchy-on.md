# 지원 하드웨어 및 가상 머신

Intel 또는 AMD 프로세서가 탑재된 PC에서는 [Omarchy 설치하기](02-getting-started.md)에 설명된 대로 x86 ISO로 Omarchy를 설치한다. 이 장에서는 그 외의 모든 것을 다룬다: Omarchy가 지원하는 ARM 기기와 Mac, 가상 머신에서 시도해 보는 방법, 그리고 이를 더 확장하는 커뮤니티 프로젝트들이다.

## 지원 기기

| 기기 | 설치 방법 | 비고 |
| --- | --- | --- |
| Apple Silicon Mac (M1, M2, M3, 그리고 MacBook Neo) | macOS에서, macOS 옆에 | [Apple Silicon용 Omarchy](05-mac-support.md#omarchy-for-apple-silicon) 참조 |
| Intel Mac | x86 ISO | macOS를 대체한다. [Intel Mac](05-mac-support.md#intel-macs) 참조 |
| NVIDIA RTX Spark 노트북 | ARM ISO | [아래](#nvidia-rtx-spark-laptops) 참조 |
| NVIDIA DGX Spark | ARM ISO | [아래](#nvidia-dgx-spark) 참조 |
| Snapdragon 노트북 | Snapdragon ISO | [아래](#snapdragon-laptops) 참조 |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth와 최대 1440p 디스플레이 |

### NVIDIA RTX Spark 노트북

ASUS ProArt P14와 Dell XPS 16 Creator Edition은 완전히 지원된다. [Omarchy 설치하기](02-getting-started.md)에서처럼 ARM ISO로 설치한다.

먼저 노트북의 펌웨어를 업데이트하라: 출시 전 펌웨어에서는 NVIDIA GPU가 시작되지 않아, 데스크톱이 대신 프로세서로 그려진다.

### NVIDIA DGX Spark

DGX Spark는 전체 Omarchy 데스크톱을 실행하므로, [로컬 모델](32-ai.md#local-models)용 박스일 뿐만 아니라 일상용 컴퓨터로도 사용할 수 있다. ARM ISO로 설치한다. 이 기기에서는 일시 중단과 최대 절전이 꺼져 있다. [전원, 절전 및 최대 절전](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)을 참조하라.

### Snapdragon 노트북

Snapdragon ISO로 설치한다. Omarchy는 해당 모델용 사운드, 배터리, 그래픽 펌웨어를 설치하므로, Windows가 한 번도 설치된 적 없는 기기에서도 작동한다.

| 지원 수준 | 모델 |
| --- | --- |
| 가장 잘 지원됨 | ASUS Zenbook A14와 Zenbook A16 |
| 바로 그 다음 | Lenovo Yoga Slim 7x |
| 역시 작동함 | ASUS Zenbook 14, Vivobook S 15와 S 16, 그리고 ProArt PZ13; Lenovo IdeaPad Slim 5x와 IdeaCentre Mini; Microsoft Surface Laptop 7, Surface Laptop 8, 그리고 Surface Pro 11; HP OmniBook X 14와 OmniBook 3; Acer Aspire 16 AI; Samsung Galaxy Book4 Edge 14; Anduril BlueChip |

자세한 내용은 [Are We ARM Yet?](https://arewearmyet.com/)을 참조하라.

### Raspberry Pi 4

Raspberry Pi 4 Model B는 ARM ISO로 Omarchy를 실행하며, Bluetooth와 최대 1440p 디스플레이를 지원한다.

## 가상 머신

가상 머신(VM)을 사용하면 이미 실행 중인 운영 체제 안에서 Omarchy를 시도해 볼 수 있으며, 디스크에 아무것도 설치할 필요가 없다.

| 환경 | 방법 |
| --- | --- |
| Apple Silicon Mac | [Omarchy 시도하기](https://github.com/omacom/try-omarchy)는 macOS 15 이상을 실행하는 모든 Apple Silicon Mac에서 가상 머신으로 Omarchy를 실행하며, macOS 옆에 파티션을 나누거나 설치할 것이 없다 |
| VirtualBox | [그 안에서도 Omarchy를 실행할 수 있다](https://github.com/omacom/omarchy/discussions/176), 하지만 성능은 아마 좋지 않을 것이다 |
| Windows 11의 VMware Workstation | [그 안에도 Omarchy가 설치된 적이 있다](https://github.com/omacom/omarchy/discussions/572) |

실제 PC에 설치하지 않고 Omarchy를 시도해 볼 수도 있다: [Omarchy 설치하기](02-getting-started.md)에 설명된 대로 설치 프로그램의 환영 화면에서 `Space`를 누르면 된다.

## 커뮤니티 프로젝트

이것들은 Omarchy 자체가 아니라 커뮤니티 구성원들이 만든 것이다.

### Steam Deck

Steam Deck는 Arch로 실행되므로, Steam Deck에서 Omarchy를 실행할 수 있다. Altynbek Orumbayev는 [이를 수행하는 방법에 대한 전체 설치 스크립트와 설명](https://github.com/aorumbayev/deckarchy)을 가지고 있다. 얼마나 멋진 일인가!

### NixOS

Omarchy는 사실 Arch + Hyprland이지만, Henry Sipp는 [설정의 핵심을 NixOS로 포팅했다](https://github.com/henrysipp/omarchy-nix). 따라서 nix에 푹 빠졌다면, 여기가 좋은 시작점이다. 최신 Omarchy 변경 사항을 계속 따라갈 수도 있고 아닐 수도 있지만, 그럼에도 꽤 멋지다!

## 그 외의 것!

여기에 다루지 않은 구성에서 Omarchy를 실행하려고 한다면, [커뮤니티 Discord](https://discord.gg/tXFUdasqhY)의 #omarchy-on-other 채널에 참여하라.
