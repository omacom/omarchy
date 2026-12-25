# Aplikacje graficzne

Oto aplikacje graficzne dostarczane z Omarchy, do rzeczy, których nie chcesz robić w terminalu. Większość uruchamiasz z menu Omarchy (`Super + Space`, a potem wpisujesz nazwę), a te, z których będziesz korzystać codziennie, mają własny skrót klawiszowy. Przeglądarki mają [swój własny rozdział](18-browsers.md), podobnie jak [aplikacje webowe](19-web-apps.md) i [aplikacje terminalowe](29-tuis.md).

## Pliki i dyski

### Files

Files (Folio) to graficzny menedżer plików. `Super + Shift + F` go otwiera, a `Super + Shift + Alt + F` otwiera go w katalogu, w którym znajduje się twój terminal, co oszczędza mnóstwo klikania. `Ctrl + L` pozwala wpisać ścieżkę, a naciśnięcie `Space` na dowolnym pliku pokazuje jego podgląd w pełnym rozmiarze bez otwierania go.

![Files pokazujący folder Obrazy w kolumnach z podglądem i szczegółami wybranego obrazu](images/guis-folio.webp)

Podłącz pendrive USB lub kartę SD, a zostanie zamontowany automatycznie, więc po prostu pojawi się na pasku bocznym. Do bardziej zaawansowanych zadań — formatowania dysku, sprawdzania stanu SMART, tworzenia partycji — uruchom _Disks_ z menu Omarchy (`Super + Space`). SMART to raport o stanie dysku pochodzący z samego dysku.

Zaszyfrowany dysk prosi o hasło po podłączeniu. Aby odblokowywał się samodzielnie:

1. Dodaj do niego plik klucza poleceniem `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>`.
2. Znajdź UUID zaszyfrowanej partycji poleceniem `lsblk -dno UUID /dev/sdX1`.
3. Umieść plik klucza w `~/.config/omarchy/drive-keys/<UUID>`, czytelny tylko dla ciebie (`chmod 600`).

Jeśli tego pliku klucza brakuje lub zostanie odrzucony, system poprosi o hasło jak zwykle.

Podwójne kliknięcie działa według rozsądnych ustawień domyślnych: zdjęcia, wideo i muzyka otwierają się w Omaview, pliki PDF w Document Viewer, Markdown w Omawrite, a zwykły tekst w twoim edytorze, Plain, chyba że wybierzesz inny w _Setup > Defaults > Editor_.

#### Inne komputery, udziały sieciowe i telefony

Maszyny w twojej sieci [Tailscale](36-networking.md#tailscale) same pojawiają się na pasku bocznym Files i otwierają się przez SFTP. To najłatwiejszy sposób, żeby dostać się do własnych komputerów.

Udział Windows lub NAS wymaga najpierw jednego polecenia w terminalu. Omarchy zawiera wszystko, co potrzebne do ich zamontowania, ale Files nie ma do tego przycisku:

```
gio mount smb://nas.local/photos
```

Jeśli udział ich wymaga, poprosi o nazwę użytkownika i hasło. Udział pojawi się potem jako folder w `/run/user/$UID/gvfs/`, który możesz otworzyć w Files, naciskając `Ctrl + L` i wpisując tę ścieżkę, oraz przypiąć za pomocą `Ctrl + P`, żeby następnym razem wystarczało jedno kliknięcie. NFS działa tak samo z `nfs://server/path`. `gio mount -u smb://nas.local/photos` go odłącza.

Telefon z Androidem działa tak samo przez kabel USB. Ustaw w telefonie tryb _File transfer_, gdy zapyta, do czego ma służyć kabel, a potem uruchom `gio mount -li`, żeby zobaczyć jego adres (zaczyna się od `mtp://`), zamontuj go za pomocą `gio mount`, a jego pamięć pojawi się w tym samym folderze.

iPhone'y nie są obsługiwane przez kabel. Użyj zamiast tego [LocalSend](#localsend), który działa z dowolnym telefonem w tej samej sieci Wi-Fi i w ogóle nie potrzebuje kabla.

#### Otwieranie pliku w innej aplikacji

Aby otworzyć pojedynczy plik w czymś innym niż aplikacja domyślna, kliknij go prawym przyciskiem myszy w Files (lub naciśnij `Alt + Enter`) i wybierz otwarcie go w innej aplikacji.

Przeglądarkę, terminal i edytor wybierasz w _Setup > Defaults_ w menu Omarchy, a każda aplikacja stosuje się do tego wyboru.

Dla dowolnego innego rodzaju pliku ustawienie domyślne zmieniasz z terminala. Powiedzmy, że chcesz, żeby pliki PDF otwierały się w Chrome zamiast w Document Viewer:

1. Zapytaj, jakiego rodzaju to plik: `xdg-mime query filetype ~/Documents/report.pdf` odpowiada `application/pdf`.
2. Znajdź nazwę aplikacji: `ls /usr/share/applications ~/.local/share/applications` wyświetla każdą aplikację jako plik `.desktop`, a plik Chrome to `google-chrome.desktop`.
3. Połącz obie informacje: `xdg-mime default google-chrome.desktop application/pdf`.

`xdg-mime query default application/pdf` pokazuje, co jest ustawione obecnie.

### Disktree

Gdy dysk się zapełni i nie masz pojęcia, co go zjada, uruchom [Disktree](https://github.com/tobi/disktree) z menu Omarchy (`Super + Space`). Pokazuje graficzną mapę drzewa twojego katalogu domowego. Większe bloki zajmują więcej miejsca; przechodź przez katalogi za pomocą klawiatury lub myszy, zaznacz, co ma zostać usunięte, i sprawdź swój wybór, zanim cokolwiek usuniesz. Uruchom `disktree --disk`, żeby przeskanować cały dysk.

## Pisanie i biuro

### Plain

[Plain](https://github.com/omacom/plain) to własny, banalnie prosty edytor tekstu Omarchy do plików konfiguracyjnych, ze zwykłymi skrótami jak `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. Jest domyślnym edytorem w nowych instalacjach, więc to on otwiera pliki konfiguracyjne i tekstowe, chyba że wybierzesz inny w _Setup > Defaults > Editor_.

![Plain edytujący plik konfiguracyjny Lua z listą plików na pasku bocznym](images/guis-plain.webp)

Plain uruchamiasz za pomocą `Super + Shift + N` albo jako _Text Editor_ przez menu Omarchy (`Super + Space`).

### Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) to własna, banalnie prosta aplikacja Omarchy do pisania w Markdown. Żadnych skarbców, żadnych wtyczek, tylko ty i słowa.

Omawrite uruchamiasz za pomocą `Super + Shift + W`.

### Obsidian

[Obsidian](https://obsidian.md/) to darmowa i wysoce rozszerzalna aplikacja do robienia notatek, która do przechowywania używa prostych plików Markdown.

Obsidian jest darmowy do wszelkich zastosowań, w tym do użytku osobistego, komercyjnego i non-profit. Oferuje też [komercyjny dodatek do synchronizacji](https://obsidian.md/sync) z aplikacjami mobilnymi na iOS i Androida (zobacz [cennik](https://obsidian.md/pricing)).

Obsidian uruchamiasz za pomocą `Super + Shift + O`. Aby stosował się do twojego motywu Omarchy, wybierz motyw Omarchy w _Appearance > Themes_ wewnątrz aplikacji.

### LibreOffice

[LibreOffice](https://www.libreoffice.org/) to kompletny pakiet biurowy z edytorem tekstu, arkuszem kalkulacyjnym, prezentacjami, aplikacją do rysowania i nie tylko. Jest zgodny z plikami z Microsoft Office, więc to świetny sposób, żeby móc otwierać te dokumenty Worda.

LibreOffice uruchamiasz przez menu Omarchy (`Super + Space`).

### Hype

[Hype](https://github.com/omacom/hype) to własna aplikacja Omarchy do prezentacji. Twoja prezentacja to jeden plik Markdown z obrazami i filmami obok niego: piszesz każdy slajd poniżej podglądu na żywo, przeciągasz slajdy, żeby ustawić ich kolejność, a potem prezentujesz na pełnym ekranie lub eksportujesz do PDF i PowerPoint. Przejmuje nawet twój motyw Omarchy.

![Hype edytujący slajd, z miniaturami slajdów po lewej i kodem Markdown slajdu poniżej podglądu](images/guis-hype.webp)

Hype uruchamiasz przez menu Omarchy (`Super + Space`). Naciśnij `?` wewnątrz aplikacji, żeby zobaczyć wszystkie skróty klawiszowe.

### Signed

[Signed](https://github.com/omacom/signed) to własny sposób Omarchy na podpisywanie plików PDF i ich wypełnianie. Umieść zapisany podpis, tekst i dzisiejszą datę w dowolnym miejscu strony, a potem zapisz podpisaną kopię obok oryginału. Zobacz [Wypełnianie plików PDF](21-filling-out-pdfs.md), żeby dowiedzieć się, jak to zrobić.

![Signed z umową najmu wypełnioną datami i podpisem](images/guis-signed.webp)

Signed uruchamiasz przez menu Omarchy (`Super + Space`) albo otwierasz w nim plik PDF z menedżera plików.

## Zdjęcia, wideo i muzyka

### Omaview

[Omaview](https://github.com/omacom/omaview) to własna przeglądarka zdjęć i odtwarzacz multimediów Omarchy: jedno okno dla twoich zdjęć, filmów i muzyki. Otwórz zdjęcie, a klawisze strzałek przejdą przez resztę jego folderu, `N` i `P` robią to dla wszystkiego, a `Ctrl + M` pokazuje cały folder jako siatkę. Wyświetla też zdjęcia HEIC, AVIF i JPEG XL oraz wznawia odtwarzanie wszystkiego, co jest długie, w miejscu, w którym je przerwałeś.

![Omaview pokazujący folder ze zdjęciami jako siatkę miniatur](images/guis-omaview.webp)

Naciśnij `F`, żeby przejść do pełnego ekranu, `E`, żeby edytować zdjęcie w Omasnap lub przyciąć film w Omacut, `Ctrl + P`, żeby wydrukować zdjęcie, oraz `Delete`, żeby przenieść plik do kosza (`Ctrl + Z` go przywraca). Naciśnij `?` wewnątrz aplikacji, żeby zobaczyć wszystkie skróty klawiszowe.

Omaview uruchamiasz jako _Media Viewer_ przez menu Omarchy (`Super + Space`) albo po prostu klikasz dwukrotnie zdjęcie, film lub utwór w menedżerze plików.

### Omacut

[Omacut](https://github.com/omacom-io/omacut) to własny przycinacz wideo Omarchy. Gdy potrzebujesz tylko odciąć początek i koniec klipu, przebija uruchamianie pełnego edytora wideo.

Omacut uruchamiasz przez menu Omarchy (`Super + Space`).

### Monologue

[Monologue](https://github.com/omacom/monologue) to własny rejestrator kamery internetowej Omarchy. Wybierz kamerę i mikrofon raz, a potem naciśnij `Space`, żeby nagrywać, i ponownie, żeby wstrzymać i wznowić to samo nagranie. Zawsze nagrywa w najwyższej rozdzielczości twojej kamery, z miernikiem mikrofonu na żywo, dzięki czemu możesz sprawdzić poziomy przed rozpoczęciem.

Zatrzymaj nagranie, a od razu otworzy się we wbudowanym edytorze. Kliknij dwukrotnie klip, żeby go podzielić, przeciągnij uchwyty, żeby przyciąć każdy fragment, i usuń części, których nie chcesz. Następnie zapisz go jako MP4. Twoje oryginalne nagranie jest przechowywane, dopóki go nie odrzucisz, więc zawsze możesz wrócić i przyciąć je inaczej.

Monologue uruchamiasz przez menu Omarchy (`Super + Space`).

### Fantasi

[Fantasi](https://github.com/omacom/fantasi) tworzy zdjęcia, klipy wideo i utwory na twojej własnej maszynie za pomocą [lokalnych modeli](32-ai.md#local-models) Omarchy. Opisz obraz i obserwuj, jak się pojawia, a potem zmieniaj go, mówiąc, co ma się zmienić.

![Fantasi pokazujący wygenerowany obraz z wcześniejszymi wynikami z boku](images/guis-fantasi.webp)

Fantasi uruchamiasz przez menu Omarchy (`Super + Space`).

### Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) odtwarza nieskończoną muzykę w wybranym przez ciebie gatunku, tworzoną na twojej własnej maszynie przez lokalny model muzyczny.

![Flowtunes odtwarzający utwór lo-fi z wizualizacją fali i elementami sterowania odtwarzaniem](images/guis-flowtunes.webp)

Flowtunes uruchamiasz przez menu Omarchy (`Super + Space`).

## Udostępnianie i komunikacja

### LocalSend

[LocalSend](https://localsend.org/) pozwala wysyłać pliki do innych urządzeń w tej samej sieci, na których działa ta aplikacja, podobnie jak AirDrop od Apple. Jest jednak wieloplatformowy, więc możesz wysyłać pliki do i z Windows, macOS, Androida, iOS i oczywiście Linuksa.

Menu Udostępniania możesz otworzyć za pomocą `Super + Ctrl + S` lub w _Trigger > Share_ w menu Omarchy. Daje ci cztery opcje:

- **Clipboard** wysyła wszystko, co skopiowałeś, jako plik tekstowy. Świetne, żeby przenieść link lub fragment kodu na telefon bez wysyłania sobie e-maila.
- **File** otwiera okno wyboru plików, w którym możesz wybrać kilka naraz.
- **Folder** wysyła cały katalog.
- **Receive** otwiera właściwy LocalSend, żeby inne urządzenie mogło coś do ciebie wysłać.

To samo działa z terminala za pomocą `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. Pomiń ścieżkę, a pojawi się okno wyboru.

Możesz też wysyłać bezpośrednio z menedżera plików: kliknij prawym przyciskiem myszy dowolny wybór w Files i udostępnij go za pomocą LocalSend.

Zapora Omarchy jest domyślnie zamknięta, z wyjątkiem portu LocalSend, więc działa to od razu po świeżej instalacji. Zobacz [bezpieczeństwo](49-security.md).

### Signal

[Signal](https://signal.org/) jest pionierem komunikacji z szyfrowaniem end-to-end i świetną opcją komunikacji dla każdego, kto wolałby nie przechodzić przez jeden z wielkich konglomeratów technologicznych.

Signal uruchamiasz za pomocą `Super + Shift + G`. Nie jest częścią instalacji podstawowej, więc gdy naciśniesz to po raz pierwszy, Omarchy zaproponuje zainstalowanie go za ciebie (jest też dostępny w _Install > Service_ w menu Omarchy).

## Narzędzia i gry

### Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) to własny kalkulator Omarchy, który otwiera się w pływającym oknie.

Omacalc uruchamiasz za pomocą `Super + Shift + Q` (lub klawisza kalkulatora, jeśli twoja klawiatura go ma).

### Aether

[Aether](https://github.com/bjarneo/aether) to aplikacja do tworzenia motywów, która potrafi wyodrębnić kolory z obrazu tła i zamienić je w kompletny, spójny motyw. To najłatwiejszy sposób, żeby [stworzyć własny motyw](43-making-your-own-theme.md).

Aether uruchamiasz przez menu Omarchy (`Super + Space`).

### Game Vibes

Game Vibes, w menu Omarchy (`Super + Space`), to miejsce, w którym żyją małe gry Omarchy. Każda z nich to pojedyncza strona internetowa, która stosuje się do twojego motywu:

![Program uruchamiający Game Vibes z wybraną grą Cards i kolejnymi grami po prawej stronie](images/guis-game-vibes.webp)

- **Checkmate** to gra w szachy 3D przeciwko znajomemu lub wbudowanemu przeciwnikowi.
- **Cards** to pasjans Klondike.
- **Death Wish** to pikselowo precyzyjna platformówka składająca się z dziesięciu pomieszczeń pełnych kolców i pił.
- **Neon Swarm** to zręcznościowa strzelanka.

Game Vibes otwiera się na pełnym ekranie: `Super + F` zmienia je w okno, a `Super + W` je zamyka.

| Klawisz | Funkcja |
| --- | --- |
| Strzałki i `Return` | Wybierz grę |
| `Esc` na ekranie tytułowym gry lub `Q`, gdy jest wstrzymana | Wróć do listy |
| `N` na liście | Rozpocznij nową grę ze swoim [agentem](32-ai.md) |
| `V` na grze | Otwórz ją z czatem agenta obok i kontynuuj pracę nad nią na żywo |

Gry, które tworzysz z agentem, też się tutaj pojawiają: wybierz _Make something cool > Game_ w panelu agentów i opisz jedną z nich albo wskaż grę już znajdującą się w Game Vibes, żeby dalej nad nią pracować. Agent kopiuje ją do `~/Games/vibes`, gdzie możesz ją dowolnie zmieniać, i otwiera ją po zakończeniu. Możesz samodzielnie wykonać tę kopię za pomocą `omarchy games vibes copy <game>`.

Gra udostępniona przez kogoś innego instaluje się jak motyw: wybierz _Install > Gaming > Game Vibes_ i wklej jej adres git albo uruchom `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ ponownie ją usuwa, a _Update > Game Vibes Games_ pobiera nowe wersje. Gry korzystają z kopii three.js dostarczanej z Omarchy, więc działają bez połączenia.
