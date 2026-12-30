# Sieć

Aby połączyć się z Wi-Fi, kliknij ikonę sieci na [górnym pasku](09-the-top-bar.md) lub naciśnij `Super + Ctrl + N`. Panel ten skanuje w poszukiwaniu sieci Wi-Fi, pokazuje siłę sygnału i łączy z siecią. Ethernet nie potrzebuje niczego: po prostu podłącz kabel i działa.

Jeśli wolisz zostać w terminalu, `nmtui` daje Ci te same opcje sterowania, a istnieje też grupa poleceń `omarchy network`, opisana [poniżej](#networking-from-the-terminal). Za tym wszystkim stoi NetworkManager, standardowa usługa sieciowa systemu Linux.

## Logowanie do Wi-Fi w hotelu i na lotnisku

Hotele, lotniska i kawiarnie często pozwalają dołączyć do swojego Wi-Fi, ale blokują dostęp do internetu, dopóki nie zalogujesz się lub nie zaakceptujesz ich warunków na stronie internetowej. Omarchy zauważa, gdy sieć tak robi.

1. Połącz się z siecią jak zwykle z panelu sieci (`Super + Ctrl + N`).
2. Sieć jest oznaczona jako _Sign-in required_, a panel pokazuje przycisk _Sign into network_. Kliknij go.
3. Strona logowania do sieci otwiera się w małym pływającym oknie. Zaloguj się lub zaakceptuj warunki.
4. Okno zamyka się samo, gdy już będziesz online.

Jeśli używasz węzła wyjściowego [Tailscale](#tailscale), Omarchy wstrzymuje go na czas logowania, ponieważ strony logowania nie da się otworzyć przez tunel, i ponownie włącza ten sam węzeł wyjściowy, gdy już będziesz online. Powiadomienie informuje Cię, gdy robi jedno i drugie.

Jeśli panel mówi zamiast tego _Limited internet access_, sieć nie ma do zaoferowania żadnej strony logowania. Jest połączona, ale internet za nią nie odpowiada.

## Udostępnianie swojego Wi-Fi

Zamiast czytać na głos długie hasło, uruchom _Setup > Network > QR Code_ w menu Omarchy (`Super + Space`), gdy jesteś połączony z Wi-Fi. Spowoduje to wyświetlenie na ekranie kodu QR, który może zeskanować aparat dowolnego telefonu, aby dołączyć do sieci. To jedna z tych rzeczy, których będziesz używać częściej, niż się spodziewasz, gdy już wiesz, że tam jest.

Jeśli faktycznie potrzebujesz samego hasła, `omarchy network password <interface>` je wypisuje.

## Wi-Fi w pracy i na uczelni

W przypadku eduroam lub Wi-Fi w pracy postępuj zgodnie z instrukcjami konfiguracji dla systemu Linux podanymi przez Twoją instytucję. Użyj dostarczonego przez nią profilu połączenia lub skonfiguruj w NetworkManager metodę uwierzytelniania, zaufany certyfikat i nazwę serwera, które ona określa.

Panel sieci Omarchy i jego polecenie Wi-Fi potrafią utworzyć profil PEAP/MSCHAPv2 na podstawie nazwy użytkownika i hasła. Oba pozostawiają ustawienia certyfikatu serwera puste, więc Twój komputer nie może zweryfikować, czy sieć należy do Twojej instytucji.

## Sieci ukryte

Sieć, która nie rozgłasza swojej nazwy, nie pojawi się na liście, więc dołączysz do niej po nazwie z terminala:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jeśli pojawi się monit, wprowadź hasło Wi-Fi. NetworkManager zapisuje połączenie na następny raz.

## Statyczny adres IP w sieci Ethernet

Ethernet otrzymuje swój adres automatycznie. Jeśli potrzebujesz stałego adresu, na przykład dla serwera lub sieci bez DHCP, ustaw go z terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` przywraca automatyczne adresowanie, a `omarchy network ethernet status` pokazuje prędkość łącza i bieżący adres. Jeśli ustawisz DNS za pomocą `--dns`, profil przewodowy zachowuje to ustawienie. Aby przywrócić automatyczny DNS w całym systemie, wybierz _Setup > Network > DNS > DHCP_.

## Sieć z terminala

Wszystko, co robi panel sieci, ma swoje polecenie, z którego korzysta też Twój agent:

| Polecenie | Co robi |
| --- | --- |
| `omarchy network wifi status` | Moduł radiowy, połączenie, sygnał, pasmo i IP |
| `omarchy network wifi list --rescan` | Pobliskie sieci (`--known` dla zapisanych) |
| `omarchy network wifi connect <ssid>` | Dołącz do sieci |
| `omarchy network wifi disconnect` | Opuść bieżącą sieć |
| `omarchy network wifi forget <ssid>` | Usuń zapisaną sieć |
| `omarchy network wifi on`, `off`, `toggle` | Moduł radiowy Wi-Fi |
| `omarchy network ethernet status` | Interfejsy przewodowe, prędkość łącza i IP |
| `omarchy network ethernet static`, `dhcp` | Stały lub automatyczny adres |

Dodaj `--json` do większości z nich, aby otrzymać dane wyjściowe, które może odczytać skrypt.

## DNS

Omarchy używa tego DNS, który Twoja sieć przekazuje przez DHCP. Możesz to nadpisać dla całej maszyny w _Setup > Network > DNS_, gdzie Cloudflare i Google są oddalone o jedno kliknięcie. Wybierz _Custom_, aby wpisać własne serwery.

Z terminala `omarchy dns` wypisuje bieżącego dostawcę, a `omarchy dns Cloudflare` ustawia go.

## Przypinanie pasma Wi-Fi

Jeśli Twój router umieszcza 2.4GHz, 5GHz i 6GHz pod tą samą nazwą sieci, Twój laptop będzie czasem uparcie trzymał się tego wolnego. `omarchy network band` pokazuje, na którym paśmie jesteś, a `omarchy network band 5` je przypina. Użyj `auto`, aby znów pozwolić mu wybierać.

Przypina to pasmo, a nie konkretny punkt dostępowy, więc nadal normalnie przełączasz się między APs.

## Jak szybkie to jest?

_Trigger > Speed Test > Network_ mierzy Twoją rzeczywistą prędkość wysyłania i pobierania za pomocą pary wskaźników. Z terminala jest to `omarchy network speedtest down` lub `up`. Mierzy względem własnej usługi Omarchy i liczy tylko własne transfery testowe, więc inne pobrania działające w tym samym czasie mogą spowolnić wynik, ale nie są do niego dodawane. (Obok tego w tym menu znajduje się test prędkości dysku, jeśli mierzysz wydajność drugiego wąskiego gardła.)

## Zmiana nazwy komputera

Nazwa Twojego komputera to to, co inne maszyny widzą w sieci i w Tailscale. Wybrałeś ją podczas konfiguracji i zmieniasz ją za pomocą _Setup > Network > Hostname_ w menu Omarchy lub `omarchy setup hostname workshop` w terminalu.

Nazwa może używać liter, cyfr i myślników, maksymalnie 63 znaki, i nie może zaczynać się ani kończyć myślnikiem.

## Zapora sieciowa

Zapora sieciowa jest domyślnie włączona i blokuje cały ruch przychodzący, z jednym wyjątkiem: port 53317, dzięki czemu udostępnianie plików przez LocalSend (zobacz [GUIs](20-guis.md)) działa od razu po instalacji.

SSH, służące do zdalnego logowania się do tej maszyny, jest wyłączone, dopóki nie włączysz go za pomocą _Setup > Security > SSH > Allow Logins_, co uruchamia usługę, otwiera port 22 z ograniczeniem liczby prób jako ochroną przed brute force i autoryzuje klucz. Docker też jest zabezpieczony, więc kontenery nie mogą przypadkowo wystawić się na świat. Zobacz [bezpieczeństwo](49-security.md#the-firewall), aby poznać całą historię.

## Tailscale

[Tailscale](https://tailscale.com/) to mesh VPN, który sprawia, że sięganie po wszystkie Twoje komputery i serwery przez internet jest proste i bezpieczne. Zainstaluj go za pomocą _Install > Service > Tailscale_.

Daje Ci to panel Tailscale na górnym pasku, który łączy i rozłącza Twój tailnet (nazwa, którą Tailscale określa Twoją prywatną sieć maszyn), przełącza konta i wybiera węzeł wyjściowy. Na tej liście pojawiają się zarówno Twoje własne maszyny, jak i regiony Mullvad.

Panel przegląda też Twoje maszyny i to tam znajduje się Taildrop, wysyłanie plików w Tailscale:

| Klawisz | Na wybranej maszynie |
| --- | --- |
| `s` | Wyślij jej pliki |
| `c` | Kopiuj jej IP |
| `n` | Kopiuj jej nazwę |
| `d` | Kopiuj jej pełną nazwę DNS |

Odpowiednikiem w terminalu jest `omarchy tailscale send <machine> [file...]`. Pliki wysłane do Ciebie lądują automatycznie w `~/Downloads`, a powiadomienie ogłaszające przybycie czeka, dopóki nie klikniesz, aby je otworzyć, lub go nie odrzucisz, więc plik, który pojawi się, gdy Cię nie ma, nadal tam jest, gdy wrócisz.

Zainstalowanie go dodaje też aplikację internetową konsoli administracyjnej Tailscale.

### Sięganie do innego tailnetu

Tailscale działa naraz tylko w jednym tailnet, więc sięganie po maszyny służbowe z domowego tailnetu oznacza przełączanie się tam i z powrotem. Most oszczędza Ci tego. Wybierz inne połączenie w panelu Tailscale i naciśnij `b` (lub jego przycisk mostu), zaloguj się do niego w przeglądarce, a jego maszyny będą odpowiadać przez ssh pod adresem `<machine>.<tailnet>.local`, podczas gdy Tailscale pozostaje tam, gdzie jest:

```
ssh server.example.com.local
```

Obejmuje to wszystko, co przechodzi przez ssh, jak git, rsync, scp i zdalne terminale. Zdalne repozytoria Git takie jak `https://server.example.com/app.git` też działają, na standardowym porcie. Jego strony internetowe otwierają się w Chromium, Chrome i Brave pod własnymi nazwami, jak `https://server.example.com` lub nazwa `ts.net` maszyny, po ponownym uruchomieniu przeglądarki po utworzeniu mostu, co Omarchy oferuje Ci zrobić za Ciebie. Gdy most nie działa, te strony łączą się bezpośrednio, więc nadal otwierają się, gdy sam Tailscale jest w tym tailnet. Most pojawia się w drugim tailnet jako osobna maszyna, nazwana tak jak ta, z `-bridge` na końcu, i uruchamia się ponownie przy każdym logowaniu, dopóki nie naciśniesz `b` jeszcze raz. To wylogowuje go, co pozostawia go na liście maszyn drugiego tailnetu jako offline, dopóki ktoś nie usunie go w konsoli administracyjnej. Jego maszyny pojawiają się też pod Machines w panelu, pod nazwą, pod którą sięga po nie ssh, a Taildrop działa z Twoimi własnymi urządzeniami tam w obie strony: wysyłaj im pliki z panelu, a to, co one wyślą do mostu, ląduje w `~/Downloads` jak wszystko inne. Odpowiednikiem w terminalu jest `omarchy tailscale bridge add|remove|list`.

## Inne VPN

Tailscale i NordVPN mają instalatory w _Install > Service_ (zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md)). W przypadku VPN, który Twój pracodawca lub dostawca przekazuje Ci jako plik konfiguracyjny, używasz NetworkManager bezpośrednio z terminala. Panel sieci nie wymienia połączeń VPN, więc włączanie i wyłączanie ich też odbywa się tam.

**WireGuard** nie potrzebuje niczego zainstalowanego. Z plikiem `.conf`, który otrzymałeś:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Połączenie jest nazwane tak jak plik. NetworkManager włącza automatyczne połączenie dla zaimportowanego tunelu. W przypadku połączenia, które chcesz uruchamiać ręcznie, uruchom `nmcli connection modify work connection.autoconnect no`. Zachowaj oryginalny plik konfiguracyjny jako prywatny, ponieważ zawiera Twój klucz prywatny.

**OpenVPN** potrzebuje najpierw wtyczki NetworkManager, która nie jest preinstalowana:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` prosi o nazwę użytkownika i hasło, jeśli VPN ich chce. `nmtui` też może włączać i wyłączać oba rodzaje, w _Activate a connection_.

## Gdy przestaje działać

Zanim uruchomisz ponownie komputer, spróbuj zrestartować sam sprawiający problemy element: _Update > Hardware > Wi-Fi_ w menu Omarchy. Zobacz [rozwiązywanie problemów](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Aby sprawdzić, czy sprzęt Wi-Fi i Bluetooth w ogóle działa, uruchom `omarchy rollcall`. Zobacz [czy cały mój sprzęt działa?](50-troubleshooting.md#is-all-my-hardware-working).
