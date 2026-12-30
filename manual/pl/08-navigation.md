# Okna i obszary robocze

Omarchy to pulpit kafelkowy: okna układają się tak, aby wypełnić ekran, zamiast zachodzić na siebie, a Ty poruszasz się między nimi oraz między obszarami roboczymi (wirtualnymi pulpitami) z poziomu klawiatury. Wszystko w Omarchy odbywa się za pomocą klawiatury. _WSZYSTKO!_

Po pierwszym uruchomieniu systemu zobaczysz pusty obszar roboczy z górnym paskiem i dokiem. Możesz kliknąć aplikację w doku albo logo Omarchy na górnym pasku. Szybszy sposób to jednak naciśnięcie `Super + Space`, aby wyświetlić menu Omarchy, z którego zrobisz niemal wszystko.

![Pusty obszar roboczy z górnym paskiem u góry i dokiem z przypiętymi aplikacjami u dołu](images/navigation-dock.webp)

Ale menu Omarchy wcale nie jest przeznaczone do tego, aby przez większość czasu obsługiwać system głównie w ten sposób. Możesz działać jeszcze szybciej! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do osobnych skrótów klawiszowych. Terminal uruchomisz za pomocą `Super + Return`, a przeglądarkę za pomocą `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz magię kafelkowego układania okien Hyprland w akcji:

![Przeglądarka i terminal ułożone kafelkowo obok siebie](images/navigation-browser-terminal.webp)

Następnie możesz nacisnąć `Super + J`, aby ułożyć je jedno na drugim zamiast obok siebie:

![Przeglądarka ułożona na terminalu](images/navigation-stacked.webp)

Naciśnij ponownie `Super + J`, aby przywrócić je do pozycji obok siebie. Następnie, będąc w przeglądarce, spróbuj nacisnąć `Super + Shift + Arrow Right`, aby zamienić okna miejscami.

Teraz spróbuj nacisnąć `Super + Shift + T`, aby uruchomić Activity Monitor. Pojawi się on jako okno pływające, z paskiem tytułu, za który możesz je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania, układania kafelkowego i zamykania. Każde pływające okno otrzymuje taki pasek, gdziekolwiek się znajduje. Możesz ułożyć je kafelkowo za pomocą jego przycisku układania kafelkowego lub `Super + T` (i nacisnąć to ponownie, aby znów stało się pływające, ponieważ okno ułożone kafelkowo nie ma paska tytułu). Teraz naciśnij `Super + Shift + F`, aby otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

![Cztery okna ułożone kafelkowo: przeglądarka, terminal, monitor aktywności i menedżer plików](images/navigation-fourway-tiling.webp)

### Poruszanie się

To są skróty klawiszowe, których będziesz używać przez cały dzień. Pełna lista znajduje się w sekcji [skróty klawiszowe](10-hotkeys.md), a `Super + K` pokazuje ją na ekranie.

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + Arrow` | Przenosi fokus na okno w tym kierunku. Kursor przesuwa się na jego środek, a przy krawędzi ekranu fokus przechodzi dalej na monitor po tej stronie |
| `Super + Shift + Arrow` | Zamienia okno z oknem w tym kierunku |
| `Super + 2` | Przechodzi do drugiego obszaru roboczego |
| `Super + Shift + 2` | Przenosi aktywne okno do drugiego obszaru roboczego (`Super + Shift + 1` przenosi je z powrotem) |
| `Super + Shift + Alt + 2` | Przenosi aktywne okno do drugiego obszaru roboczego bez przełączania się do niego |
| `Super + W` lub `Super + Q` | Zamyka okno |
| `Ctrl + Alt + Delete` | Zamyka wszystkie okna |
| `Super + F` | Pełny ekran |
| `Super + Alt + F` | Pełna szerokość, z zachowaniem górnego paska |
| `Super + Ctrl + F` | Pełny ekran w obrębie okna (dobre dla YouTube!) |

Jeśli przytrzymasz `Super` i klikniesz okno myszą, będziesz mógł zmienić jego położenie. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

### Więcej niż jeden monitor

Przy więcej niż jednym monitorze każdy monitor ma własne obszary robocze od 1 do 10, a górny pasek każdego monitora pokazuje jego własne obszary robocze oraz ten, który aktualnie wyświetla.

- `Super + 2` przechodzi do drugiego obszaru roboczego monitora, na którym się znajdujesz.
- `Super + Tab` przełącza kolejno obszary robocze monitora, na którym się znajdujesz.
- `Super + Shift + Ctrl + Arrows` przenosi okno, na którym się znajdujesz, na monitor w tym kierunku, na obszar roboczy, który on wyświetla.
- `Super + Shift + Alt + Arrows` przenosi obszar roboczy, na którym się znajdujesz, na monitor w tym kierunku, gdzie przyjmuje ten sam numer, jeśli jest wolny.

Monitor zachowuje swoje obszary robocze, gdy go odłączysz: dołączają one do obszarów innego ekranu, ponumerowane po tych, które on już ma, i wracają pod swoje stare numery, gdy monitor powróci.

### Układ dwindle a układ przewijany

Domyślny układ Omarchy nazywa się dwindle. Sprawia on, że wszystkie okna otwarte na jednym obszarze roboczym są przez cały czas widoczne, nawet jeśli musi je w tym celu pomniejszyć.

![Układ dwindle z trzema oknami współdzielącymi jeden obszar roboczy](images/navigation-dwindle-layout.webp)

Możesz jednak także zamienić obszar roboczy w układ przewijany, w którym okna są ustawione obok siebie, poza widoczną krawędzią ekranu. Możesz też ustawić go jako pływający, w którym okna swobodnie na siebie zachodzą, a Ty umieszczasz je samodzielnie.

![Układ przewijany z dwoma oknami o pełnej wysokości i informacją, że układ obszaru roboczego jest ustawiony na przewijany](images/navigation-scrolling-layout.webp)

Naciśnięcie `Super + L` zamienia pojedynczy obszar roboczy w pływający, ponowne naciśnięcie zamienia go w przewijany, a trzecie naciśnięcie przywraca go do dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę.

Górny pasek oznacza obszar roboczy, na którym się znajdujesz, jego układem: kwadratem dla dwindle, trójkątem dla pływającego i kołem dla przewijanego. Kliknięcie tego oznaczenia również przełącza układ, podobnie jak klawisz ekranu na laptopach, które taki klawisz mają.

Wybór dotyczy każdego obszaru roboczego osobno i jest trwały. Możesz więc trzymać obszar roboczy 1 w układzie dwindle do przeglądania, a obszar roboczy 2 w układzie przewijanym do kodu, i wrócą one w tej postaci po ponownym uruchomieniu.

Okno, które i tak jest pływające (takie, które wyciągnąłeś za pomocą `Super + T`, albo aplikacja, która zawsze otwiera się jako pływająca), pozostaje pływające, gdy obszar roboczy wraca do układania kafelkowego.

### Domyślny układ

Nowe obszary robocze oraz te, którym nie nadałeś własnego układu za pomocą `Super + L`, używają układu domyślnego. Wybierzesz go w sekcji _Wygląd > Układ obszaru roboczego_: Kafelkowy, Pływający lub Przewijany. `omarchy hyprland workspace layout default scrolling` ustawia go z terminala.

Zmiana układu domyślnego resetuje do niego każdy obszar roboczy bez okien, natomiast obszar z oknami zachowuje układ, który ma. Okno zminimalizowane do doku nadal liczy się jako okno na obszarze roboczym, który opuściło.

### Pływające obszary robocze

Pływający obszar roboczy działa jak tradycyjny pulpit: okna zachodzą na siebie, a Ty samodzielnie je przesuwasz i zmieniasz ich rozmiar. Każde okno otrzymuje pasek tytułu w kolorach Twojego motywu, z przyciskami do minimalizowania, maksymalizowania, układania kafelkowego i zamykania.

![Pływający obszar roboczy z zachodzącymi na siebie oknami, każde z paskiem tytułu i przyciskami do minimalizowania, maksymalizowania, układania kafelkowego i zamykania](images/navigation-floating-workspace.webp)

- Kliknij okno, aby wysunąć je na pierwszy plan.
- Zmieniaj jego rozmiar od dowolnej krawędzi lub rogu.
- Kliknij dwukrotnie pasek tytułu, aby zmaksymalizować okno, zachowując widoczność górnego paska, i ponownie, aby przywrócić jego dawny rozmiar.
- `Super + M` również minimalizuje aktywne okno. Zminimalizowane okno czeka w doku; kliknij jego aplikację, aby je przywrócić.

Chrome i inne przeglądarki oparte na Chromium otrzymują ten sam pasek tytułu, ponieważ Omarchy ustawia je tak, aby używały systemowego paska tytułu. Przeglądarka, którą przełączyłeś z powrotem na własną ramkę, pomija ten pasek tytułu i zamiast niego używa własnego nagłówka; `Super + Alt + F` ją maksymalizuje, a `Super + M` ją minimalizuje.

### Dok

Każdy obszar roboczy ma dok z przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz przyciskiem aplikacji, który otwiera siatkę wszystkich aplikacji. `Super + Alt + Space` oraz _Aplikacje_ w menu Omarchy również otwierają tę siatkę. Dok pozostaje widoczny, gdy obszar roboczy jest pusty, a gdy obszar roboczy ma już okno, dok ukrywa się do czasu, aż wskaźnik dotrze do jego krawędzi. Okno pełnoekranowe ukrywa go całkowicie.

![Dok wyświetlony nad dwoma oknami ułożonymi kafelkowo, menedżerem plików i Neovim](images/navigation-dock-windows.webp)

![Siatka aplikacji z polem wyszukiwania i ikoną dla każdej zainstalowanej aplikacji](images/navigation-apps-grid.webp)

| Zrób to | Aby |
| --- | --- |
| Kliknij aplikację | Otworzyć ją lub wysunąć jej okno na pierwszy plan. Kliknij ponownie, aby przełączać kolejno jej okna |
| Kliknij aplikację środkowym przyciskiem | Otworzyć nowe okno |
| Kliknij aplikację prawym przyciskiem | Zachować ją w doku, usunąć ją z niego lub zakończyć jej działanie |
| Przeciągnij ikonę wzdłuż doku | Przesunąć ją. Przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe zachowuje ją w tym miejscu |
| Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu | Przenieść dok w to miejsce |
| Kliknij przycisk aplikacji prawym przyciskiem | Ustawić _Pozycję_, _Układ_, _Widoczność_ i _Tło_ |
| Kliknij prawym przyciskiem aplikację na siatce lub naciśnij `Delete` | Odinstalować ją |

Kilka aplikacji reaguje na kliknięcie inaczej. Files przywraca jedynie okno z obszaru roboczego, na którym się znajdujesz, a w przeciwnym razie otwiera nowe. Terminal i Agent zawsze uruchamiają kolejne okno, choć zminimalizowane okno wraca jako pierwsze. Aplikacje, które trzymasz w doku, są przygaszone, gdy nie są uruchomione.

Menu przycisku aplikacji, _Wygląd_ w menu Omarchy oraz polecenia w terminalu zmieniają te same ustawienia:

| Ustawienie | Co robi | W menu Omarchy | Z terminala |
| --- | --- | --- | --- |
| _Pozycja_ | Wybiera krawędź ekranu, przy której znajduje się dok | _Wygląd > Dok > Pozycja_ | `omarchy dock position left` |
| _Układ_ | Ustawia [domyślny układ](#the-default-layout) | _Wygląd > Układ obszaru roboczego_ | `omarchy hyprland workspace layout default scrolling` |
| _Widoczność_ | Pozostawia dok zawsze włączony, sprawia, że pierwsza aplikacja go ukrywa, lub utrzymuje go zawsze ukrytym | _Wygląd > Dok > Widoczność_ | `omarchy dock visibility always` |
| _Tło_ | Zawsze utrzymuje ikony jako _Glasssy_ lub _Clear_ | _Wygląd > Dok > Tło_ | `omarchy dock background glassy` |

Jeśli nie ustawisz tła, ikony stoją nagie na pustym obszarze roboczym, a na szklistej półce, która rozmywa to, co znajduje się za nimi, gdy obszar roboczy ma już okno.

Aby wyłączyć dok, użyj _Wygląd > Dok > Widoczność > Wyłącz_ lub `omarchy dock visibility off`. Pojawia się on wtedy tylko, gdy okno jest zminimalizowane, abyś mógł to okno przywrócić, chyba że pasek ma [listę okien lub pasek menu](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikony pulpitu

Pulpit w stanie wyjściowym jest pusty. _Wygląd > Ikony pulpitu_ umieszcza po jego lewej lub prawej stronie ikony dla Twojego komputera, folderu domowego, dokumentów, dysku, sieci, przeglądarki, terminala, ustawień i kosza. Kliknij jedną z nich dwukrotnie, aby ją otworzyć.

Aby mieć tylko niektóre z nich, wymień w kolejności te, których potrzebujesz:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Grupowanie okien

Grupa to kilka okien współdzielących jeden kafelek, niczym karty. Okna grupujesz za pomocą `Super + G`. Gdy jesteś już w grupie, każde okno uruchomione przy aktywnej grupie będzie do niej należeć. Między tymi pogrupowanymi oknami możesz poruszać się za pomocą `Super + Ctrl + Arrow Left/Right` lub `Super + Alt + 1/2/3/4`, aby przejść bezpośrednio do pogrupowanych okien w kolejności.

Możesz przenieść okno poza grupowanie za pomocą `Super + Alt + G` albo rozebrać całą grupę, naciskając ponownie `Super + G`. Wreszcie możesz przenosić okna spoza grupy do niej za pomocą `Super + Alt + Arrows`.

### Wypinanie okien

Możesz wypiąć okno z przydziału jego obszaru roboczego za pomocą `Super + O`. Przypnie je to jako okno pływające, które podąża za Tobą, na którykolwiek obszar roboczy przejdziesz. Świetne dla odtwarzaczy wideo i tym podobnych.

![Monitor aktywności wypięty i unoszący się nad dwoma oknami ułożonymi kafelkowo](images/navigation-popped-window.webp)

### Obszar roboczy scratchpad

Istnieje specjalny pełnowymiarowy obszar roboczy scratchpad, który nakłada się na obszar roboczy, na którym aktualnie się znajdujesz. Dostęp do tego, co się na nim znajduje, uzyskujesz za pomocą `Super + S`, a okna umieszczasz tam za pomocą `Super + Alt + S`.

Sprawdza się on dobrze dla kontrolek lub terminala, z którym chcesz szybko wejść w interakcję, bez opuszczania bieżącego obszaru roboczego.

### Konsola Quake

Na koniec jest jeszcze konsola Quake o połowie wysokości, która opada na obszar roboczy, na którym aktualnie się znajdujesz. Przełączysz ją za pomocą `Super + the key above Tab` (grave w układach US), a okno umieścisz tam za pomocą `Super + Shift + the key above Tab`.

Przy pierwszym otwarciu uruchamia ona terminal. Jeśli wolisz mieć tam swojego domyślnego [agenta](32-ai.md), wybierz go w sekcji _Konfiguracja > Klawiatura > Qconsole_. Maszyny zainstalowane, zanim to ustawienie powstało, pozostają przy agencie, dopóki tego nie zmienisz.

Gdy konsola zawiera pojedyncze okno, opada jako panel wyśrodkowany, zamiast rozciągać się przez cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, aby obie miały miejsce, by usiąść obok siebie.

Aby przenieść okno poza scratchpad lub konsolę, wyślij je bezpośrednio na inny obszar roboczy za pomocą czegoś w rodzaju `Super + Shift + 1`.

### Trzeba się trochę przyzwyczaić!

Potrzeba trochę czasu, aby przyzwyczaić się do poruszania się po pulpicie w ten sposób, ale gdy już to zrobisz, trudno będzie wrócić do tradycyjnego pulpitu obsługiwanego myszą!
