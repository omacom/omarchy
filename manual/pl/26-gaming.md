# Gry

Omarchy nie służy tylko do _pRoDuKtYwNoŚcI_, służy też do zabawy, a co jest zabawniejsze niż granie? Omarchy dostarcza cały zestaw opcji do grania — Steam i RetroArch do gry natywnej i retro, Epic Games Launcher, Battle.net, Lutris i Heroic do sklepów innych niż Steam, Moonlight do strumieniowania z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW do chmury oraz ponadczasowy Minecraft.

Dzięki niesamowitej pracy Valve nad [warstwą zgodności Proton](https://en.wikipedia.org/wiki/Proton_(software)) na Linuxie da się już grać w dziesiątki tysięcy nowoczesnych gier. A, i czy wiesz, że [Steam Deck](https://store.steampowered.com/steamdeck/) tak naprawdę działa na Arch!

Wszystkie instalatory gier znajdziesz w menu Omarchy (`Super + Space`) w sekcji _Instalacja > Gry_. Jeśli kiedykolwiek zechcesz któryś z nich cofnąć, użyj _Usuń > Gry_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic są dostępne wyłącznie na komputerach x86.

Gdy gra jest aktywna, kursor myszy schodzi z drogi: ukrywa się po kilku sekundach bezruchu i wraca, gdy poruszysz myszą. Przydatne, gdy grasz kontrolerem.

## Steam

Zainstaluj [Steam](https://store.steampowered.com/), wybierając _Instalacja > Gry > Steam_ z menu Omarchy (`Super + Space`).

Po zainstalowaniu będziesz mógł uruchamiać Steam za pomocą `Super + Space`.

Pamiętaj, że uruchomienie Steam może zająć 10-20 sekund i nie zobaczysz żadnej wizualnej informacji o tym, że się ładuje.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Zainstaluj [Epic Games Launcher](https://launcher.epicgames.com/), wybierając _Instalacja > Gry > Epic Games_ z menu Omarchy (`Super + Space`). To własny, natywny launcher Epic na Linuxa, wciąż w wersji preview, który samodzielnie konfiguruje Proton, gdy gra dla Windowsa potrzebuje go po raz pierwszy. Gry polegające na systemie anti-cheat, takie jak Fortnite, jeszcze nie działają na Linuxie.

## RetroArch

Zainstaluj [RetroArch](https://www.retroarch.com/), wybierając _Instalacja > Gry > RetroArch_ z menu Omarchy (`Super + Space`). W zestawie znajduje się pełny komplet rdzeni libretro, więc obsługiwane są wszystkie klasyczne systemy.

RetroArch jest w pełni wstępnie skonfigurowany z pięknym shaderem CRT Royale, zapewniającym idealny wygląd retro.

Aby zacząć:

1. Wrzuć pliki BIOS do `~/Games/bios`, a ROM-y do `~/Games/roms`.
2. Uruchom RetroArch za pomocą `Super + Space` i wpisania `retro`.
3. Przeskanuj katalog `~/Games/roms` i możesz grać.

Możesz też nadać ulubionej grze własny wpis w programie uruchamiającym aplikacje za pomocą opcji _Instalacja > Gry > RetroArch Game Launcher_, która pozwala wybrać rdzeń i ROM oraz wskoczyć prosto do gry z poziomu `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Zainstaluj aplikację internetową Xbox Cloud Gaming, wybierając _Instalacja > Gry > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). To „tylko” aplikacja internetowa tej usługi, ale szybko się uruchamia i świetnie działa w rozdzielczości 1080p.

Jeśli masz już Xbox Game Pass, to solidny sposób na granie w Fortnite i inne tytuły, których nie da się uruchomić natywnie na Linuxie.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Zainstaluj usługę grania w chmurze [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), wybierając _Instalacja > Gry > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). To kolejny świetny sposób na granie w tytuły niedostępne natywnie na Linuxie.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Zainstaluj Minecraft, wybierając _Instalacja > Gry > Minecraft_ z menu Omarchy (`Super + Space`).

Podobnie jak w przypadku Steam pamiętaj, że po zalogowaniu lub uruchomieniu pojawienie się kolejnego ekranu może chwilę potrwać, a podczas oczekiwania nie zobaczysz żadnej informacji zwrotnej.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Kontrolery Xbox

Zainstaluj obsługę kontrolerów Xbox Bluetooth, wybierając _Instalacja > Gry > Kontrolery Xbox_ z menu Omarchy (`Super + Space`). Sparuj kontrolery przez Bluetooth (`Super + Ctrl + B`), a będą działać we wszystkich twoich grach. Nie potrzebujesz tego, jeśli po prostu podłączasz kontroler przewodowo kablem USB-C.

## Moonlight (strumieniowanie gier z PC)

Zainstaluj [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt), wybierając _Instalacja > Gry > Moonlight_ z menu Omarchy (`Super + Space`), a będziesz mógł strumieniować gry z komputera PC z Windowsem, na którym działa [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jeśli zarówno twój komputer z Omarchy, jak i zdalny PC do gier są podłączone przewodowo, wrażenia nie różnią się od grania lokalnie. Podkręć rozdzielczość do natywnej, ustaw odświeżanie na 120Hz i maksymalny bitrate — to najlepszy sposób na granie w rywalizacyjne strzelanki, takie jak Fortnite, na Linuxie.

Możesz też zamienić komputer z Omarchy w hosta, uruchamiając polecenie `omarchy install service sunshine`, które instaluje Sunshine i otwiera porty strumieniowania Moonlight dla twojej sieci LAN oraz Tailscale.

## Battle.net

Zainstaluj [Battle.net](https://eu.shop.battle.net/en-us), wybierając _Instalacja > Gry > Battle.net_ z menu Omarchy (`Super + Space`). Dzięki temu otrzymasz tytuły takie jak Diablo, Starcraft i World of Warcraft w samodzielnej instalacji działającej pod GE-Proton — bez potrzeby używania Steam, Lutris ani Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (gry dla Windowsa)

Zainstaluj [Lutris](https://lutris.net/), wybierając _Instalacja > Gry > Lutris_ z menu Omarchy (`Super + Space`). Lutris to sposób na granie w gry dla Windowsa ze sklepów takich jak EA i Ubisoft Connect, które nie mają powyżej własnego instalatora.

Instalacja jest trochę toporna i chwilami wygląda, jakby nic się nie działo — po prostu bądź cierpliwy, instalator działa w tle.

## Heroic Launcher

Zainstaluj [Heroic Launcher](https://heroicgameslauncher.com/), wybierając _Instalacja > Gry > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic to otwartoźródłowy program uruchamiający gry z GOG i Amazon Prime Gaming, który może też obsługiwać twoją bibliotekę Epic Games.

Podobnie jak Lutris, podczas instalowania gier może sprawiać wrażenie powolnego i topornego. Daj mu czas.
