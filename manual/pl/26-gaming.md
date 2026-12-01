# Gry

Omarchy nie służy tylko do _pRoDuKtYwNoŚcI_, służy też do zabawy, a cóż jest zabawniejszego od grania? Omarchy jest dostarczane z całym zestawem opcji do grania — Steam i RetroArch do grania natywnego i retro, Epic Games Launcher, Battle.net, Lutris i Heroic do sklepów innych niż Steam, Moonlight do streamowania z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW do chmury, a do tego ponadczasowy Minecraft.

Dzięki niesamowitej pracy Valve nad [warstwą zgodności Proton](https://en.wikipedia.org/wiki/Proton_(software)) na Linuksie można teraz grać w dziesiątki tysięcy nowoczesnych gier. Aha, i czy wiesz, że [Steam Deck](https://store.steampowered.com/steamdeck/) tak naprawdę działa na Arch!

Wszystkie instalatory gier znajdują się w _Zainstaluj > Gry_ w menu Omarchy (`Super + Space`). Jeśli kiedykolwiek zechcesz któryś z nich cofnąć, użyj _Usuń > Gry_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic są oferowane wyłącznie na maszynach x86.

## Steam

Zainstaluj [Steam](https://store.steampowered.com/), wybierając _Zainstaluj > Gry > Steam_ z menu Omarchy (`Super + Space`).

Po zainstalowaniu będziesz mógł uruchamiać Steam za pomocą `Super + Space`.

Pamiętaj, że Steam może uruchamiać się przez 10-20 sekund i nie będzie dawał żadnej wizualnej informacji o tym, że się ładuje.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Zainstaluj [Epic Games Launcher](https://launcher.epicgames.com/), wybierając _Zainstaluj > Gry > Epic Games_ z menu Omarchy (`Super + Space`). To własny, natywny launcher Epica na Linuksa, wciąż w wersji preview, który sam konfiguruje Proton przy pierwszym razie, gdy gra na Windowsa go potrzebuje. Gry polegające na anti-cheacie, takie jak Fortnite, jeszcze nie działają na Linuksie.

## RetroArch

Zainstaluj [RetroArch](https://www.retroarch.com/), wybierając _Zainstaluj > Gry > RetroArch_ z menu Omarchy (`Super + Space`). Jest dostarczany z pełnym zestawem rdzeni libretro, więc wszystkie klasyczne systemy są obsługiwane.

RetroArch jest w pełni wstępnie skonfigurowany z pięknym shaderem CRT Royale, który zapewnia ten idealny wygląd retro.

Aby zacząć:

1. Wrzuć pliki BIOS do `~/Games/bios`, a ROM-y do `~/Games/roms`.
2. Uruchom RetroArch za pomocą `Super + Space` i wpisania `retro`.
3. Przeskanuj katalog `~/Games/roms` i jesteś gotowy do gry.

Możesz też nadać ulubionej grze własną pozycję w programie uruchamiającym aplikacje za pomocą _Zainstaluj > Gry > RetroArch Game Launcher_, które pozwala wybrać rdzeń i ROM oraz wskoczyć prosto do gry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Zainstaluj aplikację internetową Xbox Cloud Gaming, wybierając _Zainstaluj > Gry > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). To „tylko” aplikacja internetowa tej usługi, ale szybko się uruchamia i świetnie działa w 1080p.

Jeśli masz już Xbox Game Pass, to solidny sposób, by grać w Fortnite i inne tytuły, których nie da się uruchomić natywnie na Linuksie.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Zainstaluj usługę grania w chmurze [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), wybierając _Zainstaluj > Gry > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). Kolejny świetny sposób, by grać w tytuły, które nie są dostępne natywnie na Linuksie.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Zainstaluj Minecraft, wybierając _Zainstaluj > Gry > Minecraft_ z menu Omarchy (`Super + Space`).

Podobnie jak w przypadku Steam, pamiętaj, że po zalogowaniu się lub uruchomieniu pojawienie się następnego ekranu może chwilę potrwać i nie dostaniesz żadnej informacji zwrotnej podczas oczekiwania.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Kontrolery Xbox

Zainstaluj obsługę kontrolerów Xbox Bluetooth, wybierając _Zainstaluj > Gry > Xbox Controllers_ z menu Omarchy (`Super + Space`). Sparuj kontrolery przez Bluetooth (`Super + Ctrl + B`), a będą działać we wszystkich Twoich grach. Nie potrzebujesz tego, jeśli po prostu podłączasz kontroler na sztywno kablem USB-C.

## Moonlight (streamowanie gier z PC)

Zainstaluj [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt), wybierając _Zainstaluj > Gry > Moonlight_ z menu Omarchy (`Super + Space`), a będziesz mógł streamować gry z PC z Windowsem, na którym działa [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jeśli zarówno Twoja maszyna z Omarchy, jak i zdalny PC do grania są podłączone przewodowo, wrażenia są nie do odróżnienia od grania lokalnie. Podkręć rozdzielczość do natywnej, ustaw odświeżanie na 120Hz i maksymalną przepływność — to najlepszy sposób, by grać na Linuksie w rywalizacyjne strzelanki, takie jak Fortnite.

Możesz też zamienić maszynę z Omarchy w hosta, uruchamiając `omarchy install service sunshine`, co instaluje Sunshine i otwiera porty streamowania Moonlight dla Twojej sieci LAN i Tailscale.

## Battle.net

Zainstaluj [Battle.net](https://eu.shop.battle.net/en-us), wybierając _Zainstaluj > Gry > Battle.net_ z menu Omarchy (`Super + Space`). Daje Ci to tytuły takie jak Diablo, Starcraft i World of Warcraft jako samodzielną instalację działającą pod GE-Proton — bez potrzeby Steam, Lutris ani Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (gry na Windowsa)

Zainstaluj [Lutris](https://lutris.net/), wybierając _Zainstaluj > Gry > Lutris_ z menu Omarchy (`Super + Space`). Lutris to sposób na granie w gry na Windowsa ze sklepów takich jak EA i Ubisoft Connect, które powyżej nie mają własnego instalatora.

Instalacja jest trochę toporna i czasami wygląda, jakby nic się nie działo — po prostu bądź cierpliwy, działa to w tle.

## Heroic Launcher

Zainstaluj [Heroic Launcher](https://heroicgameslauncher.com/), wybierając _Zainstaluj > Gry > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic to otwartoźródłowy launcher do gier z GOG i Amazon Prime Gaming, który może też uruchamiać Twoją bibliotekę Epic Games.

Podobnie jak Lutris, podczas instalowania gier może sprawiać wrażenie powolnego i topornego. Daj mu czas.
