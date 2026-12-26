# Okna i obszary robocze

Omarchy to pulpit kafelkowy: okna układają się tak, by wypełnić ekran, zamiast nachodzić na siebie, a między nimi oraz między obszarami roboczymi (wirtualnymi pulpitami) poruszasz się z klawiatury. Wszystko w Omarchy dzieje się przez klawiaturę. _WSZYSTKO!_

Gdy system uruchamia się po raz pierwszy, widzisz pusty obszar roboczy z górnym paskiem i dockiem, a aplikację możesz kliknąć w docku albo logo Omarchy na górnym pasku. Szybki sposób to jednak nacisnąć `Super + Space`, by pokazać menu Omarchy, a stamtąd możesz zrobić niemal wszystko.

![Pusty obszar roboczy z górnym paskiem powyżej i dockiem z przypiętymi aplikacjami poniżej](images/navigation-dock.webp)

Ale menu Omarchy przez większość czasu wcale nie ma być nawet głównym sposobem obsługi systemu. Możesz być jeszcze szybszy! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do pojedynczych skrótów klawiszowych. Terminal uruchamiasz przez `Super + Return`, a przeglądarkę przez `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz magię kafelkowania w Hyprland w akcji:

![Przeglądarka i terminal ułożone kafelkowo obok siebie](images/navigation-browser-terminal.webp)

Następnie możesz nacisnąć `Super + J`, by ułożyć je jedno na drugim zamiast obok siebie:

![Przeglądarka ułożona na terminalu](images/navigation-stacked.webp)

Naciśnij `Super + J` ponownie, by przywrócić je do pozycji obok siebie. Potem spróbuj `Super + Shift + Arrow Right` w przeglądarce, by zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, by uruchomić Activity Monitor. Pojawi się jako pływające okno, z paskiem tytułu, za który możesz je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. Każde pływające okno dostaje taki pasek, gdziekolwiek jest. Możesz je ukafelkować, używając jego przycisku kafelkowania albo `Super + T` (i naciskając to ponownie, by znów było pływające, ponieważ okno ułożone kafelkowo nie ma paska tytułu). Teraz naciśnij `Super + Shift + F`, by otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

![Cztery okna ułożone kafelkowo: przeglądarka, terminal, monitor aktywności i menedżer plików](images/navigation-fourway-tiling.webp)

### Poruszanie się

To są skróty klawiszowe, których będziesz używać cały dzień. Pełna lista znajduje się w [skrótach klawiszowych](10-hotkeys.md), a `Super + K` pokazuje ją na ekranie.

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
| `Super + Ctrl + F` | Pełny ekran w obrębie okna (świetne do YouTube!) |

Jeśli przytrzymasz `Super` i użyjesz myszy, by kliknąć okno, będziesz mógł zmienić jego miejsce. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

### Więcej niż jeden monitor

Przy więcej niż jednym monitorze każdy monitor ma własne obszary robocze od 1 do 10, a górny pasek każdego monitora pokazuje jego własne obszary robocze oraz ten, który aktualnie wyświetla.

- `Super + 2` przechodzi do drugiego obszaru roboczego monitora, na którym jesteś.
- `Super + Tab` przełącza cyklicznie obszary robocze na monitorze, na którym jesteś.
- `Super + Shift + Ctrl + Arrows` przenosi okno, na którym jesteś, na monitor w tym kierunku, na obszar roboczy, który ten monitor wyświetla.
- `Super + Shift + Alt + Arrows` przenosi obszar roboczy, na którym jesteś, na monitor w tym kierunku, gdzie przyjmuje ten sam numer, jeśli jest wolny.

Monitor zachowuje swoje obszary robocze, gdy go odłączysz: dołączają one do innego ekranu, ponumerowane po tych, które on już ma, i wracają pod swoje stare numery, gdy monitor powraca.

### Układ dwindle a układ przewijany

Domyślny układ Omarchy nazywa się dwindle. Utrzymuje wszystkie okna, które otworzysz na pojedynczym obszarze roboczym, widoczne przez cały czas, nawet jeśli musi je zmniejszyć.

![Układ dwindle z trzema oknami dzielącymi jeden obszar roboczy](images/navigation-dwindle-layout.webp)

Ale możesz też zdecydować się zamienić obszar roboczy w układ przewijany, w którym okna są ustawione obok siebie, poza widoczną krawędzią ekranu. Albo możesz ustawić go jako pływający, w którym okna swobodnie zachodzą na siebie, a ty umieszczasz je samodzielnie.

![Układ przewijany z dwoma oknami o pełnej wysokości i powiadomieniem, że układ obszaru roboczego jest ustawiony na przewijany](images/navigation-scrolling-layout.webp)

Naciśnięcie `Super + L` zmienia pojedynczy obszar roboczy w pływający, kolejne naciśnięcie zmienia go w przewijany, a trzecie naciśnięcie przywraca go do dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę.

Górny pasek oznacza obszar roboczy, na którym jesteś, jego układem: kwadratem dla dwindle, trójkątem dla pływającego i kołem dla przewijanego. Kliknięcie tego oznaczenia również przełącza układ cyklicznie, podobnie jak klawisz ekranu na laptopach, które taki mają.

Ten wybór dotyczy poszczególnych obszarów roboczych i zostaje zapamiętany. Możesz więc utrzymywać obszar roboczy 1 w układzie dwindle do przeglądania, a obszar roboczy 2 w układzie przewijanym do kodu, i wrócą w ten sposób po ponownym uruchomieniu.

Okno, które i tak pływa (takie, które wyciągnąłeś przez `Super + T`, albo aplikacja, która zawsze otwiera się jako pływająca), nadal pływa, gdy obszar roboczy wraca do kafelkowania.

### Domyślny układ

Nowe obszary robocze oraz te, którym nie nadałeś własnego układu przez `Super + L`, używają domyślnego układu. Wybierz go w _Appearance > Workspace Layout_: Tiling, Floating lub Scrolling. `omarchy hyprland workspace layout default scrolling` ustawia go z terminala.

Zmiana domyślnego układu resetuje do niego każdy obszar roboczy bez okien, natomiast obszar z oknami zachowuje układ, który ma. Okno zminimalizowane do docka nadal liczy się jako okno na obszarze roboczym, który opuściło.

### Pływające obszary robocze

Pływający obszar roboczy działa jak tradycyjny pulpit: okna zachodzą na siebie, a ty samodzielnie je poruszasz i zmieniasz ich rozmiar. Każde okno dostaje pasek tytułu w kolorach twojego motywu, z przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania.

![Pływający obszar roboczy z zachodzącymi na siebie oknami, każde z paskiem tytułu oraz przyciskami minimalizowania, maksymalizowania, kafelkowania i zamykania](images/navigation-floating-workspace.webp)

- Kliknij okno, by wysunąć je na pierwszy plan.
- Zmieniaj jego rozmiar z dowolnej krawędzi lub narożnika.
- Kliknij dwukrotnie pasek tytułu, by zmaksymalizować okno przy zachowaniu górnego paska w widoku, i ponownie, by przywrócić jego stary rozmiar.
- `Super + M` również minimalizuje aktywne okno. Zminimalizowane okno czeka w docku; kliknij jego aplikację, by je przywrócić.

Chrome i inne przeglądarki oparte na Chromium dostają ten sam pasek tytułu, ponieważ Omarchy ustawia je tak, by używały systemowego paska tytułu. Przeglądarka, którą przełączyłeś z powrotem na własną ramkę, pomija pasek tytułu i zamiast tego używa własnego nagłówka; `Super + Alt + F` ją maksymalizuje, a `Super + M` ją minimalizuje.

### Dock

Każdy obszar roboczy ma dock z twoimi przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz przyciskiem aplikacji, który otwiera siatkę każdej aplikacji. `Super + Alt + Space` oraz _Apps_ w menu Omarchy również otwierają tę siatkę. Dock pozostaje widoczny, gdy obszar roboczy jest pusty, a gdy obszar roboczy ma okno, ukrywa się, dopóki wskaźnik nie dotrze do jego krawędzi. Okno pełnoekranowe ukrywa go całkowicie.

![Dock pokazany nad dwoma oknami ułożonymi kafelkowo, menedżerem plików i Neovim](images/navigation-dock-windows.webp)

![Siatka aplikacji z polem wyszukiwania i ikoną dla każdej zainstalowanej aplikacji](images/navigation-apps-grid.webp)

| Zrób to | Aby |
| --- | --- |
| Kliknij aplikację | Otworzyć ją albo wysunąć jej okno na pierwszy plan. Kliknij ponownie, by przełączać cyklicznie jej okna |
| Kliknij aplikację środkowym przyciskiem | Otworzyć nowe okno |
| Kliknij aplikację prawym przyciskiem | Zachować ją w docku, usunąć ją z niego albo ją zamknąć |
| Przeciągnij ikonę wzdłuż docka | Przenieść ją. Przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe zachowuje ją tam |
| Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu | Przenieść dock w to miejsce |
| Kliknij przycisk aplikacji prawym przyciskiem | Ustawić _Position_, _Layout_, _Visibility_ i _Background_ |
| Kliknij aplikację na siatce prawym przyciskiem albo naciśnij `Delete` | Odinstalować ją |

Kilka aplikacji reaguje na kliknięcie inaczej. Files przywraca jedynie okno z obszaru roboczego, na którym jesteś, a w przeciwnym razie otwiera nowe. Terminal i Agent zawsze uruchamiają kolejne okno, choć zminimalizowane okno wraca najpierw. Aplikacje, które zachowujesz w docku, są wygaszone, gdy nie są uruchomione.

Menu przycisku aplikacji, _Appearance_ w menu Omarchy oraz polecenia w terminalu zmieniają te same ustawienia:

| Ustawienie | Co robi | W menu Omarchy | Z terminala |
| --- | --- | --- | --- |
| _Position_ | Wybiera krawędź ekranu, na której znajduje się dock | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Ustawia [domyślny układ](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pozostawia dock zawsze włączony, sprawia, że pierwsza aplikacja go ukrywa, albo pozostawia go zawsze ukrytym | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pozostawia ikony zawsze _Glassy_ albo _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

O ile nie ustawisz tła, ikony stoją nagie na pustym obszarze roboczym, a na szklistej półce, która rozmywa wszystko za nimi, gdy obszar roboczy ma okno.

Aby wyłączyć dock, użyj _Appearance > Dock > Visibility > Disable_ albo `omarchy dock visibility off`.

### Ikony pulpitu

Pulpit, tak jak jest dostarczany, jest pusty. _Appearance > Desktop Icons_ umieszcza ikony po lewej albo prawej stronie pulpitu, dla twojego komputera, folderu domowego, dokumentów, dysku, sieci, przeglądarki, terminala, ustawień i kosza. Kliknij jedną dwukrotnie, by ją otworzyć.

Aby mieć tylko niektóre z nich, nazwij te, które chcesz, w odpowiedniej kolejności:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Grupowanie okien

Grupa to kilka okien dzielących jeden kafelek, jak karty. Okna grupujesz przy użyciu `Super + G`. Gdy jesteś w grupie, każde okno, które uruchomisz, gdy ta jest aktywna, będzie należeć do grupy. Między tymi pogrupowanymi oknami możesz poruszać się przy użyciu `Super + Ctrl + Arrow Left/Right` albo `Super + Alt + 1/2/3/4`, by przejść bezpośrednio do kolejnych pogrupowanych okien.

Możesz przenieść okno poza grupę przy użyciu `Super + Alt + G` albo rozebrać całą grupę, naciskając ponownie `Super + G`. Wreszcie, możesz przenieść okna spoza grupy do niej przy użyciu `Super + Alt + Arrows`.

### Wyciąganie okien

Możesz wyciągnąć okno z przydziału do obszaru roboczego przy użyciu `Super + O`. To je przypnie jako pływające okno, które podąża za tobą, na jakikolwiek obszar roboczy przejdziesz. Świetne dla odtwarzaczy wideo i podobnych rzeczy.

![Monitor aktywności wyciągnięty i pływający nad dwoma oknami ułożonymi kafelkowo](images/navigation-popped-window.webp)

### Obszar roboczy scratchpad

Istnieje specjalny obszar roboczy scratchpad o pełnym rozmiarze, który nakłada się na obszar roboczy, na którym aktualnie jesteś. Dostęp do tego, co się na nim znajduje, uzyskujesz przy użyciu `Super + S`, a okna umieszczasz tam przy użyciu `Super + Alt + S`.

Sprawdza się dobrze dla elementów sterowania albo terminala, z którymi chcesz szybko wejść w interakcję bez opuszczania bieżącego obszaru roboczego.

### Konsola Quake

Na koniec jest konsola Quake o połowie wysokości, która opada na obszar roboczy, na którym aktualnie jesteś. Przełączaj ją przez `Super + the key above Tab` (grave w układach US), a okno umieszczaj tam przy użyciu `Super + Shift + the key above Tab`.

Gdy otwiera się po raz pierwszy, uruchamia terminal. Jeśli wolisz mieć tam swojego domyślnego [agenta](32-ai.md), wybierz go w _Setup > Keyboard > Qconsole_. Maszyny zainstalowane przed pojawieniem się tego ustawienia pozostają na agencie, dopóki tego nie zmienisz.

Gdy konsola zawiera pojedyncze okno, opada jako panel wyśrodkowany, zamiast rozciągać się przez cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, aby obie miały miejsce, by znajdować się obok siebie.

Aby przenieść okno ze scratchpada albo konsoli, wyślij je bezpośrednio do innego obszaru roboczego przy użyciu na przykład `Super + Shift + 1`.

### Trzeba się trochę przyzwyczaić!

Opanowanie poruszania się po pulpicie w ten sposób zajmuje trochę czasu, ale gdy już to zrobisz, trudno będzie wrócić do tradycyjnego pulpitu obsługiwanego myszą!
