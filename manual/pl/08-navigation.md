# Okna i przestrzenie robocze

Omarchy to kafelkowy pulpit: okna układają się tak, by wypełnić ekran, zamiast nachodzić na siebie, a między nimi i między przestrzeniami roboczymi (wirtualnymi pulpitami) przechodzisz z klawiatury. Wszystko w Omarchy dzieje się z klawiatury. _WSZYSTKO!_

Najszybciej nauczysz się tego, pozwalając Omi Ci to pokazać: wybierz _Nauka > Zwiedzanie z Omi_ w menu Omarchy albo kliknij powiadomienie, które dostajesz po nowej instalacji. Otworzy kilka aplikacji, poprzestawia je, a potem pozwoli Ci samodzielnie wypróbować skróty klawiszowe. Zajmuje to parę minut, włączy dźwięk, jeśli jest wyciszony, i kończy się przez `Super + D`.

Po pierwszym uruchomieniu systemu dostajesz pustą przestrzeń roboczą z górnym paskiem i dockiem, i możesz kliknąć aplikację w docku albo logo Omarchy na górnym pasku. Ale najszybszy sposób to wcisnąć `Super + Space`, by pokazać menu Omarchy, a stamtąd możesz zrobić niemal wszystko.

![Pusta przestrzeń robocza z górnym paskiem u góry i dockiem z przypiętymi aplikacjami u dołu](images/navigation-dock.webp)

Ale menu Omarchy przez większość czasu w zamierzeniu nawet nie jest głównym sposobem obsługi systemu. Możesz działać jeszcze szybciej! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do pojedynczych skrótów klawiszowych. Terminal uruchamiasz przez `Super + Return`, a przeglądarkę przez `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz magię kafelkowania Hyprland w akcji:

![Przeglądarka i terminal skafelkowane obok siebie](images/navigation-browser-terminal.webp)

Możesz potem wcisnąć `Super + J`, by ułożyć je jedno na drugim zamiast obok siebie:

![Przeglądarka ułożona na terminalu](images/navigation-stacked.webp)

Wciśnij `Super + J` ponownie, by przywrócić je do pozycji obok siebie. Potem spróbuj `Super + Shift + Arrow Right`, będąc w przeglądarce, by zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, by uruchomić Activity Monitor. Pojawi się jako pływające okno, z paskiem tytułu, za który możesz je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania. Dostaje go każde pływające okno, gdziekolwiek jest. Możesz je skafelkować przyciskiem kafelkowania lub przez `Super + T` (i wcisnąć to ponownie, by znów było pływające, bo skafelkowane okno nie ma paska tytułu). Teraz wciśnij `Super + Shift + F`, by otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

![Cztery skafelkowane okna: przeglądarka, terminal, monitor aktywności i menedżer plików](images/navigation-fourway-tiling.webp)

### Poruszanie się

To skróty klawiszowe, których będziesz używać przez cały dzień. Pełna lista znajduje się w [skrótach klawiszowych](10-hotkeys.md), a `Super + K` pokazuje ją na ekranie.

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + Arrow` | Przenosi fokus na okno w tym kierunku. Kursor przesuwa się do jego środka, a na krawędzi ekranu fokus przechodzi dalej na monitor po tej stronie |
| `Super + Shift + Arrow` | Zamienia okno miejscami z oknem w tym kierunku |
| `Super + 2` | Przejdź do drugiej przestrzeni roboczej |
| `Super + Shift + 2` | Przenieś aktywne okno do drugiej przestrzeni roboczej (`Super + Shift + 1` przenosi je z powrotem) |
| `Super + Shift + Alt + 2` | Przenieś aktywne okno do drugiej przestrzeni roboczej bez przełączania się do niej |
| `Super + W` lub `Super + Q` | Zamknij okno |
| `Ctrl + Alt + Delete` | Zamknij wszystkie okna |
| `Super + F` | Pełny ekran |
| `Super + Alt + F` | Pełna szerokość, z zachowaniem górnego paska |
| `Super + Ctrl + F` | Pełny ekran wewnątrz okna (dobre do YouTube!) |

Jeśli przytrzymasz `Super` i klikniesz myszą okno, będziesz mógł zmienić jego położenie. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

### Więcej niż jeden monitor

Przy więcej niż jednym monitorze każdy monitor ma własne przestrzenie robocze od 1 do 10, a górny pasek każdego monitora pokazuje jego przestrzenie robocze i tę, którą wyświetla.

- `Super + 2` przechodzi do drugiej przestrzeni roboczej monitora, na którym jesteś.
- `Super + Tab` cyklicznie przechodzi przez przestrzenie robocze monitora, na którym jesteś.
- `Super + Shift + Ctrl + Arrows` przenosi okno, na którym jesteś, na monitor w tym kierunku, do przestrzeni roboczej, którą on wyświetla.
- `Super + Shift + Alt + Arrows` przenosi przestrzeń roboczą, na której jesteś, na monitor w tym kierunku, gdzie zajmuje ten sam numer, jeśli jest wolny.

Monitor zachowuje swoje przestrzenie robocze po odłączeniu: dołączają one do innego ekranu, ponumerowane po tych, które już ma, i wracają pod swoje stare numery, gdy monitor wraca.

### Układ dwindle kontra scrolling

Domyślny układ Omarchy nazywa się dwindle. Utrzymuje wszystkie okna otwarte w jednej przestrzeni roboczej zawsze widoczne, nawet jeśli musi je zmniejszyć.

![Układ dwindle z trzema oknami współdzielącymi jedną przestrzeń roboczą](images/navigation-dwindle-layout.webp)

Możesz też zdecydować się zmienić przestrzeń roboczą w układ scrolling, w którym okna są ustawione jedno obok drugiego, poza widoczną krawędź ekranu. Albo możesz zrobić ją pływającą, w której okna swobodnie na siebie nachodzą, a Ty umieszczasz je samodzielnie.

![Układ scrolling z dwoma oknami o pełnej wysokości i informacją, że układ przestrzeni roboczej jest ustawiony na scrolling](images/navigation-scrolling-layout.webp)

Wciśnięcie `Super + L` zamienia pojedynczą przestrzeń roboczą w pływającą, ponowne wciśnięcie zamienia ją w scrolling, a trzecie wciśnięcie przywraca ją do dwindle. `Super + Alt + L` przechodzi przez nie w drugą stronę.

Górny pasek oznacza przestrzeń roboczą, na której jesteś, jej układem: kwadratem dla dwindle, trójkątem dla pływającego i kołem dla scrolling. Kliknięcie tego znaku też cyklicznie zmienia układ, podobnie jak klawisz wyświetlania na laptopach, które go mają.

Wybór dotyczy każdej przestrzeni roboczej osobno i zostaje zachowany. Możesz więc trzymać przestrzeń roboczą 1 w dwindle do przeglądania, a przestrzeń roboczą 2 w scrolling do kodu, i wrócą w takim stanie po ponownym uruchomieniu.

Okno, które i tak pływa (takie, które wyciągnąłeś przez `Super + T`, albo aplikacja, która zawsze otwiera się jako pływająca), pozostaje pływające, gdy przestrzeń robocza wraca do kafelkowania.

### Domyślny układ

Nowe przestrzenie robocze oraz te, którym nie nadałeś własnego układu przez `Super + L`, używają domyślnego układu. Wybierz go w _Wygląd > Układ przestrzeni roboczej_: Kafelkowy, Pływający lub Scrolling. `omarchy hyprland workspace layout default scrolling` ustawia go z terminala.

Zmiana domyślnego układu resetuje do niego każdą przestrzeń roboczą bez okien, natomiast taka z oknami zachowuje układ, który ma. Okno zminimalizowane do docka nadal liczy się jako okno w przestrzeni roboczej, którą opuściło.

### Pływające przestrzenie robocze

Pływająca przestrzeń robocza działa jak tradycyjny pulpit: okna nachodzą na siebie, a Ty sam je przesuwasz i zmieniasz ich rozmiar. Każde okno dostaje pasek tytułu w kolorach Twojego motywu, z przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania.

![Pływająca przestrzeń robocza z nachodzącymi na siebie oknami, każde z paskiem tytułu i przyciskami do minimalizowania, maksymalizowania, kafelkowania i zamykania](images/navigation-floating-workspace.webp)

- Kliknij okno, by przenieść je na wierzch.
- Zmieniaj jego rozmiar od dowolnej krawędzi lub rogu.
- Kliknij dwukrotnie pasek tytułu, by zmaksymalizować okno przy zachowaniu widocznego górnego paska, i ponownie, by przywrócić jego stary rozmiar.
- `Super + M` też minimalizuje aktywne okno. Zminimalizowane okno czeka w docku; kliknij jego aplikację, by je przywrócić.

Chrome i inne przeglądarki oparte na Chromium dostają ten sam pasek tytułu, bo Omarchy ustawia je tak, by używały systemowego paska tytułu. Przeglądarka, którą przełączyłeś z powrotem na własną ramkę, pomija pasek tytułu i zamiast niego używa własnego nagłówka; `Super + Alt + F` ją maksymalizuje, a `Super + M` ją minimalizuje.

### Dock

Każda przestrzeń robocza ma dock, z Twoimi przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz przyciskiem aplikacji, który otwiera siatkę wszystkich aplikacji. `Super + Alt + Space` oraz _Aplikacje_ w menu Omarchy też otwierają tę siatkę. Dock pozostaje widoczny, gdy przestrzeń robocza jest pusta, a gdy tylko przestrzeń robocza ma okno, chowa się, dopóki wskaźnik nie dotrze do jego krawędzi. Okno na pełnym ekranie chowa go całkowicie.

![Dock pokazany nad dwoma skafelkowanymi oknami, menedżerem plików i Neovim](images/navigation-dock-windows.webp)

![Siatka aplikacji z polem wyszukiwania i ikoną dla każdej zainstalowanej aplikacji](images/navigation-apps-grid.webp)

| Zrób to | Aby |
| --- | --- |
| Kliknij aplikację | Otworzyć ją albo przenieść jej okno na wierzch. Kliknij ponownie, by cyklicznie przechodzić między jej oknami |
| Kliknij aplikację środkowym przyciskiem | Otworzyć nowe okno |
| Kliknij aplikację prawym przyciskiem | Zachować ją w docku, usunąć ją z niego albo ją zamknąć |
| Przeciągnij ikonę wzdłuż docka | Przenieść ją. Przeciągnięcie uruchomionej aplikacji pomiędzy pozostałe zachowa ją tam |
| Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu | Przenieść tam dock |
| Kliknij przycisk aplikacji prawym przyciskiem | Ustawić _Pozycję_, _Układ_, _Widoczność_ i _Tło_ |
| Kliknij prawym przyciskiem aplikację w siatce albo wciśnij `Delete` | Odinstalować ją |

Kilka aplikacji reaguje na kliknięcie inaczej. Files przywraca okno tylko z przestrzeni roboczej, na której jesteś, a w przeciwnym razie otwiera nowe. Terminal i Agent zawsze uruchamiają kolejne okno, choć zminimalizowane okno wraca najpierw. Aplikacje, które trzymasz w docku, są przygaszone, gdy nie są uruchomione.

Menu przycisku aplikacji, _Wygląd_ w menu Omarchy oraz polecenia w terminalu zmieniają te same ustawienia:

| Ustawienie | Co robi | W menu Omarchy | Z terminala |
| --- | --- | --- | --- |
| _Pozycja_ | Wybiera krawędź ekranu, przy której znajduje się dock | _Wygląd > Dock > Pozycja_ | `omarchy dock position left` |
| _Układ_ | Ustawia [domyślny układ](#the-default-layout) | _Wygląd > Układ przestrzeni roboczej_ | `omarchy hyprland workspace layout default scrolling` |
| _Widoczność_ | Utrzymuje dock zawsze włączony, pozwala pierwszej aplikacji go ukryć albo utrzymuje go zawsze ukryty | _Wygląd > Dock > Widoczność_ | `omarchy dock visibility always` |
| _Tło_ | Utrzymuje ikony zawsze jako _Glassy_ albo _Clear_ | _Wygląd > Dock > Tło_ | `omarchy dock background glassy` |

Jeśli nie ustawisz tła, ikony stoją na pusto w pustej przestrzeni roboczej, a na szklanej półce, która rozmywa to, co jest za nimi, gdy tylko przestrzeń robocza ma okno.

Aby wyłączyć dock, użyj _Wygląd > Dock > Widoczność > Wyłącz_ albo `omarchy dock visibility off`. Wówczas wysuwa się tylko wtedy, gdy okno jest zminimalizowane, żebyś mógł je przywrócić, chyba że pasek ma [listę okien albo pasek menu](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Ikony pulpitu

Pulpit w stanie domyślnym jest pusty. _Wygląd > Ikony pulpitu_ umieszcza ikony po jego lewej lub prawej stronie, dla Twojego komputera, folderu domowego, dokumentów, dysku, sieci, przeglądarki, terminala, ustawień i kosza. Kliknij dwukrotnie jedną z nich, by ją otworzyć.

Aby mieć tylko niektóre z nich, wymień te, które chcesz, w kolejności:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Grupowanie okien

Grupa to kilka okien współdzielących jeden kafelek, jak karty. Okna grupujesz przy użyciu `Super + G`. Gdy jesteś w grupie, każde okno, które uruchomisz, gdy jest aktywna, będzie należeć do grupy. Między tymi zgrupowanymi oknami możesz poruszać się przy użyciu `Super + Ctrl + Arrow Left/Right` albo `Super + Alt + 1/2/3/4`, by przejść bezpośrednio do zgrupowanych okien w kolejności.

Możesz przenieść okno poza grupowanie przez `Super + Alt + G` albo rozłożyć całą grupę, wciskając ponownie `Super + G`. Na koniec możesz przenosić okna spoza grupy do niej przez `Super + Alt + Arrows`.

### Wyciąganie okien

Możesz wyciągnąć okno z jego przydziału w przestrzeni roboczej przez `Super + O`. Przypnie je to jako pływające okno, które podąża za Tobą, do którejkolwiek przestrzeni roboczej przejdziesz. Świetne do odtwarzaczy wideo i tym podobnych.

![Monitor aktywności wyciągnięty i pływający nad dwoma skafelkowanymi oknami](images/navigation-popped-window.webp)

### Przestrzeń robocza scratchpad

Istnieje specjalna, pełnowymiarowa przestrzeń robocza scratchpad, która nakłada się na przestrzeń roboczą, na której obecnie jesteś. Dostęp do tego, co na niej jest, zyskujesz przez `Super + S`, a okna umieszczasz tam przez `Super + Alt + S`.

Dobrze sprawdza się do elementów sterujących albo terminala, z którym chcesz szybko wejść w interakcję bez opuszczania bieżącej przestrzeni roboczej.

### Konsola Quake

Na koniec jest konsola Quake o połowie wysokości, która spada z góry na przestrzeń roboczą, na której obecnie jesteś. Przełączaj ją przez `Super + the key above Tab` (grave w układach US), a okno umieszczaj tam przez `Super + Shift + the key above Tab`.

Za pierwszym razem, gdy się otwiera, uruchamia terminal. Jeśli wolisz mieć tam swojego domyślnego [agenta](32-ai.md), wybierz go w _Konfiguracja > Klawiatura > Qconsole_. Maszyny zainstalowane, zanim to ustawienie istniało, pozostają przy agencie, dopóki tego nie zmienisz.

Gdy konsola zawiera jedno okno, opada jako wyśrodkowany panel, zamiast rozciągać się na cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, żeby obie miały miejsce usiąść obok siebie.

Aby przenieść okno poza scratchpad albo konsolę, wyślij je bezpośrednio do innej przestrzeni roboczej czymś takim jak `Super + Shift + 1`.

### Trzeba się trochę przyzwyczaić!

Przyzwyczajenie się do poruszania się po pulpicie w ten sposób zajmuje trochę czasu, ale gdy już Ci się uda, trudno będzie wrócić do tradycyjnego pulpitu obsługiwanego myszą!
