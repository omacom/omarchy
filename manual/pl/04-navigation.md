# Nawigacja

Wszystko w Omarchy odbywa się za pomocą klawiatury — WSZYSTKO! Po pierwszym uruchomieniu systemu trafiasz na pusty obszar roboczy z górnym paskiem i dokiem, a aplikację możesz kliknąć w doku albo logo Omarchy na pasku. Ale szybki sposób to naciśnięcie `Super + Space`, aby otworzyć Menu Omarchy, z którego zrobisz już niemal wszystko.

Ale menu Omarchy przez większość czasu wcale nie ma być nawet głównym sposobem obsługi systemu. Możemy działać jeszcze szybciej! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do osobnych skrótów klawiszowych. Terminal uruchomisz za pomocą `Super + Return`, a przeglądarkę za pomocą `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz magię kafelkowania Hyprland w akcji:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Następnie możesz nacisnąć `Super + J`, aby ułożyć je jedno na drugim zamiast obok siebie:

 ![navigation-stacked](images/navigation-stacked.webp)

Naciśnij `Super + J` ponownie, aby przywrócić je do ustawienia obok siebie. Następnie, będąc w przeglądarce, spróbuj `Super + Shift + Arrow Right`, aby zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, aby uruchomić monitor Activity. Pojawi się on jako pływające okno z paskiem tytułu, za który możesz je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. Każde pływające okno dostaje taki pasek, gdziekolwiek się znajduje. Możesz je zakafelkować za pomocą przycisku kafelkowania lub `Super + T` (i nacisnąć to ponownie, aby znów stało się pływające, ponieważ zakafelkowane okno nie ma paska tytułu). Teraz naciśnij `Super + Shift + F`, aby otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Między oknami, które chcesz aktywować, poruszasz się za pomocą `Super + Arrow`. Spowoduje to przełączenie fokusu i przesunięcie kursora na środek nowej aplikacji. Na krawędzi ekranu przejście jest kontynuowane na monitor znajdujący się po tej stronie.

Jeśli naciśniesz `Super + Shift + 2`, przeniesiesz bieżącą aktywną aplikację na drugi obszar roboczy. `Super + Shift + 1` przeniesie ją z powrotem. (A `Super + Shift + Alt + 2` przeniesie bieżącą aktywną aplikację na drugi obszar roboczy bez przełączania się na niego).

Przy więcej niż jednym monitorze każdy monitor ma własne obszary robocze od 1 do 10. `Super + 2` przechodzi na drugi obszar roboczy monitora, na którym się znajdujesz, a górny pasek każdego monitora pokazuje jego własne obszary robocze i ten, który jest aktualnie wyświetlany. `Super + Tab` przechodzi cyklicznie przez obszary robocze na monitorze, na którym się znajdujesz. `Super + Shift + Ctrl + Arrows` przenosi okno, na którym się znajdujesz, na monitor w tym kierunku, na wyświetlany przez niego obszar roboczy, a `Super + Shift + Alt + Arrows` przenosi obszar roboczy, na którym się znajdujesz, na monitor w tym kierunku, gdzie przyjmuje on ten sam numer, jeśli jest wolny. Monitor zachowuje swoje obszary robocze po odłączeniu go: dołączają one do obszarów innego ekranu, ponumerowane po tych, które już on ma, i wracają pod swoje stare numery, gdy monitor powróci.

Jeśli przytrzymasz `Super` i klikniesz okno myszą, będziesz mógł zmienić jego położenie. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, będziesz mógł swobodnie zmieniać rozmiar okna.

Okno zamkniesz za pomocą `Super + W` lub `Super + Q` (a wszystkie okna zamkniesz za pomocą `Ctrl + Alt + Delete`).

Możesz też przejść na pełny ekran za pomocą `Super + F`, a nawet po prostu na pełną szerokość (z zachowaniem górnego paska) za pomocą `Super + Alt + F`, albo na pełny ekran w obrębie okna za pomocą `Super + Ctrl + F` (świetne do YouTube!).

### Układ dwindle a układ scrolling

Domyślny układ Omarchy nazywa się dwindle. Utrzymuje wszystkie okna otwarte na pojedynczym obszarze roboczym widoczne przez cały czas, nawet jeśli musi je w tym celu zmniejszyć.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Ale możesz też zdecydować się zamienić obszar roboczy w układ scrolling, w którym okna są ustawione obok siebie, poza widoczną krawędzią ekranu. Albo możesz zrobić z niego układ pływający, w którym okna swobodnie się nakładają, a Ty sam je ustawiasz.

Naciśnięcie `Super + L` przełącza pojedynczy obszar roboczy w tryb pływający, ponowne naciśnięcie przełącza go w tryb scrolling, a trzecie naciśnięcie przywraca go do dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę. Okno, które i tak pływa — takie, które wypiąłeś za pomocą `Super + T`, albo aplikacja, która zawsze otwiera się jako pływająca — pozostaje pływające, gdy obszar roboczy wraca do kafelkowania. Górny pasek oznacza obszar roboczy, na którym się znajdujesz, jego układem: kwadratem dla dwindle, trójkątem dla układu pływającego i kołem dla układu scrolling. Kliknięcie tego oznaczenia również przechodzi cyklicznie przez układy, podobnie jak klawisz wyświetlania na laptopach, które taki mają.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Wybór dotyczy pojedynczego obszaru roboczego i zostaje zachowany. Możesz więc trzymać obszar roboczy 1 na dwindle do przeglądania, a obszar roboczy 2 na scrolling do kodu, i wrócą w ten sposób po ponownym uruchomieniu.

Jeśli chcesz używać układu scrolling jako domyślnego, możesz ustawić to w `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Pływające obszary robocze

Pływający obszar roboczy działa jak tradycyjny pulpit: okna nakładają się na siebie, a Ty sam je przesuwasz i zmieniasz ich rozmiar. Każde okno dostaje pasek tytułu w kolorach Twojego motywu, z przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. `Super + M` również minimalizuje aktywne okno. Zminimalizowane okno czeka w doku; kliknij jego aplikację, aby je przywrócić. Kliknij okno, aby wysunąć je na wierzch. Zmieniaj jego rozmiar od dowolnej krawędzi lub rogu. Kliknij dwukrotnie pasek tytułu, aby zmaksymalizować okno przy zachowaniu widocznego górnego paska, i ponownie, aby przywrócić jego dawny rozmiar. Chrome i inne przeglądarki oparte na Chromium dostają ten sam pasek tytułu, ponieważ Omarchy ustawia je tak, aby używały systemowego paska tytułu. Przeglądarka, którą przełączyłeś z powrotem na jej własną ramkę, pomija pasek tytułu i zamiast niego używa własnego nagłówka; `Super + Alt + F` ją maksymalizuje, a `Super + M` ją minimalizuje.

Każdy obszar roboczy ma dok z przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz siatką wszystkich aplikacji za przyciskiem aplikacji, który otwierają również `Super + Alt + Space` i _Apps_ w menu Omarchy. Kliknij prawym przyciskiem myszy aplikację na siatce albo naciśnij `Delete`, aby ją odinstalować. Kliknij aplikację, aby ją otworzyć albo wysunąć jej okno na wierzch; kliknij ponownie, aby przechodzić cyklicznie przez jej okna. Files przywraca jedynie okno z obszaru roboczego, na którym się znajdujesz, a w przeciwnym razie otwiera nowe, natomiast Terminal i Agent zawsze uruchamiają kolejne, choć zminimalizowane okno wraca w pierwszej kolejności. Kliknięcie środkowym przyciskiem otwiera nowe okno. Przeciągnij ikonę wzdłuż doku, aby ją przenieść; przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe pozostawia ją tam. Kliknij prawym przyciskiem, aby zatrzymać aplikację w doku, usunąć ją stamtąd albo ją zakończyć. Dok pozostaje widoczny, dopóki obszar roboczy jest pusty, a gdy obszar roboczy ma już okno, ukrywa się, dopóki wskaźnik nie dotrze do jego krawędzi. Okno pełnoekranowe ukrywa go całkowicie. Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu, aby przenieść tam dok. Kliknij go prawym przyciskiem, aby wybrać _Position_ i wybrać krawędź, _Layout_ i ustawić domyślny układ tak, jak robi to _Appearance > Workspace Layout_, oraz _Visibility_, aby dok był zawsze włączony, pierwsza aplikacja go ukrywała albo był zawsze ukryty. `omarchy dock visibility always` ustawia to z terminala. Ikony stoją nago na pustym obszarze roboczym, a na szklanej półce, która rozmywa wszystko za nimi, gdy obszar roboczy ma już okno; _Background_ w tym samym menu zachowuje je zamiast tego zawsze jako _Glassy_ albo _Clear_, tak jak robią to _Appearance > Dock > Dock Background_ i `omarchy dock background glassy`. Położenie znajduje się również w _Appearance > Dock > Dock Position_, a `omarchy dock position left` ustawia je z terminala. Aplikacje, które trzymasz w doku, są wyblakłe, gdy nie są uruchomione. Aby wyłączyć dok, użyj _Appearance > Dock > Dock Visibility > Disable Dock_ albo `omarchy dock visibility off`.

Nowe obszary robocze oraz te, którym nie nadałeś własnego układu za pomocą `Super + L`, używają układu domyślnego. Zmiana układu domyślnego resetuje do niego każdy obszar roboczy bez okien, natomiast ten z oknami zachowuje układ, który ma. Okno zminimalizowane do doku nadal liczy się jako okno na obszarze roboczym, który opuściło. Wybierzesz go w _Appearance > Workspace Layout_: Tiling, Floating albo Scrolling. `omarchy hyprland workspace layout default scrolling` ustawia to z terminala.

### Grupowanie okien

Okna można grupować za pomocą `Super + G`. Gdy już jesteś w grupie, każde okno uruchomione przy aktywnej grupie będzie do niej należeć. Między tymi zgrupowanymi oknami możesz poruszać się za pomocą `Super + Ctrl + Arrow Left/Right` albo `Super + Alt + 1/2/3/4`, aby przejść bezpośrednio do zgrupowanych okien w kolejności.

Możesz przenieść okno poza grupę za pomocą `Super + Alt + G` albo rozebrać całą grupę, naciskając ponownie `Super + G`. Wreszcie możesz przenosić okna spoza grupy do niej za pomocą `Super + Alt + Arrows`.

### Wypinanie okien

Możesz wypiąć okno z jego przydziału do obszaru roboczego za pomocą `Super + O`. Przypnie je to jako pływające okno, które podąża za Tobą na każdy obszar roboczy, na który przejdziesz. Świetne dla odtwarzaczy wideo i tym podobnych.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Obszar roboczy scratchpad

Istnieje specjalny obszar roboczy scratchpad o pełnym rozmiarze, który nakłada się na obszar roboczy, na którym aktualnie się znajdujesz. Dostęp do tego, co się na nim znajduje, uzyskujesz za pomocą `Super + S`, a okna umieszczasz tam za pomocą `Super + Alt + S`.

Sprawdza się dobrze dla elementów sterujących albo terminala, z którymi chcesz szybko wejść w interakcję bez opuszczania bieżącego obszaru roboczego.

### Konsola Quake

Wreszcie jest konsola Quake o połowie wysokości, która opada na obszar roboczy, na którym aktualnie się znajdujesz. Przełączysz ją za pomocą `Super + the key above Tab` (grave w układach US), a okno umieścisz tam za pomocą `Super + Shift + the key above Tab`.

Przy pierwszym otwarciu uruchamia Twojego domyślnego agenta albo prosi Cię o wybranie jednego, jeśli jeszcze żadnego nie wybrałeś. Gdy konsola zawiera pojedyncze okno, opada jako wyśrodkowany panel, zamiast rozciągać się na cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, aby obie miały miejsce usiąść obok siebie.

Aby przenieść okno poza scratchpad albo konsolę, wyślij je bezpośrednio na inny obszar roboczy za pomocą czegoś w rodzaju `Super + Shift + 1`.

### Trzeba się do tego przyzwyczaić!

Przyzwyczajenie się do takiej nawigacji po pulpicie zajmuje trochę czasu, ale gdy już Ci się to uda, trudno będzie wrócić do tradycyjnego pulpitu obsługiwanego myszą!
