# Nawigacja

Wszystko w Omarchy dzieje się za pomocą klawiatury — _WSZYSTKO!_ Gdy system uruchamia się po raz pierwszy, samą myszą dosłownie nic nie zrobisz. Możesz jednak nacisnąć `Super + Space`, aby odsłonić Menu Omarchy, a stąd zrobisz niemal wszystko.

Ale menu Omarchy przez większość czasu nie ma być nawet głównym sposobem obsługi systemu. Możemy być szybsi! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do osobnych skrótów klawiszowych. Terminal uruchomisz za pomocą `Super + Return`, a przeglądarkę za pomocą `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz magię kafelkowania Hyprland w akcji:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Następnie możesz nacisnąć `Super + J`, aby ułożyć je jedno na drugim zamiast obok siebie:

 ![navigation-stacked](images/navigation-stacked.webp)

Naciśnij `Super + J` ponownie, aby wróciły do położenia obok siebie. Następnie spróbuj `Super + Shift + Arrow Right`, będąc w przeglądarce, aby zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, aby uruchomić monitor aktywności. Pojawi się jako pływające okno, z paskiem tytułu, za który można je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. Każde pływające okno dostaje taki pasek, gdziekolwiek się znajduje. Możesz je ukafelkować za pomocą jego przycisku kafelkowania lub `Super + T` (i nacisnąć to ponownie, aby znów było pływające, ponieważ ukafelkowane okno nie ma paska tytułu). Teraz naciśnij `Super + Shift + F`, aby otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Między oknami, na których chcesz się skupić, poruszasz się za pomocą `Super + Arrow`. Spowoduje to przełączenie fokusu i przeniesienie kursora na środek nowej aplikacji. Na krawędzi ekranu przejście kontynuuje się na monitor po tej stronie.

Jeśli naciśniesz `Super + Shift + 2`, przeniesiesz bieżącą aktywną aplikację na drugi obszar roboczy. `Super + Shift + 1` przeniesie ją z powrotem. (A `Super + Shift + Alt + 2` przeniesie bieżącą aktywną aplikację na drugi obszar roboczy bez przełączania się na niego).

Przy więcej niż jednym monitorze każdy monitor ma własne obszary robocze od 1 do 10. `Super + 2` przechodzi do drugiego obszaru roboczego monitora, na którym jesteś, a górny pasek każdego monitora pokazuje jego własne obszary robocze i ten, który właśnie wyświetla. `Super + Tab` przełącza cyklicznie obszary robocze na monitorze, na którym jesteś. `Super + Shift + Ctrl + Arrows` przenosi okno, na którym jesteś, na monitor w tym kierunku, na obszar roboczy, który on wyświetla, a `Super + Shift + Alt + Arrows` przenosi obszar roboczy, na którym jesteś, na monitor w tym kierunku, gdzie zajmuje ten sam numer, jeśli jest wolny. Monitor zachowuje swoje obszary robocze, gdy go odłączysz: dołączają one do innego ekranu, ponumerowane po tych, które on już ma, i wracają pod swoje stare numery, gdy monitor powróci.

Jeśli przytrzymasz `Super` i klikniesz myszą okno, będziesz mógł zmienić miejsce, w którym się znajduje. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

Okno zamkniesz za pomocą `Super + W` lub `Super + Q` (a wszystkie okna zamkniesz za pomocą `Ctrl + Alt + Delete`).

Możesz też przejść na pełny ekran za pomocą `Super + F`, a nawet po prostu na pełną szerokość (zachowując górny pasek) za pomocą `Super + Alt + F` albo na pełny ekran w obrębie okna za pomocą `Super + Ctrl + F` (dobre dla YouTube!).

### Układ dwindle a układ przewijany

Domyślny układ Omarchy nazywa się dwindle. Utrzymuje wszystkie okna otwarte na jednym obszarze roboczym cały czas widoczne, nawet jeśli musi je zmniejszyć.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Możesz jednak także zmienić obszar roboczy w układ przewijany, w którym okna są ustawione obok siebie, poza widoczną krawędzią wyświetlacza. Albo możesz ustawić go jako pływający, w którym okna swobodnie się nakładają, a ty umieszczasz je samodzielnie.

Naciśnięcie `Super + L` zmienia pojedynczy obszar roboczy na pływający, ponowne naciśnięcie zmienia go na przewijany, a trzecie naciśnięcie przywraca go do dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę. Okno, które i tak pływa — takie, które wypiąłeś za pomocą `Super + T`, albo aplikacja, która zawsze otwiera się jako pływająca — pozostaje pływające, gdy obszar roboczy wraca do kafelkowania. Górny pasek oznacza obszar roboczy, na którym jesteś, jego układem: kwadratem dla dwindle, trójkątem dla pływającego i kołem dla przewijanego. Kliknięcie tego oznaczenia również przełącza układ cyklicznie, podobnie jak klawisz wyświetlacza na laptopach, które taki mają.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Wybór dotyczy każdego obszaru roboczego osobno i się utrzymuje. Możesz więc zachować obszar roboczy 1 na dwindle do przeglądania, a obszar roboczy 2 na przewijanym do kodu, i wrócą w ten sposób po ponownym uruchomieniu.

Jeśli chcesz używać układu przewijanego jako domyślnego, możesz ustawić to w `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Pływające obszary robocze

Pływający obszar roboczy działa jak tradycyjny pulpit: okna się nakładają, a ty sam je przesuwasz i zmieniasz ich rozmiar. Każde okno dostaje pasek tytułu w kolorach twojego motywu, z przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. `Super + M` również minimalizuje aktywne okno. Zminimalizowane okno czeka w doku; kliknij jego aplikację, aby je przywrócić. Kliknij okno, aby wysunąć je na pierwszy plan. Zmieniaj jego rozmiar od dowolnej krawędzi lub rogu. Kliknij dwukrotnie pasek tytułu, aby zmaksymalizować okno, zachowując górny pasek w widoku, i ponownie, aby przywrócić jego dawny rozmiar. Chrome i inne przeglądarki oparte na Chromium, Disks i Document Viewer pomijają pasek tytułu i zamiast niego używają własnego nagłówka; `Super + Alt + F` je maksymalizuje, a `Super + M` je minimalizuje.

Każdy obszar roboczy ma dok, z twoimi przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz siatką każdej aplikacji za przyciskiem aplikacji, który otwierają również `Super + Alt + Space` oraz _Aplikacje_ w menu Omarchy. Kliknij aplikację na siatce prawym przyciskiem myszy lub naciśnij `Delete`, aby ją odinstalować. Kliknij aplikację, aby ją otworzyć lub wysunąć jej okno na pierwszy plan; kliknij ponownie, aby przełączać cyklicznie jej okna. Files przywraca okno tylko z obszaru roboczego, na którym jesteś, a w przeciwnym razie otwiera nowe, a Terminal i Agent zawsze uruchamiają kolejne, choć zminimalizowane okno wraca jako pierwsze. Środkowe kliknięcie otwiera nowe okno. Przeciągnij ikonę wzdłuż doku, aby ją przenieść; przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe zachowa ją w tym miejscu. Kliknij prawym przyciskiem myszy, aby zachować aplikację w doku, usunąć ją stamtąd lub ją zamknąć. Dok pozostaje wysunięty, dopóki obszar roboczy jest pusty, a gdy obszar roboczy ma okno, ukrywa się, dopóki wskaźnik nie dotrze do jego krawędzi. Okno pełnoekranowe ukrywa go całkowicie. Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu, aby przenieść dok w to miejsce. Kliknij go prawym przyciskiem myszy, aby wybrać _Pozycja_ i wybrać krawędź, _Układ_, aby ustawić domyślny układ tak, jak robi to _Wygląd > Układ obszaru roboczego_, oraz _Widoczność_, aby dok był zawsze włączony, pierwsza aplikacja go ukrywała lub był zawsze ukryty. `omarchy dock visibility always` ustawia to z terminala. Ikony stoją nagie na tym, co znajduje się za nimi; _Podkład_ w tym samym menu umieszcza pod nimi rozmyty podest, tak jak robią to _Wygląd > Dock > Podkład doku_ i `omarchy dock backdrop on`. Pozycja znajduje się również w _Wygląd > Dock > Pozycja doku_, a `omarchy dock position left` ustawia ją z terminala. Aplikacje, które trzymasz w doku, są przygaszone, gdy nie są uruchomione. Aby wyłączyć dok, użyj _Wygląd > Dock > Widoczność doku > Wyłącz dok_ lub `omarchy dock visibility off`.

Nowe obszary robocze oraz wszystkie, którym nie nadałeś własnego układu za pomocą `Super + L`, używają domyślnego układu. Zmiana domyślnego układu resetuje do niego każdy obszar roboczy bez okien, natomiast ten z oknami zachowuje układ, który ma. Okno zminimalizowane do doku nadal liczy się jako okno na obszarze roboczym, który opuściło. Wybierz go w _Wygląd > Układ obszaru roboczego_: Kafelkowy, Pływający lub Przewijany. `omarchy hyprland workspace layout default scrolling` ustawia go z terminala.

### Grupowanie okien

Okna można grupować za pomocą `Super + G`. Gdy jesteś w grupie, każde okno, które uruchomisz, gdy jest ona aktywna, będzie należeć do grupy. Między tymi zgrupowanymi oknami możesz poruszać się za pomocą `Super + Ctrl + Arrow Left/Right` lub `Super + Alt + 1/2/3/4`, aby przejść bezpośrednio do zgrupowanych okien w kolejności.

Możesz przenieść okno poza grupę za pomocą `Super + Alt + G` lub rozmontować całą grupę, naciskając ponownie `Super + G`. Na koniec możesz przenieść okna spoza grupy do niej za pomocą `Super + Alt + Arrows`.

### Wypinanie okien

Możesz wypiąć okno z jego przydziału do obszaru roboczego za pomocą `Super + O`. Spowoduje to przypięcie go jako pływającego okna, które podąża za tobą na każdy obszar roboczy, na który przejdziesz. Świetne dla odtwarzaczy wideo i tym podobnych.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Obszar roboczy scratchpad

Istnieje specjalny obszar roboczy scratchpad w pełnym rozmiarze, który nakłada się na obszar roboczy, na którym właśnie jesteś. Dostęp do tego, co się na nim znajduje, uzyskujesz za pomocą `Super + S`, a okna umieszczasz tam za pomocą `Super + Alt + S`.

Sprawdza się dobrze dla elementów sterujących lub terminala, z którymi chcesz szybko wejść w interakcję bez opuszczania bieżącego obszaru roboczego.

### Konsola Quake

Na koniec istnieje konsola Quake o połowie wysokości, która opada na obszar roboczy, na którym właśnie jesteś. Przełączysz ją za pomocą `Super + the key above Tab` (grave w układach US), a okno umieścisz tam za pomocą `Super + Shift + the key above Tab`.

Gdy otworzy się po raz pierwszy, uruchamia twojego domyślnego agenta lub prosi cię o wybranie jednego, jeśli jeszcze żadnego nie wybrałeś. Gdy konsola zawiera pojedyncze okno, opada jako wyśrodkowany panel, a nie rozciąga się na cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, aby obie miały miejsce obok siebie.

Aby przenieść okno poza scratchpad lub konsolę, wyślij je bezpośrednio na inny obszar roboczy za pomocą czegoś takiego jak `Super + Shift + 1`.

### Trzeba się do tego przyzwyczaić!

Przyzwyczajenie się do poruszania się po pulpicie w ten sposób zajmuje trochę czasu, ale gdy już to zrobisz, trudno będzie ci wrócić do tradycyjnego pulpitu obsługiwanego myszą!
