# Gry

Omarchy nie służy tylko do _pRoDuKtYwNoŚcI_, służy też do zabawy, a co jest zabawniejsze niż granie? Omarchy dostarcza cały zestaw opcji do grania — Steam i RetroArch do natywnej i retro zabawy, Epic Games Launcher, Battle.net, Lutris i Heroic do sklepów spoza Steam, Moonlight do streamowania z PC, Xbox Cloud Gaming + NVIDIA GeForce NOW do chmury, plus ponadczasowe Minecraft.

Dzięki niesamowitej pracy Valve nad [warstwą zgodności Proton](https://en.wikipedia.org/wiki/Proton_(software)) na Linuksie można już grać w dziesiątki tysięcy nowoczesnych gier. A, i czy wiesz, że [Steam Deck](https://store.steampowered.com/steamdeck/) działa tak naprawdę na Arch!

Wszystkie instalatory gier znajdziesz w menu Omarchy (`Super + Space`) w _Install > Gaming_. Jeśli kiedykolwiek zechcesz któryś z nich odwołać, użyj _Remove > Gaming_. Epic Games, Minecraft, NVIDIA GeForce NOW, Battle.net, Lutris i Heroic są oferowane wyłącznie na maszynach x86.

Gdy gra ma fokus, kursor myszy usuwa się z drogi: ukrywa się po kilku sekundach bezruchu i wraca, gdy poruszysz myszą. Przydatne, gdy grasz kontrolerem.

## Steam

Zainstaluj [Steam](https://store.steampowered.com/), wybierając _Install > Gaming > Steam_ z menu Omarchy (`Super + Space`).

Po zainstalowaniu będziesz mógł uruchamiać Steam za pomocą `Super + Space`.

Pamiętaj, że Steam może uruchamiać się 10-20 sekund i nie da żadnego wizualnego sygnału, że się ładuje.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Zainstaluj [Epic Games Launcher](https://launcher.epicgames.com/), wybierając _Install > Gaming > Epic Games_ z menu Omarchy (`Super + Space`).

### Fortnite

Fortnite działa na Omarchy w becie Epic dla Linuksa, na komputerach PC z procesorami Intel i AMD ze skonfigurowanym Secure Boot:

1. Skonfiguruj [Secure Boot](48-security.md#secure-boot).
2. Zainstaluj Epic Games Launcher, zaloguj się i zainstaluj Fortnite.
3. Uruchom Fortnite i postępuj zgodnie z ewentualnymi monitami Easy Anti-Cheat.

Turnieje nie są jeszcze dostępne w becie dla Linuksa. Zobacz [FAQ bety Epic dla Linuksa](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

Zainstaluj [RetroArch](https://www.retroarch.com/), wybierając _Install > Gaming > RetroArch_ z menu Omarchy (`Super + Space`). Dostajesz pełny zestaw rdzeni libretro, więc wszystkie klasyczne systemy są obsłużone.

RetroArch jest w pełni wstępnie skonfigurowany z pięknym shaderem CRT Royale, który zapewnia idealny retro wygląd. Jego menu to zachód słońca w stylu pixel-art nad neonową siatką, narysowany w kolorach bieżącego motywu, z okładkami obok każdej gry po zeskanowaniu ROM-ów. Zmień motyw, a menu dostosuje się przy następnym uruchomieniu RetroArch.

Aby zacząć:

1. Wrzuć pliki BIOS do `~/Games/bios`, a ROM-y do `~/Games/roms`.
2. Uruchom RetroArch za pomocą `Super + Space` i wpisz `retro`.
3. Zeskanuj katalog `~/Games/roms` i możesz grać.

Możesz też nadać ulubionej grze własny wpis w programie uruchamiającym aplikacje za pomocą _Install > Gaming > RetroArch Game Launcher_, który pozwala wybrać rdzeń i ROM oraz wskoczyć prosto do gry z `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Zainstaluj aplikację internetową Xbox Cloud Gaming, wybierając _Install > Gaming > Xbox Cloud Gaming_ z menu Omarchy (`Super + Space`). To „tylko” aplikacja internetowa tej usługi, ale szybko się uruchamia i świetnie działa w 1080p.

Tam, gdzie usługa jest dostępna, Fortnite streamuje za darmo z kontem Microsoft, a plany Game Pass z graniem w chmurze otwierają resztę katalogu.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Zainstaluj usługę grania w chmurze [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/), wybierając _Install > Gaming > NVIDIA GeForce NOW_ z menu Omarchy (`Super + Space`). Kolejny świetny sposób na granie w tytuły niedostępne natywnie na Linuksie.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Zainstaluj Minecraft, wybierając _Install > Gaming > Minecraft_ z menu Omarchy (`Super + Space`).

Podobnie jak w przypadku Steam, pamiętaj, że po zalogowaniu lub uruchomieniu następny ekran może pojawić się dopiero po dłuższej chwili i podczas oczekiwania nie dostaniesz żadnej informacji zwrotnej.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Kontrolery Xbox

Kontrolery Xbox po prostu działają. Podłącz jeden kablem USB lub sparuj go przez Bluetooth (`Super + Ctrl + B`).

Jeśli kontroler bezprzewodowy po sparowaniu nadal miga, uruchom _Install > Gaming > Xbox Controllers_ z menu Omarchy (`Super + Space`), jeśli tam jest, a następnie zapomnij kontroler i sparuj go ponownie. Inne urządzenia Bluetooth również mogą wymagać ponownego sparowania.

Jeśli masz zainstalowany inny kernel lub wstrzymujesz aktualizacje kernela Omarchy, _Install > Gaming > Xbox Controllers_ dodaje obsługę Bluetooth do użytku przy wyłączonym Secure Boot. Aby przełączyć się na podpisany sterownik, wróć wyłącznie do kernela Omarchy, pozwól mu się zaktualizować, a następnie uruchom `omarchy install gaming xbox-controllers`.

## Moonlight (streamowanie gier z PC)

Zainstaluj [klient Moonlight](https://github.com/moonlight-stream/moonlight-qt), wybierając _Install > Gaming > Moonlight_ z menu Omarchy (`Super + Space`), a będziesz mógł streamować gry z komputera PC z Windows z uruchomionym [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jeśli obie maszyny są podłączone przewodowo, stream sprawia wrażenie lokalnego. Ustaw natywną rozdzielczość, 120Hz i maksymalny bitrate, a będziesz mógł grać z pulpitu Omarchy w gry dostępne tylko na Windows, takie jak Valorant czy Call of Duty.

Możesz też zamienić maszynę z Omarchy w host, uruchamiając `omarchy install service sunshine`, co instaluje Sunshine i otwiera porty streamowania Moonlight dla sieci LAN i Tailscale.

## Battle.net

Zainstaluj [Battle.net](https://eu.shop.battle.net/en-us), wybierając _Install > Gaming > Battle.net_ z menu Omarchy (`Super + Space`). Daje Ci to tytuły takie jak Diablo, Starcraft i World of Warcraft jako samodzielną instalację działającą pod GE-Proton — bez potrzeby Steam, Lutris czy Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (gry na Windows)

Zainstaluj [Lutris](https://lutris.net/), wybierając _Install > Gaming > Lutris_ z menu Omarchy (`Super + Space`). Lutris to sposób na granie w gry z Windows ze sklepów takich jak EA i Ubisoft Connect, które nie mają powyżej własnego instalatora.

Instalacja jest trochę toporna i momentami wygląda, jakby nic się nie działo — po prostu bądź cierpliwy, działa w tle.

## Heroic Launcher

Zainstaluj [Heroic Launcher](https://heroicgameslauncher.com/), wybierając _Install > Gaming > Heroic Launcher_ z menu Omarchy (`Super + Space`). Heroic to launcher o otwartym kodzie źródłowym do gier z GOG i Amazon Prime Gaming, a może też uruchamiać Twoją bibliotekę Epic Games.

Podobnie jak Lutris, podczas instalowania gier może sprawiać wrażenie powolnego i topornego. Daj mu czas.
