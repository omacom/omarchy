# Gry

Omarchy nie jest tylko do _pRoDuKtYwNoŚcI_, jest też do zabawy, a co jest zabawniejszego niż granie? Dzięki niesamowitej pracy Valve nad [warstwą kompatybilności Proton](https://en.wikipedia.org/wiki/Proton_(software)), która pozwala grom z Windows działać na Linuksie, jest tu teraz dziesiątki tysięcy grywalnych nowoczesnych gier. A, i czy wiedziałeś, że [Steam Deck](https://store.steampowered.com/steamdeck/) tak naprawdę działa na Arch!

Każdy instalator gier znajduje się w _Zainstaluj > Gry_ w menu Omarchy (`Super + Space`), a _Usuń > Gry_ cofa każdy z nich. Po zainstalowaniu uruchamiasz każdy z nich, wpisując jego nazwę tam, jak każdą inną aplikację.

| Instalator | Do czego służy | Maszyny |
| --- | --- | --- |
| [Steam](#steam) | Twoja biblioteka Steam, z grami z Windows działającymi przez Proton | Wszystkie |
| [Epic Games](#epic-games) | Epic Games Launcher, w tym Fortnite | tylko x86 |
| [Battle.net](#battlenet) | Diablo, Starcraft, World of Warcraft | tylko x86 |
| [Lutris](#lutris-windows-games) | Gry z Windows ze sklepów takich jak EA i Ubisoft Connect | tylko x86 |
| [Heroic Launcher](#heroic-launcher) | GOG, Amazon Prime Gaming i twoja biblioteka Epic | tylko x86 |
| [RetroArch](#retroarch) | Emulacja klasycznych systemów | Wszystkie |
| [Minecraft](#minecraft) | Minecraft | tylko x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Streamowanie w chmurze od Microsoft | Wszystkie |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | Streamowanie w chmurze od NVIDIA | tylko x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | Streamowanie z twojego własnego gamingowego PC | Wszystkie |
| [Narzędzia do gier](#gaming-tools) | MangoHud, Gamescope i GameMode | Wszystkie |
| [Kontrolery Xbox](#xbox-controllers) | Poprawka dla kontrolerów bezprzewodowych, które nie chcą się sparować | Wszystkie |

Gdy gra ma fokus, kursor myszy usuwa się z drogi: ukrywa się po kilku sekundach bezruchu i wraca, gdy poruszysz myszą. Przydatne, gdy grasz kontrolerem.

## Steam

Zainstaluj [Steam](https://store.steampowered.com/) za pomocą _Zainstaluj > Gry > Steam_.

Pamiętaj, że Steam może uruchamiać się 10-20 sekund i nie da żadnego wizualnego sygnału, że się ładuje.

![Sklep Steam działający na Omarchy](images/gaming-steam.webp)

## Epic Games

Zainstaluj [Epic Games Launcher](https://launcher.epicgames.com/) za pomocą _Zainstaluj > Gry > Epic Games_.

### Fortnite

Fortnite działa na Omarchy w becie Epic dla Linuksa, na komputerach Intel i AMD ze skonfigurowanym Secure Boot:

1. Skonfiguruj [Secure Boot](49-security.md#secure-boot).
2. Zainstaluj Epic Games Launcher, zaloguj się i zainstaluj Fortnite.
3. Uruchom Fortnite i postępuj zgodnie z ewentualnymi komunikatami Easy Anti-Cheat.

Turnieje nie są jeszcze dostępne w becie dla Linuksa. Zobacz [FAQ bety Epic dla Linuksa](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

Zainstaluj [Battle.net](https://eu.shop.battle.net/en-us) za pomocą _Zainstaluj > Gry > Battle.net_. Daje ci to tytuły takie jak Diablo, Starcraft i World of Warcraft jako samodzielną instalację działającą pod GE-Proton (społecznościową wersją Proton), więc nie potrzeba Steam, Lutris ani Heroic.

![StarCraft działający przez Battle.net](images/gaming-starcraft.webp)

## Lutris (gry z Windows)

Zainstaluj [Lutris](https://lutris.net/) za pomocą _Zainstaluj > Gry > Lutris_. Lutris to sposób na granie w gry z Windows ze sklepów takich jak EA i Ubisoft Connect, które nie mają tu własnego instalatora.

Instalacja jest trochę toporna i czasem wygląda, jakby nic się nie działo. Po prostu bądź cierpliwy, działa w tle.

## Heroic Launcher

Zainstaluj [Heroic Launcher](https://heroicgameslauncher.com/) za pomocą _Zainstaluj > Gry > Heroic Launcher_. Heroic to otwartoźródłowy launcher do gier z GOG i Amazon Prime Gaming, a może też obsługiwać twoją bibliotekę Epic Games.

Podobnie jak Lutris, może wydawać się powolny i toporny podczas instalowania gier. Daj mu czas.

## RetroArch

Zainstaluj [RetroArch](https://www.retroarch.com/) za pomocą _Zainstaluj > Gry > RetroArch_. Jest dostarczany z pełnym zestawem rdzeni libretro (samych emulatorów), więc wszystkie klasyczne systemy są obsługiwane.

RetroArch jest w pełni wstępnie skonfigurowany z pięknym shaderem CRT Royale dla tego idealnego retro wyglądu. Jego menu to pikselowy zachód słońca nad neonową siatką, narysowany w kolorach twojego obecnego motywu, z box artem obok każdej gry, gdy zeskanujesz swoje ROM-y. Zmień motyw, a menu podąży za nim przy następnym uruchomieniu RetroArch.

Aby zacząć:

1. Wrzuć pliki BIOS do `~/Games/bios`, a ROM-y do `~/Games/roms`.
2. Uruchom RetroArch, naciskając `Super + Space` i wpisując `retro`.
3. Zeskanuj katalog `~/Games/roms` i jesteś gotowy do gry.

Możesz też nadać ulubionej grze własną pozycję w menu Omarchy za pomocą _Zainstaluj > Gry > RetroArch Game Launcher_, co pozwala wybrać rdzeń i ROM oraz wskoczyć prosto do gry z `Super + Space`.

![Gra arcade działająca w RetroArch z filtrem CRT](images/gaming-retroarch.webp)

## Minecraft

Zainstaluj Minecraft za pomocą _Zainstaluj > Gry > Minecraft_.

Podobnie jak Steam, po zalogowaniu lub uruchomieniu może minąć trochę czasu, zanim pojawi się następny ekran, i nie dostaniesz żadnej informacji zwrotnej podczas oczekiwania.

![Launcher Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Zainstaluj aplikację webową Xbox Cloud Gaming za pomocą _Zainstaluj > Gry > Xbox Cloud Gaming_. To „tylko” aplikacja webowa do tej usługi, ale szybko się uruchamia i świetnie działa w 1080p.

Tam, gdzie usługa jest dostępna, Fortnite streamuje za darmo z kontem Microsoft, a plany Game Pass z graniem w chmurze otwierają resztę katalogu.

![Biblioteka Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

Zainstaluj usługę grania w chmurze [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) za pomocą _Zainstaluj > Gry > NVIDIA GeForce NOW_. Kolejny świetny sposób na granie w tytuły, które nie są dostępne natywnie na Linuksie.

![Biblioteka gier NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (streamowanie gier z PC)

Zainstaluj [klienta Moonlight](https://github.com/moonlight-stream/moonlight-qt) za pomocą _Zainstaluj > Gry > Moonlight_, a będziesz mógł streamować gry z komputera z Windows działającego pod [Sunshine](https://app.lizardbyte.dev/Sunshine/).

Jeśli obie maszyny są podłączone przewodowo, stream wydaje się lokalny. Ustaw natywną rozdzielczość, 120Hz i maksymalny bitrate, a będziesz mógł grać z pulpitu Omarchy w gry dostępne tylko na Windows, takie jak Valorant czy Call of Duty.

Możesz też zamienić maszynę Omarchy w hosta, uruchamiając `omarchy install service sunshine`, co instaluje Sunshine i otwiera porty streamingu Moonlight dla twojej sieci LAN i Tailscale.

## Narzędzia do gier

Zainstaluj MangoHud, Gamescope i GameMode za jednym razem za pomocą _Zainstaluj > Gry > Narzędzia do gier_. Używasz ich z opcji uruchamiania gry w Steam lub innym launcherze:

| Opcja uruchamiania | Co robi |
| --- | --- |
| `MANGOHUD=1 %command%` | Pokazuje nakładkę z FPS i czasami klatek |
| `gamemoderun %command%` | Daje grze priorytet CPU |
| `gamescope -f -- %command%` | Uruchamia grę na pełnym ekranie we własnym małym kompozytorze, odizolowanym od pulpitu |

Po instalacji wyloguj się i zaloguj ponownie, aby GameMode mógł zastosować swoje zwiększenia priorytetu.

## Laptopy z dwoma GPU

Niektóre laptopy gamingowe, takie jak ASUS ROG Zephyrus G14, mają zarówno energooszczędne zintegrowane GPU, jak i dedykowane do gier. Na nich menu Omarchy ma przełącznik w _Wyzwalacz > Sprzęt_ (`Super + Ctrl + H`):

- _Przełącz na iGPU_ używa tylko zintegrowanego GPU i wyłącza dedykowane. To opcja dla żywotności baterii.
- _Przełącz na dGPU_ wraca do trybu hybrydowego, w którym dedykowane GPU jest dostępne dla gier.

Pokazywana jest tylko ta opcja, w której obecnie nie jesteś. Wybranie jej prosi o potwierdzenie, a potem restartuje system, ponieważ zmiana wchodzi w życie dopiero po świeżym uruchomieniu. Za pierwszym razem instaluje też narzędzie `supergfxctl`, które dokonuje przełączania.

Z terminala `omarchy device gpu hybrid` robi to samo. Na maszynie z jednym GPU tej pozycji w ogóle nie ma w menu.

## Kontrolery Xbox

Kontrolery Xbox po prostu działają. Podłącz jeden kablem USB lub sparuj go przez Bluetooth (`Super + Ctrl + B`).

Jeśli kontroler bezprzewodowy po sparowaniu nadal miga, uruchom _Zainstaluj > Gry > Kontrolery Xbox_, jeśli tam jest, a potem zapomnij kontroler i sparuj go ponownie. Inne urządzenia Bluetooth też mogą wymagać ponownego parowania.

Jeśli zainstalowałeś inne jądro lub wstrzymałeś aktualizacje jądra Omarchy, _Zainstaluj > Gry > Kontrolery Xbox_ dodaje obsługę Bluetooth, która działa tylko przy wyłączonym [Secure Boot](49-security.md#secure-boot). Aby przełączyć się na podpisany sterownik, wróć do samego jądra Omarchy, pozwól mu się zaktualizować, a potem uruchom `omarchy install gaming xbox-controllers`.
