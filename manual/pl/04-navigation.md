# Nawigacja

Wszystko w Omarchy dzieje się za pomocą klawiatury — _WSZYSTKO!_ Gdy system uruchamia się po raz pierwszy, za pomocą samej myszy dosłownie nic nie zrobisz. Możesz jednak nacisnąć `Super + Space`, aby wyświetlić Omarchy Menu, a stąd zrobisz niemal wszystko.

Ale menu Omarchy przez większość czasu nie ma być nawet głównym sposobem obsługi systemu. Możemy to robić szybciej! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do pojedynczych skrótów klawiszowych. Terminal uruchomisz za pomocą `Super + Return`, a przeglądarkę za pomocą `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz magię kafelkowania Hyprland w akcji:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Następnie możesz nacisnąć `Super + J`, aby ułożyć je jedno na drugim zamiast obok siebie:

 ![navigation-stacked](images/navigation-stacked.webp)

Naciśnij `Super + J` ponownie, aby przywrócić je do pozycji obok siebie. Następnie, będąc w przeglądarce, spróbuj `Super + Shift + Arrow Right`, aby zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, aby uruchomić Activity monitor. Pojawi się on jako pływające okno, z paskiem tytułu, za który możesz je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. Każde pływające okno taki dostaje, gdziekolwiek się znajduje. Możesz je skafelkować za pomocą jego przycisku kafelkowania lub `Super + T` (i nacisnąć to ponownie, aby znów było pływające, ponieważ okno w układzie kafelkowym nie ma paska tytułu). Teraz naciśnij `Super + Shift + F`, aby otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Pomiędzy oknami, które ma być aktywne, poruszasz się za pomocą `Super + Arrow`. Przełączy to fokus i przesunie kursor na środek nowej aplikacji. Przy krawędzi ekranu przejdzie dalej, na monitor po tej stronie.

Jeśli naciśniesz `Super + Shift + 2`, przeniesiesz bieżącą aktywną aplikację na drugi obszar roboczy. `Super + Shift + 1` przeniesie ją z powrotem. (A `Super + Shift + Alt + 2` przeniesie bieżącą aktywną aplikację na drugi obszar roboczy bez przełączania się na niego).

Przy więcej niż jednym monitorze każdy monitor ma własne obszary robocze od 1 do 10. `Super + 2` przechodzi do drugiego obszaru roboczego monitora, na którym jesteś, a górny pasek każdego monitora pokazuje jego własne obszary robocze i ten, który wyświetla. `Super + Tab` przechodzi kolejno przez obszary robocze na monitorze, na którym jesteś. `Super + Shift + Ctrl + Arrows` przenosi okno, na którym jesteś, na monitor w tym kierunku, na obszar roboczy, który on wyświetla, a `Super + Shift + Alt + Arrows` przenosi obszar roboczy, na którym jesteś, na monitor w tym kierunku, gdzie przyjmuje ten sam numer, jeśli jest wolny. Monitor zachowuje swoje obszary robocze, gdy go odłączysz: dołączają one do innego ekranu, ponumerowane po tych, które już ma, i wracają pod swoje dawne numery, gdy monitor powróci.

Jeśli przytrzymasz `Super` i klikniesz myszą okno, będziesz mógł zmienić jego położenie. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

Okno zamkniesz za pomocą `Super + W` lub `Super + Q` (a wszystkie okna zamkniesz za pomocą `Ctrl + Alt + Delete`).

Możesz też przejść do pełnego ekranu za pomocą `Super + F` albo nawet tylko do pełnej szerokości (zachowując górny pasek) za pomocą `Super + Alt + F`, albo do pełnego ekranu w obrębie okna za pomocą `Super + Ctrl + F` (świetne do YouTube!).

### Układ dwindle a układ scrolling

Domyślny układ Omarchy nazywa się dwindle. Utrzymuje wszystkie okna otwarte na jednym obszarze roboczym zawsze widoczne, nawet jeśli musi je zmniejszyć.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Możesz jednak także zmienić obszar roboczy w układ scrolling, w którym okna są ustawione obok siebie, poza widoczną krawędź ekranu. Albo możesz zrobić go pływającym, w którym okna swobodnie się nakładają, a ty umieszczasz je samodzielnie.

Naciśnięcie `Super + L` zmienia pojedynczy obszar roboczy na pływający, ponowne naciśnięcie zmienia go na scrolling, a trzecie naciśnięcie przywraca go do dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę. Okno, które i tak pływa — takie, które wypiąłeś za pomocą `Super + T`, albo aplikacja, która zawsze otwiera się jako pływająca — pozostaje pływające, gdy obszar roboczy wraca do kafelkowania. Górny pasek oznacza obszar roboczy, na którym jesteś, jego układem: kwadrat dla dwindle, trójkąt dla pływającego i okrąg dla scrolling. Kliknięcie tego znaku też przechodzi kolejno przez układy, podobnie jak klawisz ekranu na laptopach, które taki mają.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Wybór dotyczy każdego obszaru roboczego i zostaje zachowany. Możesz więc utrzymywać obszar roboczy 1 na dwindle do przeglądania, a obszar roboczy 2 na scrolling do kodu, i wrócą w ten sposób po ponownym uruchomieniu.

Jeśli chcesz używać układu scrolling jako domyślnego, możesz to ustawić w `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Pływające obszary robocze

Pływający obszar roboczy działa jak tradycyjny pulpit: okna się nakładają, a ty samodzielnie je przesuwasz i zmieniasz ich rozmiar. Każde okno dostaje pasek tytułu w kolorach twojego motywu, z przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. `Super + M` minimalizuje też aktywne okno. Zminimalizowane okno czeka w doku; kliknij jego aplikację, aby je przywrócić. Kliknij okno, aby wysunąć je na przód. Zmieniaj jego rozmiar od dowolnej krawędzi lub rogu. Kliknij dwukrotnie pasek tytułu, aby zmaksymalizować okno przy zachowaniu widocznego górnego paska, i ponownie, aby przywrócić jego dawny rozmiar. Chrome i inne przeglądarki oparte na Chromium, Disks i Document Viewer pomijają pasek tytułu i zamiast niego używają własnego nagłówka; `Super + Alt + F` je maksymalizuje, a `Super + M` je minimalizuje.

Każdy obszar roboczy ma dok, z twoimi przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz siatką wszystkich aplikacji za przyciskiem aplikacji, który otwierają też `Super + Alt + Space` i _Apps_ w menu Omarchy. Kliknij prawym przyciskiem myszy aplikację na siatce albo naciśnij `Delete`, aby ją odinstalować. Kliknij aplikację, aby ją otworzyć albo wysunąć jej okno na przód; kliknij ponownie, aby przechodzić kolejno przez jej okna. Files przywraca okno tylko z obszaru roboczego, na którym jesteś, a w przeciwnym razie otwiera nowe, a Terminal i Agent zawsze uruchamiają kolejne, choć zminimalizowane okno wraca najpierw. Kliknięcie środkowym przyciskiem myszy otwiera nowe okno. Przeciągnij ikonę wzdłuż doku, aby ją przesunąć; przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe zostawia ją tam. Kliknij prawym przyciskiem myszy, aby zachować aplikację w doku, usunąć ją z niego albo ją zamknąć. Dok pozostaje widoczny, gdy obszar roboczy jest pusty, a gdy obszar roboczy ma okno, ukrywa się, dopóki wskaźnik nie dotrze do jego krawędzi. Okno pełnoekranowe ukrywa go całkowicie. Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu, aby przenieść dok w tamto miejsce. Kliknij go prawym przyciskiem myszy, aby wybrać _Position_, aby wybrać krawędź, _Layout_, aby ustawić domyślny układ tak, jak robi to _Appearance > Workspace Layout_, oraz _Visibility_, aby dok był zawsze widoczny, aby pierwsza aplikacja go ukrywała albo aby był zawsze ukryty. `omarchy dock visibility always` ustawia to z terminala. Pozycja znajduje się też w _Appearance > Dock > Dock Position_, a `omarchy dock position left` ustawia ją z terminala. Aplikacje, które trzymasz w doku, są wyblakłe, gdy nie są uruchomione. Aby wyłączyć dok, użyj _Appearance > Dock > Dock Visibility > Disable Dock_ albo `omarchy dock visibility off`.

Nowe obszary robocze oraz wszystkie, którym nie nadałeś własnego układu za pomocą `Super + L`, używają domyślnego układu. Zmiana domyślnego układu resetuje do niego każdy obszar roboczy bez okien, natomiast ten z oknami zachowuje układ, który ma. Okno zminimalizowane do doku nadal liczy się jako okno na obszarze roboczym, który opuściło. Wybierzesz go w _Appearance > Workspace Layout_: Tiling, Floating albo Scrolling. `omarchy hyprland workspace layout default scrolling` ustawia to z terminala.

### Grupowanie okien

Okna można grupować za pomocą `Super + G`. Gdy już jesteś w grupie, każde okno uruchomione, gdy jest ona aktywna, będzie należeć do grupy. Pomiędzy tymi zgrupowanymi oknami możesz poruszać się za pomocą `Super + Ctrl + Arrow Left/Right` albo `Super + Alt + 1/2/3/4`, aby przejść bezpośrednio do zgrupowanych okien w kolejności.

Możesz wyprowadzić okno z grupy za pomocą `Super + Alt + G` albo rozwiązać całą grupę, naciskając ponownie `Super + G`. Na koniec możesz przenieść okna spoza grupy do niej za pomocą `Super + Alt + Arrows`.

### Wypinanie okien

Możesz wypiąć okno z jego przydziału do obszaru roboczego za pomocą `Super + O`. Przypnie je to jako pływające okno, które podąża za tobą na każdy obszar roboczy, na który przejdziesz. Świetne dla odtwarzaczy wideo i tym podobnych.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Obszar roboczy scratchpad

Istnieje specjalny pełnowymiarowy obszar roboczy scratchpad, który nakłada się na obszar roboczy, na którym aktualnie jesteś. Dostęp do tego, co się na nim znajduje, uzyskujesz za pomocą `Super + S`, a okna umieszczasz tam za pomocą `Super + Alt + S`.

Sprawdza się dobrze dla elementów sterowania albo terminala, z którym chcesz szybko wejść w interakcję bez opuszczania bieżącego obszaru roboczego.

### Konsola Quake

Na koniec istnieje konsola Quake o połowie wysokości, która opada na obszar roboczy, na którym aktualnie jesteś. Przełączysz ją za pomocą `Super + the key above Tab` (grave w układach US), a okno umieścisz tam za pomocą `Super + Shift + the key above Tab`.

Gdy otworzy się po raz pierwszy, uruchamia twojego domyślnego agenta albo prosi cię o wybranie jednego, jeśli jeszcze żadnego nie wybrałeś. Gdy konsola zawiera tylko jedno okno, opada jako wyśrodkowany panel, zamiast rozciągać się na cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, aby obie miały dość miejsca, by zmieścić się obok siebie.

Aby przenieść okno ze scratchpada albo z konsoli, wyślij je bezpośrednio na inny obszar roboczy za pomocą czegoś w rodzaju `Super + Shift + 1`.

### Trzeba się do tego przyzwyczaić!

Trochę trwa przyzwyczajenie się do poruszania się po pulpicie w ten sposób, ale gdy już to zrobisz, trudno ci będzie wrócić do tradycyjnego pulpitu obsługiwanego myszą!
