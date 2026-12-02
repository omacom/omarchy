# Granie

Omarchy nie służy tylko do _pRoDuKtYwNoŚcI_, służy też do zabawy, a co jest zabawniejsze niż granie? Omarchy zawiera cały pakiet opcji do grania — Steam i RetroArch do grania natywnego i retro, Epic Games Launcher, Battle.net, Lutris i Heroic do sklepów spoza Steam, Moonlight do strumieniowania z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW do grania w chmurze, a także ponadczasowego Minecrafta.

Dzięki niesamowitej pracy Valve nad [warstwą zgodności Proton](https://en.wikipedia.org/wiki/Proton_(software)) na Linuksie można już grać w dziesiątki tysięcy współczesnych gier. Aha, i czy wiesz, że [Steam Deck](https://store.steampowered.com/steamdeck/) działa na Arch!

Wszystkie instalatory gier znajdują się w menu Omarchy w sekcji _Zainstaluj > Gry_ (`Super + Space`). Jeśli kiedykolwiek zechcesz któryś z nich usunąć, użyj _Usuń > Gry_. Epic Games Launcher, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic są oferowane wyłącznie na maszynach x86.

## Steam

Zainstaluj [Steam](https://store.steampowered.com/), wybierając _Zainstaluj > Gry > Steam_ w menu Omarchy (`Super + Space`).

Po zainstalowaniu będziesz mógł uruchamiać Steam za pomocą `Super + Space`.

Pamiętaj, że Steam może uruchamiać się 10-20 sekund i nie daje żadnych wizualnych oznak, że się ładuje.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Zainstaluj [Epic Games Launcher](https://launcher.epicgames.com/), wybierając _Zainstaluj > Gry > Epic Games Launcher_ w menu Omarchy (`Super + Space`). To własny, natywny launcher Epic na Linuksa, wciąż w wersji preview, który sam konfiguruje Proton, gdy gra z Windows po raz pierwszy go potrzebuje. Gry oparte na systemie anti-cheat, jak Fortnite, jeszcze nie działają na Linuksie.

## RetroArch

Zainstaluj [RetroArch](https://www.retroarch.com/), wybierając _Zainstaluj > Gry > RetroArch_ w menu Omarchy (`Super + Space`). Zawiera pełny zestaw rdzeni libretro, więc obejmuje wszystkie klasyczne systemy.

RetroArch jest w pełni wstępnie skonfigurowany z pięknym shaderem CRT Royale, który zapewnia idealny wygląd retro.

Aby zacząć:

1. Wrzuć pliki BIOS do `~/Games/bios`, a ROM-y do `~/Games/roms`.
2. Uruchom RetroArch za pomocą `Super + Space` i wpisując `retro`.
3. Przeskanuj katalog `~/Games/roms` i możesz grać.

Swojej ulubionej grze możesz też nadać osobny wpis w launcherze aplikacji za pomocą _Zainstaluj > Gry > RetroArch Game Launcher_, co pozwala wybrać rdzeń i ROM oraz wskoczyć prosto do gry z poziomu `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Zainstaluj aplikację webową Xbox Cloud Gaming, wybierając _Zainstaluj > Gry > Xbox Cloud Gaming_ w menu Omarchy (`Super + Space`). To „tylko” aplikacja webowa tej usługi, ale szybko się uruchamia i świetnie działa w 1080p.

Jeśli masz już Xbox Game Pass, to solidny sposób, by grać w Fortnite i inne tytuły, których nie da się uruchomić natywnie na Linuksie.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Zainstaluj usługę grania w chmurze [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), wybierając _Zainstaluj > Gry > NVIDIA GeForce NOW_ w menu Omarchy (`Super + Space`). Kolejny świetny sposób, by grać w tytuły niedostępne natywnie na Linuksie.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Zainstaluj Minecraft, wybierając _Zainstaluj > Gry > Minecraft_ w menu Omarchy (`Super + Space`).

Podobnie jak w przypadku Steam, pamiętaj, że po zalogowaniu lub uruchomieniu pojawienie się kolejnego ekranu może trochę potrwać i podczas oczekiwania nie zobaczysz żadnych oznak postępu.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Kontrolery Xbox

Zainstaluj obsługę kontrolerów Xbox Bluetooth, wybierając _Zainstaluj > Gry > Xbox Controllers_ w menu Omarchy (`Super + Space`). Sparuj kontrolery przez Bluetooth (`Super + Ctrl + B`), a będą działać we wszystkich grach. Nie potrzebujesz tego, jeśli po prostu podłączasz kontroler kablem USB-C.

## Moonlight (strumieniowanie gier z PC)

Zainstaluj [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt), wybierając _Zainstaluj > Gry > Moonlight_ w menu Omarchy (`Super + Space`), a będziesz mógł strumieniować gry z PC z Windows, na którym działa [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jeśli zarówno maszyna z Omarchy, jak i zdalny PC do grania są podłączone przewodowo, wrażenia są nie do odróżnienia od grania lokalnie. Podbij rozdzielczość do natywnej, ustaw odświeżanie na 120Hz i maksymalną przepływność — to najlepszy sposób, by grać na Linuksie w rywalizacyjne strzelanki, takie jak Fortnite.

Maszynę z Omarchy możesz też zamienić w hosta, uruchamiając `omarchy install service sunshine`, co instaluje Sunshine i otwiera porty strumieniowania Moonlight dla sieci LAN i Tailscale.

## Battle.net

Zainstaluj [Battle.net](https://eu.shop.battle.net/en-us), wybierając _Zainstaluj > Gry > Battle.net_ w menu Omarchy (`Super + Space`). Daje ci to tytuły takie jak Diablo, Starcraft i World of Warcraft jako samodzielną instalację działającą pod GE-Proton — bez potrzeby Steam, Lutris ani Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (gry z Windows)

Zainstaluj [Lutris](https://lutris.net/), wybierając _Zainstaluj > Gry > Lutris_ w menu Omarchy (`Super + Space`). Lutris to sposób na granie w gry z Windows pochodzące ze sklepów takich jak EA i Ubisoft Connect, które nie mają powyżej własnego instalatora.

Instalacja jest trochę toporna i momentami wygląda, jakby nic się nie działo — bądź po prostu cierpliwy, działa w tle.

## Heroic Launcher

Zainstaluj [Heroic Launcher](https://heroicgameslauncher.com/), wybierając _Zainstaluj > Gry > Heroic Launcher_ w menu Omarchy (`Super + Space`). Heroic to otwartoźródłowy launcher do gier z GOG i Amazon Prime Gaming, który może też obsługiwać twoją bibliotekę Epic Games.

Podobnie jak Lutris, podczas instalowania gier może sprawiać wrażenie wolnego i topornego. Daj mu czas.
