# Aplikacje graficzne

To są aplikacje graficzne, które dostajesz wraz z Omarchy, do rzeczy, których wolisz nie robić w terminalu. Większość uruchomisz z menu Omarchy (`Super + Space`, a potem wpisz nazwę), a te, których będziesz używać codziennie, mają własny skrót klawiszowy. Przeglądarki mają [osobny rozdział](18-browsers.md), podobnie jak [aplikacje webowe](19-web-apps.md) i [aplikacje terminalowe](29-tuis.md).

## Pliki i dyski

### Files

Files (Folio) to graficzny menedżer plików. `Super + Shift + F` otwiera go, a `Super + Shift + Alt + F` otwiera go w katalogu, w którym znajduje się twój terminal, co oszczędza sporo klikania. `Ctrl + L` pozwala wpisać ścieżkę, a naciśnięcie `Space` na dowolnym pliku pokazuje jego podgląd w pełnym rozmiarze bez otwierania go.

![Files z folderem Pictures w kolumnach, z podglądem i szczegółami zaznaczonego obrazu](images/guis-folio.webp)

Podłącz pamięć USB albo kartę SD, a zostanie zamontowana automatycznie, więc po prostu pojawi się na pasku bocznym. Do bardziej zaawansowanych rzeczy — formatowania dysku, sprawdzania kondycji SMART, tworzenia partycji — uruchom _Disks_ z menu Omarchy (`Super + Space`). SMART to raport o kondycji, który dysk tworzy sam o sobie.

Zaszyfrowany dysk prosi o hasło po podłączeniu. Aby odblokowywał się sam:

1. Dodaj do niego plik klucza poleceniem `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Znajdź UUID zaszyfrowanej partycji poleceniem `lsblk -dno UUID /dev/sdX1`.
3. Umieść plik klucza w `~/.config/omarchy/drive-keys/<UUID>`, tak by tylko ty mógł go odczytać (`chmod 600`).

Jeśli tego pliku klucza brakuje albo zostanie odrzucony, system poprosi cię o hasło jak zwykle.

Dwukrotne kliknięcie działa według rozsądnych ustawień domyślnych: zdjęcia, wideo i muzyka otwierają się w Omaview, pliki PDF w Document Viewer, Markdown w Omawrite, a zwykły tekst w twoim edytorze, Plain, chyba że wybierzesz inny w _Setup > Defaults > Editor_.

#### Inne komputery, udziały sieciowe i telefony

Komputery w twojej sieci [Tailscale](36-networking.md#tailscale) same pojawiają się na pasku bocznym Files i otwierają się przez SFTP. To najprostszy sposób, by dostać się do własnych komputerów.

Udział Windows albo NAS wymaga najpierw jednego polecenia w terminalu. Omarchy dostarcza wszystko, co potrzebne do ich zamontowania, ale Files nie ma do tego przycisku:

```
gio mount smb://nas.local/photos
```

Poprosi o nazwę użytkownika i hasło, jeśli udział ich wymaga. Udział pojawi się wtedy jako folder w `/run/user/$UID/gvfs/`, który możesz otworzyć w Files, naciskając `Ctrl + L` i wpisując tę ścieżkę, oraz przypiąć skrótem `Ctrl + P`, żeby następnym razem wystarczył jedno kliknięcie. NFS działa tak samo z `nfs://server/path`. `gio mount -u smb://nas.local/photos` go odłącza.

Telefon z Androidem działa tak samo przez kabel USB. Ustaw w telefonie _File transfer_, gdy zapyta, do czego służy kabel, potem uruchom `gio mount -li`, by zobaczyć jego adres (zaczyna się od `mtp://`), zamontuj go poleceniem `gio mount`, a jego pamięć pojawi się w tym samym folderze.

iPhone'y nie są obsługiwane przez kabel. Zamiast tego użyj [LocalSend](#localsend), który działa z dowolnym telefonem w tej samej sieci Wi-Fi i w ogóle nie potrzebuje kabla.

#### Otwieranie pliku w innej aplikacji

Aby otworzyć pojedynczy plik w czymś innym niż aplikacja domyślna, kliknij go prawym przyciskiem myszy w Files (albo naciśnij `Alt + Enter`) i wybierz otwarcie go w innej aplikacji.

Przeglądarkę, terminal i edytor wybierasz w _Setup > Defaults_ w menu Omarchy, a każda aplikacja stosuje się do tego wyboru.

W przypadku każdego innego rodzaju pliku zmieniasz aplikację domyślną z terminala. Załóżmy, że chcesz, żeby pliki PDF otwierały się w Chrome zamiast w Document Viewer:

1. Zapytaj, jakim rodzajem pliku jest: `xdg-mime query filetype ~/Documents/report.pdf` odpowiada `application/pdf`.
2. Znajdź nazwę aplikacji: `ls /usr/share/applications ~/.local/share/applications` wyświetla każdą aplikację jako plik `.desktop`, a plik Chrome to `google-chrome.desktop`.
3. Połącz obie informacje: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` pokazuje, co jest ustawione w tej chwili.

### Disktree

Gdy dysk się zapełni i nie masz pojęcia, co go zjada, uruchom [Disktree](https://github.com/tobi/disktree) z menu Omarchy (`Super + Space`). Pokazuje graficzną mapę drzewa twojego katalogu domowego. Większe bloki zajmują więcej miejsca; poruszaj się po katalogach klawiaturą albo myszą, zaznacz to, co ma zniknąć, i przejrzyj swoje wybory, zanim cokolwiek usuniesz. Uruchom `disktree --disk`, aby przeskanować cały dysk.

## Pisanie i biuro

### Plain

[Plain](https://github.com/omacom/plain) to własny, banalnie prosty edytor tekstu Omarchy do plików konfiguracyjnych, ze zwykłymi klawiszami, takimi jak `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. To domyślny edytor w nowych instalacjach, więc to on otwiera pliki konfiguracyjne i tekstowe, chyba że wybierzesz inny w _Setup > Defaults > Editor_.

![Plain podczas edycji pliku konfiguracyjnego Lua z listą plików na pasku bocznym](images/guis-plain.webp)

Plain uruchomisz skrótem `Super + Shift + N` albo jako _Text Editor_ przez menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) to własna, banalnie prosta aplikacja Omarchy do pisania w Markdown. Bez skarbców, bez wtyczek, tylko ty i słowa.

Omawrite uruchomisz skrótem `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) to darmowa i wysoce rozszerzalna aplikacja do robienia notatek, która do przechowywania używa prostych plików Markdown.

Obsidian jest darmowy do wszystkich celów, w tym do użytku osobistego, komercyjnego i non-profit. Oferuje też [komercyjny dodatek do synchronizacji](https://obsidian.md/sync) z aplikacjami mobilnymi na iOS i Androida (zobacz [cennik](https://obsidian.md/pricing)).

Obsidian uruchomisz skrótem `Super + Shift + O`. Aby podążał za twoim motywem Omarchy, wybierz motyw Omarchy przez _Appearance > Themes_ wewnątrz aplikacji.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) to kompletny pakiet biurowy z procesorem tekstu, arkuszem kalkulacyjnym, prezentacjami, aplikacją do rysowania i nie tylko. Jest zgodny z plikami z Microsoft Office, więc to świetny sposób, by móc otwierać te dokumenty Word.

LibreOffice uruchomisz przez menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) to własna aplikacja Omarchy do prezentacji. Twoja prezentacja to pojedynczy plik Markdown z obrazami i filmami obok niego: pisz każdy slajd poniżej podglądu na żywo, przeciągaj slajdy, by ustawić ich kolejność, a potem prezentuj na pełnym ekranie albo eksportuj do PDF i PowerPoint. Przejmuje nawet twój motyw Omarchy.

![Hype podczas edycji slajdu, z miniaturami slajdów po lewej i Markdown slajdu poniżej podglądu](images/guis-hype.webp)

Hype uruchomisz przez menu Omarchy (`Super + Space`). Naciśnij `?` wewnątrz aplikacji, by zobaczyć każdy skrót klawiszowy.

### Signed

[Signed](https://github.com/omacom/signed) to własny sposób Omarchy na podpisywanie plików PDF i ich wypełnianie. Umieść zapisany podpis, tekst i dzisiejszą datę w dowolnym miejscu na stronie, a potem zapisz podpisaną kopię obok oryginału. Zobacz [Wypełnianie plików PDF](21-filling-out-pdfs.md), aby dowiedzieć się, jak to zrobić.

![Signed z wypełnioną umową najmu z datami i podpisem](images/guis-signed.webp)

Signed uruchomisz przez menu Omarchy (`Super + Space`) albo otworzysz w nim plik PDF z menedżera plików.

## Zdjęcia, wideo i muzyka

### Omaview

[Omaview](https://github.com/omacom/omaview) to własna przeglądarka zdjęć i odtwarzacz multimediów Omarchy: jedno okno dla twoich zdjęć, filmów i muzyki. Otwórz zdjęcie, a klawisze strzałek przewiną cię przez resztę jego folderu, `N` i `P` robią to dla czegokolwiek, a `Ctrl + M` pokazuje cały folder jako siatkę. Pokazuje też zdjęcia HEIC, AVIF i JPEG XL oraz wznawia odtwarzanie długich rzeczy od miejsca, w którym skończyłeś.

![Omaview pokazujący folder ze zdjęciami jako siatkę miniatur](images/guis-omaview.webp)

Naciśnij `F`, aby włączyć pełny ekran, `E`, aby edytować zdjęcie w Omasnap albo przyciąć wideo w Omacut, `Ctrl + P`, aby wydrukować zdjęcie, i `Delete`, aby przenieść plik do Trash (`Ctrl + Z` przywraca go z powrotem). Naciśnij `?` wewnątrz aplikacji, by zobaczyć każdy skrót klawiszowy.

Omaview uruchomisz jako _Media Viewer_ przez menu Omarchy (`Super + Space`) albo po prostu klikniesz dwukrotnie zdjęcie, film albo piosenkę w menedżerze plików.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) to własny program Omarchy do przycinania wideo. Gdy potrzebujesz tylko odciąć początek i koniec klipu, bije na głowę uruchamianie pełnego edytora wideo.

Omacut uruchomisz przez menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) to własny rejestrator kamery internetowej Omarchy. Wybierz kamerę i mikrofon raz, a potem naciśnij `Space`, aby nagrywać, i ponownie, aby wstrzymać i wznowić to samo ujęcie. Zawsze nagrywa w najwyższej rozdzielczości twojej kamery, z miernikiem mikrofonu na żywo, dzięki czemu możesz sprawdzić poziomy, zanim zaczniesz.

Zatrzymaj ujęcie, a otworzy się od razu we wbudowanym edytorze. Kliknij dwukrotnie klip, aby go podzielić, przeciągnij uchwyty, aby przyciąć każdy fragment, i usuń części, których nie chcesz. Potem zapisz go jako MP4. Twoje oryginalne nagranie jest zachowywane, dopóki go nie odrzucisz, więc zawsze możesz wrócić i przyciąć je inaczej.

Monologue uruchomisz przez menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) tworzy zdjęcia, klipy wideo i piosenki na twojej własnej maszynie za pomocą [lokalnych modeli](32-ai.md#local-models) Omarchy. Opisz obraz i obserwuj, jak się pojawia, a potem zmień go, mówiąc, co ma się zmienić.

![Fantasi pokazujący wygenerowany obraz z wcześniejszymi wynikami z boku](images/guis-fantasi.webp)

Fantasi uruchomisz przez menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) odtwarza niekończącą się muzykę w wybranym przez ciebie gatunku, tworzoną na twojej własnej maszynie przez lokalny model muzyczny.

![Flowtunes odtwarzający utwór lo-fi z kształtem fali i elementami sterowania odtwarzaniem](images/guis-flowtunes.webp)

Flowtunes uruchomisz przez menu Omarchy (`Super + Space`).

## Udostępnianie i wiadomości

### LocalSend

[LocalSend](https://localsend.org/) pozwala wysyłać pliki do innych urządzeń w tej samej sieci, na których działa aplikacja, podobnie jak AirDrop od Apple. Jest jednak wieloplatformowy, więc możesz wysyłać pliki do i z Windows, macOS, Android, iOS i oczywiście Linux.

Menu Share możesz otworzyć skrótem `Super + Ctrl + S` albo w _Trigger > Share_ w menu Omarchy. Daje ci cztery opcje:

- **Clipboard** wysyła wszystko, co skopiowałeś, jako plik tekstowy. Świetne, by przenieść link albo fragment na telefon bez wysyłania sobie e-maila.
- **File** otwiera selektor plików, w którym możesz wybrać kilka naraz.
- **Folder** wysyła cały katalog.
- **Receive** otwiera właściwy LocalSend, aby inne urządzenie mogło coś do ciebie wysłać.

To samo działa z terminala za pomocą `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. Pomiń ścieżkę, a dostaniesz selektor.

Możesz też wysyłać bezpośrednio z menedżera plików: kliknij prawym przyciskiem myszy dowolny wybór w Files i udostępnij go za pomocą LocalSend.

Zapora Omarchy jest domyślnie zamknięta, z wyjątkiem portu LocalSend, więc działa to od razu po świeżej instalacji. Zobacz [bezpieczeństwo](49-security.md).

### Signal

[Signal](https://signal.org/) to pionier komunikacji z szyfrowaniem end-to-end i świetna opcja komunikacyjna dla każdego, kto wolałby nie korzystać z jednego z wielkich konglomeratów technologicznych.

Signal uruchomisz skrótem `Super + Shift + G`. Nie jest częścią instalacji podstawowej, więc gdy naciśniesz go po raz pierwszy, Omarchy zaproponuje zainstalowanie go dla ciebie (jest też w _Install > Service_ w menu Omarchy).

## Narzędzia i gry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) to własny kalkulator Omarchy, który otwiera się w pływającym oknie.

Omacalc uruchomisz skrótem `Super + Shift + Q` (albo klawiszem kalkulatora, jeśli twoja klawiatura go ma).

### Aether

[Aether](https://github.com/bjarneo/aether) to aplikacja do motywów, która potrafi wyodrębnić kolory z obrazu tła i zamienić je w kompletny, spójny motyw. To najprostszy sposób, by [stworzyć własny motyw](43-making-your-own-theme.md).

Aether uruchomisz przez menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, w menu Omarchy (`Super + Space`), to miejsce, w którym mieszkają małe gry Omarchy. Każda to pojedyncza strona webowa, która podąża za twoim motywem:

![Program uruchamiający Game Vibes z zaznaczonym Cards i kolejnymi grami po prawej](images/guis-game-vibes.webp)

- **Checkmate** to gra w szachy 3D przeciwko znajomemu albo wbudowanemu przeciwnikowi.
- **Cards** to pasjans Klondike.
- **Death Wish** to platformówka wymagająca pikselowej precyzji, złożona z dziesięciu pokoi pełnych kolców i pił.
- **Neon Swarm** to zręcznościowa strzelanka.

Game Vibes otwiera się na pełnym ekranie: `Super + F` zamienia go w okno, a `Super + W` go zamyka.

| Klawisz | Funkcja |
| --- | --- |
| Strzałki i `Return` | Wybierz grę |
| `Esc` z ekranu tytułowego gry albo `Q`, gdy jest wstrzymana | Wróć do listy |
| `N` na liście | Rozpocznij nową grę ze swoim [agentem](32-ai.md) |
| `T` na liście | Zmień motyw programu uruchamiającego: Cracktro, Synthwave, Arcade albo Terminal |
| `V` na grze | Otwórz ją z czatem agenta obok i pracuj nad nią dalej na żywo |

Gry, które tworzysz z agentem, też się tu pojawiają: wybierz _Vibe Studios > Game_ w panelu agentów i opisz jedną z nich albo nazwij grę już obecną w Game Vibes, aby pracować nad nią dalej. Agent kopiuje ją do `~/Games/vibes`, gdzie możesz ją zmieniać, i otwiera ją, gdy skończy. Możesz sam wykonać tę kopię poleceniem `omarchy games vibes copy <game>`.

Gra, którą udostępnia ktoś inny, instaluje się jak motyw: wybierz _Install > Gaming > Game Vibes_ i wklej jej adres git albo uruchom `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ usuwa ją ponownie, a _Update > Game Vibes Games_ pobiera nowe wersje. Gry używają kopii three.js dostarczanej z Omarchy, więc działają bez połączenia.
