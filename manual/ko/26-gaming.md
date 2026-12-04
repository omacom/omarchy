# 게임

Omarchy는 _생산성_만을 위한 것이 아닙니다. 즐기기 위한 것이기도 하고, 게임보다 더 즐거운 게 뭐가 있겠습니까? Omarchy에는 게임 옵션 한 세트가 통째로 들어 있습니다 — 네이티브 및 레트로 플레이를 위한 Steam과 RetroArch, Steam이 아닌 스토어를 위한 Epic Games Launcher, Battle.net, Lutris, Heroic, PC 스트리밍을 위한 Moonlight, 클라우드를 위한 Xbox Cloud Gaming + NVIDIA GeForce NOW, 그리고 언제나 변함없는 Minecraft까지요.

Valve가 [Proton 호환성 레이어](https://en.wikipedia.org/wiki/Proton_(software))에서 해낸 놀라운 작업 덕분에, 이제 Linux에서 플레이할 수 있는 최신 게임이 수만 개에 달합니다. 아, 그리고 [Steam Deck](https://store.steampowered.com/steamdeck/)이 실제로 Arch를 실행한다는 것, 알고 계셨나요!

모든 게임 설치 프로그램은 Omarchy 메뉴(`Super + Space`)의 _설치 > 게임_ 아래에 있습니다. 나중에 하나를 되돌리고 싶다면 _제거 > 게임_을 사용하세요. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris, Heroic은 x86 기기에서만 제공됩니다.

게임에 포커스가 있는 동안 마우스 커서는 방해되지 않게 물러납니다. 몇 초 동안 가만히 있으면 숨고, 마우스를 움직이면 다시 나타납니다. 컨트롤러로 플레이할 때 편리합니다.

## Steam

Omarchy 메뉴(`Super + Space`)에서 _설치 > 게임 > Steam_을 선택해 [Steam](https://store.steampowered.com/)을 설치하세요.

설치가 끝나면 `Super + Space`로 Steam을 실행할 수 있습니다.

Steam은 시작하는 데 10-20초가 걸릴 수 있으며, 로딩 중이라는 시각적 피드백은 전혀 제공하지 않는다는 점에 유의하세요.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy 메뉴(`Super + Space`)에서 _설치 > 게임 > Epic Games_를 선택해 [Epic Games Launcher](https://launcher.epicgames.com/)를 설치하세요. Epic 자체의 네이티브 Linux 런처이며 아직 프리뷰 단계이고, Windows 게임에 Proton이 처음 필요할 때 스스로 설정합니다. Fortnite처럼 안티치트에 의존하는 게임은 아직 Linux에서 실행되지 않습니다.

## RetroArch

Omarchy 메뉴(`Super + Space`)에서 _설치 > 게임 > RetroArch_를 선택해 [RetroArch](https://www.retroarch.com/)를 설치하세요. libretro 코어 전체 세트가 함께 제공되므로 모든 고전 시스템이 지원됩니다.

RetroArch는 완벽한 레트로 분위기를 위한 아름다운 CRT Royale 셰이더로 완전히 사전 구성되어 있습니다. 메뉴는 네온 그리드 위로 펼쳐진 픽셀 아트 석양이며 현재 테마의 색상으로 그려지고, ROM을 스캔하고 나면 각 게임 옆에 박스 아트가 표시됩니다. 테마를 바꾸면 다음에 RetroArch를 시작할 때 메뉴도 따라 바뀝니다.

시작하려면:

1. BIOS 파일을 `~/Games/bios`에, ROM을 `~/Games/roms`에 넣으세요.
2. `Super + Space`로 RetroArch를 실행하고 `retro`를 입력하세요.
3. `~/Games/roms` 디렉터리를 스캔하면 플레이할 준비가 끝납니다.

_설치 > 게임 > RetroArch Game Launcher_를 이용해 좋아하는 게임에 앱 런처 전용 항목을 만들 수도 있습니다. 코어와 ROM을 선택하고 `Super + Space`에서 바로 게임으로 뛰어들 수 있습니다.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy 메뉴(`Super + Space`)에서 _설치 > 게임 > Xbox Cloud Gaming_을 선택해 Xbox Cloud Gaming 웹 앱을 설치하세요. 이 서비스를 위한 "그저" 웹 앱일 뿐이지만, 시작이 빠르고 1080p에서 훌륭하게 실행됩니다.

이미 Xbox Game Pass를 가지고 있다면, Linux에서 네이티브로 실행할 수 없는 Fortnite와 다른 타이틀을 플레이하기에 확실한 방법입니다.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy 메뉴(`Super + Space`)에서 _설치 > 게임 > NVIDIA GeForce NOW_를 선택해 클라우드 게임 서비스 [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/)를 설치하세요. Linux에서 네이티브로 이용할 수 없는 타이틀을 플레이하는 또 하나의 훌륭한 방법입니다.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy 메뉴(`Super + Space`)에서 _설치 > 게임 > Minecraft_를 선택해 Minecraft를 설치하세요.

Steam과 마찬가지로, 로그인하거나 시작한 뒤 다음 화면이 나타날 때까지 시간이 걸릴 수 있으며 기다리는 동안 아무런 피드백도 얻지 못한다는 점에 유의하세요.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox 컨트롤러

Omarchy 메뉴(`Super + Space`)에서 _설치 > 게임 > Xbox 컨트롤러_를 선택해 Bluetooth Xbox 컨트롤러 지원을 설치하세요. Bluetooth(`Super + Ctrl + B`)로 컨트롤러를 페어링하면 모든 게임에서 작동합니다. USB-C 케이블로 컨트롤러를 유선 연결만 할 경우라면 이 작업은 필요 없습니다.

## Moonlight (PC에서 게임 스트리밍)

Omarchy 메뉴(`Super + Space`)에서 _설치 > 게임 > Moonlight_를 선택해 [Moonlight 클라이언트](https://github.com/moonlight-stream/moonlight-qt)를 설치하면, [Sunshine](https://app.lizardbyte.dev/Sunshine/)을 실행 중인 Windows PC에서 게임을 스트리밍할 수 있습니다.

Omarchy 기기와 원격 게임 PC가 모두 유선으로 연결되어 있다면, 그 경험은 로컬에서 플레이하는 것과 구별할 수 없습니다. 해상도를 네이티브까지 올리고, 주사율을 120Hz로 설정하고, 비트레이트를 최대로 높이세요 — Linux에서 Fortnite 같은 경쟁 슈팅 게임을 플레이하는 최고의 방법입니다.

`omarchy install service sunshine`을 실행해 Omarchy 기기를 호스트로 만들 수도 있습니다. Sunshine을 설치하고 LAN과 Tailscale용 Moonlight 스트리밍 포트를 엽니다.

## Battle.net

Omarchy 메뉴(`Super + Space`)에서 _설치 > 게임 > Battle.net_을 선택해 [Battle.net](https://eu.shop.battle.net/en-us)을 설치하세요. GE-Proton 아래에서 실행되는 독립 설치로 Diablo, Starcraft, World of Warcraft 같은 타이틀을 제공합니다 — Steam, Lutris, Heroic이 필요 없습니다.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows 게임)

Omarchy 메뉴(`Super + Space`)에서 _설치 > 게임 > Lutris_를 선택해 [Lutris](https://lutris.net/)를 설치하세요. Lutris는 위에 자체 설치 프로그램이 없는 EA, Ubisoft Connect 같은 스토어의 Windows 게임을 플레이하는 방법입니다.

설치가 조금 엉성하고 때로는 아무 일도 일어나지 않는 것처럼 보입니다 — 그냥 인내심을 가지세요. 백그라운드에서 작동하고 있습니다.

## Heroic Launcher

Omarchy 메뉴(`Super + Space`)에서 _설치 > 게임 > Heroic Launcher_를 선택해 [Heroic Launcher](https://heroicgameslauncher.com/)를 설치하세요. Heroic은 GOG와 Amazon Prime Gaming의 게임을 위한 오픈 소스 런처이며, Epic Games 라이브러리도 실행할 수 있습니다.

Lutris와 마찬가지로, 게임을 설치하는 동안 느리고 엉성하게 느껴질 수 있습니다. 시간을 주세요.
