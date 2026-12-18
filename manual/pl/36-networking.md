# Sieć

Aby połączyć się z Wi-Fi, kliknij ikonę sieci na [górnym pasku](09-the-top-bar.md) lub naciśnij `Super + Ctrl + N`. Ten panel skanuje sieci Wi-Fi, pokazuje siłę sygnału i łączy. Ethernet nie potrzebuje w ogóle nic: podłączasz go i działa.

Jeśli wolisz zostać w terminalu, `nmtui` daje ci te same możliwości sterowania, a do tego istnieje grupa poleceń `omarchy network`, opisana [poniżej](#networking-from-the-terminal). Za tym wszystkim stoi NetworkManager, standardowa usługa sieciowa w Linuksie.

## Logowanie do Wi-Fi w hotelach i na lotniskach

Hotele, lotniska i kawiarnie często pozwalają ci dołączyć do ich Wi-Fi, ale blokują internet, dopóki nie zalogujesz się lub nie zaakceptujesz ich warunków na stronie internetowej. Omarchy zauważa, gdy sieć tak robi.

1. Połącz się z siecią jak zwykle z panelu sieci (`Super + Ctrl + N`).
2. Sieć jest oznaczona jako _Wymagane logowanie_, a panel pokazuje przycisk _Zaloguj się do sieci_. Kliknij go.
3. Strona logowania do sieci otworzy się w małym pływającym oknie. Zaloguj się lub zaakceptuj warunki.
4. Okno zamknie się samo, gdy będziesz online.

Jeśli używasz węzła wyjściowego [Tailscale](#tailscale), Omarchy wstrzymuje go na czas logowania, ponieważ strony logowania nie da się osiągnąć przez tunel, i włącza ten sam węzeł wyjściowy z powrotem, gdy będziesz online. Powiadomienie informuje cię, gdy robi jedno i drugie.

Jeśli panel mówi zamiast tego _Ograniczony dostęp do internetu_, sieć nie ma do zaoferowania żadnej strony logowania. Jest połączona, ale internet za nią nie odpowiada.

## Udostępnianie swojego Wi-Fi

Zamiast czytać na głos długie hasło, uruchom _Ustawienia > Sieć > Kod QR_ w menu Omarchy (`Super + Space`), gdy jesteś połączony z Wi-Fi. Umieści to na ekranie kod QR, który każdy aparat w telefonie może zeskanować, aby dołączyć. To jedna z tych rzeczy, których będziesz używać częściej, niż się spodziewasz, gdy już wiesz, że tam jest.

Jeśli faktycznie potrzebujesz samego hasła, `omarchy network password <interface>` je wypisze.

## Wi-Fi w pracy i na uczelni

W przypadku eduroam lub firmowego Wi-Fi postępuj zgodnie z instrukcjami konfiguracji dla Linuksa podanymi przez twoją instytucję. Użyj dostarczonego przez nią profilu połączenia albo skonfiguruj w NetworkManager metodę uwierzytelniania, zaufany certyfikat i nazwę serwera, które ona określa.

Panel sieci Omarchy i jego polecenie Wi-Fi mogą utworzyć profil PEAP/MSCHAPv2 na podstawie nazwy użytkownika i hasła. Oba pozostawiają ustawienia certyfikatu serwera puste, więc twój komputer nie może zweryfikować, czy sieć należy do twojej instytucji.

## Ukryte sieci

Sieci, która nie rozgłasza swojej nazwy, nie będzie na liście, więc dołączasz do niej po nazwie z terminala:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jeśli zostaniesz o to poproszony, wpisz hasło Wi-Fi. NetworkManager zapisuje połączenie na następny raz.

## Statyczny adres IP w sieci Ethernet

Ethernet otrzymuje swój adres automatycznie. Jeśli potrzebujesz stałego, na przykład dla serwera albo sieci bez DHCP, ustaw go z terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` przywraca automatyczne adresowanie, a `omarchy network ethernet status` pokazuje prędkość łącza i bieżący adres. Jeśli ustawisz DNS za pomocą `--dns`, profil przewodowy zachowa to ustawienie. Aby przywrócić automatyczny DNS w całym systemie, wybierz _Ustawienia > Sieć > DNS > DHCP_.

## Sieć z terminala

Wszystko, co robi panel sieci, ma swoje polecenie, z którego korzysta również twój agent:

| Polecenie | Co robi |
| --- | --- |
| `omarchy network wifi status` | Radio, połączenie, sygnał, pasmo i IP |
| `omarchy network wifi list --rescan` | Pobliskie sieci (`--known` dla zapisanych) |
| `omarchy network wifi connect <ssid>` | Dołącza do sieci |
| `omarchy network wifi disconnect` | Opuszcza bieżącą sieć |
| `omarchy network wifi forget <ssid>` | Usuwa zapisaną sieć |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Interfejsy przewodowe, prędkość łącza i IP |
| `omarchy network ethernet static`, `dhcp` | Stały lub automatyczny adres |

Dodaj `--json` do większości z nich, aby otrzymać dane wyjściowe, które może odczytać skrypt.

## DNS

Omarchy używa tego DNS, który twoja sieć rozdaje przez DHCP. Możesz to nadpisać dla całej maszyny w _Ustawienia > Sieć > DNS_, gdzie Cloudflare i Google są oddalone o jedno kliknięcie. Wybierz _Własne_, aby wpisać własne serwery.

Z terminala `omarchy dns` wypisuje bieżącego dostawcę, a `omarchy dns Cloudflare` ustawia jednego.

## Przypinanie pasma Wi-Fi

Jeśli twój router umieszcza 2.4GHz, 5GHz i 6GHz pod tą samą nazwą sieci, twój laptop czasem będzie się uparcie trzymał tego wolnego. `omarchy network band` pokazuje, na którym paśmie jesteś, a `omarchy network band 5` je przypina. Użyj `auto`, aby pozwolić mu wybierać ponownie.

Przypina to pasmo, a nie konkretny punkt dostępowy, więc nadal normalnie przemieszczasz się między punktami dostępowymi.

## Jak szybkie to jest?

_Wyzwalacz > Test prędkości > Test prędkości sieci_ mierzy twoją rzeczywistą prędkość wysyłania i pobierania za pomocą pary wskaźników. Z terminala jest to `omarchy network speedtest down` lub `up`. Mierzy względem własnej usługi Omarchy i liczy tylko własne transfery testowe, więc inne pobrania działające w tym samym czasie mogą spowolnić wynik, ale nie są do niego dodawane. (Obok w tym menu siedzi test prędkości dysku, jeśli chcesz sprawdzić drugie wąskie gardło.)

## Zmiana nazwy komputera

Nazwa twojego komputera to to, co inne maszyny widzą w sieci i w Tailscale. Wybrałeś ją podczas konfiguracji i zmieniasz ją za pomocą _Ustawienia > Sieć > Nazwa hosta_ w menu Omarchy albo `omarchy setup hostname workshop` w terminalu.

Nazwa może używać liter, cyfr i myślników, maksymalnie 63 znaki, i nie może zaczynać się ani kończyć myślnikiem.

## Zapora

Zapora jest domyślnie włączona i blokuje cały ruch przychodzący, z jednym wyjątkiem: port 53317, dzięki czemu udostępnianie plików przez LocalSend (zobacz [interfejsy graficzne](20-guis.md)) działa od razu po instalacji.

SSH, służące do zdalnego logowania się na tej maszynie, jest wyłączone, dopóki nie włączysz go za pomocą _Ustawienia > Bezpieczeństwo > SSH > Zezwól na logowanie przez SSH_, co uruchamia usługę, otwiera port 22 z ograniczeniem liczby prób przeciwko atakom siłowym i autoryzuje klucz. Docker również jest ograniczony, więc kontenery nie mogą przypadkowo wystawić się na świat. Zobacz [bezpieczeństwo](49-security.md#the-firewall), aby poznać całą historię.

## Tailscale

[Tailscale](https://tailscale.com/) to VPN typu mesh, który sprawia, że docieranie do wszystkich twoich komputerów i serwerów przez internet jest proste i bezpieczne. Zainstaluj go za pomocą _Instalacja > Usługa > Tailscale_.

Daje ci to panel Tailscale na górnym pasku, który łączy i rozłącza twój tailnet (tak Tailscale nazywa twoją prywatną sieć maszyn), przełącza konta i wybiera węzeł wyjściowy. Na tej liście pojawiają się zarówno twoje własne maszyny, jak i regiony Mullvad.

Panel przegląda również twoje maszyny i to tam mieszka Taildrop, wysyłanie plików w Tailscale:

| Klawisz | Na wybranej maszynie |
| --- | --- |
| `s` | Wyślij jej pliki |
| `c` | Kopiuj jej IP |
| `n` | Kopiuj jej nazwę |
| `d` | Kopiuj jej pełną nazwę DNS |

Odpowiednikiem w terminalu jest `omarchy tailscale send <machine> [file...]`. Pliki wysłane do ciebie lądują automatycznie w `~/Downloads`, a powiadomienie ogłaszające przybycie czeka, aż klikniesz, aby je otworzyć, lub je odrzucisz, więc plik, który pojawi się, gdy cię nie ma, nadal tam jest, gdy wrócisz.

Zainstalowanie go dodaje również aplikację internetową dla konsoli administracyjnej Tailscale.

### Docieranie do innego tailnetu

Tailscale jest jednocześnie tylko w jednym tailnecie, więc docieranie do maszyn służbowych z domowego tailnetu oznacza przełączanie się tam i z powrotem. Most cię przed tym ratuje. Wybierz inne połączenie w panelu Tailscale i naciśnij `b` (lub jego przycisk mostu), zaloguj się do niego w przeglądarce, a jego maszyny będą odpowiadać przez ssh pod adresem `<machine>.<tailnet>.local`, podczas gdy Tailscale zostaje tam, gdzie jest:

```
ssh server.example.com.local
```

Obejmuje to wszystko, co przechodzi przez ssh, jak git, rsync, scp i zdalne terminale. Jego strony internetowe otwierają się w Chromium, Chrome i Brave pod własnymi nazwami, jak `https://server.example.com` albo nazwa `ts.net` maszyny, gdy przeglądarka uruchomi się ponownie po utworzeniu mostu, co Omarchy oferuje, że zrobi za ciebie. Gdy most nie działa, te strony łączą się bezpośrednio, więc nadal otwierają się, gdy sam Tailscale jest w tamtym tailnecie. Most pojawia się w innym tailnecie jako osobna maszyna, nazwana tak jak ta z dodanym na końcu `-bridge`, i uruchamia się ponownie przy każdym logowaniu, dopóki jeszcze raz nie naciśniesz `b`. To go wylogowuje, co zostawia go na liście maszyn innego tailnetu jako offline, dopóki ktoś nie usunie go w konsoli administracyjnej. Jego maszyny pojawiają się również w panelu pod Maszynami, pod nazwą, pod którą osiąga je ssh, a Taildrop działa tam z twoimi własnymi urządzeniami w obie strony: wysyłasz im pliki z panelu, a to, co one wyślą do mostu, ląduje w `~/Downloads` jak każde inne. Odpowiednikiem w terminalu jest `omarchy tailscale bridge add|remove|list`.

## Inne sieci VPN

Tailscale i NordVPN mają instalatory w _Instalacja > Usługa_ (zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md)). W przypadku VPN, który twój pracodawca lub dostawca przekazuje ci jako plik konfiguracyjny, używasz NetworkManager bezpośrednio z terminala. Panel sieci nie wyświetla połączeń VPN, więc włączanie i wyłączanie ich również odbywa się tam.

**WireGuard** nie potrzebuje nic zainstalowanego. Z plikiem `.conf`, który otrzymałeś:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Połączenie jest nazwane tak jak plik. NetworkManager włącza automatyczne łączenie dla zaimportowanego tunelu. Dla połączenia, które chcesz uruchamiać ręcznie, uruchom `nmcli connection modify work connection.autoconnect no`. Zachowaj oryginalny plik konfiguracyjny jako prywatny, ponieważ zawiera twój klucz prywatny.

**OpenVPN** potrzebuje najpierw wtyczki NetworkManager, która nie jest preinstalowana:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` pyta o nazwę użytkownika i hasło, jeśli VPN ich chce. `nmtui` może również włączać i wyłączać oba rodzaje, pod _Aktywuj połączenie_.

## Gdy przestaje działać

Zanim uruchomisz ponownie komputer, spróbuj zrestartować sam wadliwy element: _Aktualizacja > Sprzęt > Wi-Fi_ w menu Omarchy. Zobacz [rozwiązywanie problemów](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Aby sprawdzić, czy sprzęt Wi-Fi i Bluetooth w ogóle działa, uruchom `omarchy rollcall`. Zobacz [czy cały mój sprzęt działa?](50-troubleshooting.md#is-all-my-hardware-working).
