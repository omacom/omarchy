# 게이밍

Omarchy는 _pRoDUcTiVItY_만을 위한 것이 아닙니다. 즐기기 위한 것이기도 하고, 게임보다 더 재미있는 게 뭐가 있겠습니까? Omarchy에는 온갖 게이밍 옵션이 기본으로 들어 있습니다. 네이티브 및 레트로 플레이를 위한 Steam과 RetroArch, 비 Steam 스토어용 Epic Games Launcher, Battle.net, Lutris, Heroic, PC 스트리밍을 위한 Moonlight, 클라우드용 Xbox Cloud Gaming + NVIDIA GeForce NOW, 거기에 영원한 Minecraft까지 있습니다.

Valve가 [Proton 호환성 레이어](https://en.wikipedia.org/wiki/Proton_(software))에서 해낸 놀라운 작업 덕분에, 이제 Linux에서 플레이할 수 있는 최신 게임이 수만 개에 달합니다. 아, 그리고 [Steam Deck](https://store.steampowered.com/steamdeck/)이 실제로 Arch를 실행한다는 것도 알고 계셨나요!

모든 게이밍 설치 프로그램은 Omarchy 메뉴(`Super + Space`)의 _Install > Gaming_ 아래에 있습니다. 설치를 되돌리고 싶다면 _Remove > Gaming_을 사용하세요. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, Heroic은 x86 기기에서만 제공됩니다.

게임에 포커스가 있는 동안에는 마우스 커서가 방해되지 않도록 사라집니다. 몇 초간 가만히 있으면 숨겨지고, 마우스를 움직이면 다시 나타납니다. 컨트롤러로 플레이할 때 편리합니다.

## Steam

Omarchy 메뉴(`Super + Space`)에서 _Install > Gaming > Steam_을 선택해 [Steam](https://store.steampowered.com/)을 설치하세요.

설치한 뒤에는 `Super + Space`로 Steam을 실행할 수 있습니다.

Steam은 시작하는 데 10-20초가 걸릴 수 있으며, 로딩 중이라는 시각적 피드백은 전혀 제공하지 않는다는 점에 유의하세요.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy 메뉴(`Super + Space`)에서 _Install > Gaming > Epic Games_를 선택해 [Epic Games Launcher](https://launcher.epicgames.com/)를 설치하세요.

### Fortnite

Fortnite는 Secure Boot를 설정한 Intel 및 AMD PC에서 Epic의 Linux 베타로 Omarchy에서 실행됩니다.

1. [Secure Boot](48-security.md#secure-boot)를 설정하세요.
2. Epic Games Launcher를 설치하고 로그인한 뒤 Fortnite를 설치하세요.
3. Fortnite를 시작하고 Easy Anti-Cheat 안내가 나오면 그대로 따르세요.

토너먼트는 아직 Linux 베타에서 이용할 수 없습니다. [Epic의 Linux 베타 FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta)를 참조하세요.

## RetroArch

Omarchy 메뉴(`Super + Space`)에서 _Install > Gaming > RetroArch_를 선택해 [RetroArch](https://www.retroarch.com/)를 설치하세요. libretro 코어 전체 세트가 함께 제공되므로 모든 고전 시스템이 지원됩니다.

RetroArch는 완벽한 레트로 분위기를 위한 아름다운 CRT Royale 셰이더로 완전히 사전 설정되어 있습니다. 메뉴는 네온 그리드 위에 펼쳐진 픽셀 아트 일몰이며, 현재 테마의 색상으로 그려지고, ROM을 스캔하고 나면 각 게임 옆에 박스 아트가 표시됩니다. 테마를 바꾸면 다음에 RetroArch를 시작할 때 메뉴도 함께 바뀝니다.

시작하는 방법은 이렇습니다.

1. BIOS 파일을 `~/Games/bios`에, ROM을 `~/Games/roms`에 넣으세요.
2. `Super + Space`로 RetroArch를 실행하고 `retro`를 입력하세요.
3. `~/Games/roms` 디렉터리를 스캔하면 플레이할 준비가 끝납니다.

_Install > Gaming > RetroArch Game Launcher_를 이용해 좋아하는 게임에 앱 런처 전용 항목을 만들 수도 있습니다. 코어와 ROM을 선택하면 `Super + Space`에서 바로 게임으로 들어갈 수 있습니다.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy 메뉴(`Super + Space`)에서 _Install > Gaming > Xbox Cloud Gaming_을 선택해 Xbox Cloud Gaming 웹 앱을 설치하세요. 이 서비스를 위한 "그저" 웹 앱일 뿐이지만, 시작이 빠르고 1080p에서 아주 잘 실행됩니다.

서비스가 제공되는 지역에서는 Microsoft 계정으로 Fortnite를 무료로 스트리밍할 수 있고, 클라우드 플레이가 포함된 Game Pass 요금제를 이용하면 나머지 카탈로그도 열립니다.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy 메뉴(`Super + Space`)에서 _Install > Gaming > NVIDIA GeForce NOW_를 선택해 클라우드 게이밍 서비스 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)를 설치하세요. Linux에서 네이티브로 이용할 수 없는 타이틀을 플레이하는 또 다른 훌륭한 방법입니다.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy 메뉴(`Super + Space`)에서 _Install > Gaming > Minecraft_를 선택해 Minecraft를 설치하세요.

Steam과 마찬가지로, 로그인하거나 시작한 뒤 다음 화면이 나타날 때까지 한참 걸릴 수 있으며, 기다리는 동안 아무런 피드백도 제공되지 않는다는 점에 유의하세요.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox 컨트롤러는 그냥 작동합니다. USB 케이블로 연결하거나 Bluetooth(`Super + Ctrl + B`)로 페어링하세요.

무선 컨트롤러가 페어링 후에도 계속 깜박인다면, Omarchy 메뉴(`Super + Space`)에 _Install > Gaming > Xbox Controllers_가 있으면 이를 실행한 뒤, 컨트롤러를 삭제하고 다시 페어링하세요. 다른 Bluetooth 기기도 다시 페어링해야 할 수 있습니다.

다른 커널을 설치했거나 Omarchy 커널의 업데이트를 보류한 경우, _Install > Gaming > Xbox Controllers_는 Secure Boot를 끈 상태에서 사용할 수 있는 Bluetooth 지원을 추가합니다. 서명된 드라이버로 전환하려면 Omarchy 커널만 남긴 상태로 돌아가 업데이트를 허용한 뒤 `omarchy install gaming xbox-controllers`를 실행하세요.

## 게이밍 도구

Omarchy 메뉴(`Super + Space`)에서 _Install > Gaming > Gaming Tools_를 선택해 MangoHud, Gamescope, GameMode를 한 번에 설치하세요. Steam이나 다른 런처에서 게임의 실행 옵션에 이들을 사용하세요. `MANGOHUD=1 %command%`는 FPS와 프레임 시간을 보여주는 오버레이를 표시하고, `gamemoderun %command%`는 게임에 CPU 우선순위를 부여하며, `gamescope -f -- %command%`는 게임을 전용 마이크로 컴포지터 안에서 실행합니다. 설치한 뒤에는 로그아웃했다가 다시 로그인하세요. 그래야 GameMode가 우선순위 부스트를 적용할 수 있습니다.

## Moonlight (PC에서 게임 스트리밍)

Omarchy 메뉴(`Super + Space`)에서 _Install > Gaming > Moonlight_를 선택해 [Moonlight 클라이언트](https://github.com/moonlight-stream/moonlight-qt)를 설치하면, [Sunshine](https://app.lizardbyte.dev/Sunshine/)을 실행하는 Windows PC에서 게임을 스트리밍할 수 있습니다.

두 기기가 모두 유선으로 연결되어 있으면 스트림이 로컬처럼 느껴집니다. 네이티브 해상도, 120Hz, 최대 비트레이트로 설정하면 Omarchy 데스크톱에서 Valorant나 Call of Duty 같은 Windows 전용 게임도 플레이할 수 있습니다.

`omarchy install service sunshine`을 실행해 Omarchy 기기를 호스트로 만들 수도 있습니다. 이 명령은 Sunshine을 설치하고 LAN 및 Tailscale용 Moonlight 스트리밍 포트를 엽니다.

## Battle.net

Omarchy 메뉴(`Super + Space`)에서 _Install > Gaming > Battle.net_을 선택해 [Battle.net](https://eu.shop.battle.net/en-us)을 설치하세요. 이렇게 하면 Diablo, Starcraft, World of Warcraft 같은 타이틀을 GE-Proton 아래에서 실행되는 독립 설치로 이용할 수 있습니다. Steam, Lutris, Heroic이 필요 없습니다.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows 게임)

Omarchy 메뉴(`Super + Space`)에서 _Install > Gaming > Lutris_를 선택해 [Lutris](https://lutris.net/)를 설치하세요. Lutris는 위에 전용 설치 프로그램이 없는 EA나 Ubisoft Connect 같은 스토어의 Windows 게임을 플레이하는 방법입니다.

설치가 조금 엉성하고, 때로는 아무 일도 일어나지 않는 것처럼 보입니다. 그냥 인내심을 가지세요. 백그라운드에서 작동하고 있는 것입니다.

## Heroic Launcher

Omarchy 메뉴(`Super + Space`)에서 _Install > Gaming > Heroic Launcher_를 선택해 [Heroic Launcher](https://heroicgameslauncher.com/)를 설치하세요. Heroic은 GOG와 Amazon Prime Gaming의 게임을 위한 오픈 소스 런처이며, Epic Games 라이브러리도 실행할 수 있습니다.

Lutris와 마찬가지로, 게임을 설치하는 동안 느리고 엉성하게 느껴질 수 있습니다. 시간을 주세요.
