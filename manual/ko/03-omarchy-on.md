# 지원되는 하드웨어 및 가상 머신

Intel 또는 AMD 프로세서가 탑재된 PC에서는 [Omarchy 설치하기](02-getting-started.md)에 설명된 대로 x86 ISO로 Omarchy를 설치합니다. 이 장에서는 그 외의 모든 경우를 다룹니다: Omarchy가 지원하는 ARM 컴퓨터와 Mac, 그리고 가상 머신에서 사용해 보는 방법입니다.

## 지원되는 컴퓨터

| 컴퓨터 | 설치 방법 | 참고 |
| --- | --- | --- |
| Apple Silicon Mac (M1, M2, M3, MacBook Neo) | macOS에서, macOS 옆에 | [Apple Silicon용 Omarchy](05-mac-support.md#omarchy-for-apple-silicon) 참조 |
| Intel Mac | x86 ISO | macOS를 대체합니다. [Intel Mac](05-mac-support.md#intel-macs) 참조 |
| NVIDIA RTX Spark 노트북 | ARM ISO | [아래](#nvidia-rtx-spark-laptops) 참조 |
| NVIDIA DGX Spark | ARM ISO | [아래](#nvidia-dgx-spark) 참조 |
| Snapdragon 노트북 | Snapdragon ISO | [아래](#snapdragon-laptops) 참조 |
| Raspberry Pi 4 Model B | ARM ISO | Bluetooth 및 최대 1440p 디스플레이 |

### NVIDIA RTX Spark 노트북

ASUS ProArt P14와 Dell XPS 16 Creator Edition은 완전히 지원됩니다. [Omarchy 설치하기](02-getting-started.md)에서처럼 ARM ISO로 설치하세요. MSI, Lenovo, HP의 RTX Spark 컴퓨터도 곧 인증받을 수 있도록 작업 중입니다.

먼저 노트북의 펌웨어를 업데이트하세요: 출시 전 펌웨어에서는 NVIDIA GPU가 시작되지 않아, 데스크톱이 대신 프로세서로 그려집니다.

### NVIDIA DGX Spark

DGX Spark는 전체 Omarchy 데스크톱을 실행하므로, [로컬 모델](32-ai.md#local-models)용 박스일 뿐만 아니라 일상용 컴퓨터로도 사용할 수 있습니다. ARM ISO로 설치하세요. 이 컴퓨터에서는 일시 중단과 최대 절전 모드가 꺼져 있습니다. [전원, 절전 및 최대 절전 모드](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines)를 참조하세요.

### Snapdragon 노트북

Snapdragon ISO로 설치하세요. Omarchy는 사용 중인 모델에 맞는 사운드, 배터리, 그래픽 펌웨어를 설치하므로, Windows가 한 번도 설치된 적 없는 컴퓨터에서도 작동합니다.

대표 추천 모델은 **ASUS Zenbook A14**와 **Zenbook A16**, 그리고 **Lenovo Yoga Slim 7x**입니다. 검증된 모든 모델:

| 세대 | 모델 |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) and Zenbook A16; HP OmniBook Ultra 14 and OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), and IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" and 15") and Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, and S 16, and ProArt PZ13; Dell XPS 13 9345 (including Googlebook) and Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, and OmniBook 3 (14-hz0 and 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, and IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" and 15"), Surface Pro 11, and Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" and 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

자세한 내용은 [Are We ARM Yet?](https://arewearmyet.com/)를 참조하세요.

### Raspberry Pi 4

Raspberry Pi 4 Model B는 ARM ISO로 Omarchy를 실행하며, Bluetooth와 최대 1440p 디스플레이를 지원합니다.

## 가상 머신

가상 머신(VM)을 사용하면 디스크에 아무것도 설치하지 않고, 이미 사용 중인 운영 체제 안에서 Omarchy를 사용해 볼 수 있습니다.

| 위치 | 방법 |
| --- | --- |
| Apple Silicon Mac | [Try Omarchy](https://github.com/omacom/try-omarchy)는 macOS 15 이상을 실행하는 모든 Apple Silicon Mac의 가상 머신에서 Omarchy를 실행합니다. macOS 옆에 파티션을 나누거나 설치할 필요가 없습니다 |
| VirtualBox | [그 안에서도 Omarchy를 실행할 수 있습니다](https://github.com/omacom/omarchy/discussions/176). 하지만 성능은 아마 좋지 않을 것입니다 |
| VMware Workstation on Windows 11 | [그 안에도 Omarchy가 설치된 사례가 있습니다](https://github.com/omacom/omarchy/discussions/572) |

이미 Omarchy를 사용 중인가요? Omamox는 그 안에서 더 많은 Omarchy 컴퓨터를 실행합니다. 무언가를 시험해 보거나 에이전트에게 전용 컴퓨터를 줄 때 편리합니다. `omarchy pkg add omamox`로 설치한 다음, `omarchy vm open`을 실행하세요.

실제 PC에 설치하지 않고 Omarchy를 사용해 볼 수도 있습니다: [Omarchy 설치하기](02-getting-started.md)에 설명된 대로 설치 프로그램의 시작 화면에서 `Space`를 누르세요.

## 그 밖의 경우!

여기에서 다루지 않은 구성에서 Omarchy를 실행하려고 한다면, [커뮤니티 Discord](https://discord.gg/tXFUdasqhY)의 #omarchy-on-other 채널에 참여하세요.
