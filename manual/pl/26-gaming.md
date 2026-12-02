# Gry

Omarchy nie jest tylko do _pRoDUcTiVItY_, jest też do dobrej zabawy, a co jest zabawniejsze niż granie? Omarchy dostarcza cały zestaw opcji do grania — Steam i RetroArch do grania natywnie i w retro, Epic Games Launcher, Battle.net, Lutris i Heroic do sklepów spoza Steam, Moonlight do streamowania z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW do grania w chmurze, a do tego ponadczasowego Minecraft.

Dzięki niesamowitej pracy Valve nad [warstwą kompatybilności Proton](https://en.wikipedia.org/wiki/Proton_(software)) na Linuksie jest teraz kilkadziesiąt tysięcy grywalnych nowoczesnych gier. Aha, i czy wiesz, że [Steam Deck](https://store.steampowered.com/steamdeck/) tak naprawdę działa na Arch!

Wszystkie instalatory do gier znajdziesz w _Install > Gaming_ w menu Omarchy (`Super + Space`). Jeśli kiedykolwiek zechcesz któryś z nich cofnąć, użyj _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic są oferowane wyłącznie na maszynach x86.

## Steam

Zainstaluj [Steam](https://store.steampowered.com/), wybierając _Install > Gaming > Steam_ z menu Omarchy (`Super + Space`).

Po zainstalowaniu będziesz mógł uruchamiać Steam za pomocą `Super + Space`.

Pamiętaj, że Steam może uruchamiać się 10-20 sekund i nie da Ci żadnego wizualnego sygnału, że się ładuje.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Zainstaluj [Epic Games Launcher](https://launcher.epicgames.com/), wybierając _Install > Gaming > Epic Games_ z menu Omarchy (`Super + Space`). To własny natywny launcher Epic na Linuksa, wciąż w wersji preview, który sam konfiguruje Proton przy pierwszym razie, gdy gra na Windows będzie go potrzebować. Gry opierające się na anti-cheat, takie jak Fortnite, jeszcze nie działają na Linuksie.

## RetroArch

Zainstaluj [RetroArch](https://www.retroarch.com/), wybierając _Install > Gaming > RetroArch_ z menu Omarchy (`Super + Space`). Dostajesz go z pełnym zestawem rdzeni libretro, więc wszystkie klasyczne systemy są obsłużone.

RetroArch jest w pełni wstępnie skonfigurowany z pięknym shaderem CRT Royale, który zapewnia idealny retro wygląd.

Aby zacząć:

1. Wrzuć pliki BIOS do `~/Games/bios`, a ROM-y do `~/Games/roms`.
2. Uruchom RetroArch za pomocą `Super + Space` i wpisując `retro`.
3. Przeskanuj katalog `~/Games/roms` i możesz grać.

Możesz też dać ulubionej grze własną pozycję w launcherze aplikacji za pomocą _Install > Gaming > RetroArch Game Launcher_, który pozwala wybrać rdzeń i ROM oraz wskoczyć prosto do gry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Zainstaluj aplikację webową Xbox Cloud Gaming, wybierając _Install > Gaming > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). To „tylko” aplikacja webowa tej usługi, ale szybko się uruchamia i świetnie działa w 1080p.

Jeśli masz już Xbox Game Pass, to solidny sposób, aby grać w Fortnite i inne tytuły, których nie da się uruchomić natywnie na Linuksie.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Zainstaluj usługę grania w chmurze [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), wybierając _Install > Gaming > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). Kolejny świetny sposób, aby grać w tytuły niedostępne natywnie na Linuksie.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Zainstaluj Minecraft, wybierając _Install > Gaming > Minecraft_ z menu Omarchy (`Super + Space`).

Podobnie jak w przypadku Steam, pamiętaj, że po zalogowaniu lub uruchomieniu może minąć trochę czasu, zanim pojawi się kolejny ekran, i w czasie oczekiwania nie dostaniesz żadnej informacji zwrotnej.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Kontrolery Xbox

Zainstaluj obsługę kontrolerów Xbox Bluetooth, wybierając _Install > Gaming > Xbox Controllers_ z menu Omarchy (`Super + Space`). Sparuj kontrolery przez Bluetooth (`Super + Ctrl + B`), a będą działać we wszystkich Twoich grach. Nie potrzebujesz tego, jeśli po prostu podłączasz kontroler przewodowo kablem USB-C.

## Moonlight (streamowanie gier z PC)

Zainstaluj [klient Moonlight](https://github.com/moonlight-stream/moonlight-qt), wybierając _Install > Gaming > Moonlight_ z menu Omarchy (`Super + Space`), a będziesz mógł streamować gry z PC z Windows, na którym działa [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jeśli zarówno Twoja maszyna z Omarchy, jak i zdalny PC do gier są podłączone przewodowo, wrażenia nie różnią się od grania lokalnie. Podkręć rozdzielczość do natywnej, ustaw odświeżanie na 120Hz i maksymalną przepływność — to najlepszy sposób, aby grać w rywalizacyjne strzelanki takie jak Fortnite na Linuksie.

Możesz też zamienić maszynę z Omarchy w hosta, uruchamiając `omarchy install service sunshine`, co instaluje Sunshine i otwiera porty streamowania Moonlight dla Twojej sieci LAN i Tailscale.

## Battle.net

Zainstaluj [Battle.net](https://eu.shop.battle.net/en-us), wybierając _Install > Gaming > Battle.net_ z menu Omarchy (`Super + Space`). Zapewnia Ci to tytuły takie jak Diablo, Starcraft i World of Warcraft jako samodzielną instalację działającą pod GE-Proton — bez potrzeby Steam, Lutris ani Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (gry na Windows)

Zainstaluj [Lutris](https://lutris.net/), wybierając _Install > Gaming > Lutris_ z menu Omarchy (`Super + Space`). Lutris to sposób na granie w gry na Windows ze sklepów takich jak EA i Ubisoft Connect, które nie mają powyżej własnego instalatora.

Instalacja jest trochę toporna i momentami wygląda, jakby nic się nie działo — po prostu bądź cierpliwy, działa w tle.

## Heroic Launcher

Zainstaluj [Heroic Launcher](https://heroicgameslauncher.com/), wybierając _Install > Gaming > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic to launcher o otwartym kodzie źródłowym do gier z GOG i Amazon Prime Gaming, który może też uruchamiać Twoją bibliotekę Epic Games.

Podobnie jak Lutris, podczas instalowania gier może sprawiać wrażenie wolnego i topornego. Daj mu czas.
