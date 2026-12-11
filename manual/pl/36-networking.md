# Sieć

Aby połączyć się z Wi-Fi, kliknij ikonę sieci na [górnym pasku](09-the-top-bar.md) lub naciśnij `Super + Ctrl + N`. Ten panel skanuje sieci Wi-Fi, pokazuje siłę sygnału i łączy z siecią. Ethernet nie potrzebuje absolutnie niczego: podłączasz kabel i działa.

Jeśli wolisz zostać w terminalu, `nmtui` daje Ci te same opcje sterowania, a do tego jest jeszcze grupa poleceń `omarchy network`, opisana [poniżej](#networking-from-the-terminal). Za tym wszystkim stoi NetworkManager, standardowa usługa sieciowa Linuksa.

## Logowanie do Wi-Fi w hotelu i na lotnisku

Hotele, lotniska i kawiarnie często pozwalają dołączyć do ich Wi-Fi, ale blokują internet, dopóki nie zalogujesz się lub nie zaakceptujesz ich warunków na stronie internetowej. Omarchy zauważa, gdy sieć tak robi.

1. Połącz się z siecią jak zwykle z panelu sieci (`Super + Ctrl + N`).
2. Sieć jest oznaczona jako _Wymagane logowanie_, a panel pokazuje przycisk _Zaloguj się do sieci_. Kliknij go.
3. Strona logowania sieci otworzy się w małym pływającym oknie. Zaloguj się lub zaakceptuj warunki.
4. Okno zamknie się samo, gdy tylko będziesz online.

Jeśli używasz węzła wyjściowego [Tailscale](#tailscale), Omarchy wstrzymuje go na czas logowania, ponieważ strony logowania nie da się osiągnąć przez tunel, i włącza ten sam węzeł wyjściowy z powrotem, gdy tylko będziesz online. Powiadomienie informuje Cię, gdy robi jedno i drugie.

Jeśli panel mówi zamiast tego _Ograniczony dostęp do internetu_, sieć nie ma do zaoferowania żadnej strony logowania. Jest połączona, ale internet za nią nie odpowiada.

## Udostępnianie swojego Wi-Fi

Zamiast czytać na głos długie hasło, uruchom _Konfiguracja > Sieć > Kod QR_ w menu Omarchy (`Super + Space`), gdy jesteś połączony z Wi-Fi. To umieści na ekranie kod QR, który może zeskanować aparat dowolnego telefonu, aby dołączyć do sieci. To jedna z tych rzeczy, których będziesz używać częściej, niż się spodziewasz, gdy już wiesz, że tam jest.

Jeśli naprawdę potrzebujesz samego hasła, wypisze je `omarchy network password <interface>`.

## Wi-Fi w pracy i na uczelni

W przypadku eduroam lub Wi-Fi w pracy postępuj zgodnie z instrukcjami konfiguracji dla Linuksa od swojej instytucji. Użyj dostarczonego przez nią profilu połączenia lub skonfiguruj w NetworkManager wskazaną przez nią metodę uwierzytelniania, zaufany certyfikat i nazwę serwera.

Panel sieci Omarchy i jego polecenie Wi-Fi mogą utworzyć profil PEAP/MSCHAPv2 na podstawie nazwy użytkownika i frazy hasła. Oba pozostawiają ustawienia certyfikatu serwera puste, więc Twój komputer nie może zweryfikować, czy sieć należy do Twojej instytucji.

## Ukryte sieci

Sieć, która nie rozgłasza swojej nazwy, nie pojawi się na liście, więc dołączasz do niej po nazwie z terminala:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jeśli pojawi się monit, wprowadź hasło Wi-Fi. NetworkManager zapisze połączenie na następny raz.

## Statyczny adres IP w sieci Ethernet

Ethernet otrzymuje swój adres automatycznie. Jeśli potrzebujesz stałego adresu, na przykład dla serwera lub sieci bez DHCP, ustaw go z terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` przywraca automatyczne adresowanie, a `omarchy network ethernet status` pokazuje prędkość łącza i bieżący adres. Jeśli ustawisz DNS za pomocą `--dns`, profil przewodowy zachowa to ustawienie. Aby przywrócić automatyczny DNS w całym systemie, wybierz _Konfiguracja > Sieć > DNS > DHCP_.

## Sieć z terminala

Wszystko, co robi panel sieci, ma swoje polecenie, z którego korzysta też Twój agent:

| Polecenie | Co robi |
| --- | --- |
| `omarchy network wifi status` | Radio, połączenie, sygnał, pasmo i IP |
| `omarchy network wifi list --rescan` | Pobliskie sieci (`--known` dla zapisanych) |
| `omarchy network wifi connect <ssid>` | Dołącz do sieci |
| `omarchy network wifi disconnect` | Opuść bieżącą sieć |
| `omarchy network wifi forget <ssid>` | Usuń zapisaną sieć |
| `omarchy network wifi on`, `off`, `toggle` | Radio Wi-Fi |
| `omarchy network ethernet status` | Interfejsy przewodowe, prędkość łącza i IP |
| `omarchy network ethernet static`, `dhcp` | Stały lub automatyczny adres |

Dodaj `--json` do większości z nich, aby otrzymać dane wyjściowe, które może odczytać skrypt.

## DNS

Omarchy używa dowolnego DNS, który Twoja sieć przekazuje przez DHCP. Możesz to nadpisać dla całej maszyny w _Konfiguracja > Sieć > DNS_, gdzie Cloudflare i Google są oddalone o jedno kliknięcie. Wybierz _Własny_, aby wpisać własne serwery.

Z terminala `omarchy dns` wypisuje bieżącego dostawcę, a `omarchy dns Cloudflare` ustawia dostawcę.

## Przypinanie pasma Wi-Fi

Jeśli Twój router umieszcza 2.4GHz, 5GHz i 6GHz pod tą samą nazwą sieci, Twój laptop będzie czasem kurczowo trzymać się tego wolnego pasma. `omarchy network band` pokazuje, na którym paśmie jesteś, a `omarchy network band 5` je przypina. Użyj `auto`, aby pozwolić mu wybierać ponownie.

Przypina to pasmo, a nie konkretny punkt dostępu, więc nadal normalnie przełączasz się pomiędzy AP.

## Jak szybkie jest połączenie?

_Wyzwalacz > Test prędkości > Test prędkości sieci_ mierzy Twoją rzeczywistą prędkość pobierania i wysyłania za pomocą pary wskaźników. Z terminala jest to `omarchy network speedtest down` lub `up`. Mierzy względem własnej usługi Omarchy i liczy tylko własne transfery testowe, więc inne pobrania działające w tym samym czasie mogą spowolnić wynik, ale nie są do niego doliczane. (Obok w tym menu znajduje się test prędkości dysku, jeśli testujesz drugie wąskie gardło.)

## Zmiana nazwy komputera

Nazwa Twojego komputera to to, co inne maszyny widzą w sieci i w Tailscale. Wybrałeś ją podczas konfiguracji i zmieniasz ją w _Konfiguracja > Sieć > Nazwa hosta_ w menu Omarchy lub za pomocą `omarchy setup hostname workshop` w terminalu.

Nazwa może używać liter, cyfr i myślników, maksymalnie 63 znaki, i nie może zaczynać się ani kończyć myślnikiem.

## Zapora sieciowa

Zapora sieciowa jest domyślnie włączona i blokuje cały ruch przychodzący, z jednym wyjątkiem: port 53317, dzięki czemu udostępnianie plików przez LocalSend (zobacz [GUI](20-guis.md)) działa od razu po instalacji.

SSH, służące do zdalnego logowania się na tę maszynę, jest wyłączone, dopóki nie włączysz go w _Konfiguracja > Bezpieczeństwo > SSH > Zezwól na logowanie przez SSH_, co uruchamia usługę, otwiera port 22 z ograniczeniem szybkości przeciwko atakom brute force i autoryzuje klucz. Docker też jest zabezpieczony, więc kontenery nie mogą przypadkowo wystawić się na świat. Zobacz [bezpieczeństwo](49-security.md#the-firewall) po pełny obraz sytuacji.

## Tailscale

[Tailscale](https://tailscale.com/) to siatkowa sieć VPN, która sprawia, że docieranie do wszystkich Twoich komputerów i serwerów przez internet jest proste i bezpieczne. Zainstaluj ją w _Instalacja > Usługa > Tailscale_.

Daje Ci to panel Tailscale na górnym pasku, który łączy i rozłącza Twój tailnet (tak Tailscale nazywa Twoją prywatną sieć maszyn), przełącza konta i wybiera węzeł wyjściowy. Na tej liście pojawiają się zarówno Twoje własne maszyny, jak i regiony Mullvad.

Panel przegląda też Twoje maszyny i to tam mieszka Taildrop, wysyłanie plików w Tailscale:

| Klawisz | Na wybranej maszynie |
| --- | --- |
| `s` | Wyślij jej pliki |
| `c` | Kopiuj jej IP |
| `n` | Kopiuj jej nazwę |
| `d` | Kopiuj jej pełną nazwę DNS |

Terminalowy odpowiednik to `omarchy tailscale send <machine> [file...]`. Pliki wysłane do Ciebie lądują automatycznie w `~/Downloads`, a powiadomienie ogłaszające przybycie czeka, aż klikniesz, aby je otworzyć, lub je odrzucisz, więc plik, który pojawi się, gdy Cię nie ma, nadal tam będzie, gdy wrócisz.

Instalacja dodaje też aplikację internetową konsoli administracyjnej Tailscale.

## Inne sieci VPN

Tailscale i NordVPN mają instalatory w _Instalacja > Usługa_ (zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md)). W przypadku sieci VPN, którą pracodawca lub dostawca przekazuje Ci jako plik konfiguracyjny, używasz NetworkManager bezpośrednio z terminala. Panel sieci nie wyświetla połączeń VPN, więc włączanie i wyłączanie ich również odbywa się tam.

**WireGuard** nie potrzebuje niczego zainstalowanego. Mając otrzymany plik `.conf`:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Połączenie jest nazwane tak jak plik. NetworkManager włącza automatyczne łączenie dla zaimportowanego tunelu. Dla połączenia, które chcesz uruchamiać ręcznie, uruchom `nmcli connection modify work connection.autoconnect no`. Zachowaj oryginalny plik konfiguracyjny jako prywatny, ponieważ zawiera Twój klucz prywatny.

**OpenVPN** potrzebuje najpierw wtyczki NetworkManager, która nie jest preinstalowana:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` pyta o nazwę użytkownika i hasło, jeśli VPN ich wymaga. `nmtui` też może włączać i wyłączać oba rodzaje w _Aktywuj połączenie_.

## Gdy przestaje działać

Zanim uruchomisz komputer ponownie, spróbuj zrestartować sam sprawiający problemy element: _Aktualizacja > Sprzęt > Wi-Fi_ w menu Omarchy. Zobacz [rozwiązywanie problemów](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Aby sprawdzić, czy sprzęt Wi-Fi i Bluetooth w ogóle działa, uruchom `omarchy rollcall`. Zobacz [czy cały mój sprzęt działa?](50-troubleshooting.md#is-all-my-hardware-working).
