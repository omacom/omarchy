# Skróty klawiszowe

To jest zestawienie każdego skrótu klawiszowego skonfigurowanego przez Omarchy. Nie musisz uczyć się go na pamięć: `Super + K` pokazuje wszystkie główne skróty na ekranie (`Super + Alt + K` dla skrótów Tmux i `Super + Ctrl + K` dla skrótów Herdr). Jeśli dopiero zaczynasz, najpierw przeczytaj [okna i przestrzenie robocze](08-navigation.md).

Super to klawisz Windows na klawiaturze PC i Command na klawiaturze Mac.

## Jak ułożone są skróty klawiszowe

Każdy skrót klawiszowy znajduje się na jednej płaszczyźnie wyznaczonej przez jego modyfikatory, a każda płaszczyzna ma jedno zadanie. Dzięki temu skróty nie zlewają się ze sobą, a ty zwykle możesz zgadnąć, gdzie czegoś szukać.

| Płaszczyzna | Co się tam znajduje | Przykłady |
| --- | --- | --- |
| `Super + key` | System: okna, przestrzenie robocze, układy i główne menu | `Super + Space` menu Omarchy, `Super + W` zamknij okno, `Super + F` pełny ekran |
| `Super + Shift + key` | Aplikacje | `Super + Shift + B` przeglądarka, `Super + Shift + E` poczta e-mail, `Super + Shift + N` edytor |
| `Super + Ctrl + key` | Panele i menu systemowe | `Super + Ctrl + A` dźwięk, `Super + Ctrl + N` sieć, `Super + Ctrl + C` menu przechwytywania |
| `Super + Ctrl + Alt + key` | Szybkie akcje i komunikaty | `Super + Ctrl + Alt + T` pokaż czas, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` zrzut ekranu |

Dodanie `Alt` do skrótu daje ci wariant tej samej rzeczy, nigdy coś niezwiązanego:

- `Super + Shift + B` otwiera przeglądarkę; `Super + Shift + Alt + B` otwiera okno prywatne
- `Super + Shift + E` otwiera pocztę e-mail; `Super + Shift + Alt + E` rozpoczyna nową wiadomość
- `Super + F` przechodzi w pełny ekran; `Super + Alt + F` przechodzi na pełną szerokość
- `Super + Ctrl + C` otwiera menu przechwytywania; `Super + Ctrl + Alt + C` pomija menu i robi zrzut ekranu

Gdy dodajesz skrót klawiszowy:

1. Wybierz płaszczyznę na podstawie tego, co robi, a potem wybierz klawisz.
2. Nie przenoś istniejącego skrótu, żeby zrobić miejsce. Znajdź wolny klawisz na właściwej płaszczyźnie.
3. Używaj `Alt` tylko dla wariantu skrótu bez niego.

Kilka skrótów łamie te zasady, bo tak jest wygodnie. `Shift` ze strzałką lub `Tab` przenosi lub odwraca kolejność, zamiast otwierać aplikację, a `Print`, klawisze multimedialne, `Alt + Tab` i `Ctrl + Alt + Del` działają tak, jak działają wszędzie indziej. To wyjątki, nie wzorce do kopiowania.

Jeśli domyślny skrót ci nie odpowiada (powiedzmy, że chcesz `Super + Shift + S` do zrzutów ekranu jak w Windows), przypisz go ponownie w _Setup > Keyboard > Keybindings_ w menu Omarchy.

## Nawigacja

Zobacz [okna i przestrzenie robocze](08-navigation.md), gdzie znajdziesz omówienie tych skrótów.

### Menu i pomoc

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + Space` | Menu Omarchy (aplikacje i wszystko inne) |
| `Super + Alt + Space` | Siatka aplikacji |
| `Super + D` | Zacznij lub przestań rozmawiać z Omi (powiedz „stop”, aby zakończyć) |
| `Super + Escape` | Menu systemowe (uśpij, uruchom ponownie itd.) |
| `Super + Ctrl + L` | Zablokuj komputer |
| `Super + K` | Pokaż wszystkie skróty klawiszowe |
| `Super + Alt + K` | Pokaż skróty tmux |
| `Super + Ctrl + K` | Pokaż skróty herdr |
| `Super + I` | Przełącz język wprowadzania (gdy masz więcej niż jeden układ lub metodę wprowadzania) |
| `Super + Shift + I` | Przełącz język wprowadzania z powrotem |

### Okna i fokus

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + W` or `Super + Q` | Zamknij okno |
| `Ctrl + Alt + Del` | Zamknij wszystkie okna |
| `Super + M` | Zminimalizuj okno do docka |
| `Super + T` | Przełącz okno między trybem kafelkowym a pływającym |
| `Super + J` | Przełącz pozycję okna (poziomo/pionowo) |
| `Super + O` | Przełącz wyskakujące okno w tryb sticky'n'floating |
| `Super + F` | Przejdź w pełny ekran |
| `Super + Alt + F` | Przejdź na pełną szerokość |
| `Super + Ctrl + F` | Przejdź w pełny ekran wewnątrz okna |
| `Super + Arrow` | Przenieś fokus na okno w kierunku strzałki, przechodząc na monitor po tej stronie na krawędzi ekranu |
| `Super + Shift + Arrow` | Zamień okno z innym w kierunku strzałki, w tym z oknem na monitorze po tej stronie |
| `Super + Left Mouse` | Przeciągnij okno |
| `Super + Right Mouse` | Zmień rozmiar okna |
| `Alt + Tab` | Przełączaj w przód okna na aktywnej przestrzeni roboczej |
| `Alt + Shift + Tab` | Przełączaj wstecz okna na aktywnej przestrzeni roboczej |

### Układy

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + L` | Przełączaj kolejno układy dwindle, floating i scrolling |
| `Super + Alt + L` | Przełączaj kolejno układy w odwrotnej kolejności |

### Przestrzenie robocze

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + 1…9/0` | Przeskocz do konkretnej przestrzeni roboczej (0 to 10) na monitorze z fokusem |
| `Super + Tab` | Przeskocz do następnej przestrzeni roboczej na monitorze z fokusem |
| `Super + Shift + Tab` | Przeskocz do poprzedniej przestrzeni roboczej na monitorze z fokusem |
| `Super + Ctrl + Tab` | Przeskocz do wcześniejszej przestrzeni roboczej na monitorze z fokusem |
| `Super + Shift + 1…9/0` | Przenieś okno do przestrzeni roboczej na monitorze z fokusem |
| `Super + Shift + Alt + 1…9/0` | Przenieś okno do przestrzeni roboczej na monitorze z fokusem bez podążania za nim |
| `Super + Scroll Wheel` | Przewijaj przestrzenie robocze na monitorze z fokusem |
| `Super + S` | Przełącz pełny scratchpad |
| `Super + Alt + S` | Przenieś okno do pełnego scratchpada |
| `Super + U` | Pokaż lub ukryj przestrzeń roboczą agentów, gdzie agenci pracują, nie wchodząc ci w drogę |
| `Super + the key above Tab` (grave on US layouts) | Przełącz konsolę Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Przenieś okno do konsoli Quake |

Na touchpadzie przesunięcia trzema i czterema palcami przełączają przestrzenie robocze, przenoszą okna oraz otwierają menu i konsolę Quake; zobacz [klawiatura, mysz i trackpad](35-keyboard-mouse-trackpad.md), aby poznać gesty.

### Monitory i powiększenie

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Przenieś okno na monitor w tym kierunku |
| `Super + Shift + Alt + Arrows` | Przenieś przestrzeń roboczą na monitor w tym kierunku |
| `Ctrl + Alt + Tab`| Przełączaj fokus w przód między monitorami |
| `Ctrl + Alt + Shift + Tab`| Przełączaj fokus wstecz między monitorami |
| `Super + /` | Przechodź w przód przez opcje skalowania monitora |
| `Super + Alt + /` | Przechodź wstecz przez opcje skalowania monitora |
| `Super + Ctrl + Z` | Powiększ ekran (powtórz, aby powiększyć bardziej) |
| `Super + Ctrl + Alt + Z` | Pomniejsz ekran całkowicie |

### Zmiana rozmiaru okien

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + Minus` | Rozszerz okno w lewo |
| `Super + Equal` | Zwęź okno z lewej |
| `Super + Shift + Minus` | Zwęź okno do góry |
| `Super + Shift + Equal` | Rozszerz okno w dół |
| `Super + Alt + Minus/Equal` | Ta sama zmiana rozmiaru w mniejszych krokach |
| `Super + Ctrl + Minus/Equal` | Ta sama zmiana rozmiaru w większych krokach |
| `Super + Alt + Home` | Zapisz szerokość okna |
| `Super + Home` | Przywróć zapisaną szerokość okna |

Do zmiany rozmiaru służą dwa klawisze na prawo od 0, niezależnie od tego, co twoja klawiatura ma na nich nadrukowane: `-` i `=` na klawiaturach amerykańskich, `+` i `´` na duńskich i szwedzkich, `+` i `\` na norweskich, `ß` i `´` na niemieckich, `'` i `¡` na hiszpańskich oraz `-` i `^` na japońskich (JIS). `Super + K` wymienia je tak, jak są nadrukowane na twojej klawiaturze. Na JIS `Super + ^` to `Super + Equal`, natomiast `Super + Shift + -` (który wpisuje `=`) to `Super + Shift + Minus`. Skalowanie monitora i menedżer haseł używają `/`; na układach, które wpisują `/` tylko z Shift, jak większość europejskich, używają zamiast tego klawisza na lewo od prawego Shift (`-` na duńskich i niemieckich).

### Grupy okien

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + G` | Przełącz grupowanie okien |
| `Super + Alt + G` | Wyprowadź okno z grupy |
| `Super + Alt + Tab` | Przełączaj się między oknami w grupie |
| `Super + Alt + Shift + Tab` | Przełączaj się wstecz między oknami w grupie |
| `Super + Alt + Scroll Wheel` | Przełączaj się między oknami w grupie |
| `Super + Alt + 1/2/3/4/5` | Przeskocz do konkretnego okna w grupie |
| `Super + Alt + Arrow` | Przenieś okno do grupy w kierunku strzałki, w tym okno na monitorze po tej stronie |
| `Super + Ctrl + Left/Right` | Poruszaj się między oknami wewnątrz grupy kafelkowej |

## Sterowanie systemem

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel dźwięku    |
| `Super + Ctrl + B`           | Panel Bluetooth    |
| `Super + Ctrl + N`           | Panel Wi-Fi/sieci    |
| `Super + Ctrl + D`           | Panel ekranu    |
| `Super + Ctrl + P`           | Panel zasilania    |
| `Super + Ctrl + X`           | Panel agentów    |
| `Super + Ctrl + Alt + D`           | Panel kalendarza    |
| `Super + Ctrl + Alt + E`           | Panel zegara światowego    |
| `Super + Ctrl + 1-9`           | Przełącz panel paska według pozycji    |
| `Super + Ctrl + S` | Menu udostępniania (przez LocalSend) |
| `Super + Ctrl + C` | Menu przechwytywania (zrzut ekranu, nagrywanie, próbnik kolorów) |
| `Super + Ctrl + O` | Menu przełączników |
| `Super + Ctrl + H` | Menu sprzętu |
| `Super + Ctrl + E` | Wybierak emoji |
| `Super + Ctrl + .` | Transkoduj multimedia |
| `Super + Shift + Ctrl + A` | Uruchom swojego domyślnego agenta |
| `Power` key | Menu systemowe |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Regulacje

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Maksymalna jasność ekranu |
| `Shift + Brightness Down` | Minimalna jasność ekranu |
| `Alt + Brightness Up/Down` | Precyzyjne zmiany jasności co 1% |
| `Alt + Volume Up/Down` | Precyzyjne zmiany głośności co 1% |
| `Keyboard Brightness Up/Down` | Podświetlenie klawiatury jaśniej/ciemniej |
| `Keyboard Backlight` | Przełączaj kolejno poziomy podświetlenia klawiatury |
| `Ctrl + Brightness Up/Down` | Podświetlenie klawiatury jaśniej/ciemniej, na klawiaturach bez własnych klawiszy |
| `Mic Mute` | Wycisz mikrofon |
| `Shift + Mute` | Przełącz wyjście dźwięku |
| `Touchpad Toggle` | Włącz lub wyłącz touchpad |
| `Display` key | Przełączaj kolejno układ przestrzeni roboczej |
| `Alt + Play` | Następny utwór |
| `Alt + Shift + Play` | Poprzedni utwór |

## Uruchamianie aplikacji

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (menedżer agentów) |
| `Super + Shift + Return` or `Super + Shift + B`  | Przeglądarka    |
| `Super + Shift + Alt + B`           | Przeglądarka (prywatna/incognito)    |
| `Super + Shift + F`           | Menedżer plików    |
| `Super + Shift + Alt + F`           | Menedżer plików w cwd terminala    |
| `Super + Shift + M`           | Muzyka (Spotify)    |
| `Super + Shift + Alt + M`           | Muzyka (cliamp)    |
| `Super + Shift + /`           | Menedżer haseł (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Kalkulator (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, po zainstalowaniu)    |
| `Super + Shift + T`           | Aktywność (btop)    |
| `Super + Shift + N`           | Edytor (Plain lub wybrany przez ciebie domyślny)  |
| `Super + Shift + C`           | Kalendarz ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | Poczta e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nowa poczta e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | AI (ChatGPT)  |
| `Super + Shift + Alt + A`           | AI (Grok)  |
| `Super + Shift + G`           | Komunikator (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Komunikator (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Komunikator (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Pisanie (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nowy post) |
| `Super + Shift + Y`           | YouTube |

Zmień lub dodaj skróty klawiszowe w _Setup > Keyboard > Keybindings_.

W edycji chińskiej skróty do usług, które nie działają w Chinach kontynentalnych, prowadzą do ich lokalnych odpowiedników: `Super + Shift + A` otwiera DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap, a `Super + Shift + X` Weibo. Skróty do Spotify, Signal, HEY, WhatsApp, Google Messages i Google Photos pozostają tam nieprzypisane.

## Uniwersalny schowek

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + A`           | Zaznacz wszystko w aplikacjach obsługujących `Ctrl + A`    |
| `Super + C`           | Kopiuj    |
| `Super + X`           | Wytnij (nie w terminalu)    |
| `Super + V`           | Wklej    |
| `Super + Ctrl + V`           | Menedżer schowka    |

Te skróty działają wszędzie, także w terminalu. Zobacz [schowek](11-unified-clipboard-history.md).

## Przechwytywanie

| Skrót klawiszowy              | Funkcja                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Zrzut ekranu                      |
| `Super + Ctrl + Alt + C`            | Zrzut ekranu (ten sam zrzut, dla klawiatur bez klawisza Print Screen) |
| `Super + Ctrl + C` | Menu przechwytywania |
| `Alt + Print Screen`            | Nagrywanie ekranu                     |
| `Super + Shift + Ctrl + Alt + C` | Nagrywanie ekranu bez dźwięku, z pominięciem menu (naciśnij ponownie, aby zatrzymać) |
| `Super + Print Screen` | Próbnik kolorów |
| `Super + Ctrl + Print Screen` | Wyodrębnianie tekstu do schowka |
| `Super + Alt + [` | Zmniejsz nakładkę kamery internetowej podczas nagrywania |
| `Super + Alt + ]` | Powiększ nakładkę kamery internetowej podczas nagrywania |
| `Alt + Shift + L` | Kopiuj bieżący URL z aplikacji internetowej lub przeglądarki |
| `Alt + Shift + D` | Pobierz wideo z bieżącej strony do `~/Videos` |
| `Alt + Space` | Rozpocznij/zatrzymaj dyktowanie (wymaga _Setup > Dictation > Engine_) |
| `Right Alt` | Przytrzymaj, aby dyktować (wymaga _Setup > Dictation > Engine_) |

W przypadku nagrań ekranu skrót najpierw pyta, jaki dźwięk chcesz, a następnie rozpoczyna nagrywanie. Naciśnij go ponownie, aby zatrzymać. Szczegóły znajdziesz w [zrzuty ekranu i nagrywanie](14-screenshots-recording.md).

Wszystkie opcje przechwytywania są też dostępne w _Trigger > Capture_ w menu Omarchy (`Super + Space`).

## Powiadomienia

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + ,` | Działaj na najnowszym powiadomieniu: otwórz je lub naciśnij jego jedyny przycisk, wybierz jedną z jego opcji albo odrzuć je, gdy nie ma żadnej  |
| `Super + Shift + ,` | Odrzuć wszystkie powiadomienia |
| `Super + Ctrl + ,` | Steruj powiadomieniami klawiaturą  |
| `Super + Alt + ,` | Odrzuć najnowsze powiadomienie  |
| `Super + Shift + Alt + ,` | Otwórz historię powiadomień  |
| `Super + Ctrl + Alt + ,` | Przełącz wyciszanie powiadomień  |

## Styl

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Wybierz nowy motyw (także `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Wybierz tło motywu (także `Super + Ctrl + Space`) |
| `Super + Backspace` | Przełącz przezroczystość okna |
| `Super + Ctrl + Backspace` | Przełącz kwadratowe proporcje pojedynczego okna |

Dodaj własne obrazy tła w _Appearance > Background > Install_ w menu Omarchy.

Wszystkie opcje stylu są też dostępne w _Appearance_ w menu Omarchy (`Super + Space`).

## Przełączniki

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Przełącz blokowanie przy bezczynności |
| `Super + Ctrl + Delete` | Przełącz ekran laptopa wł./wył. |
| `Super + Ctrl + Alt + Delete` | Przełącz dublowanie ekranu laptopa |
| `Super + Shift + Space` | Przełącz górny pasek  |
| `Shift + Play` | Przełącz na następne źródło multimediów |
| `Super + Shift + Backspace` | Przełącz odstępy między oknami |
| `Super + Ctrl + Alt + F` | Przełącz pulpit na pełnym ekranie (górny pasek + odstępy między oknami) |

## Przypomnienia

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Ustaw przypomnienie  |
| `Super + Ctrl + Alt + R` | Zobacz wszystkie przypomnienia  |
| `Super + Ctrl + Shift + R` | Wyczyść wszystkie przypomnienia  |

## Komunikaty

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Pokaż czas jako powiadomienie  |
| `Super + Ctrl + Alt + B` | Pokaż baterię jako powiadomienie  |
| `Super + Ctrl + Alt + W` | Przełącz pogodę jako powiadomienie  |

## Tmux

Większość skrótów Tmux zaczyna się od klawisza prefiksu: naciśnij go, zwolnij, a potem naciśnij następny klawisz. Prefiksem jest `Ctrl + Space` (`Ctrl + B` też działa). Możesz zmienić te skróty w `~/.config/tmux/tmux.conf`. Zobacz [terminal](25-terminal.md#tmux), aby dowiedzieć się, czym jest Tmux.

### Panele

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Prefix + v` | Podziel panel obok (pionowo) |
| `Prefix + h` | Podziel panel poniżej (poziomo) |
| `Prefix + x` | Zabij panel |
| `Prefix + z` | Przełącz powiększenie panelu (pełny ekran) |
| `Alt + Return` | Podziel panel poniżej (bez prefiksu) |
| `Alt + Shift + Return` | Podziel panel obok (bez prefiksu) |
| `Alt + Escape` | Zabij panel (bez prefiksu) |
| `Ctrl + Alt + Arrows` | Poruszaj się między panelami |
| `Ctrl + Alt + Shift + Arrows` | Zmień rozmiar paneli |

### Okna

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nowe okno |
| `Prefix + k` | Zabij okno |
| `Prefix + r` | Zmień nazwę okna |
| `Alt + 1-9` | Przejdź do konkretnego okna |
| `Alt + Arrow Left/Right` | Poruszaj się między oknami |
| `Alt + Shift + Arrow Left/Right` | Przenieś okno w lewo/w prawo |

### Sesje

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nowa sesja |
| `Prefix + K` | Zabij sesję |
| `Prefix + R` | Zmień nazwę sesji |
| `Prefix + N` | Następna sesja |
| `Prefix + P` | Poprzednia sesja |
| `Alt + Arrow Up/Down` | Poruszaj się między sesjami |
| `Prefix + s` | Wyświetl listę sesji |
| `Prefix + d` | Odłącz się od sesji |

### Tryb kopiowania (w stylu vi)

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Prefix + [` | Wejdź w tryb kopiowania |
| `v` | Rozpocznij zaznaczanie (w trybie kopiowania) |
| `y` | Kopiuj zaznaczenie (w trybie kopiowania) |

### Ogólne

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Prefix + q` | Przeładuj konfigurację |
| `Prefix + ?` | Pokaż skróty Tmux |
| `Prefix + :` | Wiersz poleceń |

### Funkcje układu Tmux

Te funkcje muszą być uruchomione wewnątrz sesji Tmux. Zobacz [funkcje układu Tmux](25-terminal.md#tmux-layout-functions), aby zobaczyć, jak wygląda każda z nich.

| Polecenie | Funkcja |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Utwórz układ deweloperski z edytorem, AI i terminalem |
| `tdlm <ai> [<second_ai>]` | Utwórz układ deweloperski dla każdego podkatalogu |
| `tds` | Utwórz kwadrat deweloperski z edytorem, obserwatorem diff, terminalem i opencode |
| `tsl <count> <command>` | Utwórz układ roju z wieloma panelami |

## Terminal Ghostty

Ghostty to jeden z [terminali](25-terminal.md), które możesz zainstalować przez _Install > Terminal_ w menu Omarchy.

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nowy podział poniżej |
| `Ctrl + Shift + O` | Nowy podział obok |
| `Ctrl + Alt + Arrows` | Poruszaj się między podziałami |
| `Super + Ctrl + Shift + Arrows` | Zmień rozmiar podziału o 10 linii |
| `Super + Ctrl + Shift + Alt + Arrows` | Zmień rozmiar podziału o 100 linii |
| `Ctrl + Shift + T` | Nowa karta  |
| `Ctrl + Shift + Arrows` | Poruszaj się między kartami |
| `Alt + Numbers` | Przejdź do konkretnej karty |
| `Shift + Pg Up/Down` | Przewijaj historię |
| `Ctrl + Left mouse` | Otwórz link w przeglądarce |

## Menedżer plików

| Skrót klawiszowy              | Funkcja                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Przejdź do ścieżki                     |
| `Space`               | Podgląd pliku (nawigacja strzałkami) |
| `Alt + Up`       | Przejdź w górę do folderu nadrzędnego        |

## Neovim (w/ lazyvim)

### Nawigacja

| Skrót klawiszowy                   | Funkcja                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Pokaż opcje poleceń            |
| `Space Space`              | Otwórz plik przez wyszukiwanie rozmyte      |
| `Space E`                  | Przełącz pasek boczny                  |
| `Space G G`                | Pokaż kontrolki git               |
| `Space S G`                | Przeszukaj zawartość pliku             |
| `Ctrl + W W`               | Przeskakuj między paskiem bocznym a edytorem |
| `Ctrl + Left/right arrow`  | Zmień rozmiar paska bocznego          |
| `Shift + H`                      | Przejdź do lewej karty pliku             |
| `Shift + L`                      | Przejdź do prawej karty pliku            |
| `Space B D`                | Zamknij kartę pliku                  |

### W pasku bocznym

| Skrót klawiszowy                   | Funkcja                        |
| ------------------------ | ------------------------------- |
| `A`                        | Dodaj nowy plik w katalogu nadrzędnym      |
| `Shift + A`                | Dodaj nowy podkatalog w katalogu nadrzędnym    |
| `D`                        | Usuń zaznaczony plik/katalog     |
| `M`                        | Przenieś zaznaczony plik/katalog       |
| `R`                        | Zmień nazwę zaznaczonego pliku/katalogu     |
| `?`                        | Pokaż pomoc dla wszystkich poleceń      |

[Zobacz wszystkie skróty Neovim skonfigurowane przez LazyVim](https://www.lazyvim.org/keymaps).

## Szybkie emoji

Możesz użyć `Super + Ctrl + E`, aby pokazać kompletny wybierak emoji, który wpisuje twój wybór bezpośrednio do używanej aplikacji, albo skorzystać z tych opcji szybkiego dostępu. Naciśnij `Shift + CapsLock`, zwolnij, a potem wpisz dwa następujące klawisze.

| Skrót klawiszowy       | EM | Wskazówka       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | uśmiech      |
| `Shift + CapsLock M C` | 😂 | płacz        |
| `Shift + CapsLock M L` | 😍 | miłość       |
| `Shift + CapsLock M V` | ✌️ | zwycięstwo    |
| `Shift + CapsLock M H` | ❤️ | serce      |
| `Shift + CapsLock M Y` | 👍 | tak        |
| `Shift + CapsLock M N` | 👎 | nie         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | życzenie       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | pocałunek       |
| `Shift + CapsLock M E` | 🙄 | przewracanie oczami    |
| `Shift + CapsLock M I` | 😉 | mrugnięcie       |
| `Shift + CapsLock M P` | 🙏 | modlitwa |
| `Shift + CapsLock M D` | 🤤 | ślinienie      |
| `Shift + CapsLock M M` | 💰 | pieniądze      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toast      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | powitanie |
| `Shift + CapsLock M A` |💪 | ramię |
| `Shift + CapsLock M B` |🤯 | wybuch |

## Szybkie uzupełnienia

| Skrót klawiszowy       | Uzupełnienie       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Twoje imię (podane podczas konfiguracji)  |
| `Shift + CapsLock Space E` | Twój adres e-mail (podany podczas konfiguracji)  |

Możesz dodać więcej własnych, edytując `~/.XCompose`, a następnie uruchamiając `omarchy restart xcompose` w terminalu, aby zmiany zostały wczytane.
