# Okna i obszary robocze

Omarchy to kafelkowy pulpit: okna same układają się tak, żeby wypełnić ekran, zamiast na siebie nachodzić, a Ty poruszasz się między nimi oraz między obszarami roboczymi (wirtualnymi pulpitami) z klawiatury. Wszystko w Omarchy dzieje się przez klawiaturę. _WSZYSTKO!_

Po pierwszym uruchomieniu systemu trafiasz na pusty obszar roboczy z górnym paskiem i dokiem, a aplikację możesz kliknąć w doku albo logo Omarchy na górnym pasku. Szybciej będzie jednak nacisnąć `Super + Space`, żeby otworzyć menu Omarchy, a stamtąd zrobisz już praktycznie wszystko.

![Pusty obszar roboczy z górnym paskiem u góry i dokiem z przypiętymi aplikacjami u dołu](images/navigation-dock.webp)

Ale menu Omarchy wcale nie ma być nawet głównym sposobem obsługi systemu przez większość czasu. Da się jeszcze szybciej! Wszystkie najważniejsze aplikacje są przypisane bezpośrednio do osobnych skrótów klawiszowych. Terminal uruchomisz przez `Super + Return`, a przeglądarkę przez `Super + Shift + Return`. Spróbuj zrobić jedno po drugim, a zobaczysz w akcji magię kafelkowania w Hyprland:

![Przeglądarka i terminal ułożone kafelkowo obok siebie](images/navigation-browser-terminal.webp)

Potem możesz nacisnąć `Super + J`, żeby ułożyć je jedno na drugim zamiast obok siebie:

![Przeglądarka ułożona na terminalu](images/navigation-stacked.webp)

Naciśnij `Super + J` jeszcze raz, żeby wróciły do układu obok siebie. Potem, będąc w przeglądarce, spróbuj `Super + Shift + Arrow Right`, żeby zamienić okna miejscami.

Teraz spróbuj `Super + Shift + T`, żeby uruchomić Activity Monitor. Pojawi się jako pływające okno z paskiem tytułu, za który możesz je przeciągać, oraz przyciskami do minimalizowania, maksymalizowania, układania w kafelki i zamykania. Każde pływające okno dostaje taki pasek, niezależnie od tego, gdzie się znajduje. Możesz ułożyć je w kafelki przyciskiem do kafelkowania albo przez `Super + T` (i nacisnąć to samo jeszcze raz, żeby znów było pływające, bo okno w kafelkach nie ma paska tytułu). Teraz naciśnij `Super + Shift + F`, żeby otworzyć menedżer plików. Będziesz mieć zgrabny układ czterech okien:

![Cztery okna w kafelkach: przeglądarka, terminal, monitor aktywności i menedżer plików](images/navigation-fourway-tiling.webp)

### Poruszanie się

To są skróty klawiszowe, których będziesz używać przez cały dzień. Pełna lista znajduje się w [skrótach klawiszowych](10-hotkeys.md), a `Super + K` pokazuje ją na ekranie.

| Skrót klawiszowy | Funkcja |
| --- | --- |
| `Super + Arrow` | Przenieś fokus na okno w tym kierunku. Kursor przesuwa się na jego środek, a na krawędzi ekranu fokus przechodzi dalej na monitor po tej stronie |
| `Super + Shift + Arrow` | Zamień okno miejscami z oknem w tym kierunku |
| `Super + 2` | Przejdź do drugiego obszaru roboczego |
| `Super + Shift + 2` | Przenieś aktywne okno do drugiego obszaru roboczego (`Super + Shift + 1` przenosi je z powrotem) |
| `Super + Shift + Alt + 2` | Przenieś aktywne okno do drugiego obszaru roboczego bez przechodzenia do niego |
| `Super + W` or `Super + Q` | Zamknij okno |
| `Ctrl + Alt + Delete` | Zamknij wszystkie okna |
| `Super + F` | Pełny ekran |
| `Super + Alt + F` | Pełna szerokość, z zachowaniem górnego paska |
| `Super + Ctrl + F` | Pełny ekran wewnątrz okna (świetne do YouTube!) |

Jeśli przytrzymasz `Super` i klikniesz okno myszą, będziesz mógł zmienić jego położenie. Jeśli przytrzymasz `Super` i użyjesz prawego przycisku myszy, możesz swobodnie zmieniać rozmiar okna.

### Więcej niż jeden monitor

Przy więcej niż jednym monitorze każdy monitor ma własne obszary robocze od 1 do 10, a górny pasek każdego monitora pokazuje jego obszary robocze i ten, który aktualnie wyświetla.

- `Super + 2` przechodzi do drugiego obszaru roboczego monitora, na którym się znajdujesz.
- `Super + Tab` przełącza cyklicznie obszary robocze na monitorze, na którym się znajdujesz.
- `Super + Shift + Ctrl + Arrows` przenosi okno, na którym się znajdujesz, na monitor w tym kierunku, na obszar roboczy, który on wyświetla.
- `Super + Shift + Alt + Arrows` przenosi obszar roboczy, na którym się znajdujesz, na monitor w tym kierunku, gdzie zajmuje ten sam numer, jeśli jest wolny.

Monitor zachowuje swoje obszary robocze po odłączeniu: dołączają one do obszarów innego ekranu, z numerami po tych, które on już ma, i wracają pod swoje stare numery, gdy monitor powraca.

### Dwindle a układ scrolling

Domyślny układ Omarchy nazywa się dwindle. Wszystkie okna otwarte na jednym obszarze roboczym pozostają w nim cały czas widoczne, nawet jeśli trzeba je w tym celu pomniejszyć.

![Układ dwindle z trzema oknami współdzielącymi jeden obszar roboczy](images/navigation-dwindle-layout.webp)

Możesz też zamienić obszar roboczy w układ scrolling, w którym okna ustawiają się jedno obok drugiego, poza widoczną krawędź ekranu. Albo możesz zrobić go pływającym, w którym okna swobodnie na siebie nachodzą, a Ty ustawiasz je samodzielnie.

![Układ scrolling z dwoma oknami na pełną wysokość i informacją, że układ obszaru roboczego jest ustawiony na scrolling](images/navigation-scrolling-layout.webp)

Naciśnięcie `Super + L` zmienia pojedynczy obszar roboczy w pływający, ponowne naciśnięcie zmienia go w scrolling, a trzecie naciśnięcie przywraca dwindle. `Super + Alt + L` przechodzi przez nie w odwrotną stronę.

Górny pasek oznacza obszar roboczy, na którym się znajdujesz, jego układem: kwadratem dla dwindle, trójkątem dla pływającego i kołem dla scrolling. Kliknięcie tego znaku też przełącza układ cyklicznie, podobnie jak klawisz ekranu na laptopach, które taki mają.

Wybór dotyczy każdego obszaru roboczego z osobna i zostaje zachowany. Możesz więc trzymać obszar roboczy 1 na dwindle do przeglądania, a obszar roboczy 2 na scrolling do kodu, a po ponownym uruchomieniu wrócą w takim właśnie układzie.

Okno, które i tak jest pływające (takie, które wysunąłeś przez `Super + T`, albo aplikacja, która zawsze otwiera się jako pływająca), pozostaje pływające, gdy obszar roboczy wraca do kafelkowania.

### Domyślny układ

Nowe obszary robocze oraz te, którym nie nadałeś własnego układu przez `Super + L`, używają układu domyślnego. Wybierzesz go w _Appearance > Workspace Layout_: Tiling, Floating albo Scrolling. `omarchy hyprland workspace layout default scrolling` ustawia go z terminala.

Zmiana układu domyślnego ustawia go na każdym obszarze roboczym bez okien, natomiast obszar z oknami zachowuje układ, który ma. Okno zminimalizowane do doku nadal liczy się jako okno na obszarze roboczym, który opuściło.

### Pływające obszary robocze

Pływający obszar roboczy działa jak tradycyjny pulpit: okna nachodzą na siebie, a Ty sam je przesuwasz i zmieniasz ich rozmiar. Każde okno dostaje pasek tytułu w kolorach Twojego motywu, z przyciskami do minimalizowania, maksymalizowania, układania w kafelki i zamykania.

![Pływający obszar roboczy z nachodzącymi na siebie oknami, każde z paskiem tytułu oraz przyciskami do minimalizowania, maksymalizowania, układania w kafelki i zamykania](images/navigation-floating-workspace.webp)

- Kliknij okno, żeby wysunąć je na wierzch.
- Zmieniaj jego rozmiar z dowolnej krawędzi lub rogu.
- Kliknij dwukrotnie pasek tytułu, żeby zmaksymalizować okno przy zachowaniu widocznego górnego paska, i jeszcze raz, żeby przywrócić jego dawny rozmiar.
- `Super + M` też minimalizuje aktywne okno. Zminimalizowane okno czeka w doku; kliknij jego aplikację, żeby je przywrócić.

Chrome i inne przeglądarki oparte na Chromium dostają ten sam pasek tytułu, bo Omarchy ustawia je tak, żeby używały systemowego paska tytułu. Przeglądarka, którą przełączyłeś z powrotem na własną ramkę, pomija pasek tytułu i zamiast niego używa własnego nagłówka; `Super + Alt + F` ją maksymalizuje, a `Super + M` minimalizuje.

### Dok

Każdy obszar roboczy ma dok z Twoimi przypiętymi aplikacjami, wszystkim, co jest uruchomione, oraz przyciskiem aplikacji, który otwiera siatkę wszystkich aplikacji. `Super + Alt + Space` oraz _Apps_ w menu Omarchy też otwierają tę siatkę. Dok pozostaje widoczny, dopóki obszar roboczy jest pusty, a gdy pojawi się na nim okno, chowa się, aż wskaźnik dotrze do jego krawędzi. Okno na pełnym ekranie chowa go całkowicie.

![Dok pokazany nad dwoma oknami w kafelkach, menedżerem plików i Neovim](images/navigation-dock-windows.webp)

![Siatka aplikacji z polem wyszukiwania i ikoną dla każdej zainstalowanej aplikacji](images/navigation-apps-grid.webp)

| Zrób to | Aby |
| --- | --- |
| Kliknij aplikację | Otworzyć ją albo wysunąć jej okno na wierzch. Kliknij ponownie, żeby przełączać cyklicznie jej okna |
| Kliknij aplikację środkowym przyciskiem | Otworzyć nowe okno |
| Kliknij aplikację prawym przyciskiem | Zachować ją w doku, usunąć ją stamtąd albo ją zamknąć |
| Przeciągnij ikonę wzdłuż doku | Przenieść ją. Przeciągnięcie uruchomionej aplikacji między pozostałe zachowuje ją tam |
| Przeciągnij przycisk aplikacji w stronę innej krawędzi ekranu | Przenieść dok w tamto miejsce |
| Kliknij przycisk aplikacji prawym przyciskiem | Ustawić _Position_, _Layout_, _Visibility_ i _Background_ |
| Kliknij aplikację na siatce prawym przyciskiem albo naciśnij `Delete` | Odinstalować ją |

Kilka aplikacji inaczej reaguje na kliknięcie. Files przywraca tylko okno z obszaru roboczego, na którym się znajdujesz, a w przeciwnym razie otwiera nowe. Terminal i Agent zawsze uruchamiają kolejne okno, choć zminimalizowane okno wraca najpierw. Aplikacje, które trzymasz w doku, są przygaszone, gdy nie są uruchomione.

Menu przycisku aplikacji, _Appearance_ w menu Omarchy i polecenia w terminalu zmieniają te same ustawienia:

| Ustawienie | Co robi | W menu Omarchy | Z terminala |
| --- | --- | --- | --- |
| _Position_ | Wybiera krawędź ekranu, przy której znajduje się dok | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Ustawia [domyślny układ](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Pozostawia dok zawsze włączony, każe pierwszej aplikacji go chować albo pozostawia go zawsze ukrytym | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Pozostawia ikony zawsze _Glassy_ albo _Clear_ | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Jeśli nie ustawisz tła, ikony stoją nago na pustym obszarze roboczym, a na szklanej półce, która rozmywa wszystko za nimi, gdy na obszarze roboczym pojawi się okno.

Aby wyłączyć dok, użyj _Appearance > Dock > Visibility > Disable_ albo `omarchy dock visibility off`.

### Ikony pulpitu

Pulpit jest fabrycznie pusty. _Appearance > Desktop Icons_ umieszcza po jego lewej lub prawej stronie ikony Twojego komputera, folderu domowego, dokumentów, dysku, sieci, przeglądarki, terminala, ustawień i kosza. Kliknij jedną dwukrotnie, żeby ją otworzyć.

Aby mieć tylko niektóre z nich, podaj nazwy tych, które chcesz, w odpowiedniej kolejności:

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Grupowanie okien

Grupa to kilka okien współdzielących jeden kafelek, jak karty. Okna grupujesz przez `Super + G`. Gdy jesteś już w grupie, każde okno uruchomione w czasie, gdy jest ona aktywna, będzie należeć do tej grupy. Między tymi zgrupowanymi oknami możesz poruszać się przez `Super + Ctrl + Arrow Left/Right` albo `Super + Alt + 1/2/3/4`, żeby przechodzić bezpośrednio do zgrupowanych okien po kolei.

Okno możesz wyprowadzić z grupy przez `Super + Alt + G` albo rozebrać całą grupę, naciskając `Super + G` jeszcze raz. Na koniec okna spoza grupy możesz przenieść do niej przez `Super + Alt + Arrows`.

### Wyskakiwanie okien

Przez `Super + O` możesz wysunąć okno poza jego przydział do obszaru roboczego. Przypnie je to jako pływające okno, które podąża za Tobą na każdy obszar roboczy, do którego przejdziesz. Świetne dla odtwarzaczy wideo i tym podobnych.

![Activity Monitor wysunięty i pływający nad dwoma oknami w kafelkach](images/navigation-popped-window.webp)

### Obszar roboczy scratchpad

Istnieje specjalny obszar roboczy scratchpad o pełnym rozmiarze, który nakłada się na obszar roboczy, na którym aktualnie się znajdujesz. Dostęp do tego, co się na nim znajduje, uzyskasz przez `Super + S`, a okna umieścisz tam przez `Super + Alt + S`.

Dobrze sprawdza się dla elementów sterujących albo terminala, z którym chcesz szybko wejść w interakcję bez opuszczania bieżącego obszaru roboczego.

### Konsola Quake

Na koniec jest konsola Quake o połówkowej wysokości, która opada na obszar roboczy, na którym aktualnie się znajdujesz. Przełączysz ją przez `Super + the key above Tab` (gravis w układach US), a okno umieścisz tam przez `Super + Shift + the key above Tab`.

Przy pierwszym otwarciu uruchamia Twojego domyślnego [agenta](32-ai.md) albo prosi o wybranie jednego, jeśli jeszcze żadnego nie wybrałeś. Gdy konsola zawiera jedno okno, opada jako wyśrodkowany panel, zamiast zajmować cały ekran. Umieść na niej drugą aplikację, a wróci do pełnej szerokości, żeby obie miały miejsce obok siebie.

Aby przenieść okno ze scratchpada albo z konsoli, wyślij je bezpośrednio do innego obszaru roboczego na przykład przez `Super + Shift + 1`.

### Trzeba się trochę przyzwyczaić!

Przyzwyczajenie się do takiego poruszania się po pulpicie zajmuje trochę czasu, ale gdy już się przyzwyczaisz, trudno będzie wrócić do tradycyjnego pulpitu obsługiwanego myszą!
