# Sieć

Aby połączyć się z Wi-Fi, kliknij ikonę sieci w [górnym pasku](09-the-top-bar.md) lub naciśnij `Super + Ctrl + N`. Ten panel skanuje sieci Wi-Fi, pokazuje siłę sygnału i łączy z nimi. Ethernet nie wymaga absolutnie nic: podłączasz i działa.

Jeśli wolisz pozostać w terminalu, `nmtui` daje ci te same opcje, a jest też grupa poleceń `omarchy network`, opisana [poniżej](#networking-from-the-terminal). Za tym wszystkim stoi NetworkManager, standardowa usługa sieciowa Linuksa.

## Logowanie do Wi-Fi w hotelach i na lotniskach

Hotele, lotniska i kawiarnie często pozwalają dołączyć do ich Wi-Fi, ale blokują internet, dopóki nie zalogujesz się lub nie zaakceptujesz ich warunków na stronie internetowej. Omarchy zauważa, gdy sieć tak robi.

1. Połącz się z siecią jak zwykle z panelu sieci (`Super + Ctrl + N`).
2. Sieć jest oznaczona jako _Sign-in required_, a panel pokazuje przycisk _Sign into network_. Kliknij go.
3. Strona logowania sieci otworzy się w małym pływającym oknie. Zaloguj się lub zaakceptuj warunki.
4. Okno zamknie się samo, gdy będziesz online.

Jeśli używasz węzła wyjściowego [Tailscale](#tailscale), Omarchy wstrzymuje go na czas logowania, ponieważ strony logowania nie da się otworzyć przez tunel, i włącza ten sam węzeł wyjściowy z powrotem, gdy będziesz online. Powiadomienie informuje cię o obu tych zdarzeniach.

Jeśli panel pokazuje zamiast tego _Limited internet access_, sieć nie ma do zaoferowania żadnej strony logowania. Jest połączona, ale internet za nią nie odpowiada.

## Udostępnianie Wi-Fi

Zamiast czytać na głos długie hasło, uruchom _Setup > Network > QR Code_ w menu Omarchy (`Super + Space`), gdy jesteś połączony z Wi-Fi. Spowoduje to wyświetlenie na ekranie kodu QR, który aparat dowolnego telefonu może zeskanować, aby dołączyć do sieci. To jedna z tych rzeczy, z których będziesz korzystać częściej, niż się spodziewasz, gdy już wiesz, że tam jest.

Jeśli faktycznie potrzebujesz samego hasła, wypisze je `omarchy network password <interface>`.

## Wi-Fi w pracy i na uczelni

W przypadku eduroam lub służbowego Wi-Fi postępuj zgodnie z instrukcjami konfiguracji dla Linuksa podanymi przez twoją instytucję. Użyj dostarczonego przez nią profilu połączenia albo skonfiguruj w NetworkManager wskazaną przez nią metodę uwierzytelniania, zaufany certyfikat i nazwę serwera.

Panel sieciowy Omarchy i jego polecenie Wi-Fi potrafią utworzyć profil PEAP/MSCHAPv2 na podstawie nazwy użytkownika i hasła. Oba pozostawiają ustawienia certyfikatu serwera puste, więc twój komputer nie może zweryfikować, czy sieć należy do twojej instytucji.

## Ukryte sieci

Sieci, która nie rozgłasza swojej nazwy, nie będzie na liście, więc dołączysz do niej po nazwie z terminala:

```
nmcli --ask device wifi connect "Basement" hidden yes
```

Jeśli pojawi się prośba, wpisz hasło Wi-Fi. NetworkManager zapisze połączenie na następny raz.

## Statyczne IP w sieci Ethernet

Ethernet otrzymuje swój adres automatycznie. Jeśli potrzebujesz stałego, na przykład dla serwera lub sieci bez DHCP, ustaw go z terminala:

```
omarchy network ethernet static 192.168.1.50/24 --gateway 192.168.1.1 --dns 1.1.1.1
```

`omarchy network ethernet dhcp` przywraca automatyczne adresowanie, a `omarchy network ethernet status` pokazuje prędkość łącza i bieżący adres. Jeśli ustawisz DNS za pomocą `--dns`, profil przewodowy zachowa to ustawienie. Aby przywrócić automatyczny DNS w całym systemie, wybierz _Setup > Network > DNS > DHCP_.

## Sieć z terminala

Wszystko, co robi panel sieciowy, ma swoje polecenie, z którego korzysta również twój agent:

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

Omarchy używa dowolnego DNS, który twoja sieć przekazuje przez DHCP. Możesz to nadpisać dla całej maszyny w _Setup > Network > DNS_, gdzie Cloudflare i Google są oddalone o jedno kliknięcie. Wybierz _Custom_, aby wpisać własne serwery.

Z terminala `omarchy dns` wypisuje bieżącego dostawcę, a `omarchy dns Cloudflare` ustawia go.

## Przypinanie pasma Wi-Fi

Jeśli twój router umieszcza 2.4GHz, 5GHz i 6GHz pod tą samą nazwą sieci, twój laptop będzie czasem uparcie trzymał się tego wolnego. `omarchy network band` pokazuje, na którym paśmie jesteś, a `omarchy network band 5` je przypina. Użyj `auto`, aby znów pozwolić mu wybierać.

Przypina to pasmo, a nie konkretny punkt dostępowy, więc nadal normalnie przełączasz się między APs.

## Jak szybkie to jest?

_Trigger > Speed Test > Network Speed Test_ mierzy twoją rzeczywistą prędkość wysyłania i pobierania za pomocą pary wskaźników. Z terminala jest to `omarchy network speedtest down` lub `up`. Pomiar odbywa się względem własnej usługi Omarchy i liczy tylko własne transfery testowe, więc inne pobrania działające w tym samym czasie mogą spowolnić wynik, ale nie są do niego doliczane. (Obok w tym menu znajduje się test prędkości dysku, jeśli testujesz drugie wąskie gardło.)

## Zmiana nazwy komputera

Nazwa twojego komputera to to, co inne maszyny widzą w sieci i w Tailscale. Wybrałeś ją podczas konfiguracji i zmienisz ją za pomocą _Setup > Network > Hostname_ w menu Omarchy lub `omarchy setup hostname workshop` w terminalu.

Nazwa może zawierać litery, cyfry i myślniki, mieć do 63 znaków i nie może zaczynać się ani kończyć myślnikiem.

## Zapora sieciowa

Zapora sieciowa jest domyślnie włączona i blokuje cały ruch przychodzący, z jednym wyjątkiem: port 53317, dzięki czemu udostępnianie plików przez LocalSend (zobacz [GUIs](20-guis.md)) działa od razu po instalacji.

SSH, służące do zdalnego logowania się na tej maszynie, jest wyłączone, dopóki nie włączysz go w _Setup > Security > SSHD_, co uruchamia usługę, otwiera port 22 z ograniczoną częstością prób w celu ochrony przed atakami siłowymi i autoryzuje klucz. Docker również jest zabezpieczony, więc kontenery nie mogą przypadkowo wystawić się na świat. Całą historię znajdziesz w [zabezpieczeniach](49-security.md#the-firewall).

## Tailscale

[Tailscale](https://tailscale.com/) to VPN typu mesh, który sprawia, że łączenie się ze wszystkimi twoimi komputerami i serwerami przez internet jest proste i bezpieczne. Zainstaluj go za pomocą _Install > Service > Tailscale_.

Daje ci to panel Tailscale w górnym pasku, który łączy i rozłącza twój tailnet (tak Tailscale nazywa twoją prywatną sieć maszyn), przełącza konta i wybiera węzeł wyjściowy. Na tej liście pojawiają się zarówno twoje własne maszyny, jak i regiony Mullvad.

Panel pozwala też przeglądać twoje maszyny i to tam znajduje się Taildrop, funkcja wysyłania plików Tailscale:

| Klawisz | Dla wybranej maszyny |
| --- | --- |
| `s` | Wyślij jej pliki |
| `c` | Kopiuj jej IP |
| `n` | Kopiuj jej nazwę |
| `d` | Kopiuj jej pełną nazwę DNS |

Odpowiednikiem w terminalu jest `omarchy tailscale send <machine> [file...]`. Pliki wysłane do ciebie trafiają automatycznie do `~/Downloads`, a powiadomienie o ich przybyciu czeka, aż klikniesz je, aby otworzyć, lub je odrzucisz, więc plik, który pojawi się, gdy cię nie ma, nadal tam będzie, gdy wrócisz.

Jego instalacja dodaje również aplikację internetową konsoli administracyjnej Tailscale.

## Inne sieci VPN

Tailscale i NordVPN mają instalatory w _Install > Service_ (zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md)). W przypadku VPN, który twój pracodawca lub dostawca przekazuje ci jako plik konfiguracyjny, używasz NetworkManager bezpośrednio z terminala. Panel sieciowy nie wyświetla połączeń VPN, więc ich włączanie i wyłączanie również odbywa się tam.

**WireGuard** nie wymaga niczego do zainstalowania. Mając otrzymany plik `.conf`:

```
nmcli connection import type wireguard file ~/Downloads/work.conf
nmcli connection up work
nmcli connection down work
```

Połączenie nosi nazwę pliku. NetworkManager włącza automatyczne łączenie się dla zaimportowanego tunelu. Dla połączenia, które chcesz uruchamiać ręcznie, uruchom `nmcli connection modify work connection.autoconnect no`. Zachowaj oryginalny plik konfiguracyjny jako prywatny, ponieważ zawiera twój klucz prywatny.

**OpenVPN** wymaga najpierw wtyczki NetworkManager, która nie jest preinstalowana:

```
omarchy pkg add networkmanager-openvpn
nmcli connection import type openvpn file ~/Downloads/work.ovpn
nmcli --ask connection up work
```

`--ask` prosi o nazwę użytkownika i hasło, jeśli VPN ich wymaga. `nmtui` również może włączać i wyłączać oba rodzaje w _Activate a connection_.

## Gdy przestaje działać

Zanim zrestartujesz komputer, spróbuj zrestartować sam sprawiający problemy element: _Update > Hardware > Wi-Fi_ w menu Omarchy. Zobacz [rozwiązywanie problemów](50-troubleshooting.md#wi-fi-bluetooth-audio-or-the-trackpad-just-stopped-working).

Aby sprawdzić, czy sprzęt Wi-Fi i Bluetooth w ogóle działa, uruchom `omarchy rollcall`. Zobacz [czy cały mój sprzęt działa?](50-troubleshooting.md#is-all-my-hardware-working).
