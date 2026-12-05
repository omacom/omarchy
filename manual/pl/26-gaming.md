# Gry

Omarchy nie jest tylko do _pRoDUkTyWNoŚCi_, jest też do zabawy, a co jest zabawniejsze niż gry? Omarchy jest dostarczane z całym zestawem opcji gamingowych — Steam i RetroArch do natywnej i retro rozgrywki, Epic Games Launcher, Battle.net, Lutris i Heroic do sklepów innych niż Steam, Moonlight do strumieniowania z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW do grania w chmurze, a do tego ponadczasowy Minecraft.

Dzięki niesamowitej pracy Valve nad [warstwą kompatybilności Proton](https://en.wikipedia.org/wiki/Proton_(software)) na Linuksie można już grać w dziesiątki tysięcy współczesnych gier. Aha, i czy wiesz, że [Steam Deck](https://store.steampowered.com/steamdeck/) działa tak naprawdę na Arch!

Wszystkie instalatory gier znajdują się w _Instaluj > Gry_ w menu Omarchy (`Super + Space`). Jeśli kiedykolwiek zechcesz któryś z nich cofnąć, użyj _Usuwaj > Gry_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic są oferowane wyłącznie na maszynach x86.

Gdy gra jest aktywna, kursor myszy usuwa się z drogi: ukrywa się po kilku sekundach bezczynności i wraca, gdy poruszysz myszą. Przydatne, gdy grasz kontrolerem.

## Steam

Zainstaluj [Steam](https://store.steampowered.com/), wybierając _Instaluj > Gry > Steam_ z menu Omarchy (`Super + Space`).

Po zainstalowaniu będziesz mógł uruchomić Steam za pomocą `Super + Space`.

Pamiętaj, że Steam może uruchamiać się przez 10-20 sekund i nie pokaże żadnej wizualnej informacji, że się ładuje.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Zainstaluj [Epic Games Launcher](https://launcher.epicgames.com/), wybierając _Instaluj > Gry > Epic Games_ z menu Omarchy (`Super + Space`).

### Fortnite

Fortnite działa na Omarchy w wersji beta Epic dla Linuksa, na PC z procesorami Intel i AMD ze skonfigurowanym Secure Boot:

1. Skonfiguruj [Secure Boot](48-security.md#secure-boot).
2. Zainstaluj Epic Games Launcher, zaloguj się i zainstaluj Fortnite.
3. Uruchom Fortnite i postępuj zgodnie z ewentualnymi komunikatami Easy Anti-Cheat.

Turnieje nie są jeszcze dostępne w wersji beta dla Linuksa. Zobacz [często zadawane pytania dotyczące wersji beta Epic dla Linuksa](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Zainstaluj [RetroArch](https://www.retroarch.com/), wybierając _Instaluj > Gry > RetroArch_ z menu Omarchy (`Super + Space`). Jest dostarczany z pełnym zestawem rdzeni libretro, więc wszystkie klasyczne systemy są obsługiwane.

RetroArch jest w pełni wstępnie skonfigurowany z pięknym shaderem CRT Royale, który zapewnia idealny retro wygląd. Jego menu to pikselowy zachód słońca nad neonową siatką, rysowany w kolorach Twojego bieżącego motywu, z okładkami gier obok każdej gry po przeskanowaniu ROM-ów. Zmień motyw, a menu dostosuje się przy następnym uruchomieniu RetroArch.

Aby zacząć:

1. Wrzuć pliki BIOS do `~/Games/bios`, a ROM-y do `~/Games/roms`.
2. Uruchom RetroArch za pomocą `Super + Space` i wpisania `retro`.
3. Przeskanuj katalog `~/Games/roms` i jesteś gotowy do gry.

Możesz też dodać ulubionej grze własny wpis w programie uruchamiającym aplikacje za pomocą _Instaluj > Gry > RetroArch Game Launcher_, który pozwala wybrać rdzeń i ROM oraz wskoczyć prosto do gry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Zainstaluj aplikację internetową Xbox Cloud Gaming, wybierając _Instaluj > Gry > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). To „tylko” aplikacja internetowa tej usługi, ale szybko się uruchamia i świetnie działa w 1080p.

Tam, gdzie usługa jest dostępna, Fortnite można strumieniować za darmo z kontem Microsoft, a plany Game Pass z graniem w chmurze otwierają resztę katalogu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Zainstaluj usługę grania w chmurze [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), wybierając _Instaluj > Gry > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). Kolejny świetny sposób na granie w tytuły, które nie są dostępne natywnie na Linuksie.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Zainstaluj Minecraft, wybierając _Instaluj > Gry > Minecraft_ z menu Omarchy (`Super + Space`).

Podobnie jak w przypadku Steam, pamiętaj, że po zalogowaniu lub uruchomieniu pojawienie się kolejnego ekranu może chwilę potrwać i podczas oczekiwania nie otrzymasz żadnej informacji zwrotnej.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Kontrolery Xbox

Kontrolery Xbox po prostu działają. Podłącz jeden kablem USB lub sparuj go przez Bluetooth (`Super + Ctrl + B`).

Jeśli kontroler bezprzewodowy po sparowaniu nadal miga, uruchom _Instaluj > Gry > Kontrolery Xbox_ z menu Omarchy (`Super + Space`), jeśli tam jest, a następnie zapomnij kontroler i sparuj go ponownie. Inne urządzenia Bluetooth również mogą wymagać ponownego sparowania.

Jeśli zainstalowałeś inne jądro lub wstrzymałeś aktualizacje jądra Omarchy, _Instaluj > Gry > Kontrolery Xbox_ dodaje obsługę Bluetooth do użytku przy wyłączonym Secure Boot. Aby przełączyć się na podpisany sterownik, wróć wyłącznie do jądra Omarchy, pozwól mu się zaktualizować, a następnie uruchom `omarchy install gaming xbox-controllers`.

## Narzędzia do gier

Zainstaluj MangoHud, Gamescope i GameMode za jednym razem, wybierając _Instaluj > Gry > Narzędzia do gier_ z menu Omarchy (`Super + Space`). Używaj ich w opcjach uruchamiania gry w Steam lub innym launcherze: `MANGOHUD=1 %command%` pokazuje nakładkę z FPS i czasami klatek, `gamemoderun %command%` przyznaje grze priorytet CPU, a `gamescope -f -- %command%` uruchamia ją we własnym mikrokompozytorze. Po zainstalowaniu wyloguj się i zaloguj ponownie, aby GameMode mógł zastosować swoje podwyższanie priorytetu.

## Moonlight (Strumieniowanie gier z PC)

Zainstaluj [klient Moonlight](https://github.com/moonlight-stream/moonlight-qt), wybierając _Instaluj > Gry > Moonlight_ z menu Omarchy (`Super + Space`), a będziesz mógł strumieniować gry z PC z systemem Windows z uruchomionym [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jeśli obie maszyny są podłączone przewodowo, strumień sprawia wrażenie lokalnego. Ustaw natywną rozdzielczość, 120Hz i maksymalną przepływność, a będziesz mógł grać z pulpitu Omarchy w gry dostępne tylko na Windows, takie jak Valorant czy Call of Duty.

Możesz też zamienić maszynę z Omarchy w hosta, uruchamiając `omarchy install service sunshine`, co instaluje Sunshine i otwiera porty strumieniowania Moonlight dla Twojej sieci LAN i Tailscale.

## Battle.net

Zainstaluj [Battle.net](https://eu.shop.battle.net/en-us), wybierając _Instaluj > Gry > Battle.net_ z menu Omarchy (`Super + Space`). Dzięki temu otrzymasz tytuły takie jak Diablo, Starcraft i World of Warcraft jako samodzielną instalację działającą pod GE-Proton — bez potrzeby Steam, Lutris ani Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Gry na Windows)

Zainstaluj [Lutris](https://lutris.net/), wybierając _Instaluj > Gry > Lutris_ z menu Omarchy (`Super + Space`). Lutris to sposób na granie w gry z Windows ze sklepów takich jak EA i Ubisoft Connect, które nie mają powyżej własnego instalatora.

Instalacja jest trochę toporna i czasami wygląda, jakby nic się nie działo — bądź po prostu cierpliwy, działa w tle.

## Heroic Launcher

Zainstaluj [Heroic Launcher](https://heroicgameslauncher.com/), wybierając _Instaluj > Gry > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic to otwartoźródłowy launcher do gier z GOG i Amazon Prime Gaming, a może też uruchamiać Twoją bibliotekę Epic Games.

Podobnie jak Lutris, podczas instalowania gier może wydawać się powolny i toporny. Daj mu czas.
