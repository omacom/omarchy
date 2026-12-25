# Aplikacje graficzne

To są aplikacje graficzne, które otrzymujesz wraz z Omarchy, do rzeczy, których wolisz nie robić w terminalu. Większość uruchamia się z menu Omarchy (`Super + Space`, a potem wpisz nazwę), a te, których będziesz używać codziennie, mają własny skrót klawiszowy. Przeglądarki mają [własny rozdział](18-browsers.md), tak samo jak [aplikacje webowe](19-web-apps.md) i [aplikacje terminalowe](29-tuis.md).

## Pliki i dyski

### Files

Files (Folio) to graficzny menedżer plików. `Super + Shift + F` go otwiera, a `Super + Shift + Alt + F` otwiera go w katalogu, w którym aktualnie znajduje się twój terminal, co oszczędza sporo klikania. `Ctrl + L` pozwala wpisać ścieżkę, a naciśnięcie `Space` na dowolnym pliku pokazuje jego podgląd w pełnym rozmiarze bez otwierania go.

![Files z folderem Pictures w widoku kolumn, z podglądem i szczegółami zaznaczonego obrazu](images/guis-folio.webp)

Podłącz pendrive USB lub kartę SD, a zostanie zamontowana automatycznie, więc po prostu pojawi się na pasku bocznym. Do bardziej zaawansowanych zadań — formatowania dysku, sprawdzania stanu SMART, tworzenia partycji — uruchom _Disks_ z menu Omarchy (`Super + Space`). SMART to raport o stanie dysku pochodzący z samego dysku.

Zaszyfrowany dysk prosi o hasło po podłączeniu. Aby jeden z nich odblokowywał się sam:

1. Dodaj do niego plik klucza poleceniem `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Znajdź UUID zaszyfrowanej partycji poleceniem `lsblk -dno UUID /dev/sdX1`.
3. Umieść plik klucza w `~/.config/omarchy/drive-keys/<UUID>`, z dostępem wyłącznie dla ciebie (`chmod 600`).

Jeśli tego pliku klucza brakuje lub zostanie odrzucony, zostaniesz poproszony o hasło jak zwykle.

Dwukrotne kliknięcie działa według rozsądnych domyślnych ustawień: obrazy, filmy i muzyka otwierają się w Omaview, pliki PDF w Document Viewer, Markdown w Omawrite, a zwykły tekst w twoim edytorze, Plain, chyba że wybierzesz inny w _Setup > Defaults > Editor_.

#### Inne komputery, udziały sieciowe i telefony

Komputery w twojej sieci [Tailscale](36-networking.md#tailscale) same pojawiają się na pasku bocznym Files i otwierają się przez SFTP. To najłatwiejszy sposób, aby dostać się do własnych komputerów.

Udział Windows lub NAS wymaga najpierw jednego polecenia w terminalu. Omarchy zawiera wszystko, co potrzebne do ich zamontowania, ale Files nie ma do tego przycisku:

```
gio mount smb://nas.local/photos
```

Jeśli udział tego wymaga, zapyta o nazwę użytkownika i hasło. Udział pojawi się potem jako folder w `/run/user/$UID/gvfs/`, który możesz otworzyć w Files, naciskając `Ctrl + L` i wpisując tę ścieżkę, oraz przypiąć skrótem `Ctrl + P`, aby następnym razem było to jedno kliknięcie. NFS działa tak samo z `nfs://server/path`. `gio mount -u smb://nas.local/photos` go odłącza.

Telefon z Androidem działa tak samo przez kabel USB. Ustaw telefon w tryb _Przesyłanie plików_, gdy zapyta, do czego służy kabel, a potem uruchom `gio mount -li`, aby zobaczyć jego adres (zaczyna się od `mtp://`), zamontuj go poleceniem `gio mount`, a jego pamięć pojawi się w tym samym folderze.

iPhone'y nie są obsługiwane przez kabel. Zamiast tego użyj [LocalSend](#localsend), który działa z dowolnym telefonem w tej samej sieci Wi-Fi i w ogóle nie potrzebuje kabla.

#### Otwieranie pliku w innej aplikacji

Aby otworzyć jeden plik w czymś innym niż aplikacja domyślna, kliknij go prawym przyciskiem myszy w Files (lub naciśnij `Alt + Enter`) i wybierz otwarcie go w innej aplikacji.

Przeglądarkę, terminal i edytor wybierasz w _Setup > Defaults_ w menu Omarchy, a każda aplikacja stosuje się do tego wyboru.

W przypadku każdego innego rodzaju pliku domyślną aplikację zmieniasz z terminala. Załóżmy, że chcesz, aby pliki PDF otwierały się w Chrome zamiast w Document Viewer:

1. Zapytaj, jakiego rodzaju to plik: `xdg-mime query filetype ~/Documents/report.pdf` odpowiada `application/pdf`.
2. Znajdź nazwę aplikacji: `ls /usr/share/applications ~/.local/share/applications` wypisuje każdą aplikację jako plik `.desktop`, a plik Chrome to `google-chrome.desktop`.
3. Połącz obie informacje: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` pokazuje, co jest ustawione w tej chwili.

### Disktree

Gdy dysk się zapełnia, a ty nie masz pojęcia, co go pożera, uruchom [Disktree](https://github.com/tobi/disktree) z menu Omarchy (`Super + Space`). Pokazuje graficzną mapę drzewa twojego katalogu domowego. Większe bloki zajmują więcej miejsca; poruszaj się po katalogach klawiaturą lub myszą, zaznacz to, co ma zniknąć, i przejrzyj swoje wybory przed usunięciem czegokolwiek. Uruchom `disktree --disk`, aby przeskanować cały dysk.

## Pisanie i biuro

### Plain

[Plain](https://github.com/omacom/plain) to własny, banalnie prosty edytor tekstu Omarchy do plików konfiguracyjnych, ze zwykłymi skrótami, takimi jak `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. To domyślny edytor w nowych instalacjach, więc to on otwiera pliki konfiguracyjne i tekstowe, chyba że wybierzesz inny w _Setup > Defaults > Editor_.

![Plain podczas edycji pliku konfiguracyjnego Lua z listą plików na pasku bocznym](images/guis-plain.webp)

Plain uruchamiasz skrótem `Super + Shift + N` albo jako _Text Editor_ przez menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) to własna, banalnie prosta aplikacja Omarchy do pisania w Markdown. Żadnych skarbców, żadnych wtyczek, tylko ty i słowa.

Omawrite uruchamiasz skrótem `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) to darmowa i wysoce rozszerzalna aplikacja do robienia notatek, która do przechowywania używa prostych plików Markdown.

Obsidian jest darmowy do wszystkich celów, w tym do użytku osobistego, komercyjnego i non-profit. Oferuje też [komercyjny dodatek do synchronizacji](https://obsidian.md/sync) z aplikacjami mobilnymi na iOS i Androida (zobacz [cennik](https://obsidian.md/pricing)).

Obsidian uruchamiasz skrótem `Super + Shift + O`. Aby podążał za twoim motywem Omarchy, wybierz motyw Omarchy w _Appearance > Themes_ wewnątrz aplikacji.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) to kompletny pakiet biurowy z edytorem tekstu, arkuszem kalkulacyjnym, prezentacjami, aplikacją do rysowania i nie tylko. Jest zgodny z plikami z Microsoft Office, więc to świetny sposób, aby móc otwierać te dokumenty Word.

LibreOffice uruchamiasz przez menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) to własna aplikacja Omarchy do prezentacji. Twoja prezentacja to jeden plik Markdown, a obok niego znajdują się jej obrazy i filmy: napisz każdy slajd pod podglądem na żywo, przeciągnij slajdy w odpowiedniej kolejności, a potem prezentuj na pełnym ekranie albo eksportuj do PDF i PowerPoint. Przejęła nawet twój motyw Omarchy.

![Hype podczas edycji slajdu, z miniaturami slajdów po lewej i Markdownem slajdu pod podglądem](images/guis-hype.webp)

Hype uruchamiasz przez menu Omarchy (`Super + Space`). Naciśnij `?` wewnątrz aplikacji, aby zobaczyć każdy skrót klawiszowy.

### Signed

[Signed](https://github.com/omacom/signed) to własny sposób Omarchy na podpisywanie plików PDF i ich wypełnianie. Umieść zapisany podpis, tekst i dzisiejszą datę w dowolnym miejscu na stronie, a potem zapisz podpisaną kopię obok oryginału. Zobacz [Wypełnianie plików PDF](21-filling-out-pdfs.md), aby dowiedzieć się, jak to zrobić.

![Signed z umową najmu wypełnioną datami i podpisem](images/guis-signed.webp)

Signed uruchamiasz przez menu Omarchy (`Super + Space`) albo otwierasz w nim plik PDF z menedżera plików.

## Obrazy, wideo i muzyka

### Omaview

[Omaview](https://github.com/omacom/omaview) to własna przeglądarka obrazów i odtwarzacz multimediów Omarchy: jedno okno dla twoich zdjęć, filmów i muzyki. Otwórz zdjęcie, a klawisze strzałek przechodzą przez resztę jego folderu, `N` i `P` robią to dla wszystkiego, a `Ctrl + M` pokazuje cały folder jako siatkę. Pokazuje też zdjęcia HEIC, AVIF i JPEG XL oraz wznawia odtwarzanie wszystkiego, co długie, w miejscu, w którym skończyłeś.

![Omaview pokazująca folder obrazów jako siatkę miniatur](images/guis-omaview.webp)

Naciśnij `F`, aby włączyć pełny ekran, `E`, aby edytować obraz w Omasnap albo przyciąć film w Omacut, `Ctrl + P`, aby wydrukować obraz, oraz `Delete`, aby przenieść plik do Trash (`Ctrl + Z` go przywraca). Naciśnij `?` wewnątrz aplikacji, aby zobaczyć każdy skrót klawiszowy.

Omaview uruchamiasz jako _Media Viewer_ przez menu Omarchy (`Super + Space`) albo po prostu klikasz dwukrotnie obraz, film lub piosenkę w menedżerze plików.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) to własny trymer wideo Omarchy. Gdy potrzebujesz tylko odciąć początek i koniec klipu, przebija uruchamianie pełnego edytora wideo.

Omacut uruchamiasz przez menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) to własna aplikacja Omarchy do nagrywania kamerą internetową. Wybierz kamerę i mikrofon raz, a potem naciśnij `Space`, aby nagrywać, i ponownie, aby wstrzymać i wznowić to samo ujęcie. Zawsze nagrywa w najwyższej rozdzielczości twojej kamery, z miernikiem mikrofonu na żywo, abyś mógł sprawdzić poziomy przed rozpoczęciem.

Zatrzymaj ujęcie, a otworzy się od razu we wbudowanym edytorze. Kliknij dwukrotnie klip, aby go podzielić, przeciągnij uchwyty, aby przyciąć każdy fragment, i usuń części, których nie chcesz. Następnie zapisz go jako MP4. Twoje oryginalne nagranie jest zachowywane, dopóki go nie odrzucisz, więc zawsze możesz wrócić i pociąć je inaczej.

Monologue uruchamiasz przez menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) tworzy obrazy, klipy wideo i piosenki na twojej własnej maszynie przy użyciu [lokalnych modeli](32-ai.md#local-models) Omarchy. Opisz obraz i patrz, jak się pojawia, a potem zmieniaj go, mówiąc, co powinno się zmienić.

![Fantasi pokazująca wygenerowany obraz z wcześniejszymi wynikami z boku](images/guis-fantasi.webp)

Fantasi uruchamiasz przez menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) odtwarza niekończącą się muzykę w wybranym przez ciebie gatunku, tworzoną na twojej własnej maszynie przez lokalny model muzyczny.

![Flowtunes odtwarzająca utwór lo-fi z wizualizacją fali i kontrolkami odtwarzania](images/guis-flowtunes.webp)

Flowtunes uruchamiasz przez menu Omarchy (`Super + Space`).

## Udostępnianie i wiadomości

### LocalSend

[LocalSend](https://localsend.org/) pozwala wysyłać pliki na inne urządzenia w tej samej sieci, na których działa aplikacja, podobnie jak AirDrop od Apple. Jest jednak wieloplatformowy, więc możesz wysyłać pliki do i z Windows, macOS, Androida, iOS i oczywiście Linuksa.

Menu Share możesz otworzyć skrótem `Super + Ctrl + S` albo w _Trigger > Share_ w menu Omarchy. Daje ci cztery opcje:

- **Clipboard** wysyła wszystko, co skopiowałeś, jako plik tekstowy. Świetne, aby przenieść link lub fragment na telefon bez wysyłania sobie e-maila.
- **File** otwiera wybór plików, w którym możesz zaznaczyć kilka naraz.
- **Folder** wysyła cały katalog.
- **Receive** otwiera właściwy LocalSend, aby inne urządzenie mogło wysłać coś do ciebie.

To samo działa z terminala poleceniami `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. Pomiń ścieżkę, a otrzymasz okno wyboru.

Możesz też wysyłać prosto z menedżera plików: kliknij prawym przyciskiem myszy dowolny wybór w Files i udostępnij go przez LocalSend.

Zapora sieciowa Omarchy jest domyślnie zamknięta, z wyjątkiem portu LocalSend, więc działa to od razu po świeżej instalacji. Zobacz [bezpieczeństwo](49-security.md).

### Signal

[Signal](https://signal.org/) to pionier wiadomości szyfrowanych end-to-end i świetna opcja komunikacyjna dla każdego, kto wolałby nie korzystać z jednego z wielkich konglomeratów technologicznych.

Signal uruchamiasz skrótem `Super + Shift + G`. Nie jest częścią instalacji podstawowej, więc gdy naciśniesz go po raz pierwszy, Omarchy zaproponuje zainstalowanie go (jest też w _Install > Service_ w menu Omarchy).

## Narzędzia i gry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) to własny kalkulator Omarchy, który otwiera się w pływającym oknie.

Omacalc uruchamiasz skrótem `Super + Shift + Q` (albo klawiszem kalkulatora, jeśli twoja klawiatura taki ma).

### Aether

[Aether](https://github.com/bjarneo/aether) to aplikacja do tworzenia motywów, która potrafi wyodrębnić kolory z obrazu tła i zamienić je w kompletny, spójny motyw. To najłatwiejszy sposób, aby [stworzyć własny motyw](43-making-your-own-theme.md).

Aether uruchamiasz przez menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, w menu Omarchy (`Super + Space`), to miejsce, w którym żyją małe gry Omarchy. Każda to pojedyncza strona internetowa podążająca za twoim motywem:

![Launcher Game Vibes z zaznaczoną grą Cards i kolejnymi grami po prawej](images/guis-game-vibes.webp)

- **Checkmate** to trójwymiarowa gra w szachy przeciwko znajomemu lub wbudowanemu przeciwnikowi.
- **Cards** to pasjans Klondike.
- **Death Wish** to pikselowo precyzyjna platformówka składająca się z dziesięciu pomieszczeń pełnych kolców i pił.
- **Neon Swarm** to zręcznościowa strzelanka.

Game Vibes otwiera się na pełnym ekranie: `Super + F` zamienia je w okno, a `Super + W` je zamyka.

| Klawisz | Funkcja |
| --- | --- |
| Strzałki i `Return` | Wybierz grę |
| `Esc` na ekranie tytułowym gry albo `Q`, gdy jest wstrzymana | Wróć do listy |
| `N` na liście | Rozpocznij nową grę ze swoim [agentem](32-ai.md) |
| `T` na liście | Przełącz motyw launchera: Cracktro, Synthwave, Arcade albo Terminal |
| `V` na grze | Otwórz ją z czatem agenta obok i dalej pracuj nad nią na żywo |

Gry, które tworzysz z agentem, również pojawiają się tutaj: wybierz _Make something cool > Game_ w panelu agentów i opisz jedną, albo wskaż grę już znajdującą się w Game Vibes, aby dalej nad nią pracować. Agent kopiuje ją do `~/Games/vibes`, gdzie należy do ciebie i możesz ją zmieniać, oraz otwiera ją, gdy skończy. Możesz samodzielnie zrobić tę kopię poleceniem `omarchy games vibes copy <game>`.

Gra udostępniona przez kogoś innego instaluje się jak motyw: wybierz _Install > Gaming > Game Vibes_ i wklej jej adres git albo uruchom `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ usuwa jedną z nich, a _Update > Game Vibes Games_ pobiera nowe wersje. Gry używają kopii three.js dostarczanej z Omarchy, więc działają bez połączenia.
