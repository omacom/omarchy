# Gry

Omarchy nie służy tylko do _pRoDuKtYwNoŚcI_, służy też do zabawy, a co jest zabawniejsze niż granie? Dzięki niesamowitej pracy Valve nad [warstwą zgodności Proton](https://en.wikipedia.org/wiki/Proton_(software)), która pozwala grom z Windows działać na Linuxie, są tu teraz dziesiątki tysięcy grywalnych nowoczesnych gier. Aha, a czy wiesz, że [Steam Deck](https://store.steampowered.com/steamdeck/) tak naprawdę działa na Arch!

Każdy instalator gier znajduje się w menu Omarchy w _Install > Gaming_, a _Remove > Gaming_ usuwa każdy z nich. Po zainstalowaniu uruchamiasz każdy z nich, wpisując jego nazwę tam, jak każdą inną aplikację.

| Instalator | Do czego służy | Komputery |
| --- | --- | --- |
| [Steam](#steam) | Twoja biblioteka Steam, z grami z Windows działającymi przez Proton | Wszystkie |
| [Epic Games](#epic-games) | Epic Games Launcher, w tym Fortnite | Tylko x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | Tylko x86 |
| [Lutris](#lutris-windows-games) | Gry z Windows ze sklepów takich jak EA i Ubisoft Connect | Tylko x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming i twoja biblioteka Epic | Tylko x86 |
| [RetroArch](#retroarch) | Emulacja klasycznych systemów | Wszystkie |
| [Minecraft](#minecraft) | Minecraft | Tylko x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streamowanie w chmurze od Microsoft | Wszystkie |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streamowanie w chmurze od NVIDIA | Tylko x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streamowanie z własnego PC do gier | Wszystkie |
| [Xbox Controllers](#xbox-controllers) | Poprawka dla kontrolerów bezprzewodowych, które nie chcą się parować | Wszystkie |

Gdy gra jest aktywna, kursor myszy usuwa się z drogi: ukrywa się po kilku sekundach bezruchu i wraca, gdy poruszysz myszą. Przydatne, gdy grasz kontrolerem.

## Steam

Zainstaluj [Steam](https://store.steampowered.com/) przez _Install > Gaming > Steam_.

Pamiętaj, że Steam może uruchamiać się 10-20 sekund i nie da żadnego wizualnego sygnału, że się ładuje.

![Sklep Steam działający w Omarchy](images/gaming-steam.webp)

## Epic Games

Zainstaluj [Epic Games Launcher](https://launcher.epicgames.com/) przez _Install > Gaming > Epic Games_.

### Fortnite

Fortnite działa w Omarchy w becie dla Linuxa od Epic, na PC z Intel i AMD ze skonfigurowanym Secure Boot:

1. Skonfiguruj [Secure Boot](49-security.md#secure-boot).
2. Zainstaluj Epic Games Launcher, zaloguj się i zainstaluj Fortnite.
3. Uruchom Fortnite i postępuj zgodnie z ewentualnymi monitami Easy Anti-Cheat.

Turnieje nie są jeszcze dostępne w becie dla Linuxa. Zobacz [FAQ bety dla Linuxa od Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Zainstaluj [Battle.net](https://eu.shop.battle.net/en-us) przez _Install > Gaming > Battle.net_. Daje ci to tytuły takie jak Diablo, Starcraft i World of Warcraft jako samodzielną instalację działającą pod GE-Proton (społecznościową wersją Proton), więc Steam, Lutris ani Heroic nie są potrzebne.

![StarCraft działający przez Battle.net](images/gaming-starcraft.webp)

## Lutris (gry z Windows)

Zainstaluj [Lutris](https://lutris.net/) przez _Install > Gaming > Lutris_. Lutris to sposób na granie w gry z Windows ze sklepów takich jak EA i Ubisoft Connect, które nie mają tu własnego instalatora.

Instalacja jest trochę toporna i momentami wygląda, jakby nic się nie działo. Po prostu bądź cierpliwy, działa w tle.

## Heroic Launcher

Zainstaluj [Heroic Launcher](https://heroicgameslauncher.com/) przez _Install > Gaming > Heroic Launcher_. Heroic to otwartoźródłowy launcher do gier z GOG i Amazon Prime Gaming, a może też uruchamiać twoją bibliotekę Epic Games.

Podobnie jak Lutris, podczas instalowania gier może sprawiać wrażenie powolnego i topornego. Daj mu czas.

## RetroArch

Zainstaluj [RetroArch](https://www.retroarch.com/) przez _Install > Gaming > RetroArch_. Jest dostarczany z pełnym zestawem rdzeni libretro (samymi emulatorami), więc wszystkie klasyczne systemy są obsłużone.

RetroArch jest w pełni wstępnie skonfigurowany z pięknym shaderem CRT Royale, aby uzyskać idealny wygląd retro. Jego menu to zachód słońca w pixel-art nad neonową siatką, narysowane w kolorach bieżącego motywu, z okładkami obok każdej gry po przeskanowaniu ROM-ów. Zmień motyw, a menu dostosuje się przy następnym uruchomieniu RetroArch.

Aby zacząć:

1. Wrzuć pliki BIOS do `~/Games/bios`, a ROM-y do `~/Games/roms`.
2. Uruchom RetroArch, naciskając `Super + Space` i wpisując `retro`.
3. Przeskanuj katalog `~/Games/roms` i możesz grać.

Możesz też nadać ulubionej grze własny wpis w menu Omarchy za pomocą _Install > Gaming > RetroArch Game Launcher_, który pozwala wybrać rdzeń i ROM oraz wskoczyć prosto do gry z `Super + Space`.

![Gra arcade działająca w RetroArch z filtrem CRT](images/gaming-retroarch.webp)

## Minecraft

Zainstaluj Minecraft przez _Install > Gaming > Minecraft_.

Podobnie jak Steam, po zalogowaniu lub uruchomieniu pojawienie się kolejnego ekranu może chwilę potrwać i podczas oczekiwania nie otrzymasz żadnej informacji zwrotnej.

![Launcher Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Zainstaluj aplikację internetową Xbox Cloud Gaming przez _Install > Gaming > Xbox Cloud Gaming_. To „tylko” aplikacja internetowa tej usługi, ale uruchamia się szybko i działa świetnie w 1080p.

Tam, gdzie usługa jest dostępna, Fortnite streamuje się za darmo z kontem Microsoft, a plany Game Pass z graniem w chmurze otwierają resztę katalogu.

![Biblioteka Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Zainstaluj usługę grania w chmurze [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) przez _Install > Gaming > NVIDIA GeForce NOW_. To kolejny świetny sposób na granie w tytuły niedostępne natywnie na Linuxie.

![Biblioteka gier NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (streamowanie gier z PC)

Zainstaluj [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) przez _Install > Gaming > Moonlight_, a będziesz mógł streamować gry z PC z Windows działającego z [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jeśli obie maszyny są podłączone przewodowo, stream sprawia wrażenie lokalnego. Ustaw natywną rozdzielczość, 120Hz i maksymalną przepływność, a z pulpitu Omarchy zagrasz w gry tylko na Windows, takie jak Valorant czy Call of Duty.

Możesz też zamienić maszynę Omarchy w hosta, uruchamiając `omarchy install service sunshine`, co instaluje Sunshine i otwiera porty streamowania Moonlight dla twojej LAN i Tailscale.

## Laptopy z dwoma GPU

Niektóre laptopy gamingowe, takie jak ASUS ROG Zephyrus G14, mają zarówno energooszczędne zintegrowane GPU, jak i dedykowane do gier. Na nich menu Omarchy ma przełącznik w _Trigger > Hardware_ (`Super + Ctrl + H`):

- _Switch to iGPU_ używa tylko zintegrowanego GPU i wyłącza dedykowane. To opcja dla żywotności baterii.
- _Switch to dGPU_ wraca do trybu hybrydowego, w którym dedykowane GPU jest dostępne dla gier.

Wyświetlana jest tylko opcja, w której obecnie nie jesteś. Wybranie jej prosi o potwierdzenie, a następnie restartuje system, ponieważ zmiana działa dopiero po świeżym uruchomieniu. Za pierwszym razem instaluje także narzędzie `supergfxctl`, które wykonuje przełączanie.

Z terminala `omarchy device gpu hybrid` robi to samo. Na maszynie z jednym GPU tego wpisu w menu w ogóle nie ma.

## Kontrolery Xbox

Kontrolery Xbox po prostu działają. Podłącz jeden kablem USB lub sparuj przez Bluetooth (`Super + Ctrl + B`).

Jeśli kontroler bezprzewodowy po sparowaniu nadal miga, uruchom _Install > Gaming > Xbox Controllers_, jeśli tam jest, a następnie zapomnij kontroler i sparuj go ponownie. Inne urządzenia Bluetooth mogą również wymagać ponownego sparowania.

Jeśli zainstalowałeś inne jądro lub wstrzymałeś aktualizacje jądra Omarchy, _Install > Gaming > Xbox Controllers_ dodaje obsługę Bluetooth, która działa tylko przy wyłączonym [Secure Boot](49-security.md#secure-boot). Aby przejść na podpisany sterownik, wróć wyłącznie do jądra Omarchy, pozwól mu się zaktualizować, a następnie uruchom `omarchy install gaming xbox-controllers`.
