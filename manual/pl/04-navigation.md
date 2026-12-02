# Nawigacja

Wszystko w Omarchy dzieje się za pomocą klawiatury — _WSZYSTKO!_ Gdy system uruchamia się po raz pierwszy, dosłownie nic nie zrobisz samą myszą. Ale możesz nacisnąć `Super + Space`, aby odsłonić Menu Omarchy, a stąd możesz zrobić niemal wszystko.

Menu Omarchy nie ma być jednak przez większość czasu nawet głównym sposobem obsługi systemu. Możemy działać szybciej! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do pojedynczych skrótów klawiszowych. Terminal uruchamiasz za pomocą `Super + Return`, a przeglądarkę za pomocą `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz w akcji magię kafelkowania Hyprland:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Następnie możesz nacisnąć `Super + J`, aby ułożyć je jedno na drugim zamiast obok siebie:

 ![navigation-stacked](images/navigation-stacked.webp)

Naciśnij `Super + J` ponownie, aby przywrócić je do pozycji obok siebie. Następnie spróbuj `Super + Shift + Arrow Right` w przeglądarce, aby zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, aby uruchomić Activity monitor. Pojawi się jako pływające okno, z paskiem tytułu, za który można je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. Każde pływające okno dostaje taki pasek, gdziekolwiek się znajduje. Możesz je pokafelkować za pomocą jego przycisku kafelkowania lub `Super + T` (i nacisnąć to ponownie, aby znów stało się pływające, ponieważ pokafelkowane okno nie ma paska tytułu). Teraz naciśnij `Super + Shift + F`, aby otworzyć menedżer plików. Będziesz mieć zgrabny układ poczwórny:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Między oknami, które chcesz uaktywnić, poruszasz się za pomocą `Super + Arrow`. Spowoduje to przełączenie fokusu i przeniesienie kursora do środka nowej aplikacji. Na krawędzi ekranu przechodzi dalej na monitor po tej stronie.

Jeśli naciśniesz `Super + Shift + 2`, przeniesiesz bieżącą aktywną aplikację na drugą przestrzeń roboczą. `Super + Shift + 1` przenosi ją z powrotem. (A `Super + Shift + Alt + 2` przeniesie bieżącą aktywną aplikację na drugą przestrzeń roboczą bez przełączania się na nią).

Przy więcej niż jednym monitorze każdy monitor ma własne przestrzenie robocze od 1 do 10. `Super + 2` przechodzi do drugiej przestrzeni roboczej monitora, na którym jesteś, a górny pasek każdego monitora pokazuje jego własne przestrzenie robocze oraz tę, którą wyświetla. `Super + Tab` przechodzi cyklicznie przez przestrzenie robocze na monitorze, na którym jesteś. `Super + Shift + Ctrl + Arrows` przenosi okno, na którym jesteś, na monitor w tym kierunku, na przestrzeń roboczą, którą on wyświetla, a `Super + Shift + Alt + Arrows` przenosi przestrzeń roboczą, na której jesteś, na monitor w tym kierunku, gdzie przyjmuje ten sam numer, jeśli jest wolny. Monitor zachowuje swoje przestrzenie robocze, gdy go odłączysz: dołączają one do innego ekranu, ponumerowane po tych, które już ma, i wracają pod swoje stare numery, gdy monitor powróci.

Jeśli przytrzymasz `Super` i klikniesz myszą okno, będziesz mógł zmienić jego położenie. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

Okno zamykasz za pomocą `Super + W` lub `Super + Q` (a wszystkie okna zamykasz za pomocą `Ctrl + Alt + Delete`).

Możesz też przejść na pełny ekran za pomocą `Super + F`, a nawet po prostu na pełną szerokość (zachowując górny pasek) za pomocą `Super + Alt + F` lub na pełny ekran wewnątrz okna za pomocą `Super + Ctrl + F` (dobre dla YouTube!).

### Dwindle kontra układ scrolling

Domyślny układ Omarchy nazywa się dwindle. Utrzymuje wszystkie okna otwarte na jednej przestrzeni roboczej przez cały czas widoczne, nawet jeśli musi je zmniejszyć.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ale możesz też zdecydować się zamienić przestrzeń roboczą w układ scrolling, w którym okna są ustawione obok siebie, poza widoczną krawędzią ekranu. Albo możesz zrobić ją pływającą, w której okna swobodnie na siebie nachodzą i sam je umieszczasz.

Naciśnięcie `Super + L` zamienia pojedynczą przestrzeń roboczą w pływającą, ponowne naciśnięcie zamienia ją w scrolling, a trzecie naciśnięcie przywraca ją do dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę. Okno, które i tak pływa — takie, które wypiąłeś za pomocą `Super + T`, lub aplikacja, która zawsze otwiera się jako pływająca — pozostaje pływające, gdy przestrzeń robocza wraca do kafelkowania. Górny pasek oznacza przestrzeń roboczą, na której jesteś, jej układem: kwadratem dla dwindle, trójkątem dla floating i kołem dla scrolling. Kliknięcie tego znaku również przechodzi cyklicznie przez układy, podobnie jak klawisz ekranu w laptopach, które taki mają.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Wybór dotyczy każdej przestrzeni roboczej z osobna i zostaje zachowany. Możesz więc trzymać przestrzeń roboczą 1 na dwindle do przeglądania, a przestrzeń roboczą 2 na scrolling do kodu, i wrócą w ten sposób po ponownym uruchomieniu.

Jeśli chcesz używać układu scrolling jako domyślnego, możesz ustawić to w `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Pływające przestrzenie robocze

Pływająca przestrzeń robocza działa jak tradycyjny pulpit: okna nachodzą na siebie, a Ty sam je przesuwasz i zmieniasz ich rozmiar. Każde okno dostaje pasek tytułu w kolorach Twojego motywu, z przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. `Super + M` również minimalizuje aktywne okno. Zminimalizowane okno czeka w doku; kliknij jego aplikację, aby je przywrócić. Kliknij okno, aby wysunąć je na przód. Zmieniaj jego rozmiar od dowolnej krawędzi lub rogu. Kliknij dwukrotnie pasek tytułu, aby zmaksymalizować okno przy zachowaniu widocznego górnego paska, i ponownie, aby odzyskać jego stary rozmiar. Chrome i inne przeglądarki oparte na Chromium, Disks oraz Document Viewer pomijają pasek tytułu i zamiast niego używają własnego nagłówka; `Super + Alt + F` je maksymalizuje, a `Super + M` je minimalizuje.

Każda przestrzeń robocza ma dok, z przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz siatką każdej aplikacji za przyciskiem aplikacji, który otwierają również `Super + Alt + Space` oraz _Apps_ w menu Omarchy. Kliknij aplikację na siatce prawym przyciskiem myszy lub naciśnij `Delete`, aby ją odinstalować. Kliknij aplikację, aby ją otworzyć lub wysunąć jej okno na przód; kliknij ponownie, aby przechodzić cyklicznie przez jej okna. Files jedynie przywraca okno z przestrzeni roboczej, na której jesteś, a w przeciwnym razie otwiera nowe, a Terminal i Agent zawsze uruchamiają kolejne, choć zminimalizowane okno wraca najpierw. Kliknięcie środkowym przyciskiem otwiera nowe okno. Przeciągnij ikonę wzdłuż doku, aby ją przenieść; przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe zachowuje ją tam. Kliknij prawym przyciskiem myszy, aby zachować aplikację w doku, usunąć ją stamtąd lub ją zakończyć. Dok pozostaje wysunięty, gdy przestrzeń robocza jest pusta, a gdy przestrzeń robocza ma okno, chowa się, dopóki wskaźnik nie dotrze do jej krawędzi. Okno pełnoekranowe ukrywa go całkowicie. Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu, aby przenieść tam dok. Kliknij go prawym przyciskiem myszy, aby wybrać _Position_ i wskazać krawędź, _Layout_, aby ustawić domyślny układ tak, jak robi to _Appearance > Workspace Layout_, oraz _Visibility_, aby dok był zawsze włączony, pierwsza aplikacja go chowała lub był zawsze ukryty. `omarchy dock visibility always` ustawia to z terminala. Ikony stoją na szklanej półce, która rozmywa wszystko, co jest za nimi; _Background > Clear_ w tym samym menu pozostawia je zamiast tego gołe, tak jak robią to _Appearance > Dock > Dock Background > Clear Dock_ oraz `omarchy dock background none`. Pozycja znajduje się również w _Appearance > Dock > Dock Position_, a `omarchy dock position left` ustawia ją z terminala. Aplikacje, które trzymasz w doku, są wyblakłe, gdy nie są uruchomione. Aby wyłączyć dok, użyj _Appearance > Dock > Dock Visibility > Disable Dock_ lub `omarchy dock visibility off`.

Nowe przestrzenie robocze oraz wszelkie, którym nie nadałeś własnego układu za pomocą `Super + L`, używają domyślnego układu. Zmiana domyślnego układu resetuje do niego każdą przestrzeń roboczą bez okien, natomiast ta z oknami zachowuje układ, który ma. Okno zminimalizowane do doku nadal liczy się jako okno na przestrzeni roboczej, którą opuściło. Wybierz go w _Appearance > Workspace Layout_: Tiling, Floating lub Scrolling. `omarchy hyprland workspace layout default scrolling` ustawia to z terminala.

### Grupowanie okien

Okna można grupować za pomocą `Super + G`. Gdy jesteś w grupie, każde okno uruchomione przy aktywnej grupie będzie do niej należeć. Między tymi pogrupowanymi oknami możesz poruszać się za pomocą `Super + Ctrl + Arrow Left/Right` lub `Super + Alt + 1/2/3/4`, aby przejść bezpośrednio do pogrupowanych okien w kolejności.

Możesz przenieść okno poza grupowanie za pomocą `Super + Alt + G` lub rozłożyć całą grupę, naciskając ponownie `Super + G`. Na koniec możesz przenieść okna spoza grupy do niej za pomocą `Super + Alt + Arrows`.

### Wypinanie okien

Możesz wypiąć okno z jego przydziału do przestrzeni roboczej za pomocą `Super + O`. Spowoduje to przypięcie go jako pływającego okna, które podąża za Tobą na każdą przestrzeń roboczą, na którą przejdziesz. Świetne dla odtwarzaczy wideo i tym podobnych.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Przestrzeń robocza scratchpad

Jest specjalna pełnowymiarowa przestrzeń robocza scratchpad, która nakłada się na przestrzeń roboczą, na której aktualnie jesteś. Dostęp do tego, co na niej jest, uzyskujesz za pomocą `Super + S`, a okna umieszczasz tam za pomocą `Super + Alt + S`.

Działa dobrze dla elementów sterowania lub terminala, z którym chcesz szybko wejść w interakcję bez opuszczania bieżącej przestrzeni roboczej.

### Konsola Quake

Na koniec jest konsola Quake o połowie wysokości, która opada na przestrzeń roboczą, na której aktualnie jesteś. Przełączasz ją za pomocą `Super + the key above Tab` (grave w układach US), a okno umieszczasz tam za pomocą `Super + Shift + the key above Tab`.

Gdy otwiera się po raz pierwszy, uruchamia Twojego domyślnego agenta lub prosi o wybranie jednego, jeśli jeszcze żadnego nie wybrałeś. Gdy konsola zawiera pojedyncze okno, opada jako wyśrodkowany panel zamiast rozciągać się na cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, aby obie miały miejsce usiąść obok siebie.

Aby przenieść okno ze scratchpada lub konsoli, wyślij je bezpośrednio na inną przestrzeń roboczą za pomocą czegoś takiego jak `Super + Shift + 1`.

### Trzeba się do tego trochę przyzwyczaić!

Przyzwyczajenie się do poruszania się po pulpicie w ten sposób zajmuje trochę czasu, ale gdy już się przyzwyczaisz, trudno będzie wrócić do tradycyjnego pulpitu obsługiwanego myszą!
