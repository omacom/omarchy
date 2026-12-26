# Okna i przestrzenie robocze

Omarchy to kafelkowy pulpit: okna układają się tak, by wypełnić ekran, zamiast na siebie nachodzić, a Ty poruszasz się między nimi oraz między przestrzeniami roboczymi (wirtualnymi pulpitami) z klawiatury. Wszystko w Omarchy dzieje się za pomocą klawiatury. _WSZYSTKO!_

Kiedy system uruchamia się po raz pierwszy, otrzymujesz pustą przestrzeń roboczą z górnym paskiem i dokiem, i możesz kliknąć aplikację w doku albo logo Omarchy na górnym pasku. Ale szybki sposób to naciśnięcie `Super + Space`, aby wyświetlić menu Omarchy, a stąd możesz zrobić niemal wszystko.

![Pusta przestrzeń robocza z górnym paskiem powyżej i dokiem przypiętych aplikacji poniżej](images/navigation-dock.webp)

Ale menu Omarchy nie jest nawet przeznaczone do tego, by przez większość czasu być głównym sposobem obsługi systemu. Możesz działać szybciej! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do pojedynczych skrótów klawiszowych. Terminal uruchamiasz za pomocą `Super + Return`, a przeglądarkę za pomocą `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz magię kafelkowania Hyprland w akcji:

![Przeglądarka i terminal ułożone kafelkowo obok siebie](images/navigation-browser-terminal.webp)

Następnie możesz nacisnąć `Super + J`, aby ułożyć je jedno na drugim zamiast obok siebie:

![Przeglądarka ułożona na terminalu](images/navigation-stacked.webp)

Naciśnij `Super + J` ponownie, aby przywrócić je do pozycji obok siebie. Następnie spróbuj `Super + Shift + Arrow Right` w przeglądarce, aby zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, aby uruchomić Monitor aktywności. Pojawi się on jako pływające okno, z paskiem tytułu, za który możesz je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania, układania kafelkowo i zamykania. Każde pływające okno otrzymuje taki pasek, gdziekolwiek się znajduje. Możesz ułożyć je kafelkowo za pomocą jego przycisku kafelkowania lub `Super + T` (i nacisnąć to ponownie, aby znów było pływające, ponieważ okno ułożone kafelkowo nie ma paska tytułu). Teraz naciśnij `Super + Shift + F`, aby otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

![Cztery okna ułożone kafelkowo: przeglądarka, terminal, monitor aktywności i menedżer plików](images/navigation-fourway-tiling.webp)

### Poruszanie się

To są skróty klawiszowe, których będziesz używać przez cały dzień. Pełna lista znajduje się w [skrótach klawiszowych](10-hotkeys.md), a `Super + K` pokazuje ją na ekranie.

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + Arrow` | Przenieś fokus na okno w tym kierunku. Kursor przesuwa się do jego środka, a na krawędzi ekranu fokus przechodzi dalej na monitor po tej stronie |
| `Super + Shift + Arrow` | Zamień okno z oknem w tym kierunku |
| `Super + 2` | Przejdź do drugiej przestrzeni roboczej |
| `Super + Shift + 2` | Przenieś aktywne okno do drugiej przestrzeni roboczej (`Super + Shift + 1` przenosi je z powrotem) |
| `Super + Shift + Alt + 2` | Przenieś aktywne okno do drugiej przestrzeni roboczej bez przełączania się do niej |
| `Super + W` lub `Super + Q` | Zamknij okno |
| `Ctrl + Alt + Delete` | Zamknij wszystkie okna |
| `Super + F` | Pełny ekran |
| `Super + Alt + F` | Pełna szerokość, z zachowaniem górnego paska |
| `Super + Ctrl + F` | Pełny ekran w obrębie okna (dobre dla YouTube!) |

Jeśli przytrzymasz `Super` i klikniesz okno myszą, będziesz mógł zmienić jego położenie. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

### Więcej niż jeden monitor

Przy więcej niż jednym monitorze każdy monitor ma własne przestrzenie robocze od 1 do 10, a górny pasek każdego monitora pokazuje jego własne przestrzenie robocze oraz tę, którą aktualnie wyświetla.

- `Super + 2` przechodzi do drugiej przestrzeni roboczej monitora, na którym jesteś.
- `Super + Tab` przełącza cyklicznie przestrzenie robocze na monitorze, na którym jesteś.
- `Super + Shift + Ctrl + Arrows` przenosi okno, na którym jesteś, na monitor w tym kierunku, na przestrzeń roboczą, którą ten monitor wyświetla.
- `Super + Shift + Alt + Arrows` przenosi przestrzeń roboczą, na której jesteś, na monitor w tym kierunku, gdzie otrzymuje ten sam numer, jeśli jest wolny.

Monitor zachowuje swoje przestrzenie robocze, gdy go odłączysz: dołączają one do innego ekranu, ponumerowane po tych, które ten ekran już ma, i wracają pod swoje stare numery, gdy monitor powraca.

### Układ dwindle a układ przewijany

Domyślny układ Omarchy nazywa się dwindle. Utrzymuje wszystkie okna otwarte na pojedynczej przestrzeni roboczej widoczne przez cały czas, nawet jeśli musi je zmniejszyć.

![Układ dwindle z trzema oknami współdzielącymi jedną przestrzeń roboczą](images/navigation-dwindle-layout.webp)

Ale możesz też zdecydować się przekształcić przestrzeń roboczą w układ przewijany, w którym okna są ustawione obok siebie, poza widoczną krawędzią wyświetlacza. Albo możesz zrobić ją pływającą, w której okna swobodnie na siebie nachodzą i sam je umieszczasz.

![Układ przewijany z dwoma oknami o pełnej wysokości i powiadomieniem, że układ przestrzeni roboczej jest ustawiony na przewijany](images/navigation-scrolling-layout.webp)

Naciśnięcie `Super + L` zmienia pojedynczą przestrzeń roboczą w pływającą, ponowne naciśnięcie zmienia ją w przewijaną, a trzecie naciśnięcie przywraca ją do dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę.

Górny pasek oznacza przestrzeń roboczą, na której jesteś, jej układem: kwadrat dla dwindle, trójkąt dla pływającego i koło dla przewijanego. Kliknięcie tego znaku również przełącza układ cyklicznie, podobnie jak klawisz wyświetlacza na laptopach, które taki mają.

Wybór dotyczy każdej przestrzeni roboczej z osobna i się utrzymuje. Możesz więc trzymać przestrzeń roboczą 1 w dwindle do przeglądania, a przestrzeń roboczą 2 w układzie przewijanym do kodu, i wrócą w ten sposób po ponownym uruchomieniu.

Okno, które i tak pływa (takie, które wyciągnąłeś za pomocą `Super + T`, lub aplikacja, która zawsze otwiera się jako pływająca), pozostaje pływające, gdy przestrzeń robocza wraca do kafelkowania.

### Domyślny układ

Nowe przestrzenie robocze oraz wszystkie, którym nie nadałeś własnego układu za pomocą `Super + L`, używają domyślnego układu. Wybierasz go w _Wygląd > Układ przestrzeni roboczej_: Kafelkowy, Pływający lub Przewijany. `omarchy hyprland workspace layout default scrolling` ustawia go z terminala.

Zmiana domyślnego układu resetuje do niego każdą przestrzeń roboczą bez okien, natomiast ta z oknami zachowuje układ, który ma. Okno zminimalizowane do doku nadal liczy się jako okno na przestrzeni roboczej, którą opuściło.

### Pływające przestrzenie robocze

Pływająca przestrzeń robocza działa jak tradycyjny pulpit: okna nachodzą na siebie, a Ty sam je przesuwasz i zmieniasz ich rozmiar. Każde okno otrzymuje pasek tytułu w kolorach Twojego motywu, z przyciskami do minimalizowania, maksymalizowania, układania kafelkowo i zamykania.

![Pływająca przestrzeń robocza z nachodzącymi na siebie oknami, każde z paskiem tytułu oraz przyciskami minimalizowania, maksymalizowania, układania kafelkowo i zamykania](images/navigation-floating-workspace.webp)

- Kliknij okno, aby wysunąć je na pierwszy plan.
- Zmieniaj jego rozmiar z dowolnej krawędzi lub rogu.
- Kliknij dwukrotnie pasek tytułu, aby zmaksymalizować okno przy zachowaniu widocznego górnego paska, i ponownie, aby przywrócić jego stary rozmiar.
- `Super + M` również minimalizuje aktywne okno. Zminimalizowane okno czeka w doku; kliknij jego aplikację, aby je przywrócić.

Chrome i inne przeglądarki oparte na Chromium otrzymują ten sam pasek tytułu, ponieważ Omarchy ustawia je tak, aby używały systemowego paska tytułu. Przeglądarka, którą przełączyłeś z powrotem na jej własną ramkę, pomija pasek tytułu i zamiast tego używa własnego nagłówka; `Super + Alt + F` ją maksymalizuje, a `Super + M` ją minimalizuje.

### Dok

Każda przestrzeń robocza ma dok, z Twoimi przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz przyciskiem aplikacji, który otwiera siatkę każdej aplikacji. `Super + Alt + Space` oraz _Aplikacje_ w menu Omarchy również otwierają tę siatkę. Dok pozostaje na zewnątrz, gdy przestrzeń robocza jest pusta, a gdy przestrzeń robocza ma okno, ukrywa się, dopóki wskaźnik nie dotrze do jego krawędzi. Okno pełnoekranowe ukrywa go całkowicie.

![Dok pokazany na dwóch oknach ułożonych kafelkowo, menedżerze plików i Neovim](images/navigation-dock-windows.webp)

![Siatka aplikacji z polem wyszukiwania i ikoną dla każdej zainstalowanej aplikacji](images/navigation-apps-grid.webp)

| Zrób to | Aby |
| --- | --- |
| Kliknij aplikację | Otworzyć ją lub wysunąć jej okno na pierwszy plan. Kliknij ponownie, aby przełączać cyklicznie jej okna |
| Kliknij aplikację środkowym przyciskiem | Otworzyć nowe okno |
| Kliknij aplikację prawym przyciskiem | Zachować ją w doku, usunąć ją z niego lub ją zakończyć |
| Przeciągnij ikonę wzdłuż doku | Przenieść ją. Przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe zachowuje ją tam |
| Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu | Przenieść dok tam |
| Kliknij przycisk aplikacji prawym przyciskiem | Ustawić _Pozycję_, _Układ_, _Widoczność_ i _Tło_ |
| Kliknij aplikację na siatce prawym przyciskiem lub naciśnij `Delete` | Odinstalować ją |

Kilka aplikacji reaguje na kliknięcie inaczej. Files przywraca jedynie okno z przestrzeni roboczej, na której jesteś, a w przeciwnym razie otwiera nowe. Terminal i Agent zawsze uruchamiają kolejne okno, choć zminimalizowane okno wraca najpierw. Aplikacje, które trzymasz w doku, są wyblakłe, gdy nie są uruchomione.

Menu przycisku aplikacji, _Wygląd_ w menu Omarchy oraz polecenia w terminalu zmieniają te same ustawienia:

| Ustawienie | Co robi | W menu Omarchy | Z terminala |
| --- | --- | --- | --- |
| _Pozycja_ | Wybiera krawędź ekranu, przy której znajduje się dok | _Wygląd > Dok > Pozycja_ | `omarchy dock position left` |
| _Układ_ | Ustawia [domyślny układ](#the-default-layout) | _Wygląd > Układ przestrzeni roboczej_ | `omarchy hyprland workspace layout default scrolling` |
| _Widoczność_ | Utrzymuje dok zawsze włączony, sprawia, że pierwsza aplikacja go ukrywa, lub utrzymuje go zawsze ukryty | _Wygląd > Dok > Widoczność_ | `omarchy dock visibility always` |
| _Tło_ | Utrzymuje ikony zawsze _Szkliste_ lub _Przezroczyste_ | _Wygląd > Dok > Tło_ | `omarchy dock background glassy` |

Jeśli nie ustawisz tła, ikony stoją nagie na pustej przestrzeni roboczej, a na szklistej półce, która rozmywa wszystko za nimi, gdy przestrzeń robocza ma okno.

Aby wyłączyć dok, użyj _Wygląd > Dok > Widoczność > Wyłącz_ lub `omarchy dock visibility off`.

### Grupowanie okien

Grupa to kilka okien współdzielących jeden kafelek, jak karty. Okna grupujesz za pomocą `Super + G`. Gdy jesteś w grupie, każde okno, które uruchomisz, gdy ta jest aktywna, będzie należeć do grupy. Możesz poruszać się między tymi zgrupowanymi oknami za pomocą `Super + Ctrl + Arrow Left/Right` lub `Super + Alt + 1/2/3/4`, aby przejść bezpośrednio do zgrupowanych okien w kolejności.

Możesz przenieść okno poza grupowanie za pomocą `Super + Alt + G` lub rozmontować całą grupę, naciskając ponownie `Super + G`. Na koniec możesz przenieść okna spoza grupy do niej za pomocą `Super + Alt + Arrows`.

### Wypinanie okien

Możesz wypiąć okno z jego przydziału przestrzeni roboczej za pomocą `Super + O`. Przypnie je to jako pływające okno, które podąża za Tobą na każdą przestrzeń roboczą, do której przejdziesz. Świetne do odtwarzaczy wideo i tym podobnych.

![Monitor aktywności wypięty i pływający nad dwoma oknami ułożonymi kafelkowo](images/navigation-popped-window.webp)

### Przestrzeń robocza scratchpad

Istnieje specjalna pełnowymiarowa przestrzeń robocza scratchpad, która nakłada się na przestrzeń roboczą, na której aktualnie jesteś. Dostęp do tego, co się na niej znajduje, uzyskujesz za pomocą `Super + S`, a okna umieszczasz tam za pomocą `Super + Alt + S`.

Sprawdza się dobrze do elementów sterujących lub terminala, z którym chcesz szybko wejść w interakcję bez opuszczania bieżącej przestrzeni roboczej.

### Konsola Quake

Na koniec jest konsola Quake o połówkowej wysokości, która opada na przestrzeń roboczą, na której aktualnie jesteś. Przełączasz ją za pomocą `Super + the key above Tab` (grawis w układach US), a okno umieszczasz tam za pomocą `Super + Shift + the key above Tab`.

Przy pierwszym otwarciu uruchamia Twojego domyślnego [agenta](32-ai.md) lub prosi Cię o wybranie jednego, jeśli jeszcze go nie wybrałeś. Gdy konsola zawiera pojedyncze okno, opada jako wyśrodkowany panel, zamiast rozciągać się na cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, aby obie miały miejsce, by siedzieć obok siebie.

Aby przenieść okno ze scratchpada lub konsoli, wyślij je bezpośrednio do innej przestrzeni roboczej za pomocą czegoś w rodzaju `Super + Shift + 1`.

### Trzeba się do tego przyzwyczaić!

Przyzwyczajenie się do nawigowania po pulpicie w ten sposób zajmuje trochę czasu, ale gdy już to zrobisz, trudno będzie wrócić do tradycyjnego pulpitu obsługiwanego myszą!
