# Aplikacje graficzne

To są aplikacje graficzne dostarczane z Omarchy, do rzeczy, których wolisz nie robić w terminalu. Większość uruchamia się z menu Omarchy (`Super + Space`, potem wpisz nazwę), a te, których będziesz używać codziennie, mają własny skrót klawiszowy. Przeglądarki mają [własny rozdział](18-browsers.md), podobnie jak [aplikacje webowe](19-web-apps.md) i [aplikacje terminalowe](29-tuis.md).

## Pliki i dyski

### Files

Files (Folio) to graficzny menedżer plików. `Super + Shift + F` go otwiera, a `Super + Shift + Alt + F` otwiera go w katalogu, w którym znajduje się twój terminal, co oszczędza mnóstwo klikania. `Ctrl + L` pozwala wpisać ścieżkę, a naciśnięcie `Space` na dowolnym pliku pokazuje jego podgląd w pełnym rozmiarze bez otwierania go.

![Files pokazujący folder Obrazy w kolumnach z podglądem i szczegółami wybranego obrazu](images/guis-folio.webp)

Podłącz pendrive USB lub kartę SD, a zostanie zamontowany automatycznie, więc po prostu pojawi się na pasku bocznym. Do bardziej zaawansowanych rzeczy — formatowania dysku, sprawdzania stanu SMART, tworzenia partycji — uruchom _Disks_ z menu Omarchy (`Super + Space`). SMART to raport o stanie dysku pochodzący z samego dysku.

Zaszyfrowany dysk prosi o hasło po podłączeniu. Aby jeden z nich odblokowywał się samodzielnie:

1. Dodaj do niego plik klucza poleceniem `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Znajdź UUID zaszyfrowanej partycji poleceniem `lsblk -dno UUID /dev/sdX1`.
3. Umieść plik klucza w `~/.config/omarchy/drive-keys/<UUID>`, z dostępem tylko dla ciebie (`chmod 600`).

Jeśli tego pliku klucza brakuje lub zostanie odrzucony, zostaniesz poproszony o hasło jak zwykle.

Dwukrotne kliknięcie działa według rozsądnych domyślnych ustawień: obrazy, filmy i muzyka otwierają się w Omaview, pliki PDF w Document Viewer, Markdown w Omawrite, a zwykły tekst w twoim edytorze, Plain, chyba że wybierzesz inny w _Setup > Defaults > Editor_.

#### Inne komputery, udziały sieciowe i telefony

Komputery w twojej sieci [Tailscale](36-networking.md#tailscale) pojawiają się same na pasku bocznym Files i otwierają się przez SFTP. To najłatwiejszy sposób, aby dostać się do własnych komputerów.

Udział Windows lub NAS wymaga najpierw jednego polecenia w terminalu. Omarchy dostarcza wszystko, co potrzebne do ich zamontowania, ale Files nie ma do tego przycisku:

```
gio mount smb://nas.local/photos
```

Poprosi o nazwę użytkownika i hasło, jeśli udział ich wymaga. Udział pojawia się następnie jako folder w `/run/user/$UID/gvfs/`, który możesz otworzyć w Files, naciskając `Ctrl + L` i wpisując tę ścieżkę, oraz przypiąć skrótem `Ctrl + P`, aby następnym razem był o jedno kliknięcie. NFS działa tak samo z `nfs://server/path`. `gio mount -u smb://nas.local/photos` go odłącza.

Telefon z Androidem działa tak samo przez kabel USB. Ustaw telefon na _Transfer plików_, gdy zapyta, do czego służy kabel, potem uruchom `gio mount -li`, aby zobaczyć jego adres (zaczyna się od `mtp://`), zamontuj go poleceniem `gio mount`, a jego pamięć pojawi się w tym samym folderze.

iPhone'y nie są obsługiwane przez kabel. Użyj zamiast tego [LocalSend](#localsend), który działa z dowolnym telefonem w tej samej sieci Wi-Fi i w ogóle nie potrzebuje kabla.

#### Otwieranie pliku w innej aplikacji

Aby otworzyć jeden plik w czymś innym niż domyślna aplikacja, kliknij go prawym przyciskiem myszy w Files (lub naciśnij `Alt + Enter`) i wybierz otwarcie go w innej aplikacji.

Twoja przeglądarka, terminal i edytor są wybierane w _Setup > Defaults_ w menu Omarchy, a każda aplikacja stosuje się do tego wyboru.

Dla każdego innego rodzaju pliku domyślną aplikację zmieniasz z terminala. Załóżmy, że chcesz, aby pliki PDF otwierały się w Chrome zamiast w Document Viewer:

1. Zapytaj, jakim rodzajem pliku jest: `xdg-mime query filetype ~/Documents/report.pdf` odpowiada `application/pdf`.
2. Znajdź nazwę aplikacji: `ls /usr/share/applications ~/.local/share/applications` wypisuje każdą aplikację jako plik `.desktop`, a plik Chrome to `google-chrome.desktop`.
3. Połącz obie informacje: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` pokazuje, co jest ustawione w tej chwili.

### Disktree

Gdy dysk się zapełnia, a ty nie masz pojęcia, co go zjada, uruchom [Disktree](https://github.com/tobi/disktree) z menu Omarchy (`Super + Space`). Pokazuje graficzną mapę drzewa twojego katalogu domowego. Większe bloki zajmują więcej miejsca; wchodź do katalogów klawiaturą lub myszą, zaznacz, co ma zniknąć, i przejrzyj swoje wybory przed usunięciem czegokolwiek. Uruchom `disktree --disk`, aby przeskanować cały dysk.

## Pisanie i biuro

### Plain

[Plain](https://github.com/omacom/plain) to własny, banalnie prosty edytor tekstu Omarchy do plików konfiguracyjnych, ze zwykłymi klawiszami takimi jak `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. To domyślny edytor w nowych instalacjach, więc to on otwiera pliki konfiguracyjne i tekstowe, chyba że wybierzesz inny w _Setup > Defaults > Editor_.

![Plain edytujący plik konfiguracyjny Lua z listą plików na pasku bocznym](images/guis-plain.webp)

Plain uruchamiasz skrótem `Super + Shift + N` lub jako _Text Editor_ przez menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) to własna, banalnie prosta aplikacja Omarchy do pisania w Markdown. Żadnych skarbców, żadnych wtyczek, tylko ty i słowa.

Omawrite uruchamiasz skrótem `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) to darmowa i wysoce rozszerzalna aplikacja do robienia notatek, która używa prostych plików Markdown do przechowywania danych.

Obsidian jest darmowy do wszystkich celów, w tym do użytku osobistego, komercyjnego i non-profit. Oferuje też [komercyjny dodatek do synchronizacji](https://obsidian.md/sync) z aplikacjami mobilnymi na iOS i Androida (zobacz [cennik](https://obsidian.md/pricing)).

Obsidian uruchamiasz skrótem `Super + Shift + O`. Aby podążał za twoim motywem Omarchy, wybierz motyw Omarchy w _Appearance > Themes_ wewnątrz aplikacji.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) to kompletny pakiet biurowy z edytorem tekstu, arkuszem kalkulacyjnym, prezentacjami, aplikacją do rysowania i nie tylko. Jest zgodny z plikami z Microsoft Office, więc to świetny sposób, aby móc otwierać te dokumenty Worda.

LibreOffice uruchamiasz przez menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) to własna aplikacja Omarchy do prezentacji. Twoja prezentacja to jeden plik Markdown z obrazami i filmami obok niego: pisz każdy slajd pod podglądem na żywo, przeciągaj slajdy w odpowiedniej kolejności, potem prezentuj na pełnym ekranie lub eksportuj do PDF i PowerPoint. Podchwytuje nawet twój motyw Omarchy.

![Hype edytujący slajd, z miniaturami slajdów po lewej i Markdownem slajdu pod podglądem](images/guis-hype.webp)

Hype uruchamiasz przez menu Omarchy (`Super + Space`). Naciśnij `?` wewnątrz niego, aby zobaczyć każdy skrót klawiszowy.

### Signed

[Signed](https://github.com/omacom/signed) to własny sposób Omarchy na podpisywanie plików PDF i ich wypełnianie. Umieść swój zapisany podpis, tekst i dzisiejszą datę w dowolnym miejscu na stronie, potem zapisz podpisaną kopię obok oryginału. Zobacz [Wypełnianie plików PDF](21-filling-out-pdfs.md), aby dowiedzieć się jak.

![Signed z umową najmu wypełnioną datami i podpisem](images/guis-signed.webp)

Signed uruchamiasz przez menu Omarchy (`Super + Space`) lub otwierasz nim PDF z menedżera plików.

## Obrazy, wideo i muzyka

### Omaview

[Omaview](https://github.com/omacom/omaview) to własna przeglądarka obrazów i odtwarzacz multimediów Omarchy: jedno okno dla twoich zdjęć, filmów i muzyki. Otwórz zdjęcie, a klawisze strzałek przechodzą przez resztę jego folderu, `N` i `P` robią to dla czegokolwiek, a `Ctrl + M` pokazuje cały folder jako siatkę. Pokazuje też zdjęcia HEIC, AVIF i JPEG XL oraz wraca do miejsca, w którym skończyłeś oglądać lub słuchać czegoś długiego.

![Omaview pokazujący folder ze zdjęciami jako siatkę miniatur](images/guis-omaview.webp)

Naciśnij `F`, aby włączyć pełny ekran, `E`, aby edytować obraz w Omasnap lub przyciąć film w Omacut, `Ctrl + P`, aby wydrukować obraz, i `Delete`, aby przenieść plik do Kosza (`Ctrl + Z` go przywraca). Naciśnij `?` wewnątrz niego, aby zobaczyć każdy skrót klawiszowy.

Omaview uruchamiasz jako _Media Viewer_ przez menu Omarchy (`Super + Space`) lub po prostu klikasz dwukrotnie obraz, film lub piosenkę w menedżerze plików.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) to własny przycinacz filmów Omarchy. Gdy potrzebujesz tylko odciąć początek i koniec klipu, przebija odpalanie pełnego edytora wideo.

Omacut uruchamiasz przez menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) to własny rejestrator kamery internetowej Omarchy. Wybierz kamerę i mikrofon raz, potem naciśnij `Space`, aby nagrywać, i ponownie, aby wstrzymać i wznowić to samo ujęcie. Zawsze nagrywa w najwyższej rozdzielczości twojej kamery, z miernikiem mikrofonu na żywo, abyś mógł sprawdzić poziomy przed rozpoczęciem.

Zatrzymaj ujęcie, a otworzy się od razu we wbudowanym edytorze. Kliknij dwukrotnie klip, aby go podzielić, przeciągnij uchwyty, aby przyciąć każdy fragment, i usuń części, których nie chcesz. Potem zapisz go jako MP4. Twoje oryginalne nagranie jest przechowywane, dopóki go nie odrzucisz, więc zawsze możesz wrócić i przyciąć je inaczej.

Monologue uruchamiasz przez menu Omarchy (`Super + Space`).

### Pinta

[Pinta](https://www.pinta-project.com/) to podstawowe narzędzie do edycji obrazów, świetne do przycinania, zmiany rozmiaru i innych podstawowych manipulacji. Tylko nie oczekuj alternatywy dla Photoshopa. Ale i tak ma Magic Wand i warstwy!

Pintę uruchamiasz przez menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) tworzy obrazy, klipy wideo i piosenki na twojej własnej maszynie przy użyciu [lokalnych modeli](32-ai.md#local-models) Omarchy. Opisz obraz i patrz, jak się pojawia, potem zmieniaj go, mówiąc, co powinno się zmienić.

![Fantasi pokazujący wygenerowany obraz z wcześniejszymi wynikami z boku](images/guis-fantasi.webp)

Fantasi uruchamiasz przez menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) odtwarza nieskończoną muzykę w wybranym przez ciebie gatunku, tworzoną na twojej własnej maszynie przez lokalny model muzyczny.

![Flowtunes odtwarzający utwór lo-fi z kształtem fali i kontrolkami odtwarzania](images/guis-flowtunes.webp)

Flowtunes uruchamiasz przez menu Omarchy (`Super + Space`).

## Udostępnianie i wiadomości

### LocalSend

[LocalSend](https://localsend.org/) pozwala wysyłać pliki do innych urządzeń w tej samej sieci, na których działa aplikacja, podobnie jak AirDrop od Apple. Jest jednak wieloplatformowy, więc możesz wysyłać pliki do i z Windows, macOS, Androida, iOS i oczywiście Linuksa.

Menu Share możesz otworzyć skrótem `Super + Ctrl + S` lub w _Trigger > Share_ w menu Omarchy. Daje ci cztery opcje:

- **Clipboard** wysyła wszystko, co skopiowałeś, jako plik tekstowy. Świetne, aby przenieść link lub fragment na telefon bez wysyłania sobie e-maila.
- **File** otwiera selektor plików, w którym możesz wybrać kilka naraz.
- **Folder** wysyła cały katalog.
- **Receive** otwiera właściwy LocalSend, aby inne urządzenie mogło wysłać coś do ciebie.

To samo działa z terminala poleceniami `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. Pomiń ścieżkę, a otrzymasz selektor.

Możesz też wysyłać prosto z menedżera plików: kliknij prawym przyciskiem myszy dowolny wybór w Files i udostępnij go przez LocalSend.

Zapora sieciowa Omarchy jest domyślnie zamknięta, z wyjątkiem portu LocalSend, więc działa to od razu po świeżej instalacji. Zobacz [bezpieczeństwo](49-security.md).

### Signal

[Signal](https://signal.org/) to pionier szyfrowanej komunikacji typu end-to-end i świetna opcja komunikacyjna dla każdego, kto wolałby nie korzystać z jednego z wielkich konglomeratów technologicznych.

Signal uruchamiasz skrótem `Super + Shift + G`. Nie jest częścią podstawowej instalacji, więc za pierwszym razem, gdy go użyjesz, Omarchy zaproponuje zainstalowanie go dla ciebie (jest też w _Install > Service_ w menu Omarchy).

## Narzędzia i gry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) to własny kalkulator Omarchy, który otwiera się w pływającym oknie.

Omacalc uruchamiasz skrótem `Super + Shift + Q` (lub klawiszem kalkulatora, jeśli twoja klawiatura taki ma).

### Aether

[Aether](https://github.com/bjarneo/aether) to aplikacja do tworzenia motywów, która potrafi wyodrębnić kolory z obrazu tła i zamienić je w kompletny, spójny motyw. To najłatwiejszy sposób, aby [stworzyć własny motyw](43-making-your-own-theme.md).

Aether uruchamiasz przez menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, w menu Omarchy (`Super + Space`), to miejsce, w którym mieszkają małe gry Omarchy. Każda to pojedyncza strona webowa, która podąża za twoim motywem:

![Program uruchamiający Game Vibes z wybraną pozycją Cards i kolejnymi grami po prawej](images/guis-game-vibes.webp)

- **Checkmate** to trójwymiarowa gra w szachy przeciwko znajomemu lub wbudowanemu przeciwnikowi.
- **Cards** to pasjans Klondike.
- **Death Wish** to platformówka precyzyjna co do piksela, składająca się z dziesięciu pokoi pełnych kolców i pił.
- **Neon Swarm** to zręcznościowa strzelanka.

Game Vibes otwiera się na pełnym ekranie: `Super + F` zamienia je w okno, a `Super + W` je zamyka.

| Klawisz | Funkcja |
| --- | --- |
| Strzałki i `Return` | Wybierz grę |
| `Esc` z ekranu tytułowego gry lub `Q`, gdy jest wstrzymana | Wróć do listy |
| `N` na liście | Rozpocznij nową grę ze swoim [agentem](32-ai.md) |
| `V` na grze | Otwórz ją z czatem agenta obok i kontynuuj pracę nad nią na żywo |

Gry, które tworzysz z agentem, też się tu pojawiają: wybierz _Make something cool > Game_ w panelu agentów i opisz jedną, lub nazwij grę już obecną w Game Vibes, aby kontynuować pracę nad nią. Agent kopiuje ją do `~/Games/vibes`, gdzie należy do ciebie i możesz ją zmieniać, i otwiera ją, gdy skończy. Możesz sam wykonać tę kopię poleceniem `omarchy games vibes copy <game>`.

Gra udostępniona przez kogoś innego instaluje się jak motyw: wybierz _Install > Gaming > Game Vibes_ i wklej jej adres git, lub uruchom `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ usuwa jedną z powrotem, a _Update > Game Vibes Games_ pobiera nowe wersje. Gry używają kopii three.js dostarczanej z Omarchy, więc działają bez połączenia.
