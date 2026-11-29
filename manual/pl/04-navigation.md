# Nawigacja

Wszystko w Omarchy odbywa się za pomocą klawiatury — _WSZYSTKO!_ Gdy system uruchamia się po raz pierwszy, dosłownie nie da się nic zrobić samą myszą. Ale można nacisnąć `Super + Space`, aby wywołać Menu Omarchy, a stąd można zrobić niemal wszystko.

Ale Menu Omarchy docelowo nie jest nawet głównym sposobem obsługi systemu przez większość czasu. Możemy być szybsi! Wszystkie najważniejsze aplikacje są bezpośrednio przypisane do pojedynczych skrótów klawiszowych. Terminal uruchamia się za pomocą `Super + Return`, a przeglądarkę za pomocą `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz w akcji magię kafelkowania Hyprland:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Możesz potem nacisnąć `Super + J`, aby ułożyć je jedno na drugim zamiast obok siebie:

 ![navigation-stacked](images/navigation-stacked.webp)

Naciśnij `Super + J` ponownie, aby wróciły do pozycji obok siebie. Potem, będąc w przeglądarce, spróbuj `Super + Shift + Arrow Right`, aby zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, aby uruchomić monitor Activity. Pojawi się jako okno pływające, z paskiem tytułu, za który można je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania i zamykania. Każde okno pływające dostaje taki pasek, gdziekolwiek się znajduje. Możesz ułożyć je w kafelkach za pomocą `Super + T` (i nacisnąć to ponownie, aby znów stało się pływające). Teraz naciśnij `Super + Shift + F`, aby otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Między oknem, które chcesz aktywować, nawigujesz za pomocą `Super + Arrow`. Spowoduje to przełączenie fokusu i przesunięcie kursora do środka nowej aplikacji. Na krawędzi ekranu przechodzi dalej do monitora po tej stronie.

Jeśli naciśniesz `Super + Shift + 2`, przeniesiesz bieżącą aktywną aplikację na drugą przestrzeń roboczą. `Super + Shift + 1` przenosi ją z powrotem. (A `Super + Shift + Alt + 2` przeniesie bieżącą aktywną aplikację na drugą przestrzeń roboczą bez przełączania się na nią).

Przy więcej niż jednym monitorze każdy monitor ma własne przestrzenie robocze od 1 do 10. `Super + 2` przechodzi do drugiej przestrzeni roboczej monitora, na którym jesteś, a górny pasek każdego monitora pokazuje jego własne przestrzenie robocze i tę, którą wyświetla. `Super + Tab` przechodzi cyklicznie przez przestrzenie robocze na monitorze, na którym jesteś. `Super + Shift + Ctrl + Arrows` przenosi okno, na którym jesteś, na monitor w tym kierunku, na przestrzeń roboczą, którą on wyświetla, a `Super + Shift + Alt + Arrows` przenosi przestrzeń roboczą, na której jesteś, na monitor w tym kierunku, gdzie zajmuje ten sam numer, jeśli jest wolny. Monitor zachowuje swoje przestrzenie robocze, gdy go odłączysz: dołączają one do innego ekranu, ponumerowane po tych, które on już ma, i wracają pod swoje stare numery, gdy monitor powróci.

Jeśli przytrzymasz `Super` i klikniesz myszą okno, będziesz mógł zmienić miejsce, w którym się znajduje. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

Okno zamykasz za pomocą `Super + W` lub `Super + Q` (a wszystkie okna zamykasz za pomocą `Ctrl + Alt + Delete`).

Możesz też przejść na pełny ekran za pomocą `Super + F`, a nawet po prostu na pełną szerokość (zachowując górny pasek) za pomocą `Super + Alt + F`, albo na pełny ekran wewnątrz okna za pomocą `Super + Ctrl + F` (dobre dla YouTube!).

### Układ dwindle a układ przewijany

Domyślny układ Omarchy nazywa się dwindle. Utrzymuje on wszystkie okna otwarte na jednej przestrzeni roboczej zawsze widoczne, nawet jeśli musi je zmniejszyć.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ale możesz też zdecydować się przekształcić przestrzeń roboczą w układ przewijany, w którym okna są ustawione obok siebie, poza widoczną krawędzią ekranu. Albo możesz ustawić ją jako pływającą, w której okna swobodnie nakładają się na siebie i sam je rozmieszczasz.

Naciśnięcie `Super + L` zmienia pojedynczą przestrzeń roboczą na pływającą, ponowne naciśnięcie zmienia ją na przewijaną, a trzecie naciśnięcie przywraca ją do dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę. Okno, które i tak jest pływające — takie, które odczepiłeś za pomocą `Super + T`, albo aplikacja, która zawsze otwiera się jako pływająca — pozostaje pływające, gdy przestrzeń robocza wraca do kafelkowania. Górny pasek oznacza przestrzeń roboczą, na której jesteś, jej układem: kwadrat dla dwindle, trójkąt dla pływającego i okrąg dla przewijanego. Kliknięcie tego oznaczenia także przełącza układ cyklicznie, podobnie jak klawisz ekranu w laptopach, które go mają.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Wybór dotyczy każdej przestrzeni roboczej z osobna i zostaje zachowany. Możesz więc trzymać przestrzeń roboczą 1 na dwindle do przeglądania, a przestrzeń roboczą 2 na przewijanym do kodu, i wrócą one w tej postaci po ponownym uruchomieniu.

Jeśli chcesz używać układu przewijanego jako domyślnego, możesz ustawić to w `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Pływające przestrzenie robocze

Pływająca przestrzeń robocza działa jak tradycyjny pulpit: okna nakładają się na siebie, a ty sam je przesuwasz i zmieniasz ich rozmiar. Każde okno dostaje pasek tytułu w kolorach twojego motywu, z przyciskami do minimalizowania, maksymalizowania i zamykania. `Super + M` także minimalizuje aktywne okno. Zminimalizowane okno czeka w docku; kliknij jego aplikację, aby je przywrócić. Kliknij okno, aby wysunąć je na pierwszy plan. Zmieniaj jego rozmiar od dowolnej krawędzi lub rogu. Kliknij dwukrotnie pasek tytułu, aby zmaksymalizować okno, jednocześnie zachowując widoczny górny pasek, i ponownie, aby przywrócić jego stary rozmiar. Chrome i inne przeglądarki oparte na Chromium, Disks oraz Document Viewer pomijają pasek tytułu i zamiast niego używają własnego nagłówka; `Super + Alt + F` je maksymalizuje, a `Super + M` je minimalizuje.

Każda przestrzeń robocza ma dock, z twoimi przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz siatką wszystkich aplikacji za przyciskiem aplikacji, którą otwierają także `Super + Alt + Space` oraz _Apps_ w menu Omarchy. Kliknij prawym przyciskiem myszy aplikację na siatce lub naciśnij `Delete`, aby ją odinstalować. Kliknij aplikację, aby ją otworzyć lub wysunąć jej okno na pierwszy plan; kliknij ponownie, aby przechodzić cyklicznie przez jej okna. Files przywraca tylko okno z przestrzeni roboczej, na której jesteś, a w przeciwnym razie otwiera nowe, a Terminal i Agent zawsze uruchamiają kolejne, choć zminimalizowane okno wraca jako pierwsze. Kliknięcie środkowym przyciskiem otwiera nowe okno. Przeciągnij ikonę wzdłuż docka, aby ją przenieść; przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe pozostawia ją tam. Kliknij prawym przyciskiem myszy, aby zachować aplikację w docku, usunąć ją stamtąd lub ją zamknąć. Dock pozostaje widoczny, dopóki przestrzeń robocza jest pusta, a gdy przestrzeń robocza ma okno, ukrywa się, dopóki wskaźnik nie dotrze do jego krawędzi. Okno pełnoekranowe ukrywa go całkowicie. Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu, aby przenieść tam dock. Kliknij go prawym przyciskiem myszy, aby wybrać _Position_, żeby wybrać krawędź, _Layout_, żeby ustawić domyślny układ tak, jak robi to _Appearance > Workspace Layout_, oraz _Visibility_, żeby dock był zawsze włączony, żeby pierwsza aplikacja go ukrywała, albo żeby był zawsze ukryty. `omarchy dock visibility always` ustawia to z terminala. Położenie znajduje się także w _Appearance > Dock > Dock Position_, a `omarchy dock position left` ustawia je z terminala. Aplikacje, które trzymasz w docku, są przygaszone, gdy nie są uruchomione. Aby ograniczyć dock do pływających przestrzeni roboczych, użyj _Appearance > Dock > Dock Only on Floating_ lub `omarchy dock tiling off`.

Nowe przestrzenie robocze oraz te, którym nie nadałeś własnego układu za pomocą `Super + L`, używają domyślnego układu. Zmiana domyślnego układu resetuje do niego każdą przestrzeń roboczą bez okien, natomiast ta, która ma na sobie okna, zachowuje układ, który ma. Okno zminimalizowane do docka nadal liczy się jako okno na przestrzeni roboczej, którą opuściło. Wybierasz go w _Appearance > Workspace Layout_: Tiling, Floating lub Scrolling. `omarchy hyprland workspace layout default scrolling` ustawia go z terminala.

### Grupowanie okien

Okna można grupować za pomocą `Super + G`. Gdy jesteś w grupie, każde okno uruchomione, gdy jest ona aktywna, będzie należeć do grupy. Między tymi pogrupowanymi oknami możesz przechodzić za pomocą `Super + Ctrl + Arrow Left/Right` lub `Super + Alt + 1/2/3/4`, aby przejść bezpośrednio do pogrupowanych okien w kolejności.

Możesz przenieść okno poza grupę za pomocą `Super + Alt + G` albo rozebrać całą grupę, naciskając ponownie `Super + G`. Na koniec możesz przenieść okna spoza grupy do niej za pomocą `Super + Alt + Arrows`.

### Odczepianie okien

Możesz odczepić okno od przypisanej mu przestrzeni roboczej za pomocą `Super + O`. Spowoduje to przypięcie go jako okna pływającego, które podąża za tobą na każdą przestrzeń roboczą, na którą przejdziesz. Świetne dla odtwarzaczy wideo i tym podobnych.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Przestrzeń robocza scratchpad

Istnieje specjalna, pełnowymiarowa przestrzeń robocza scratchpad, która nakłada się na przestrzeń roboczą, na której aktualnie jesteś. Dostęp do tego, co się na niej znajduje, uzyskujesz za pomocą `Super + S`, a okna umieszczasz tam za pomocą `Super + Alt + S`.

Dobrze sprawdza się dla elementów sterujących lub terminala, z którym chcesz szybko wejść w interakcję bez opuszczania bieżącej przestrzeni roboczej.

### Konsola Quake

Na koniec jest konsola Quake o połowie wysokości, która opada na przestrzeń roboczą, na której aktualnie jesteś. Przełączasz ją za pomocą `Super + the key above Tab` (grave w układach US), a okno umieszczasz tam za pomocą `Super + Shift + the key above Tab`.

Gdy otwiera się po raz pierwszy, uruchamia twojego domyślnego agenta albo prosi cię o wybranie jednego, jeśli jeszcze żadnego nie wybrałeś. Gdy konsola zawiera jedno okno, opada jako wyśrodkowany panel, zamiast rozciągać się na cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, aby obie miały miejsce, by siedzieć obok siebie.

Aby przenieść okno ze scratchpada lub z konsoli, wyślij je bezpośrednio na inną przestrzeń roboczą za pomocą czegoś takiego jak `Super + Shift + 1`.

### Trzeba się do tego przyzwyczaić!

Przyzwyczajenie się do nawigowania po pulpicie w ten sposób zajmuje trochę czasu, ale gdy już to zrobisz, trudno będzie wrócić do tradycyjnego pulpitu obsługiwanego myszą!
