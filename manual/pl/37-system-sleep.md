# Zasilanie, uśpienie i hibernacja

Ten rozdział opisuje, jak twój komputer oszczędza energię: profil zasilania, w którym pracuje, wstrzymywanie (uśpienie, przy którym twoja sesja pozostaje w pamięci) oraz hibernację (twoja sesja zapisywana na dysku, a komputer wyłączany). Wstrzymywanie jest włączone domyślnie. Hibernację można skonfigurować jednym poleceniem. Jeśli któreś z nich źle działa na twoim sprzęcie, możesz je wyłączyć.

### Profile zasilania

Profil zasilania to kompromis między wydajnością a czasem pracy na baterii. Na laptopie Omarchy zapamiętuje twój profil osobno dla pracy podłączonej do zasilania i pracy na baterii oraz przełącza się między nimi, gdy podłączasz i odłączasz zasilanie. Po wyjęciu z pudełka oznacza to wydajność na zasilaniu sieciowym i tryb zrównoważony na baterii.

Najszybszym sposobem zmiany jest panel zasilania na górnym pasku (`Super + Ctrl + P`), który wyświetla listę profili oferowanych przez twój komputer. Na obsługiwanych laptopach ustawia także limit ładowania, z doładowaniem do 100% na czas, gdy podróżujesz.

![Panel zasilania pokazujący poziom naładowania baterii, jej kondycję, dzień historii baterii oraz trzy profile zasilania](images/power-panel.webp)

Z terminala:

| Polecenie | Co robi |
| --- | --- |
| `omarchy powerprofiles list` | Pokazuje profile oferowane przez twój komputer |
| `omarchy powerprofiles set autodetect power-saver` | Ustawia profil dla stanu, w którym obecnie się znajdujesz |
| `omarchy powerprofiles set battery power-saver` | Ustawia profil dla stanu według nazwy, bez odłączania czegokolwiek |

Cokolwiek wybierzesz, to właśnie otrzymasz z powrotem, gdy następnym razem znajdziesz się w tym stanie.

Na komputerze z bardzo małą ilością pamięci lub takim, który powinien oddać wszystko, co ma, jednemu zadaniu, możesz uruchomić Omarchy całkowicie bez górnego paska, paneli i animacji. Zobacz [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Przełączanie wstrzymywania

Wstrzymywanie znajduje się w menu systemowym, w sekcji _System_ w menu Omarchy lub pod `Super + Esc`. Zamknięcie pokrywy laptopa podczas pracy na baterii również powoduje wstrzymanie (zobacz [monitory](34-monitors.md#extending-and-mirroring-laptop-displays), aby dowiedzieć się, co robi pokrywa, gdy jesteś podłączony do zasilania).

Jeśli wstrzymywanie nie działa konsekwentnie na twoim komputerze, uruchom `omarchy toggle suspend` w terminalu, aby ukryć tę opcję w menu systemowym. To samo polecenie przywraca ją z powrotem.

### Przełączanie hibernacji

Hibernacja nie jest skonfigurowana, dopóki o to nie poprosisz:

1. Upewnij się, że masz miejsce na dysku. Hibernacja tworzy wolumin `/swap` na twoim dysku rozruchowym o rozmiarze twojej pamięci RAM, więc na komputerze z 32GB zawsze będziesz potrzebować na to ponad 32GB wolnego miejsca.
2. Uruchom `omarchy hibernation setup` w terminalu.
3. Odszukaj opcję hibernacji w menu systemowym (_System_ lub `Super + Esc`) i sprawdź, czy działa konsekwentnie w twoim systemie.

Jeśli nie działa, usuń ją ponownie za pomocą `omarchy hibernation remove`.

Hibernacja działa z każdym z obu programów rozruchowych (systemd-boot lub Limine), ale nie, gdy włączona jest funkcja [Secure Boot](49-security.md#secure-boot), i nie jest dostępna na komputerach Mac z Apple Silicon.

### NVIDIA DGX Spark i inne komputery GB10

Na komputerach NVIDIA GB10, takich jak DGX Spark i ASUS Ascent GX10, wstrzymywanie i hibernacja są wyłączone, tak jak w systemie NVIDIA DGX OS, ponieważ nie wykazano jeszcze, aby uśpienie działało na tym sprzęcie. Przełącznik wstrzymywania i konfiguracja hibernacji tam nie mają zastosowania.

Aby mimo to ponownie włączyć uśpienie, usuń `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` za pomocą `sudo rm`. Wstrzymywanie powróci wtedy do menu, a hibernację można skonfigurować tak jak na innych komputerach. Uruchomienie `sudo omarchy apply hardware --install-user "$USER"` przywraca ten plik.
