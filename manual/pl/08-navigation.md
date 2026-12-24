# Okna i obszary robocze

Omarchy to kafelkowy pulpit: okna układają się tak, aby wypełnić ekran, zamiast nachodzić na siebie, a poruszasz się między nimi oraz między obszarami roboczymi (wirtualnymi pulpitami) z klawiatury. Wszystko w Omarchy odbywa się przez klawiaturę. _WSZYSTKO!_

Gdy system uruchamia się po raz pierwszy, dostajesz pusty obszar roboczy z górnym paskiem i dokiem i możesz kliknąć aplikację w doku albo logo Omarchy na górnym pasku. Ale szybki sposób to nacisnąć `Super + Space`, aby odsłonić menu Omarchy, a stąd możesz zrobić niemal wszystko.

![Pusty obszar roboczy z górnym paskiem u góry i dokiem przypiętych aplikacji na dole](images/navigation-dock.webp)

Ale menu Omarchy nie jest nawet przeznaczone jako główny sposób obsługi systemu przez większość czasu. Możesz być szybszy niż to! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do pojedynczych skrótów klawiszowych. Terminal uruchamiasz za pomocą `Super + Return`, a przeglądarkę za pomocą `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz magię kafelkowania Hyprland w akcji:

![Przeglądarka i terminal ułożone kafelkowo obok siebie](images/navigation-browser-terminal.webp)

Następnie możesz nacisnąć `Super + J`, aby ułożyć je jedno na drugim zamiast obok siebie:

![Przeglądarka ułożona na terminalu](images/navigation-stacked.webp)

Naciśnij `Super + J` ponownie, aby przywrócić je do pozycji obok siebie. Następnie spróbuj `Super + Shift + Arrow Right` w przeglądarce, aby zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, aby uruchomić Activity Monitor. Pojawi się jako pływające okno, z paskiem tytułu, za który można je przeciągać, oraz przyciskami do minimalizacji, maksymalizacji, kafelkowania i zamykania. Każde pływające okno dostaje taki pasek, gdziekolwiek się znajduje. Możesz je ukafelkować za pomocą jego przycisku kafelkowania lub `Super + T` (i nacisnąć to ponownie, aby znów stało się pływające, ponieważ ukafelkowane okno nie ma paska tytułu). Teraz naciśnij `Super + Shift + F`, aby otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

![Cztery ukafelkowane okna: przeglądarka, terminal, Activity Monitor i menedżer plików](images/navigation-fourway-tiling.webp)

### Poruszanie się

Oto skróty klawiszowe, których będziesz używać przez cały dzień. Pełna lista znajduje się w [skrótach klawiszowych](10-hotkeys.md), a `Super + K` pokazuje ją na ekranie.

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + Arrow` | Przenosi fokus na okno w tym kierunku. Kursor przesuwa się do jego środka, a na krawędzi ekranu fokus przechodzi dalej na monitor po tej stronie |
| `Super + Shift + Arrow` | Zamienia okno z oknem w tym kierunku |
| `Super + 2` | Przechodzi do drugiego obszaru roboczego |
| `Super + Shift + 2` | Przenosi aktywne okno do drugiego obszaru roboczego (`Super + Shift + 1` przenosi je z powrotem) |
| `Super + Shift + Alt + 2` | Przenosi aktywne okno do drugiego obszaru roboczego bez przełączania się na niego |
| `Super + W` lub `Super + Q` | Zamyka okno |
| `Ctrl + Alt + Delete` | Zamyka wszystkie okna |
| `Super + F` | Pełny ekran |
| `Super + Alt + F` | Pełna szerokość, z zachowaniem górnego paska |
| `Super + Ctrl + F` | Pełny ekran wewnątrz okna (dobre do YouTube!) |

Jeśli przytrzymasz `Super` i klikniesz okno myszą, będziesz mógł zmienić jego położenie. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

### Więcej niż jeden monitor

Przy więcej niż jednym monitorze każdy monitor ma własne obszary robocze od 1 do 10, a górny pasek każdego monitora pokazuje jego własne obszary robocze oraz ten, który aktualnie wyświetla.

- `Super + 2` przechodzi do drugiego obszaru roboczego monitora, na którym jesteś.
- `Super + Tab` przełącza kolejno obszary robocze na monitorze, na którym jesteś.
- `Super + Shift + Ctrl + Arrows` przenosi okno, na którym jesteś, na monitor w tym kierunku, na obszar roboczy, który ten monitor wyświetla.
- `Super + Shift + Alt + Arrows` przenosi obszar roboczy, na którym jesteś, na monitor w tym kierunku, gdzie zajmuje on ten sam numer, jeśli jest wolny.

Monitor zachowuje swoje obszary robocze, gdy go odłączysz: dołączają one do innego ekranu, ponumerowane po tych, które on już ma, i wracają pod swoje stare numery, gdy monitor powraca.

### Układ dwindle a układ przewijany

Domyślny układ Omarchy nazywa się dwindle. Utrzymuje wszystkie okna otwarte na jednym obszarze roboczym cały czas widoczne, nawet jeśli musi je zmniejszyć.

![Układ dwindle z trzema oknami dzielącymi jeden obszar roboczy](images/navigation-dwindle-layout.webp)

Ale możesz też zdecydować się zmienić obszar roboczy w układ przewijany, w którym okna są ustawione obok siebie, poza widoczną krawędzią wyświetlacza. Albo możesz uczynić go pływającym, w którym okna swobodnie nachodzą na siebie i umieszczasz je samodzielnie.

![Układ przewijany z dwoma oknami o pełnej wysokości i informacją, że układ obszaru roboczego jest ustawiony na przewijany](images/navigation-scrolling-layout.webp)

Naciśnięcie `Super + L` zmienia pojedynczy obszar roboczy na pływający, ponowne naciśnięcie zmienia go na przewijany, a trzecie naciśnięcie przywraca go do dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę.

Górny pasek oznacza obszar roboczy, na którym jesteś, jego układem: kwadrat dla dwindle, trójkąt dla pływającego i koło dla przewijanego. Kliknięcie tego oznaczenia również przełącza układ, podobnie jak klawisz wyświetlania na laptopach, które taki posiadają.

Wybór dotyczy każdego obszaru roboczego z osobna i zostaje zachowany. Możesz więc trzymać obszar roboczy 1 na dwindle do przeglądania, a obszar roboczy 2 na przewijanym do kodu, i wrócą w ten sposób po ponownym uruchomieniu.

Okno, które i tak pływa (takie, które wypiąłeś za pomocą `Super + T`, lub aplikacja, która zawsze otwiera się jako pływająca), pozostaje pływające, gdy obszar roboczy wraca do kafelkowania.

### Domyślny układ

Nowe obszary robocze oraz wszystkie, którym nie nadałeś własnego układu za pomocą `Super + L`, używają domyślnego układu. Wybierz go w _Wygląd > Układ obszaru roboczego_: Kafelkowy, Pływający lub Przewijany. `omarchy hyprland workspace layout default scrolling` ustawia go z terminala.

Zmiana domyślnego układu resetuje do niego każdy obszar roboczy bez okien, natomiast obszar z oknami zachowuje układ, który ma. Okno zminimalizowane do doku nadal liczy się jako okno na obszarze roboczym, który opuściło.

### Pływające obszary robocze

Pływający obszar roboczy działa jak tradycyjny pulpit: okna nachodzą na siebie, a ty samodzielnie je przesuwasz i zmieniasz ich rozmiar. Każde okno dostaje pasek tytułu w kolorach twojego motywu, z przyciskami do minimalizacji, maksymalizacji, kafelkowania i zamykania.

![Pływający obszar roboczy z nachodzącymi na siebie oknami, każde z paskiem tytułu oraz przyciskami minimalizacji, maksymalizacji, kafelkowania i zamykania](images/navigation-floating-workspace.webp)

- Kliknij okno, aby wysunąć je na pierwszy plan.
- Zmieniaj jego rozmiar od dowolnej krawędzi lub rogu.
- Kliknij dwukrotnie pasek tytułu, aby zmaksymalizować okno przy zachowaniu widocznego górnego paska, i ponownie, aby przywrócić jego dawny rozmiar.
- `Super + M` minimalizuje również aktywne okno. Zminimalizowane okno czeka w doku; kliknij jego aplikację, aby je przywrócić.

Chrome i inne przeglądarki oparte na Chromium otrzymują ten sam pasek tytułu, ponieważ Omarchy ustawia je tak, aby używały systemowego paska tytułu. Przeglądarka, którą przełączyłeś z powrotem na jej własną ramkę, pomija pasek tytułu i zamiast tego używa własnego nagłówka; `Super + Alt + F` ją maksymalizuje, a `Super + M` ją minimalizuje.

### Dok

Każdy obszar roboczy ma dok, z twoimi przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz przyciskiem aplikacji, który otwiera siatkę każdej aplikacji. `Super + Alt + Space` oraz _Aplikacje_ w menu Omarchy również otwierają tę siatkę. Dok pozostaje na zewnątrz, gdy obszar roboczy jest pusty, a gdy obszar roboczy ma okno, ukrywa się, dopóki wskaźnik nie dotrze do jego krawędzi. Okno pełnoekranowe ukrywa go całkowicie.

![Dok pokazany nad dwoma ukafelkowanymi oknami, menedżerem plików i Neovim](images/navigation-dock-windows.webp)

![Siatka aplikacji z polem wyszukiwania i ikoną dla każdej zainstalowanej aplikacji](images/navigation-apps-grid.webp)

| Zrób to | Aby |
| --- | --- |
| Kliknij aplikację | Otworzyć ją lub wysunąć jej okno na pierwszy plan. Kliknij ponownie, aby przełączać kolejno jej okna |
| Kliknij aplikację środkowym przyciskiem | Otworzyć nowe okno |
| Kliknij aplikację prawym przyciskiem | Zatrzymać ją w doku, usunąć ją stamtąd lub ją zamknąć |
| Przeciągnij ikonę wzdłuż doku | Przenieść ją. Przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe zatrzymuje ją tam |
| Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu | Przenieść dok w to miejsce |
| Kliknij przycisk aplikacji prawym przyciskiem | Ustawić _Pozycję_, _Układ_, _Widoczność_ i _Tło_ |
| Kliknij prawym przyciskiem aplikację na siatce lub naciśnij `Delete` | Odinstalować ją |

Kilka aplikacji odpowiada na kliknięcie inaczej. Files przywraca jedynie okno z obszaru roboczego, na którym jesteś, a w przeciwnym razie otwiera nowe. Terminal i Agent zawsze uruchamiają kolejne okno, choć zminimalizowane okno wraca najpierw. Aplikacje, które trzymasz w doku, są wyblakłe, gdy nie są uruchomione.

Menu przycisku aplikacji, _Wygląd_ w menu Omarchy oraz polecenia w terminalu zmieniają te same ustawienia:

| Ustawienie | Co robi | W menu Omarchy | Z terminala |
| --- | --- | --- | --- |
| _Pozycja_ | Wybiera krawędź ekranu, przy której znajduje się dok | _Wygląd > Dok > Pozycja doku_ | `omarchy dock position left` |
| _Układ_ | Ustawia [domyślny układ](#the-default-layout) | _Wygląd > Układ obszaru roboczego_ | `omarchy hyprland workspace layout default scrolling` |
| _Widoczność_ | Utrzymuje dok zawsze włączony, sprawia, że pierwsza aplikacja go ukrywa, lub utrzymuje go zawsze ukryty | _Wygląd > Dok > Widoczność doku_ | `omarchy dock visibility always` |
| _Tło_ | Utrzymuje ikony zawsze _Glassy_ lub _Clear_ | _Wygląd > Dok > Tło doku_ | `omarchy dock background glassy` |

O ile nie ustawisz tła, ikony stoją nagie na pustym obszarze roboczym, a na szklistej półce, która rozmywa wszystko za nimi, gdy obszar roboczy ma okno.

Aby wyłączyć dok, użyj _Wygląd > Dok > Widoczność doku > Wyłącz dok_ lub `omarchy dock visibility off`.

### Grupowanie okien

Grupa to kilka okien dzielących jeden kafelek, jak karty. Grupujesz okna za pomocą `Super + G`. Gdy jesteś w grupie, każde okno, które uruchomisz, gdy jest ona aktywna, będzie należeć do grupy. Możesz poruszać się między tymi zgrupowanymi oknami za pomocą `Super + Ctrl + Arrow Left/Right` lub `Super + Alt + 1/2/3/4`, aby przejść bezpośrednio do zgrupowanych okien w kolejności.

Możesz przenieść okno poza grupę za pomocą `Super + Alt + G` lub rozmontować całą grupę, naciskając ponownie `Super + G`. Wreszcie możesz przenosić okna spoza grupy do niej za pomocą `Super + Alt + Arrows`.

### Wypinanie okien

Możesz wypiąć okno z jego przydziału do obszaru roboczego za pomocą `Super + O`. Przypnie to je jako pływające okno, które podąża za tobą na każdy obszar roboczy, na który przejdziesz. Świetne dla odtwarzaczy wideo i tym podobnych.

![Activity Monitor wypięty i pływający nad dwoma ukafelkowanymi oknami](images/navigation-popped-window.webp)

### Obszar roboczy scratchpad

Istnieje specjalny obszar roboczy scratchpad o pełnym rozmiarze, który nakłada się na obszar roboczy, na którym aktualnie jesteś. Dostęp do tego, co się na nim znajduje, uzyskujesz za pomocą `Super + S`, a okna umieszczasz tam za pomocą `Super + Alt + S`.

Sprawdza się dobrze dla elementów sterujących lub terminala, z którym chcesz szybko wejść w interakcję bez opuszczania bieżącego obszaru roboczego.

### Konsola Quake

Wreszcie istnieje konsola Quake o połowie wysokości, która opada na obszar roboczy, na którym aktualnie jesteś. Przełączaj ją za pomocą `Super + the key above Tab` (grave w układach US) i umieść tam okno za pomocą `Super + Shift + the key above Tab`.

Przy pierwszym otwarciu uruchamia twojego domyślnego [agent](32-ai.md) lub prosi cię o wybranie jednego, jeśli jeszcze go nie wybrałeś. Gdy konsola zawiera pojedyncze okno, opada jako wyśrodkowany panel, zamiast rozciągać się na cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, aby obie miały miejsce usiąść obok siebie.

Aby przenieść okno poza scratchpad lub konsolę, wyślij je bezpośrednio do innego obszaru roboczego za pomocą czegoś w rodzaju `Super + Shift + 1`.

### Trzeba się trochę przyzwyczaić!

Przyzwyczajenie się do poruszania się po pulpicie w ten sposób zajmuje trochę czasu, ale gdy już to zrobisz, trudno będzie wrócić do tradycyjnego, obsługiwanego myszą pulpitu!
