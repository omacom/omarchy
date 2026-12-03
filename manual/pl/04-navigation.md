# Nawigacja

Wszystko w Omarchy odbywa się za pomocą klawiatury — _WSZYSTKO!_ Gdy system uruchamia się po raz pierwszy, dosłownie nic nie zrobisz samą myszą. Możesz jednak nacisnąć `Super + Space`, aby odsłonić Menu Omarchy, a stąd zrobisz niemal wszystko.

Ale Menu Omarchy nie ma być nawet głównym sposobem obsługi systemu przez większość czasu. Możemy działać szybciej! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do pojedynczych skrótów klawiszowych. Terminal uruchamiasz za pomocą `Super + Return`, a przeglądarkę za pomocą `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz w działaniu magię kafelkowania Hyprland:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Następnie możesz nacisnąć `Super + J`, aby ułożyć je jedno na drugim zamiast obok siebie:

 ![navigation-stacked](images/navigation-stacked.webp)

Naciśnij `Super + J` ponownie, aby przywrócić je do pozycji obok siebie. Następnie, będąc w przeglądarce, spróbuj `Super + Shift + Arrow Right`, aby zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, aby uruchomić monitor aktywności. Pojawi się jako okno pływające z paskiem tytułu, za który możesz je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. Każde okno pływające dostaje taki pasek, gdziekolwiek się znajduje. Możesz je ułożyć w kafelki za pomocą jego przycisku kafelkowania lub `Super + T` (i nacisnąć to ponownie, aby znów było pływające, ponieważ okno ułożone w kafelki nie ma paska tytułu). Teraz naciśnij `Super + Shift + F`, aby otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Między oknami, które chcesz aktywować, poruszasz się za pomocą `Super + Arrow`. Spowoduje to przełączenie aktywnego okna i przesunięcie kursora na środek nowej aplikacji. Na krawędzi ekranu przejście trwa dalej na monitor po tej stronie.

Jeśli naciśniesz `Super + Shift + 2`, przeniesiesz bieżącą aktywną aplikację na drugi obszar roboczy. `Super + Shift + 1` przenosi ją z powrotem. (A `Super + Shift + Alt + 2` przeniesie bieżącą aktywną aplikację na drugi obszar roboczy bez przełączania się na niego).

Przy więcej niż jednym monitorze każdy monitor ma własne obszary robocze od 1 do 10. `Super + 2` przechodzi do drugiego obszaru roboczego monitora, na którym jesteś, a górny pasek każdego monitora pokazuje jego własne obszary robocze oraz ten, który aktualnie wyświetla. `Super + Tab` przechodzi cyklicznie przez obszary robocze monitora, na którym jesteś. `Super + Shift + Ctrl + Arrows` przenosi okno, na którym jesteś, na monitor w tym kierunku, na wyświetlany przez niego obszar roboczy, a `Super + Shift + Alt + Arrows` przenosi obszar roboczy, na którym jesteś, na monitor w tym kierunku, gdzie otrzymuje ten sam numer, jeśli jest wolny. Monitor zachowuje swoje obszary robocze po odłączeniu: dołączają one do obszarów innego ekranu, ponumerowane po tych, które już ma, i wracają pod swoje stare numery, gdy monitor powróci.

Jeśli przytrzymasz `Super` i klikniesz myszą okno, będziesz mógł zmienić jego położenie. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

Okno zamykasz za pomocą `Super + W` lub `Super + Q` (a wszystkie okna zamykasz za pomocą `Ctrl + Alt + Delete`).

Możesz też przejść na pełny ekran za pomocą `Super + F`, a nawet tylko na pełną szerokość (zachowując górny pasek) za pomocą `Super + Alt + F` albo na pełny ekran wewnątrz okna za pomocą `Super + Ctrl + F` (świetne do YouTube!).

### Układ dwindle a układ przewijany

Domyślny układ Omarchy nazywa się dwindle. Utrzymuje wszystkie okna otwarte na jednym obszarze roboczym cały czas widoczne, nawet jeśli musi je zmniejszyć.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Możesz jednak zmienić obszar roboczy w układ przewijany, w którym okna są ustawione obok siebie, poza widoczną krawędź ekranu. Albo możesz ustawić go jako pływający, w którym okna swobodnie na siebie nachodzą, a Ty umieszczasz je samodzielnie.

Naciśnięcie `Super + L` zmienia pojedynczy obszar roboczy na pływający, ponowne naciśnięcie zmienia go na przewijany, a trzecie naciśnięcie przywraca go do dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę. Okno, które i tak jest pływające — takie, które wypiąłeś za pomocą `Super + T`, albo aplikacja, która zawsze otwiera się jako pływająca — pozostaje pływające, gdy obszar roboczy wraca do kafelkowania. Górny pasek oznacza obszar roboczy, na którym jesteś, jego układem: kwadrat dla dwindle, trójkąt dla pływającego i koło dla przewijanego. Kliknięcie tego oznaczenia również przechodzi cyklicznie przez układy, podobnie jak klawisz wyświetlania na laptopach, które taki mają.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Wybór dotyczy każdego obszaru roboczego z osobna i zostaje zapamiętany. Możesz więc trzymać obszar roboczy 1 na dwindle do przeglądania, a obszar roboczy 2 na przewijanym do kodu, i wrócą w ten sposób po ponownym uruchomieniu.

Jeśli chcesz używać układu przewijanego jako domyślnego, możesz ustawić to w `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Pływające obszary robocze

Pływający obszar roboczy działa jak tradycyjny pulpit: okna nachodzą na siebie, a Ty samodzielnie je przesuwasz i zmieniasz ich rozmiar. Każde okno dostaje pasek tytułu w kolorach Twojego motywu, z przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. `Super + M` również minimalizuje aktywne okno. Zminimalizowane okno czeka w doku; kliknij jego aplikację, aby je przywrócić. Kliknij okno, aby wysunąć je na pierwszy plan. Zmieniaj jego rozmiar z dowolnej krawędzi lub rogu. Kliknij dwukrotnie pasek tytułu, aby zmaksymalizować okno przy zachowaniu widocznego górnego paska, i ponownie, aby przywrócić jego dawny rozmiar. Chrome i inne przeglądarki oparte na Chromium, Disks oraz Document Viewer pomijają pasek tytułu i zamiast tego używają własnego nagłówka; `Super + Alt + F` je maksymalizuje, a `Super + M` je minimalizuje.

Każdy obszar roboczy ma dok z Twoimi przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz siatką wszystkich aplikacji za przyciskiem aplikacji, który otwierają również `Super + Alt + Space` oraz _Apps_ w Menu Omarchy. Kliknij aplikację na siatce prawym przyciskiem myszy lub naciśnij `Delete`, aby ją odinstalować. Kliknij aplikację, aby ją otworzyć albo wysunąć jej okno na pierwszy plan; kliknij ponownie, aby przechodzić cyklicznie przez jej okna. Files przywraca tylko okno z obszaru roboczego, na którym jesteś, a w przeciwnym razie otwiera nowe, natomiast Terminal i Agent zawsze uruchamiają kolejne, choć zminimalizowane okno wraca najpierw. Kliknięcie środkowym przyciskiem otwiera nowe okno. Przeciągnij ikonę wzdłuż doku, aby ją przenieść; przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe pozostawia ją tam. Kliknij prawym przyciskiem, aby pozostawić aplikację w doku, usunąć ją z niego albo ją zakończyć. Dok pozostaje widoczny, gdy obszar roboczy jest pusty, a gdy obszar roboczy ma okno, ukrywa się, dopóki wskaźnik nie dotrze do jego krawędzi. Okno pełnoekranowe ukrywa go całkowicie. Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu, aby przenieść tam dok. Kliknij go prawym przyciskiem, aby wybrać _Position_ — wybór krawędzi, _Layout_ — ustawienie domyślnego układu tak, jak robi to _Appearance > Workspace Layout_, oraz _Visibility_ — pozostawienie doku zawsze włączonego, ukrycie go przez pierwszą aplikację albo pozostawienie go zawsze ukrytego. `omarchy dock visibility always` ustawia to z terminala. Ikony stoją odsłonięte na pustym obszarze roboczym, a na szklistej półce, która rozmywa to, co jest za nimi, gdy obszar roboczy ma okno; _Background_ w tym samym menu pozostawia je zamiast tego zawsze _Glassy_ albo _Clear_, tak jak robią to _Appearance > Dock > Dock Background_ oraz `omarchy dock background glassy`. Pozycja znajduje się również w _Appearance > Dock > Dock Position_, a `omarchy dock position left` ustawia ją z terminala. Aplikacje, które trzymasz w doku, są wygaszone, gdy nie są uruchomione. Aby wyłączyć dok, użyj _Appearance > Dock > Dock Visibility > Disable Dock_ albo `omarchy dock visibility off`.

Nowe obszary robocze oraz wszystkie, którym nie nadałeś własnego układu za pomocą `Super + L`, używają układu domyślnego. Zmiana domyślnego układu resetuje do niego każdy obszar roboczy bez okien, natomiast ten z oknami zachowuje układ, który ma. Okno zminimalizowane do doku nadal liczy się jako okno na obszarze roboczym, który opuściło. Wybierz go w _Appearance > Workspace Layout_: Tiling, Floating albo Scrolling. `omarchy hyprland workspace layout default scrolling` ustawia to z terminala.

### Grupowanie okien

Okna można grupować za pomocą `Super + G`. Gdy jesteś w grupie, każde okno uruchomione przy aktywnej grupie będzie do niej należeć. Między tymi zgrupowanymi oknami możesz poruszać się za pomocą `Super + Ctrl + Arrow Left/Right` lub `Super + Alt + 1/2/3/4`, aby przejść bezpośrednio do zgrupowanych okien w kolejności.

Możesz przenieść okno poza grupę za pomocą `Super + Alt + G` albo rozebrać całą grupę, naciskając ponownie `Super + G`. Na koniec możesz przenieść okna spoza grupy do niej za pomocą `Super + Alt + Arrows`.

### Odpinanie okien

Możesz odpiąć okno od jego przydziału do obszaru roboczego za pomocą `Super + O`. Spowoduje to przypięcie go jako okna pływającego, które podąża za Tobą na każdy obszar roboczy, na który przejdziesz. Świetne dla odtwarzaczy wideo i podobnych.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Obszar roboczy scratchpad

Istnieje specjalny obszar roboczy scratchpad o pełnym rozmiarze, który nakłada się na obszar roboczy, na którym aktualnie jesteś. Dostęp do tego, co się na nim znajduje, uzyskujesz za pomocą `Super + S`, a okna umieszczasz tam za pomocą `Super + Alt + S`.

Sprawdza się dobrze dla elementów sterujących albo terminala, z którym chcesz szybko wejść w interakcję bez opuszczania bieżącego obszaru roboczego.

### Konsola Quake

Na koniec istnieje konsola Quake o połowie wysokości, która opada na obszar roboczy, na którym aktualnie jesteś. Przełączasz ją za pomocą `Super + the key above Tab` (gravis w układach US), a okno umieszczasz tam za pomocą `Super + Shift + the key above Tab`.

Gdy otwiera się po raz pierwszy, uruchamia Twojego domyślnego agenta albo prosi o wybranie jednego, jeśli jeszcze go nie wybrałeś. Gdy konsola zawiera jedno okno, opada jako wyśrodkowany panel, zamiast rozciągać się na cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, aby obie miały miejsce obok siebie.

Aby przenieść okno ze scratchpada albo konsoli, wyślij je bezpośrednio na inny obszar roboczy za pomocą czegoś w rodzaju `Super + Shift + 1`.

### Trzeba się do tego przyzwyczaić!

Przyzwyczajenie się do poruszania się po pulpicie w ten sposób zajmuje trochę czasu, ale gdy już to zrobisz, trudno będzie wrócić do tradycyjnego pulpitu obsługiwanego myszą!
