# Granie

Omarchy nie służy tylko do _pRoDUkTyWnOśCi_, służy też do zabawy, a co jest zabawniejsze od grania? Omarchy jest dostarczane z całym zestawem opcji gamingowych — Steam i RetroArch do natywnego grania i retro, Epic Games Launcher, Battle.net, Lutris i Heroic do sklepów innych niż Steam, Moonlight do streamowania z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW do grania w chmurze, a do tego ponadczasowe Minecraft.

Dzięki niesamowitej pracy Valve nad [warstwą zgodności Proton](https://en.wikipedia.org/wiki/Proton_(software)) na Linuksie można teraz grać w dziesiątki tysięcy nowoczesnych gier. Aha, i czy wiesz, że [Steam Deck](https://store.steampowered.com/steamdeck/) działa tak naprawdę na Arch!

Wszystkie instalatory gier znajdziesz w menu Omarchy (`Super + Space`) w sekcji _Install > Gaming_. Jeśli kiedykolwiek zechcesz któryś odinstalować, użyj _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic są oferowane wyłącznie na maszynach x86.

Gdy gra ma fokus, kursor myszy usuwa się z drogi: ukrywa się po kilku sekundach bezruchu i wraca, gdy poruszysz myszą. Przydatne, gdy grasz na kontrolerze.

## Steam

Zainstaluj [Steam](https://store.steampowered.com/), wybierając _Install > Gaming > Steam_ z menu Omarchy (`Super + Space`).

Po zainstalowaniu będziesz mógł uruchomić Steam za pomocą `Super + Space`.

Pamiętaj, że Steam może uruchamiać się przez 10-20 sekund i nie daje żadnych wizualnych wskazówek, że się ładuje.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Zainstaluj [Epic Games Launcher](https://launcher.epicgames.com/), wybierając _Install > Gaming > Epic Games_ z menu Omarchy (`Super + Space`). To własny, natywny launcher Epic na Linuksa, wciąż w wersji preview, który przy pierwszym uruchomieniu gry na Windows samodzielnie konfiguruje Proton. Gry zależne od anti-cheat, takie jak Fortnite, nie działają jeszcze na Linuksie.

## RetroArch

Zainstaluj [RetroArch](https://www.retroarch.com/), wybierając _Install > Gaming > RetroArch_ z menu Omarchy (`Super + Space`). Jest dostarczany z pełnym zestawem rdzeni libretro, więc wszystkie klasyczne systemy są obsługiwane.

RetroArch jest w pełni wstępnie skonfigurowany z pięknym shaderem CRT Royale, zapewniającym idealny wygląd retro. Jego menu to pikselowy zachód słońca nad neonową siatką, narysowany w kolorach bieżącego motywu, z box artem obok każdej gry po zeskanowaniu ROM-ów. Zmień motyw, a przy następnym uruchomieniu RetroArch menu podąży za zmianą.

Aby zacząć:

1. Wrzuć pliki BIOS do `~/Games/bios`, a ROM-y do `~/Games/roms`.
2. Uruchom RetroArch za pomocą `Super + Space` i wpisując `retro`.
3. Zeskanuj katalog `~/Games/roms` i możesz grać.

Możesz też nadać ulubionej grze własny wpis w launcherze aplikacji za pomocą _Install > Gaming > RetroArch Game Launcher_, co pozwala wybrać rdzeń i ROM oraz wskoczyć prosto do gry z poziomu `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Zainstaluj aplikację webową Xbox Cloud Gaming, wybierając _Install > Gaming > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). To „tylko” aplikacja webowa tej usługi, ale uruchamia się szybko i świetnie działa w rozdzielczości 1080p.

Jeśli masz już Xbox Game Pass, to solidny sposób, by grać w Fortnite i inne tytuły, których nie da się uruchomić natywnie na Linuksie.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Zainstaluj usługę grania w chmurze [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), wybierając _Install > Gaming > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). Kolejny świetny sposób, by grać w tytuły niedostępne natywnie na Linuksie.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Zainstaluj Minecraft, wybierając _Install > Gaming > Minecraft_ z menu Omarchy (`Super + Space`).

Podobnie jak w przypadku Steam, pamiętaj, że po zalogowaniu lub uruchomieniu pojawienie się kolejnego ekranu może chwilę potrwać i podczas oczekiwania nie otrzymasz żadnej informacji zwrotnej.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Kontrolery Xbox

Zainstaluj obsługę kontrolerów Xbox Bluetooth, wybierając _Install > Gaming > Xbox Controllers_ z menu Omarchy (`Super + Space`). Sparuj kontrolery przez Bluetooth (`Super + Ctrl + B`), a będą działać we wszystkich grach. Nie potrzebujesz tego, jeśli po prostu podłączasz kontroler przewodowo kablem USB-C.

## Moonlight (streamowanie gier z PC)

Zainstaluj [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt), wybierając _Install > Gaming > Moonlight_ z menu Omarchy (`Super + Space`), a będziesz mógł streamować gry z PC z Windows, na którym działa [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jeśli zarówno Twoja maszyna z Omarchy, jak i zdalny PC do grania są podłączone przewodowo, wrażenia są nie do odróżnienia od grania lokalnie. Podnieś rozdzielczość do natywnej, ustaw odświeżanie na 120Hz i maksymalną przepływność — to najlepszy sposób, by grać na Linuksie w konkurencyjne strzelanki, takie jak Fortnite.

Możesz także zamienić maszynę z Omarchy w host, uruchamiając `omarchy install service sunshine`, co instaluje Sunshine i otwiera porty streamowania Moonlight dla sieci LAN i Tailscale.

## Battle.net

Zainstaluj [Battle.net](https://eu.shop.battle.net/en-us), wybierając _Install > Gaming > Battle.net_ z menu Omarchy (`Super + Space`). Daje Ci to tytuły takie jak Diablo, Starcraft i World of Warcraft jako samodzielną instalację działającą pod GE-Proton — bez potrzeby korzystania ze Steam, Lutris czy Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (gry na Windows)

Zainstaluj [Lutris](https://lutris.net/), wybierając _Install > Gaming > Lutris_ z menu Omarchy (`Super + Space`). Lutris to sposób na granie w gry na Windows ze sklepów takich jak EA i Ubisoft Connect, które nie mają powyżej własnego instalatora.

Instalacja jest trochę toporna i momentami wygląda, jakby nic się nie działo — po prostu bądź cierpliwy, działa w tle.

## Heroic Launcher

Zainstaluj [Heroic Launcher](https://heroicgameslauncher.com/), wybierając _Install > Gaming > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic to launcher open-source do gier z GOG i Amazon Prime Gaming, a może też uruchamiać Twoją bibliotekę Epic Games.

Podobnie jak Lutris, podczas instalowania gier może sprawiać wrażenie powolnego i topornego. Daj mu czas.
