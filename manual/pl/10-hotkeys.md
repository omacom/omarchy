# Skróty klawiszowe

To jest zestawienie wszystkich skrótów klawiszowych skonfigurowanych w Omarchy. Nie musisz uczyć się go na pamięć: `Super + K` pokazuje wszystkie główne skróty na ekranie (`Super + Alt + K` dla skrótów Tmux i `Super + Ctrl + K` dla skrótów Herdr). Jeśli dopiero zaczynasz, najpierw przeczytaj [okna i obszary robocze](08-navigation.md).

Super to klawisz Windows na klawiaturze PC i Command na klawiaturze Mac.

## Jak ułożone są skróty klawiszowe

Każdy skrót klawiszowy znajduje się na płaszczyźnie wyznaczonej przez swoje modyfikatory, a każda płaszczyzna ma jedno zadanie. To właśnie zapobiega zlewaniu się skrótów ze sobą i oznacza, że zwykle możesz zgadnąć, gdzie coś się znajduje.

| Płaszczyzna | Co na niej jest | Przykłady |
| --- | --- | --- |
| `Super + key` | System: okna, obszary robocze, układy i podstawowe menu | `Super + Space` menu Omarchy, `Super + W` zamknij okno, `Super + F` pełny ekran |
| `Super + Shift + key` | Aplikacje | `Super + Shift + B` przeglądarka, `Super + Shift + E` e-mail, `Super + Shift + N` edytor |
| `Super + Ctrl + key` | Panele i menu systemowe | `Super + Ctrl + A` audio, `Super + Ctrl + N` sieć, `Super + Ctrl + C` menu przechwytywania |
| `Super + Ctrl + Alt + key` | Szybkie akcje i komunikaty | `Super + Ctrl + Alt + T` pokaż czas, `Super + Ctrl + Alt + B` bateria, `Super + Ctrl + Alt + C` zrzut ekranu |

Dodanie `Alt` do skrótu daje ci wariant tego samego, nigdy coś niezwiązanego:

- `Super + Shift + B` otwiera przeglądarkę; `Super + Shift + Alt + B` otwiera okno prywatne
- `Super + Shift + E` otwiera e-mail; `Super + Shift + Alt + E` zaczyna nowy
- `Super + F` przechodzi do pełnego ekranu; `Super + Alt + F` przechodzi do pełnej szerokości
- `Super + Ctrl + C` otwiera menu przechwytywania; `Super + Ctrl + Alt + C` pomija menu i robi zrzut ekranu

Podczas dodawania skrótu klawiszowego:

1. Wybierz płaszczyznę na podstawie tego, co robi, a potem wybierz klawisz.
2. Nie przesuwaj istniejącego skrótu, żeby zrobić miejsce. Znajdź wolny klawisz na właściwej płaszczyźnie.
3. Używaj `Alt` tylko dla wariantu skrótu bez niego.

Kilka skrótów łamie te zasady, bo tak jest wygodniej. `Shift` ze strzałką lub `Tab` przesuwa lub odwraca zamiast otwierać aplikację, a `Print`, klawisze multimedialne, `Alt + Tab` i `Ctrl + Alt + Del` działają tak, jak wszędzie indziej. To wyjątki, nie wzorce do naśladowania.

Jeśli domyślny skrót ci nie odpowiada (na przykład chcesz `Super + Shift + S` do zrzutów ekranu, jak w Windows), przypisz go ponownie w _Setup > Keyboard > Keybindings_ w menu Omarchy.

## Nawigacja

Zobacz [okna i obszary robocze](08-navigation.md), gdzie znajdziesz omówienie tych skrótów.

### Menu i pomoc

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + Space` | Menu Omarchy (aplikacje i cała reszta) |
| `Super + Alt + Space` | Siatka aplikacji |
| `Super + Escape` | Menu systemowe (uśpienie, ponowne uruchomienie itd.) |
| `Super + Ctrl + L` | Zablokuj komputer |
| `Super + K` | Pokaż wszystkie skróty klawiszowe |
| `Super + Alt + K` | Pokaż skróty klawiszowe tmux |
| `Super + Ctrl + K` | Pokaż skróty klawiszowe herdr |
| `Super + I` | Przełącz język wprowadzania (przy więcej niż jednym układzie lub metodzie wprowadzania) |
| `Super + Shift + I` | Przełącz język wprowadzania z powrotem |

### Okna i fokus

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + W` or `Super + Q` | Zamknij okno |
| `Ctrl + Alt + Del` | Zamknij wszystkie okna |
| `Super + M` | Zminimalizuj okno do docka |
| `Super + T` | Przełącz okno między trybem kafelkowym a swobodnym |
| `Super + J` | Przełącz pozycję okna (pozioma/pionowa) |
| `Super + O` | Przełącz wyskakujące okno w tryb sticky'n'floating |
| `Super + F` | Przejdź do pełnego ekranu |
| `Super + Alt + F` | Przejdź do pełnej szerokości |
| `Super + Ctrl + F` | Przejdź do pełnego ekranu wewnątrz okna |
| `Super + Arrow` | Przesuń fokus na okno w kierunku strzałki, przechodząc do monitora po tej stronie na krawędzi ekranu |
| `Super + Shift + Arrow` | Zamień okno z innym w kierunku strzałki, w tym z oknem na monitorze po tej stronie |
| `Super + Left Mouse` | Przeciągaj okno |
| `Super + Right Mouse` | Zmień rozmiar okna |
| `Alt + Tab` | Przechodź w przód przez okna w aktywnym obszarze roboczym |
| `Alt + Shift + Tab` | Przechodź w tył przez okna w aktywnym obszarze roboczym |

### Układy

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + L` | Przechodź przez układy dwindle, floating i scrolling |
| `Super + Alt + L` | Przechodź przez układy w odwrotnej kolejności |

### Obszary robocze

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + 1…9/0` | Przejdź do określonego obszaru roboczego (0 to 10) na monitorze z fokusem |
| `Super + Tab` | Przejdź do następnego obszaru roboczego na monitorze z fokusem |
| `Super + Shift + Tab` | Przejdź do poprzedniego obszaru roboczego na monitorze z fokusem |
| `Super + Ctrl + Tab` | Przejdź do poprzednio używanego obszaru roboczego na monitorze z fokusem |
| `Super + Shift + 1…9/0` | Przenieś okno do obszaru roboczego na monitorze z fokusem |
| `Super + Shift + Alt + 1…9/0` | Przenieś okno do obszaru roboczego na monitorze z fokusem bez podążania za nim |
| `Super + Scroll Wheel` | Przewijaj obszary robocze na monitorze z fokusem |
| `Super + S` | Przełącz pełny scratchpad |
| `Super + Alt + S` | Przenieś okno do pełnego scratchpada |
| `Super + the key above Tab` (grave on US layouts) | Przełącz konsolę Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Przenieś okno do konsoli Quake |

Na touchpadzie gesty przesunięcia trzema i czterema palcami przełączają obszary robocze, przenoszą okna oraz otwierają menu i konsolę Quake; zobacz [klawiatura, mysz i trackpad](35-keyboard-mouse-trackpad.md), aby poznać gesty.

### Monitory i powiększenie

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Przenieś okno na monitor w tym kierunku |
| `Super + Shift + Alt + Arrows` | Przenieś obszar roboczy na monitor w tym kierunku |
| `Ctrl + Alt + Tab`| Przechodź fokus w przód przez monitory |
| `Ctrl + Alt + Shift + Tab`| Przechodź fokus w tył przez monitory |
| `Super + /` | Przechodź w przód przez opcje skalowania monitora |
| `Super + Alt + /` | Przechodź w tył przez opcje skalowania monitora |
| `Super + Ctrl + Z` | Powiększ ekran (powtórz, aby powiększyć bardziej) |
| `Super + Ctrl + Alt + Z` | Całkowicie oddal ekran |

### Zmiana rozmiaru okien

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + Minus` | Rozszerz okno w lewo |
| `Super + Equal` | Zwęź okno w lewo |
| `Super + Shift + Minus` | Zwęź okno w górę |
| `Super + Shift + Equal` | Rozszerz okno w dół |
| `Super + Alt + Minus/Equal` | Ta sama zmiana rozmiaru w mniejszych krokach |
| `Super + Ctrl + Minus/Equal` | Ta sama zmiana rozmiaru w większych krokach |
| `Super + Alt + Home` | Zapisz szerokość okna |
| `Super + Home` | Przywróć zapisaną szerokość okna |

Zmiana rozmiaru używa dwóch klawiszy na prawo od 0, niezależnie od tego, co twoja klawiatura na nich drukuje: `-` i `=` na klawiaturach US, `+` i `´` na duńskich i szwedzkich, `+` i `\` na norweskich, `ß` i `´` na niemieckich, `'` i `¡` na hiszpańskich oraz `-` i `^` na japońskich (JIS). `Super + K` wyświetla je tak, jak drukuje je twoja klawiatura. W JIS `Super + ^` to `Super + Equal`, natomiast `Super + Shift + -` (który wpisuje `=`) to `Super + Shift + Minus`. Skalowanie monitora i menedżer haseł używają `/`; w układach, które wpisują `/` tylko z Shift, jak większość europejskich, używają zamiast tego klawisza na lewo od prawego Shift (`-` na duńskich i niemieckich).

### Grupy okien

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + G` | Przełącz grupowanie okien |
| `Super + Alt + G` | Wyprowadź okno z grupy |
| `Super + Alt + Tab` | Przechodź między oknami w grupie |
| `Super + Alt + Shift + Tab` | Przechodź w tył między oknami w grupie |
| `Super + Alt + Scroll Wheel` | Przechodź między oknami w grupie |
| `Super + Alt + 1/2/3/4/5` | Przejdź do określonego okna w grupie |
| `Super + Alt + Arrow` | Przenieś okno do grupy w kierunku strzałki, w tym okno na monitorze po tej stronie |
| `Super + Ctrl + Left/Right` | Przechodź między oknami wewnątrz grupy kafelkowej |

## Sterowanie systemem

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panel audio    |
| `Super + Ctrl + B`           | Panel Bluetooth    |
| `Super + Ctrl + N`           | Panel Wi-Fi/sieci    |
| `Super + Ctrl + D`           | Panel wyświetlacza    |
| `Super + Ctrl + P`           | Panel zasilania    |
| `Super + Ctrl + X`           | Panel agentów    |
| `Super + Ctrl + Alt + D`           | Panel kalendarza    |
| `Super + Ctrl + Alt + E`           | Panel zegara światowego    |
| `Super + Ctrl + 1-9`           | Przełącz panel paska według pozycji    |
| `Super + Ctrl + S` | Menu udostępniania (przez LocalSend) |
| `Super + Ctrl + C` | Menu przechwytywania (zrzut ekranu, nagrywanie, próbnik kolorów) |
| `Super + Ctrl + O` | Menu przełączników |
| `Super + Ctrl + H` | Menu sprzętu |
| `Super + Ctrl + E` | Selektor emoji |
| `Super + Ctrl + .` | Transkoduj multimedia |
| `Super + Shift + Ctrl + A` | Uruchom domyślnego agenta |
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
| `Keyboard Backlight` | Przechodź przez poziomy podświetlenia klawiatury |
| `Ctrl + Brightness Up/Down` | Podświetlenie klawiatury jaśniej/ciemniej, na klawiaturach bez własnych klawiszy |
| `Mic Mute` | Wycisz mikrofon |
| `Shift + Mute` | Przełącz wyjście audio |
| `Touchpad Toggle` | Włącz lub wyłącz touchpad |
| `Display` key | Przechodź przez układy obszaru roboczego |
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
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nowy e-mail ([HEY](https://hey.com/))  |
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

W edycji China skróty do usług, które nie działają w Chinach kontynentalnych, prowadzą do ich lokalnych odpowiedników: `Super + Shift + A` otwiera DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap, a `Super + Shift + X` Weibo. Skróty do Spotify, Signal, HEY, WhatsApp, Google Messages i Google Photos pozostają tam nieprzypisane.

## Uniwersalny schowek

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + A`           | Zaznacz wszystko w aplikacjach obsługujących `Ctrl + A`    |
| `Super + C`           | Kopiuj    |
| `Super + X`           | Wytnij (nie w terminalu)    |
| `Super + V`           | Wklej    |
| `Super + Ctrl + V`           | Menedżer schowka    |

Działają wszędzie, w tym w terminalu. Zobacz [schowek](11-unified-clipboard-history.md).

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
| `Alt + Shift + L` | Kopiuj bieżący URL z aplikacji webowej lub przeglądarki |
| `Alt + Shift + D` | Pobierz wideo z bieżącej strony do `~/Videos` |
| `Alt + Space` | Rozpocznij/zatrzymaj dyktowanie (wymaga _Setup > Defaults > Dictation_) |
| `Right Alt` | Przytrzymaj, aby dyktować (wymaga _Setup > Defaults > Dictation_) |

W przypadku nagrywania ekranu skrót najpierw pyta, jaki dźwięk chcesz, a potem rozpoczyna nagrywanie. Naciśnij go ponownie, aby zatrzymać. Zobacz [zrzuty ekranu i nagrywanie](14-screenshots-recording.md), aby poznać szczegóły.

Wszystkie opcje przechwytywania są też dostępne w _Trigger > Capture_ w menu Omarchy (`Super + Space`).

## Powiadomienia

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + ,` | Działaj na najnowszym powiadomieniu: otwórz je lub naciśnij jego jedyny przycisk, wybierz spośród jego opcji albo odrzuć je, gdy nie ma żadnych  |
| `Super + Shift + ,` | Odrzuć wszystkie powiadomienia |
| `Super + Ctrl + ,` | Steruj powiadomieniami za pomocą klawiatury  |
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

Dodaj własne obrazy tła za pomocą _Install > Style > Background_ w menu Omarchy.

Wszystkie opcje stylu są też dostępne w _Appearance_ w menu Omarchy (`Super + Space`).

## Przełączniki

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Przełącz blokowanie przy bezczynności |
| `Super + Ctrl + Delete` | Przełącz wyświetlacz laptopa włączony/wyłączony |
| `Super + Ctrl + Alt + Delete` | Przełącz dublowanie wyświetlacza laptopa |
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

Większość skrótów klawiszowych Tmux zaczyna się od klawisza prefiksu: naciśnij go, puść, a potem naciśnij następny klawisz. Prefiks to `Ctrl + Space` (`Ctrl + B` też działa). Możesz zmienić te skróty w `~/.config/tmux/tmux.conf`. Zobacz [terminal](25-terminal.md#tmux), aby dowiedzieć się, czym jest Tmux.

### Panele

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Prefix + v` | Podziel panel obok (w pionie) |
| `Prefix + h` | Podziel panel poniżej (w poziomie) |
| `Prefix + x` | Zabij panel |
| `Prefix + z` | Przełącz powiększenie panelu (pełny ekran) |
| `Alt + Return` | Podziel panel poniżej (bez prefiksu) |
| `Alt + Shift + Return` | Podziel panel obok (bez prefiksu) |
| `Alt + Escape` | Zabij panel (bez prefiksu) |
| `Ctrl + Alt + Arrows` | Przechodź między panelami |
| `Ctrl + Alt + Shift + Arrows` | Zmieniaj rozmiar paneli |

### Okna

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nowe okno |
| `Prefix + k` | Zabij okno |
| `Prefix + r` | Zmień nazwę okna |
| `Alt + 1-9` | Przejdź do określonego okna |
| `Alt + Arrow Left/Right` | Przechodź między oknami |
| `Alt + Shift + Arrow Left/Right` | Przenieś okno w lewo/w prawo |

### Sesje

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nowa sesja |
| `Prefix + K` | Zabij sesję |
| `Prefix + R` | Zmień nazwę sesji |
| `Prefix + N` | Następna sesja |
| `Prefix + P` | Poprzednia sesja |
| `Alt + Arrow Up/Down` | Przechodź między sesjami |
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
| `Prefix + ?` | Pokaż skróty klawiszowe Tmux |
| `Prefix + :` | Wiersz poleceń |

### Funkcje układu Tmux

Te funkcje muszą być uruchamiane wewnątrz sesji Tmux. Zobacz [funkcje układu Tmux](25-terminal.md#tmux-layout-functions), aby zobaczyć, jak wygląda każda z nich.

| Polecenie | Funkcja |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Utwórz układ deweloperski z edytorem, AI i terminalem |
| `tdlm <ai> [<second_ai>]` | Utwórz układ deweloperski dla każdego podkatalogu |
| `tds` | Utwórz kwadrat deweloperski z edytorem, obserwatorem diff, terminalem i opencode |
| `tsl <count> <command>` | Utwórz układ roju z wieloma panelami |

## Terminal Ghostty

Ghostty to jeden z [terminali](25-terminal.md), które możesz zainstalować za pomocą _Install > Terminal_ w menu Omarchy.

| Skrót klawiszowy                  | Funkcja              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nowy podział poniżej |
| `Ctrl + Shift + O` | Nowy podział obok |
| `Ctrl + Alt + Arrows` | Przechodź między podziałami |
| `Super + Ctrl + Shift + Arrows` | Zmień rozmiar podziału o 10 wierszy |
| `Super + Ctrl + Shift + Alt + Arrows` | Zmień rozmiar podziału o 100 wierszy |
| `Ctrl + Shift + T` | Nowa karta  |
| `Ctrl + Shift + Arrows` | Przechodź między kartami |
| `Alt + Numbers` | Przejdź do określonej karty |
| `Shift + Pg Up/Down` | Przewijaj historię |
| `Ctrl + Left mouse` | Otwórz link w przeglądarce |

## Menedżer plików

| Skrót klawiszowy              | Funkcja                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Przejdź do ścieżki                     |
| `Space`               | Podgląd pliku (strzałki nawigują) |
| `Alt + Up`       | Przejdź w górę do folderu nadrzędnego        |

## Neovim (w/ lazyvim)

### Nawigacja

| Skrót klawiszowy                   | Funkcja                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Pokaż opcje poleceń            |
| `Space Space`              | Otwórz plik przez wyszukiwanie rozmyte      |
| `Space E`                  | Przełącz pasek boczny                  |
| `Space G G`                | Pokaż sterowanie git               |
| `Space S G`                | Szukaj w zawartości pliku             |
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
| `D`                        | Usuń podświetlony plik/katalog     |
| `M`                        | Przenieś podświetlony plik/katalog       |
| `R`                        | Zmień nazwę podświetlonego pliku/katalogu     |
| `?`                        | Pokaż pomoc dla wszystkich poleceń      |

[Zobacz wszystkie skróty klawiszowe Neovim skonfigurowane przez LazyVim](https://www.lazyvim.org/keymaps).

## Szybkie emoji

Możesz użyć `Super + Ctrl + E`, aby pokazać kompletny selektor emoji, który wpisuje twój wybór prosto do aplikacji, w której jesteś, albo możesz użyć tych opcji szybkiego dostępu. Naciśnij `Shift + CapsLock`, puść, a potem wpisz dwa następujące klawisze.

| Skrót klawiszowy       | EM | Podpowiedź       |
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
| `Shift + CapsLock M D` | 🤤 | ślinienie się      |
| `Shift + CapsLock M M` | 💰 | pieniądze      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | toast      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | powitanie |
| `Shift + CapsLock M A` |💪 | ramię |
| `Shift + CapsLock M B` |🤯 | wysadzenie głowy |

## Szybkie uzupełnienia

| Skrót klawiszowy       | Uzupełnienie       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (mdash)   |
| `Shift + CapsLock Space N` | Twoje imię i nazwisko (jak wpisano podczas konfiguracji)  |
| `Shift + CapsLock Space E` | Twój e-mail (jak wpisano podczas konfiguracji)  |

Możesz dodać więcej własnych, edytując `~/.XCompose`, a potem uruchamiając `omarchy restart xcompose` w terminalu, aby zmiany zostały wykryte.
