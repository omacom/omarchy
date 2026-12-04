# Aplikacje graficzne

## Files

Files (Folio) to graficzny menedżer plików. `Super + Shift + F` go otwiera, a `Super + Shift + Alt + F` otwiera go w katalogu, w którym znajduje się twój terminal, co oszczędza mnóstwo klikania. `Ctrl + L` pozwala wpisać ścieżkę, a naciśnięcie `Space` na dowolnym pliku pokazuje jego podgląd w pełnym rozmiarze bez otwierania go.

Podłącz pendrive USB lub kartę SD, a zostanie zamontowany automatycznie, więc po prostu pojawi się na pasku bocznym. Do wszystkiego bardziej zaawansowanego — formatowania dysku, sprawdzania stanu SMART, tworzenia partycji — uruchom _Disks_ z programu uruchamiającego aplikacje (`Super + Space`).

Zaszyfrowany dysk prosi o hasło po podłączeniu. Aby odblokowywał się sam, dodaj do niego plik klucza poleceniem `sudo cryptsetup luksAddKey /dev/sdX1 <keyfile>` i umieść ten plik klucza w `~/.config/omarchy/drive-keys/<UUID>`, pod nazwą UUID, które `lsblk -dno UUID /dev/sdX1` wypisuje dla zaszyfrowanej partycji, i z dostępem do odczytu tylko dla ciebie (`chmod 600`). Jeśli tego pliku klucza brakuje lub zostanie odrzucony, zostaniesz poproszony o hasło jak zwykle.

Dwukrotne kliknięcie działa według sensownych ustawień domyślnych: obrazy, filmy i muzyka otwierają się w Omaview, pliki PDF w Document Viewer, Markdown w Omawrite, a zwykły tekst w twoim edytorze, Plain, chyba że wybierzesz inny w _Setup > Defaults > Editor_.

## Disktree

Gdy dysk się zapełni i nie masz pojęcia, co go zjada, uruchom [Disktree](https://github.com/tobi/disktree) z programu uruchamiającego aplikacje (`Super + Space`). Pokazuje graficzną mapę drzewa twojego katalogu domowego. Większe bloki zajmują więcej miejsca; wchodź do katalogów za pomocą klawiatury lub myszy, zaznaczaj to, co ma zniknąć, i przejrzyj swoje wybory, zanim cokolwiek usuniesz. Uruchom `disktree --disk`, aby przeskanować cały dysk.

## Obsidian

[Obsidian](https://obsidian.md/) to darmowa i wysoce rozszerzalna aplikacja do robienia notatek, która do przechowywania używa prostych plików Markdown.

Obsidian jest darmowy do wszystkich celów, w tym do użytku osobistego, komercyjnego i non-profit.

Obsidian oferuje też [komercyjny dodatek do synchronizacji](https://obsidian.md/sync) z aplikacjami mobilnymi na iOS i Android. (https://obsidian.md/pricing).

Obsidian uruchamiasz za pomocą `Super + Shift + O`. Aby korzystać z synchronizacji motywów, musisz wybrać motyw `Omarchy` w ustawieniach.

## Omawrite

[Omawrite](https://github.com/omacom-io/omawrite) to własna, banalnie prosta aplikacja Omarchy do pisania w Markdown. Żadnych vaultów, żadnych wtyczek, tylko ty i słowa.

Omawrite uruchamiasz za pomocą `Super + Shift + W`.

## Plain

[Plain](https://github.com/omacom/plain) to własny, banalnie prosty edytor tekstu Omarchy do plików konfiguracyjnych, ze zwykłymi klawiszami, takimi jak `Ctrl + S`, `Ctrl + Z` i `Ctrl + F`. To domyślny edytor w nowych instalacjach, więc to on otwiera pliki konfiguracyjne i tekstowe, chyba że wybierzesz inny w _Setup > Defaults > Editor_.

Plain uruchamiasz za pomocą `Super + Shift + N` albo jako _Text Editor_ przez program uruchamiający aplikacje (`Super + Space`).

## Fantasi

[Fantasi](https://github.com/omacom/fantasi) tworzy obrazy, klipy wideo i piosenki na twojej własnej maszynie za pomocą [lokalnych modeli](17-ai.md#local-models) Omarchy. Opisz obraz i patrz, jak się pojawia, a potem zmieniaj go, mówiąc, co ma się zmienić.

Fantasi uruchamiasz przez program uruchamiający aplikacje (`Super + Space`).

## Flowtunes

[Flowtunes](https://github.com/omacom/flowtunes) odtwarza niekończącą się muzykę w wybranym przez ciebie gatunku, tworzoną na twojej własnej maszynie przez lokalny model muzyczny.

Flowtunes uruchamiasz przez program uruchamiający aplikacje (`Super + Space`).

## Pinta

[Pinta](https://www.pinta-project.com/) to podstawowe narzędzie do edycji obrazów, które świetnie nadaje się do kadrowania, zmiany rozmiaru i innych podstawowych manipulacji. Tylko nie oczekuj alternatywy dla Photoshopa. Ale nadal ma Magic Wand i warstwy!

Pinta uruchamiasz przez program uruchamiający aplikacje (`Super + Space`).

## Aether

[Aether](https://github.com/bjarneo/aether) to aplikacja do tworzenia motywów, która potrafi wyciągnąć kolory z obrazu tła i zamienić je w kompletny, spójny motyw. To najłatwiejszy sposób, aby [stworzyć własny motyw](43-making-your-own-theme.md).

Aether uruchamiasz przez program uruchamiający aplikacje (`Super + Space`).

## LocalSend

[LocalSend](https://localsend.org/) pozwala wysyłać pliki na inne urządzenia w tej samej sieci, na których działa ta aplikacja, jak AirDrop od Apple. Jest jednak wieloplatformowy, więc możesz wysyłać pliki do i z Windows, macOS, Android, iOS i oczywiście Linux.

Menu Share możesz otworzyć za pomocą `Super + Ctrl + S` albo w _Trigger > Share_ w menu Omarchy. Daje ci cztery opcje:

- **Clipboard** wysyła to, co skopiowałeś, jako plik tekstowy. Świetne, aby przenieść link lub fragment na telefon bez wysyłania sobie e-maila.
- **File** otwiera selektor plików, w którym możesz wybrać kilka naraz.
- **Folder** wysyła cały katalog.
- **Receive** otwiera właściwy LocalSend, aby inne urządzenie mogło wysłać coś do ciebie.

To samo działa z terminala za pomocą `omarchy share clipboard`, `omarchy share file [path]` i `omarchy share folder [path]`. Pomiń ścieżkę, a dostaniesz selektor.

Możesz też wysyłać prosto z menedżera plików: kliknij prawym przyciskiem myszy dowolny wybór w Files i udostępnij go za pomocą LocalSend.

Zapora sieciowa Omarchy jest domyślnie zamknięta, z wyjątkiem portu LocalSend, więc działa to od razu po świeżej instalacji. Zobacz [bezpieczeństwo](48-security.md).

## LibreOffice

[LibreOffice](https://www.libreoffice.org/) to kompletny pakiet biurowy z procesorem tekstu, arkuszem kalkulacyjnym, prezentacjami, aplikacją do rysowania i nie tylko. Jest zgodny z plikami z Microsoft Office, więc to świetny sposób, aby móc otwierać te dokumenty Word.

LibreOffice uruchamiasz przez program uruchamiający aplikacje (`Super + Space`).

## Hype

[Hype](https://github.com/omacom/hype) to własna, banalnie prosta aplikacja Omarchy do prezentacji. Twoja prezentacja to jeden plik Markdown z obrazami i filmami obok niego: pisz każdy slajd pod podglądem na żywo, przeciągaj slajdy, aby ustawić ich kolejność, a potem prezentuj na pełnym ekranie lub eksportuj do PDF i PowerPoint. Przejmuje nawet twój motyw Omarchy.

Hype uruchamiasz przez program uruchamiający aplikacje (`Super + Space`). Naciśnij `?` w środku, aby zobaczyć każdy skrót.

## Signed

[Signed](https://github.com/omacom/signed) to własny, banalnie prosty sposób Omarchy na podpisywanie plików PDF i ich wypełnianie. Umieść swój zapisany podpis, tekst i dzisiejszą datę w dowolnym miejscu na stronie, a potem zapisz podpisaną kopię obok oryginału. Zobacz [Wypełnianie plików PDF](27-filling-out-pdfs.md), aby dowiedzieć się, jak to zrobić.

Signed uruchamiasz przez program uruchamiający aplikacje (`Super + Space`) albo otwierasz nim plik PDF z menedżera plików.

## Game Vibes

Game Vibes, w programie uruchamiającym aplikacje (`Super + Space`), to miejsce, w którym żyją małe gry Omarchy: Checkmate, gra w szachy 3D przeciwko znajomemu lub wbudowanemu przeciwnikowi; Cards, pasjans Klondike; Death Wish, pixelowo precyzyjna platformówka złożona z dziesięciu pokoi pełnych kolców i pił; oraz Neon Swarm, zręcznościowa strzelanka. Każda z nich to pojedyncza strona internetowa, która dopasowuje się do twojego motywu. Wybierz jedną strzałkami i `Enter`, a wróć do listy za pomocą `Esc` z ekranu tytułowego gry lub `Q`, gdy jest wstrzymana. Otwiera się na pełnym ekranie: `Super + F` zamienia ją w okno, a `Super + W` ją zamyka. Naciśnij `N` na liście, aby rozpocząć nową grę ze swoim agentem, lub `V` na grze, aby otworzyć ją z czatem agenta obok i dalej pracować nad nią na żywo.

Gry, które tworzysz z agentem, też się tutaj pojawiają: wybierz _Make something cool → Game_ w panelu agentów i opisz jedną z nich albo wskaż grę już obecną w Game Vibes, aby dalej nad nią pracować. Agent kopiuje ją do `~/Games/vibes`, gdzie możesz ją dowolnie zmieniać, i otwiera ją, gdy skończy. Możesz wykonać tę kopię samodzielnie za pomocą `omarchy games vibes copy <game>`. Gra udostępniona przez kogoś innego instaluje się jak motyw: wybierz _Install > Gaming > Game Vibes_ i wklej jej adres git albo uruchom `omarchy games vibes install <git-repo-url>`. _Remove > Gaming_ znowu ją usuwa, a _Update > Game Vibes Games_ pobiera nowe wersje. Gry korzystają z kopii three.js dołączonej do Omarchy, więc działają bez połączenia.

## Omacalc

[Omacalc](https://github.com/omacom-io/omacalc) to własny, banalnie prosty kalkulator Omarchy, który otwiera się w pływającym oknie.

Omacalc uruchamiasz za pomocą `Super + Shift + Q` (albo klawisza kalkulatora, jeśli twoja klawiatura go ma).

## Signal

[Signal](https://signal.org/) to pionier wiadomości szyfrowanych E2E i świetna opcja komunikacyjna dla każdego, kto wolałby nie przechodzić przez jeden z wielkich konglomeratów technologicznych.

Signal uruchamiasz za pomocą `Super + Shift + G`. Nie jest częścią instalacji podstawowej, więc gdy naciśniesz to po raz pierwszy, Omarchy zaproponuje ci jego zainstalowanie (jest też w _Install > Service_ w menu Omarchy).

## Omaview

[Omaview](https://github.com/omacom/omaview) to własna, banalnie prosta przeglądarka obrazów i odtwarzacz multimediów Omarchy: jedno okno dla twoich zdjęć, filmów i muzyki. Otwórz zdjęcie, a klawisze strzałek przechodzą po reszcie jego katalogu, `N` i `P` robią to dla czegokolwiek, a `Ctrl + M` pokazuje cały katalog jako siatkę. Pokazuje też zdjęcia HEIC, AVIF i JPEG XL i wznawia odtwarzanie wszystkiego długiego w miejscu, w którym skończyłeś.

Naciśnij `F`, aby przejść na pełny ekran, `E`, aby edytować obraz w Omasnap lub przyciąć film w Omacut, `Ctrl + P`, aby wydrukować obraz, i `Delete`, aby przenieść plik do Kosza (`Ctrl + Z` go przywraca). Naciśnij `?` w środku, aby zobaczyć każdy skrót.

Omaview uruchamiasz jako _Media Viewer_ przez program uruchamiający aplikacje (`Super + Space`) albo po prostu klikasz dwukrotnie obraz, film lub piosenkę w menedżerze plików.

## Omacut

[Omacut](https://github.com/omacom-io/omacut) to własny, banalnie prosty program Omarchy do przycinania wideo. Gdy potrzebujesz tylko odciąć początek i koniec klipu, przebija odpalanie pełnego edytora wideo.

Omacut uruchamiasz przez program uruchamiający aplikacje (`Super + Space`).

## Monologue

[Monologue](https://github.com/omacom/monologue) to własny, banalnie prosty rejestrator kamery internetowej Omarchy. Wybierz kamerę i mikrofon raz, a potem naciśnij `Space`, aby nagrywać, i ponownie, aby wstrzymać i wznowić to samo ujęcie. Zawsze nagrywa w najwyższej rozdzielczości twojej kamery, z miernikiem mikrofonu na żywo, abyś mógł sprawdzić poziomy przed rozpoczęciem.

Zatrzymaj ujęcie, a otworzy się od razu we wbudowanym edytorze. Kliknij dwukrotnie klip, aby go podzielić, przeciągnij uchwyty, aby przyciąć każdy fragment, i usuń części, których nie chcesz. Potem zapisz go jako MP4. Twoje oryginalne nagranie jest zachowywane, dopóki go nie odrzucisz, więc zawsze możesz wrócić i przyciąć je inaczej.

Monologue uruchamiasz przez program uruchamiający aplikacje (`Super + Space`).
