# Nawigacja

Wszystko w Omarchy dzieje się za pomocą klawiatury — _WSZYSTKO!_ Gdy system uruchamia się po raz pierwszy, dosłownie nic nie zrobisz samą myszą. Możesz jednak nacisnąć `Super + Space`, aby otworzyć Menu Omarchy, a stąd zrobisz niemal wszystko.

Ale menu Omarchy przez większość czasu nie ma być nawet głównym sposobem obsługi systemu. Możemy działać szybciej! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do poszczególnych skrótów klawiszowych. Terminal uruchamiasz za pomocą `Super + Return`, a przeglądarkę za pomocą `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz magię kafelkowania Hyprland w akcji:

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Następnie możesz nacisnąć `Super + J`, aby ułożyć je jedno na drugim zamiast obok siebie:

 ![navigation-stacked](images/navigation-stacked.webp)

Naciśnij `Super + J` ponownie, aby wróciły obok siebie. Następnie, będąc w przeglądarce, spróbuj `Super + Shift + Arrow Right`, aby zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, aby uruchomić monitor aktywności. Pojawi się jako okno pływające, z paskiem tytułu, za który możesz je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. Każde okno pływające dostaje taki pasek, gdziekolwiek się znajduje. Możesz je skafelkować przyciskiem kafelkowania lub za pomocą `Super + T` (i nacisnąć to ponownie, aby znów było pływające, ponieważ okno w układzie kafelkowym nie ma paska tytułu). Teraz naciśnij `Super + Shift + F`, aby otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Między oknami, które chcesz uaktywnić, poruszasz się za pomocą `Super + Arrow`. Spowoduje to zmianę aktywnego okna i przeniesienie kursora na środek nowej aplikacji. Na krawędzi ekranu przejdziesz dalej, na monitor po tej stronie.

Jeśli naciśniesz `Super + Shift + 2`, przeniesiesz bieżącą aktywną aplikację na drugi obszar roboczy. `Super + Shift + 1` przeniesie ją z powrotem. (A `Super + Shift + Alt + 2` przeniesie bieżącą aktywną aplikację na drugi obszar roboczy bez przełączania się na niego).

Przy więcej niż jednym monitorze każdy monitor ma własne obszary robocze od 1 do 10. `Super + 2` przechodzi na drugi obszar roboczy monitora, na którym jesteś, a górny pasek każdego monitora pokazuje jego własne obszary robocze i ten, który aktualnie wyświetla. `Super + Tab` przechodzi cyklicznie przez obszary robocze monitora, na którym jesteś. `Super + Shift + Ctrl + Arrows` przenosi okno, na którym jesteś, na monitor w tym kierunku, na obszar roboczy, który on wyświetla, a `Super + Shift + Alt + Arrows` przenosi obszar roboczy, na którym jesteś, na monitor w tym kierunku, gdzie przyjmuje ten sam numer, jeśli jest wolny. Monitor zachowuje swoje obszary robocze po odłączeniu: dołączają one do obszarów innego ekranu, ponumerowane po tych, które on już ma, i wracają pod swoje stare numery, gdy monitor powraca.

Jeśli przytrzymasz `Super` i klikniesz myszą okno, będziesz mógł zmienić jego położenie. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

Okno zamykasz za pomocą `Super + W` lub `Super + Q` (a wszystkie okna za pomocą `Ctrl + Alt + Delete`).

Możesz też przejść na pełny ekran za pomocą `Super + F`, a nawet tylko na pełną szerokość (z zachowaniem górnego paska) za pomocą `Super + Alt + F`, albo na pełny ekran wewnątrz okna za pomocą `Super + Ctrl + F` (świetne do YouTube!).

### Układ dwindle kontra scrolling

Domyślny układ Omarchy nazywa się dwindle. Utrzymuje wszystkie okna otwarte na jednym obszarze roboczym cały czas widoczne, nawet jeśli musi je w tym celu pomniejszyć.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Możesz jednak zmienić obszar roboczy w układ scrolling, w którym okna są ustawione obok siebie, poza widoczną krawędź ekranu. Możesz też ustawić go jako pływający, w którym okna swobodnie się nakładają, a Ty sam je rozmieszczasz.

Naciśnięcie `Super + L` zmienia pojedynczy obszar roboczy na pływający, ponowne naciśnięcie zmienia go na scrolling, a trzecie przywraca dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę. Okno, które i tak jest pływające — wyciągnięte za pomocą `Super + T` albo aplikacja, która zawsze otwiera się jako pływająca — pozostaje pływające, gdy obszar roboczy wraca do kafelkowania. Górny pasek oznacza obszar roboczy, na którym jesteś, jego układem: kwadratem dla dwindle, trójkątem dla pływającego i kołem dla scrolling. Kliknięcie tego oznaczenia również przełącza układ cyklicznie, podobnie jak klawisz ekranu w laptopach, które taki mają.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Wybór dotyczy każdego obszaru roboczego z osobna i zostaje zapamiętany. Możesz więc trzymać obszar roboczy 1 na dwindle do przeglądania, a obszar roboczy 2 na scrolling do kodu, i po ponownym uruchomieniu wrócą w takiej właśnie postaci.

Jeśli chcesz używać układu scrolling jako domyślnego, możesz ustawić to w `~/.config/hypr/looknfeel.lua`:

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Pływające obszary robocze

Pływający obszar roboczy działa jak tradycyjny pulpit: okna się nakładają, a Ty sam je przesuwasz i zmieniasz ich rozmiar. Każde okno dostaje pasek tytułu w kolorach Twojego motywu, z przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. `Super + M` również minimalizuje aktywne okno. Zminimalizowane okno czeka w doku; kliknij jego aplikację, aby je przywrócić. Kliknij okno, aby wysunąć je na wierzch. Zmieniaj jego rozmiar z dowolnej krawędzi lub rogu. Kliknij dwukrotnie pasek tytułu, aby zmaksymalizować okno przy zachowaniu widocznego górnego paska, i ponownie, aby przywrócić jego poprzedni rozmiar. Chrome i inne przeglądarki oparte na Chromium, Disks i Document Viewer pomijają pasek tytułu i zamiast niego używają własnego nagłówka; `Super + Alt + F` je maksymalizuje, a `Super + M` je minimalizuje.

Każdy obszar roboczy ma dok, z Twoimi przypiętymi aplikacjami, wszystkimi uruchomionymi aplikacjami oraz siatką wszystkich aplikacji za przyciskiem aplikacji, którą otwierają również `Super + Alt + Space` oraz _Aplikacje_ w menu Omarchy. Kliknij aplikację na siatce prawym przyciskiem myszy lub naciśnij `Delete`, aby ją odinstalować. Kliknij aplikację, aby ją otworzyć lub wysunąć jej okno na wierzch; kliknij ponownie, aby przechodzić cyklicznie przez jej okna. Files przywraca okno tylko z obszaru roboczego, na którym jesteś, a w przeciwnym razie otwiera nowe, natomiast Terminal i Agent zawsze uruchamiają kolejne, choć zminimalizowane okno wraca najpierw. Kliknięcie środkowym przyciskiem otwiera nowe okno. Przeciągnij ikonę wzdłuż doku, aby ją przenieść; przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe zostawi ją tam. Kliknij prawym przyciskiem, aby zostawić aplikację w doku, usunąć ją stamtąd lub ją zamknąć. Dok pozostaje wysunięty, gdy obszar roboczy jest pusty, a gdy tylko pojawi się na nim okno, chowa się, dopóki wskaźnik nie dotrze do jego krawędzi. Okno pełnoekranowe ukrywa go całkowicie. Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu, aby przenieść tam dok. Kliknij go prawym przyciskiem, aby wybrać _Pozycję_ i wskazać krawędź, _Układ_, aby ustawić domyślny układ tak, jak robi to _Wygląd > Układ obszaru roboczego_, oraz _Widoczność_, aby dok był zawsze włączony, pierwsza aplikacja go ukrywała albo był zawsze ukryty. `omarchy dock visibility always` ustawia to z terminala. Pozycja znajduje się również w _Wygląd > Dok > Pozycja doku_, a `omarchy dock position left` ustawia ją z terminala. Aplikacje trzymane w doku są przygaszone, gdy nie są uruchomione. Aby ograniczyć dok do pływających obszarów roboczych, użyj _Wygląd > Dok > Dok tylko na pływających_ lub `omarchy dock tiling off`.

Nowe obszary robocze oraz te, którym nie nadałeś własnego układu za pomocą `Super + L`, używają układu domyślnego. Zmiana układu domyślnego resetuje do niego każdy obszar roboczy bez okien, natomiast obszar z oknami zachowuje układ, który ma. Okno zminimalizowane do doku nadal liczy się jako okno na obszarze roboczym, który opuściło. Wybierz go w _Wygląd > Układ obszaru roboczego_: Kafelkowy, Pływający lub Przewijany. `omarchy hyprland workspace layout default scrolling` ustawia to z terminala.

### Grupowanie okien

Okna można grupować za pomocą `Super + G`. Gdy jesteś w grupie, każde okno uruchomione, gdy jest ona aktywna, będzie należeć do tej grupy. Między zgrupowanymi oknami możesz poruszać się za pomocą `Super + Ctrl + Arrow Left/Right` lub `Super + Alt + 1/2/3/4`, aby przechodzić bezpośrednio do zgrupowanych okien w kolejności.

Okno możesz wynieść z grupy za pomocą `Super + Alt + G` albo rozebrać całą grupę, naciskając ponownie `Super + G`. Na koniec, okna spoza grupy możesz przenieść do niej za pomocą `Super + Alt + Arrows`.

### Wypinanie okien

Okno możesz wypiąć z przypisania do obszaru roboczego za pomocą `Super + O`. Spowoduje to przypięcie go jako okna pływającego, które podąża za Tobą na każdy obszar roboczy, na który przejdziesz. Świetne do odtwarzaczy wideo i tym podobnych.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Obszar roboczy scratchpad

Istnieje specjalny, pełnowymiarowy obszar roboczy scratchpad, który nakłada się na obszar roboczy, na którym aktualnie jesteś. Dostęp do tego, co się na nim znajduje, uzyskujesz za pomocą `Super + S`, a okna umieszczasz tam za pomocą `Super + Alt + S`.

Dobrze sprawdza się do elementów sterujących lub terminala, z którym chcesz szybko wejść w interakcję bez opuszczania bieżącego obszaru roboczego.

### Konsola Quake

Na koniec jest konsola Quake o połowie wysokości, która opada na obszar roboczy, na którym aktualnie jesteś. Przełączasz ją za pomocą `Super + the key above Tab` (grave w układach US), a okno umieszczasz tam za pomocą `Super + Shift + the key above Tab`.

Przy pierwszym otwarciu uruchamia Twojego domyślnego agenta albo prosi o wybranie jednego, jeśli jeszcze żadnego nie wybrałeś. Gdy konsola zawiera jedno okno, opada jako wyśrodkowany panel, zamiast rozciągać się na cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, aby obie miały miejsce obok siebie.

Aby przenieść okno ze scratchpada lub konsoli, wyślij je bezpośrednio na inny obszar roboczy za pomocą czegoś takiego jak `Super + Shift + 1`.

### Trzeba się do tego przyzwyczaić!

Trochę trwa przyzwyczajenie się do poruszania się po pulpicie w ten sposób, ale gdy już to opanujesz, trudno będzie wrócić do tradycyjnego pulpitu obsługiwanego myszą!
