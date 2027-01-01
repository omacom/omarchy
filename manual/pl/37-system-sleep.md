# Zasilanie, uśpienie i hibernacja

Ten rozdział opisuje, jak Twoja maszyna oszczędza energię: profil zasilania, w którym pracuje, wstrzymanie (uśpienie, z sesją zachowaną w pamięci) oraz hibernację (sesja zapisana na dysku i maszyna wyłączona). Wstrzymanie jest domyślnie włączone. Hibernację konfiguruje się jednym poleceniem. Jeśli którekolwiek z nich źle działa na Twoim sprzęcie, możesz je wyłączyć.

### Profile zasilania

Profil zasilania to kompromis między wydajnością a czasem pracy na baterii. Na laptopie Omarchy zapamiętuje Twój profil osobno dla zasilania sieciowego i pracy na baterii oraz przełącza się między nimi, gdy podłączasz i odłączasz zasilanie. Domyślnie oznacza to profil wydajności na AC i profil zrównoważony na baterii.

Najszybciej zmienisz go w panelu zasilania na górnym pasku (`Super + Ctrl + P`), który pokazuje profile dostępne na Twojej maszynie. Jeśli Twój laptop ma klawisz wydajności, przełącza on między nimi cyklicznie. Na obsługiwanych laptopach ustawia też limit ładowania, z doładowaniem do 100% na czas podróży.

![Panel zasilania pokazujący poziom naładowania baterii, jej kondycję, dzień historii baterii oraz trzy profile zasilania](images/power-panel.webp)

Z terminala:

| Polecenie | Co robi |
| --- | --- |
| `omarchy powerprofiles list` | Pokazuje profile dostępne na Twojej maszynie |
| `omarchy powerprofiles set autodetect power-saver` | Ustawia profil dla stanu, w którym obecnie jesteś |
| `omarchy powerprofiles set battery power-saver` | Ustawia profil dla stanu według nazwy, bez odłączania czegokolwiek |

Cokolwiek wybierzesz, to właśnie otrzymasz z powrotem przy następnym wejściu w ten stan.

Na maszynie z bardzo małą ilością pamięci lub takiej, która powinna oddać wszystko, co ma, jednemu zadaniu, możesz uruchomić Omarchy w ogóle bez górnego paska, paneli i animacji. Zobacz [Tiny](50-troubleshooting.md#the-desktop-wont-start-or-the-machine-has-too-little-memory-for-it).

### Przełączanie wstrzymania

Wstrzymanie znajduje się w menu systemowym, w sekcji _System_ w menu Omarchy lub pod `Super + Esc`. Zamknięcie pokrywy laptopa na baterii również powoduje wstrzymanie (zobacz [monitory](34-monitors.md#extending-and-mirroring-laptop-displays), aby dowiedzieć się, co robi pokrywa przy podłączonym zasilaniu).

Jeśli wstrzymanie nie działa konsekwentnie na Twojej maszynie, uruchom `omarchy toggle suspend` w terminalu, aby ukryć tę opcję w menu systemowym. To samo polecenie przywraca ją.

### Przełączanie hibernacji

Hibernacja nie jest skonfigurowana, dopóki o to nie poprosisz:

1. Upewnij się, że masz miejsce na dysku. Hibernacja tworzy wolumin `/swap` na dysku rozruchowym o rozmiarze Twojej pamięci RAM, więc na maszynie z 32GB zawsze będziesz potrzebować na to ponad 32GB wolnego miejsca.
2. Uruchom `omarchy hibernation setup` w terminalu.
3. Znajdź opcję hibernacji w menu systemowym (_System_ lub `Super + Esc`) i sprawdź, czy działa konsekwentnie w Twoim systemie.

Jeśli nie działa, usuń ją ponownie poleceniem `omarchy hibernation remove`.

Hibernacja działa z obydwoma programami rozruchowymi (systemd-boot lub Limine), ale nie przy włączonym [Secure Boot](49-security.md#secure-boot) i nie jest dostępna na Macach z Apple Silicon.

### NVIDIA DGX Spark i inne maszyny GB10

Na maszynach NVIDIA GB10, takich jak DGX Spark i ASUS Ascent GX10, wstrzymanie i hibernacja są wyłączone, tak jak w systemie NVIDIA DGX OS, ponieważ nie wykazano jeszcze, że uśpienie działa na tym sprzęcie. Przełącznik wstrzymania i konfiguracja hibernacji tam nie mają zastosowania.

Aby mimo to ponownie włączyć uśpienie, usuń `/etc/systemd/sleep.conf.d/omarchy-sleep-disabled.conf` poleceniem `sudo rm`. Wstrzymanie wróci wtedy do menu, a hibernację będzie można skonfigurować tak jak na innych maszynach. Uruchomienie `sudo omarchy apply hardware --install-user "$USER"` przywraca ten plik.
