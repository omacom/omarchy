# 게이밍

Omarchy는 _pRoDUcTiVItY_만을 위한 것이 아닙니다. 즐기기 위한 것이기도 하고, 게임보다 더 재미있는 게 뭐가 있겠습니까? Windows 게임을 Linux에서 실행할 수 있게 해주는 [Proton 호환성 레이어](https://en.wikipedia.org/wiki/Proton_(software))에 대한 Valve의 놀라운 작업 덕분에, 이제 이곳에서 플레이할 수 있는 최신 게임이 수만 개에 달합니다. 아, 그리고 [Steam Deck](https://store.steampowered.com/steamdeck/)이 실제로는 Arch를 실행한다는 사실, 알고 계셨습니까!

모든 게이밍 설치 프로그램은 Omarchy 메뉴(`Super + Space`)의 _Install > Gaming_ 아래에 있고, _Remove > Gaming_에서 그중 무엇이든 제거할 수 있습니다. 설치한 뒤에는 다른 앱과 마찬가지로 거기서 이름을 입력해 각 프로그램을 시작합니다.

| 설치 프로그램 | 용도 | 기기 |
| --- | --- | --- |
| [Steam](#steam) | Proton을 통해 Windows 게임을 실행하는 Steam 라이브러리 | 전체 |
| [Epic Games](#epic-games) | Fortnite를 포함한 Epic Games Launcher | x86 전용 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | x86 전용 |
| [Lutris](#lutris-windows-games) | EA와 Ubisoft Connect 같은 스토어의 Windows 게임 | x86 전용 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming, 그리고 Epic 라이브러리 | x86 전용 |
| [RetroArch](#retroarch) | 고전 시스템 에뮬레이션 | 전체 |
| [Minecraft](#minecraft) | Minecraft | x86 전용 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft의 클라우드 스트리밍 | 전체 |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA의 클라우드 스트리밍 | x86 전용 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | 자신의 게이밍 PC에서 스트리밍 | 전체 |
| [Xbox Controllers](#xbox-controllers) | 페어링되지 않는 무선 컨트롤러를 위한 수정 | 전체 |

게임에 포커스가 있는 동안 마우스 커서는 방해되지 않도록 사라집니다. 몇 초 동안 가만히 있으면 숨겨지고, 마우스를 움직이면 다시 나타납니다. 컨트롤러로 플레이할 때 편리합니다.

## Steam

_Install > Gaming > Steam_으로 [Steam](https://store.steampowered.com/)을 설치하세요.

Steam은 시작하는 데 10-20초가 걸릴 수 있으며, 로딩 중이라는 시각적 피드백은 전혀 제공하지 않는다는 점에 유의하세요.

![Omarchy에서 실행 중인 Steam 스토어](images/gaming-steam.webp)

## Epic Games

_Install > Gaming > Epic Games_로 [Epic Games Launcher](https://launcher.epicgames.com/)를 설치하세요.

### Fortnite

Fortnite는 Secure Boot가 설정된 Intel 및 AMD PC에서 Epic의 Linux 베타로 Omarchy에서 실행됩니다.

1. [Secure Boot](49-security.md#secure-boot)를 설정하세요.
2. Epic Games Launcher를 설치하고 로그인한 뒤 Fortnite를 설치하세요.
3. Fortnite를 시작하고 Easy Anti-Cheat 안내가 나오면 따르세요.

토너먼트는 아직 Linux 베타에서 이용할 수 없습니다. [Epic의 Linux 베타 FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)를 참조하세요.

## Battle.net

_Install > Gaming > Battle.net_으로 [Battle.net](https://eu.shop.battle.net/en-us)을 설치하세요. 이렇게 하면 Diablo, Starcraft, World of Warcraft 같은 타이틀을 GE-Proton(Proton의 커뮤니티 빌드) 아래에서 실행되는 독립 설치로 이용할 수 있어 Steam, Lutris, Heroic이 필요 없습니다.

![Battle.net을 통해 실행 중인 StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows 게임)

_Install > Gaming > Lutris_로 [Lutris](https://lutris.net/)를 설치하세요. Lutris는 여기에 자체 설치 프로그램이 없는 EA와 Ubisoft Connect 같은 스토어의 Windows 게임을 플레이하는 방법입니다.

설치가 다소 엉성하고 때로는 아무 일도 일어나지 않는 것처럼 보입니다. 그냥 인내심을 가지세요. 백그라운드에서 동작하고 있습니다.

## Heroic Launcher

_Install > Gaming > Heroic Launcher_로 [Heroic Launcher](https://heroicgameslauncher.com/)를 설치하세요. Heroic은 GOG와 Amazon Prime Gaming 게임을 위한 오픈 소스 런처이며, Epic Games 라이브러리도 실행할 수 있습니다.

Lutris와 마찬가지로, 게임을 설치하는 동안 느리고 엉성하게 느껴질 수 있습니다. 시간을 주세요.

## RetroArch

_Install > Gaming > RetroArch_로 [RetroArch](https://www.retroarch.com/)를 설치하세요. libretro 코어(에뮬레이터 자체) 전체 세트가 함께 제공되므로 모든 고전 시스템이 지원됩니다.

RetroArch는 완벽한 레트로 느낌을 위한 아름다운 CRT Royale 셰이더로 완전히 사전 구성되어 있습니다. 그 메뉴는 현재 테마의 색상으로 그려진 네온 그리드 위의 픽셀 아트 석양이며, ROM을 스캔한 뒤에는 각 게임 옆에 박스 아트가 표시됩니다. 테마를 바꾸면 다음에 RetroArch를 시작할 때 메뉴도 따라 바뀝니다.

시작하려면:

1. BIOS 파일은 `~/Games/bios`에, ROM은 `~/Games/roms`에 넣으세요.
2. `Super + Space`를 누르고 `retro`를 입력해 RetroArch를 실행하세요.
3. `~/Games/roms` 디렉터리를 스캔하면 플레이할 준비가 끝납니다.

_Install > Gaming > RetroArch Game Launcher_를 이용해 좋아하는 게임을 Omarchy 메뉴에 자체 항목으로 추가할 수도 있습니다. 코어와 ROM을 선택하면 `Super + Space`에서 곧바로 게임으로 이동할 수 있습니다.

![CRT 필터를 적용해 RetroArch에서 실행 중인 아케이드 게임](images/gaming-retroarch.webp)

## Minecraft

_Install > Gaming > Minecraft_로 Minecraft를 설치하세요.

Steam과 마찬가지로, 로그인하거나 시작한 뒤 다음 화면이 나타날 때까지 시간이 걸릴 수 있으며, 기다리는 동안 어떤 피드백도 얻을 수 없습니다.

![Minecraft 런처](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

_Install > Gaming > Xbox Cloud Gaming_으로 Xbox Cloud Gaming 웹 앱을 설치하세요. 이 서비스용 "그냥" 웹 앱이지만, 시작이 빠르고 1080p에서 훌륭하게 실행됩니다.

서비스를 이용할 수 있는 지역에서는 Microsoft 계정으로 Fortnite를 무료로 스트리밍할 수 있고, 클라우드 플레이가 포함된 Game Pass 요금제를 이용하면 나머지 카탈로그도 열립니다.

![Xbox Cloud Gaming 라이브러리](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

_Install > Gaming > NVIDIA GeForce NOW_로 클라우드 게이밍 서비스 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)를 설치하세요. Linux에서 네이티브로 이용할 수 없는 타이틀을 플레이하는 또 다른 훌륭한 방법입니다.

![NVIDIA GeForce NOW 게임 라이브러리](images/gaming-geforce-now.webp)

## Moonlight (PC에서 게임 스트리밍)

_Install > Gaming > Moonlight_로 [Moonlight 클라이언트](https://github.com/moonlight-stream/moonlight-qt)를 설치하면, [Sunshine](https://app.lizardbyte.dev/Sunshine/)을 실행하는 Windows PC에서 게임을 스트리밍할 수 있습니다.

두 기기 모두 유선으로 연결되어 있으면 스트림이 로컬처럼 느껴집니다. 네이티브 해상도, 120Hz, 최대 비트레이트로 설정하면 Valorant나 Call of Duty 같은 Windows 전용 게임을 Omarchy 데스크톱에서 플레이할 수 있습니다.

`omarchy install service sunshine`을 실행해 Omarchy 기기를 호스트로 만들 수도 있습니다. 이렇게 하면 Sunshine이 설치되고 LAN과 Tailscale용 Moonlight 스트리밍 포트가 열립니다.

## GPU가 두 개인 노트북

ASUS ROG Zephyrus G14 같은 일부 게이밍 노트북에는 전력을 적게 쓰는 내장 GPU와 게임용 외장 GPU가 모두 있습니다. 그런 기기에서는 Omarchy 메뉴의 _Trigger > Hardware_(`Super + Ctrl + H`) 아래에 스위치가 있습니다.

- _Switch to iGPU_는 내장 GPU만 사용하고 외장 GPU는 꺼 둡니다. 배터리 수명을 위한 선택입니다.
- _Switch to dGPU_는 외장 GPU를 게임에 사용할 수 있는 하이브리드 모드로 돌아갑니다.

현재 있지 않은 모드만 표시됩니다. 이를 선택하면 확인을 요청한 뒤 재부팅합니다. 변경 사항은 새로 시작할 때만 적용되기 때문입니다. 처음에는 전환을 수행하는 `supergfxctl` 도구도 설치합니다.

터미널에서 `omarchy device gpu hybrid`도 같은 동작을 합니다. GPU가 하나인 기기에서는 메뉴에 해당 항목이 전혀 없습니다.

## Xbox Controllers

Xbox 컨트롤러는 그냥 동작합니다. USB 케이블로 연결하거나 Bluetooth(`Super + Ctrl + B`)로 페어링하세요.

무선 컨트롤러가 페어링 후에도 계속 깜빡이면, 거기에 있으면 _Install > Gaming > Xbox Controllers_를 실행한 뒤, 컨트롤러를 잊어버리고 다시 페어링하세요. 다른 Bluetooth 기기도 다시 페어링해야 할 수 있습니다.

다른 커널을 설치했거나 Omarchy 커널의 업데이트를 보류한 경우, _Install > Gaming > Xbox Controllers_는 [Secure Boot](49-security.md#secure-boot)가 꺼져 있을 때만 동작하는 Bluetooth 지원을 추가합니다. 서명된 드라이버로 전환하려면 Omarchy 커널만 사용하도록 되돌리고 업데이트되게 한 뒤, `omarchy install gaming xbox-controllers`를 실행하세요.
