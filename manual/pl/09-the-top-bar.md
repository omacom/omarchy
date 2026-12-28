# Górny pasek

Pasek wzdłuż górnej krawędzi ekranu to górny pasek. Pokazuje twoje obszary robocze, zegar oraz stan dźwięku, sieci, baterii i całej reszty, a każda ikona na nim otwiera panel, w którym zmieniasz te rzeczy. To jedyny element pulpitu, który zawsze jest na ekranie, więc warto wiedzieć, co robią wszystkie te małe glify.

Górny pasek jest częścią powłoki Omarchy, jednego programu, który rysuje też menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. Dlatego idealnie współgra tematycznie ze wszystkim innym i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

## Co jest na nim domyślnie

Górny pasek ma trzy sekcje:

- **Po lewej:** logo Omarchy (które otwiera menu Omarchy) i wskaźniki obszarów roboczych.
- **Na środku:** [wskaźniki](#indicators) stanu, zegar, Elsewhen (zegar światowy), pogoda i odznaka aktualizacji Omarchy.
- **Po prawej:** zasobnik systemowy (ikony uruchomionych aplikacji), układ klawiatury, agenci, bluetooth, dźwięk, sieć, wyświetlacz i zasilanie.

![Lewo górnego paska: logo Omarchy i numery obszarów roboczych](images/top-bar-left.webp)
![Środek górnego paska: wskaźniki stanu, zegar, zegar światowy i pogoda](images/top-bar-center.webp)

![Prawo górnego paska: zasobnik, potem agenci, bluetooth, dźwięk, wyświetlacz, sieć i zasilanie](images/top-bar-right.webp)

Kilka z nich pojawia się tylko wtedy, gdy mają coś do powiedzenia:

- Układ klawiatury pojawia się tylko wtedy, gdy skonfigurowałeś więcej niż jeden układ lub metodę wprowadzania.
- Odznaka aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy.
- Widget kamery pojawia się po prawej, gdy twoja kamera internetowa jest w użyciu, z gamma, kontrastem i nasyceniem dla jej obrazu.
- Widget Shure MV7+ pojawia się po prawej, gdy ten mikrofon jest podłączony.

## Klikanie

Niemal każdy widget robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest część, którą ludzie pomijają: prawy i środkowy przycisk to miejsca, gdzie ukrywa się wiele dobrych rzeczy.

| Widget | Lewy | Prawy | Środkowy / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Obszary robocze | Przejdź do tego obszaru roboczego na tym monitorze | — | Przewijanie: następny/poprzedni obszar roboczy |
| Zegar | Wyskakujące okienko kalendarza | Przełącz format etykiety | Środkowy: wybór strefy czasowej |
| Zegar światowy | Panel zegara światowego | Odśwież | Środkowy: odśwież |
| Pogoda | Wyskakujące okienko prognozy | Pełna pogoda jako powiadomienie | Środkowy: odśwież |
| Dźwięk | Panel dźwięku | Wycisz | Środkowy: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środkowy: panel dźwięku · przewijanie: głośność wejściowa |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Przełącz radio | — |
| Wyświetlacz | Panel wyświetlacza | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz procent baterii | — |
| Multimedia | Odtwórz/wstrzymaj | Wyskakujące okienko okładki | Środkowy: następny · przewijanie: poprzedni/następny |
| Agenci | Panel agentów | Uruchom swojego agenta | Środkowy: odśwież zużycie |
| Zasobnik | Najedź, aby odsłonić szufladę | Kliknij prawym przyciskiem chevron, aby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko z tej tabeli jest na twoim górnym pasku od razu po wyjęciu z pudełka. Widget multimediów (co jest teraz odtwarzane, z przewijającym się utworem i wykonawcą) i widget mikrofonu są wbudowane, ale domyślnie wyłączone. Dodaj je, jeśli ich chcesz, tak jak opisano pod [przestawianiem paska](#rearranging-the-bar).

## Panele

Kliknięcie ikony na górnym pasku otwiera panel, czyli porządne wyskakujące okienko z suwakami, listami i nawigacją z klawiatury, a nie podpowiedź. Każdy ma też skrót klawiszowy, więc nigdy nie musisz celować w 16-pikselowy glif:

| Skrót klawiszowy | Panel |
| --- | --- |
| `Super + Ctrl + A` | Dźwięk |
| `Super + Ctrl + N` | Sieć |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Wyświetlacz |
| `Super + Ctrl + P` | Zasilanie |
| `Super + Ctrl + Alt + D` | Kalendarz |
| `Super + Ctrl + Alt + E` | Zegar światowy |
| `Super + Ctrl + X` | Agenci |
| `Super + Ctrl + 1-9` | Przełącz n-ty panel w prawej sekcji |

Bluetooth, Dźwięk, Wyświetlacz i Zasilanie są też w menu Omarchy pod _Setup > Hardware_, a Wi-Fi pod _Setup > Network_, każde tak długo, jak jego ikona jest na pasku.

Panele nie są odczytami. To miejsca, w których faktycznie robisz daną rzecz:

- **Dźwięk** ma główny suwak głośności, selektor urządzenia wyjściowego i mikser dla poszczególnych aplikacji, więc możesz ściszyć tę jedną kartę przeglądarki, nie dotykając wszystkiego innego.
- **Sieć** skanuje w poszukiwaniu Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wymienia twoje urządzenia wraz z łączeniem/rozłączaniem i poziomami baterii. Parowanie nowego jest omówione pod [dźwiękiem i Bluetooth](#sound-and-bluetooth).
- **Zasilanie** pokazuje poziom naładowania twojej baterii, jej rozmiar i kondycję oraz ile baterii zużył ostatni sen. Pokazuje na wykresie ostatnie 24 godziny poziomu baterii i czasu na zasilaniu (najedź na godzinę, aby zobaczyć, ile zużyła) obok czasu z włączonym ekranem. Ogranicza też ładowanie, aby oszczędzać baterię (z jednorazowym doładowaniem do 100% na czas podróży), i przełącza profile zasilania (pamięta oddzielny wybór dla baterii i AC).
- **Wyświetlacz** pokazuje jeden wyświetlacz na raz, z jego jasnością, rozmiarem tekstu, skalą, rozdzielczością i częstotliwością odświeżania. Przy więcej niż jednym ekranie mapa poniżej pokazuje je wszystkie w ich względnych rozmiarach: przeciągnij jeden obok drugiego, aby je ułożyć, kliknij jeden prawym przyciskiem, aby go obrócić, lub przełącz całą konfigurację między Extend a Mirror. Zobacz [monitory](34-monitors.md), aby dowiedzieć się więcej.
- **Zegar** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem między miesiącami.
- **Zegar światowy** utrzymuje wiersz dla każdego miasta, z jego pogodą i tym, jak mija jego dzień. Wyszukiwanie znajduje miejscowości, a także strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie New York. Jeśli linia na górze podaje niewłaściwe miasto, kliknij ją i powiedz, gdzie jesteś. Wybierz miejsce w innej strefie czasowej, a zegar systemowy też tam się przeniesie, co jest przydatne w podróży. Najedź na miasto i kliknij przycisk osoby, aby powiedzieć, kto tam mieszka: zwykłe imiona lub nazwy użytkowników GitHub poprzedzone `@`, aby dołączyć ich twarze.

Każdy panel obsługuje klawiaturę równie dobrze jak mysz: strzałki poruszają, `Return` aktywuje, `Tab` przechodzi do sąsiedniego panelu, a `Esc` zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając zasobnik, ponieważ nie ma własnego panelu. Numer odpowiada więc ikonie, na którą byś wskazał.

### Tailscale i Dropbox

Dwa kolejne widgety pojawiają się na górnym pasku dopiero po zainstalowaniu pasującej usługi z _Install > Service_ i oba robią więcej niż raportowanie stanu. Zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md), aby dowiedzieć się więcej o samych usługach.

Panel **Tailscale** łączy i rozłącza twój tailnet (prywatną sieć, którą Tailscale tworzy z twoich maszyn), przełącza między kontami i wybiera węzeł wyjściowy, czyli maszynę, przez którą wychodzi twój ruch internetowy (na tej liście pojawiają się zarówno twoje własne maszyny, jak i regiony Mullvad).

Przegląda też twoje maszyny. Gdy jedna jest wybrana, `s` wysyła do niej pliki przez Taildrop, transfer plików Tailscale, który jest najszybszym sposobem przeniesienia pliku na telefon lub inny laptop. `c` kopiuje IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. Na każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz klikać. To samo z terminala to `omarchy tailscale send <machine> [file...]`. Zobacz [sieć](36-networking.md), aby dowiedzieć się więcej.

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca wykorzystałeś, i wymienia ostatnio zsynchronizowane pliki.

Usunięcie którejkolwiek usługi zdejmuje jej widget z powrotem z górnego paska.

## Dźwięk i Bluetooth

Dwa panele obejmują wszystko, co dotyczy tego, co słyszysz i co słyszy ciebie: Dźwięk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba otwierają się też z ich ikon na górnym pasku.

### Podłączanie słuchawek, głośników, myszy i klawiatur Bluetooth

1. Przełącz urządzenie w tryb parowania. Zwykle jest to długie naciśnięcie jego przycisku zasilania lub Bluetooth, aż lampka zacznie migać.
2. Otwórz panel Bluetooth za pomocą `Super + Ctrl + B`. Skanowanie zaczyna się, gdy tylko panel się otworzy. Jeśli Bluetooth jest wyłączony, najpierw włącz go w panelu.
3. Znajdź urządzenie pod _AVAILABLE_ i naciśnij _Pair_.

To wszystko. Urządzenie przesuwa się w górę do _CONNECTED_ i od tej pory łączy się samo, gdy jest włączone w pobliżu. Gdy jest z dala, pozostaje w panelu pod _PAIRED_, gdzie możesz je ręcznie _Connect_, _Disconnect_ lub _Forget_, aby zacząć od nowa.

Jeśli po podłączeniu słuchawek dźwięk nadal wydobywa się z laptopa, wybierz je jako wyjście w panelu Dźwięk.

### Wybieranie, skąd dźwięk wychodzi i dokąd trafia

Panel Dźwięk ma trzy części:

- _OUTPUT_ ma głośność i każde miejsce, do którego może trafić dźwięk: głośniki laptopa, słuchawki, monitor przez HDMI, głośnik Bluetooth. Kliknij jedno, aby wysłać tam wszystko, łącznie z tym, co już jest odtwarzane. AirPods z redukcją szumów pokazują tu też swoją baterię i trzy tryby odsłuchu: _Noiseless_ odgradza cię od świata, _Adaptive_ dostosowuje się do niego, a _Transparent_ go wpuszcza.
- _INPUT_ robi to samo dla mikrofonów.
- _SOURCES_ wymienia każdą aplikację, która właśnie wydaje dźwięk, z jej własną głośnością, więc możesz ściszyć jedną kartę przeglądarki lub grę, nie dotykając reszty. Pojawia się tylko wtedy, gdy coś jest odtwarzane.

Na klawiaturze klawisze głośności i wyciszenia robią to, czego się spodziewasz, a `Alt` razem ze zwiększaniem lub zmniejszaniem głośności porusza się drobniejszymi krokami. `Shift + Mute` przeskakuje do następnego wyjścia, co jest szybkim sposobem przełączania między głośnikami a słuchawkami. Klawisz wyciszenia mikrofonu wycisza mikrofon.

### Z terminala

| Polecenie | Co robi |
| --- | --- |
| `omarchy bluetooth status` | Czy Bluetooth jest włączony i co jest podłączone |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamiętywane między ponownymi uruchomieniami |
| `omarchy bluetooth scan` | Szuka pobliskich urządzeń |
| `omarchy bluetooth pair "AirPods Pro"` | Paruje, ufa i łączy urządzenie, według nazwy lub adresu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To samo co przyciski panelu |
| `omarchy audio output switch` | Przeskakuje do następnego wyjścia |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Głośność lub `+1` i `-1` dla drobnych kroków |
| `omarchy audio input mute` | Wycisza lub wyłącza wyciszenie mikrofonu |

Jeśli dźwięk lub Bluetooth całkowicie przestaną działać, zobacz [rozwiązywanie problemów](50-troubleshooting.md).

## Wskaźniki

Mały klaster na środku to widget wskaźników. Są to glify stanu dla trybów, które włączyłeś: nie przeszkadzać, światło nocne, zakolejkowane [przypomnienie](13-reminders.md), aktywne nagrywanie ekranu i pozostawanie w gotowości, plus czerwone ostrzeżenia, gdy włączone jest sudo bez hasła lub [logowanie bez hasła](49-security.md#passwordless-login). Podświetlają się, gdy tryb jest aktywny, a poza tym nie przeszkadzają. Najedź tuż obok nich, tam gdzie siedziałyby nieaktywne, a te wyłonią się przygaszone, więc możesz kliknąć jeden, aby go włączyć, bez znajomości jego skrótu klawiszowego. Kliknięcie aktywnego wyłącza go z powrotem. Jeszcze jeden jest tylko stanem: sesja zdalna świeci się na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff. Same tryby są omówione w [przełącznikach](16-toggles-idle-screensaver.md).

Gdy [Omarchy Dictation](15-text-extraction-dictation.md) słucha, na pasku pojawia się mikrofon. Kliknij go, aby zatrzymać nagrywanie i wkleić tekst.

Jeśli wolisz, aby były zawsze widoczne, ustaw `alwaysShow` na `true` we wpisie `omarchy.indicators` w [pliku konfiguracyjnym](#the-config-file). A jeśli zależy ci tylko na niektórych z nich, wymień te, których chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widget wskaźników, więc różne sekcje mogą pokazywać różne podzbiory.

## Przestawianie paska

Nie musisz otwierać pliku konfiguracyjnego, aby coś przenieść. Robisz to myszą:

- **Przenieś pasek.** Chwyć pusty fragment paska wokół środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek tam się przeniesie. Lewa, prawa, górna lub dolna — wszystkie działają, a każdy widget się dostosowuje (pionowe paski przechodzą do kompaktowych form tylko z ikonami). Kliknięcie i przytrzymanie zaczyna to samo przeciąganie.
- **Zmień jego tło.** Kliknij dwukrotnie lewym przyciskiem to samo puste miejsce, aby przełączać tło paska z przezroczystego na szkliste i nieprzezroczyste.
- **Przenieś widget.** Przeciągnij dowolny widget, aby zmienić jego kolejność lub wrzucić go do innej sekcji. Pozostałe widgety rozsuną się, aby zrobić miejsce tam, gdzie wyląduje.

Środek paska to pudełko: wszystko, co w nim jest, pozostaje wyśrodkowane jako jedna grupa, a widgety po obu jego stronach zwisają z jego krawędzi. Gdy przeciągasz widget, pudełko pokazuje się jako kontur lub, gdy jest puste, jako linia w poprzek paska, i możesz upuścić do niego lub obok niego. Gdy upuszczenie wylądowałoby w pudełku, pudełko powiększa się, aby przyjąć widget.

Widget, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady zasobnika: przeciągnij go na zasobnik, a szuflada otworzy się, aby go przyjąć. Siedzi tam po ikonach aplikacji, pojawia się za każdym razem, gdy szuflada się pojawia, i utrzymuje swoją szufladę otwartą, gdy jego panel jest otwarty. Przeciągnij go z powrotem na pasek, aby go tam przywrócić.

Jeśli wolisz wybierać z menu, _Appearance > Menu Bar_ ma pozycję, a _Background_ wybiera, jak pasek jest rysowany: _Opaque_, _Glassy_ (przezroczysty, z rozmyciem tego, co jest za nim) lub _Clear_.

Te same rzeczy mają polecenia, a to właśnie chcesz mieć przy konfiguracji [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Aby dodać lub usunąć widget całkowicie, użyj poleceń pluginów. `omarchy plugin list` wypisuje każdy widget, który powłoka zna, wraz z jego id, a potem:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Pasek zadań lub pasek menu

Trzy kolejne widgety są wbudowane i domyślnie wyłączone, dla paska, który działa jak ten na komputerze, z którego przyszedłeś. Pokazują się na pasku wzdłuż góry lub dołu.

| Widget | Czym jest | Włącz go |
| --- | --- | --- |
| Lista okien | Okna obszaru roboczego według ikony i tytułu. Kliknij jedno, aby ustawić na nim fokus lub zminimalizować to, w którym jesteś; kliknięcie środkowym przyciskiem je zamyka | `omarchy plugin enable omarchy.window-list` |
| Pasek menu | Menu dla aplikacji, w której jesteś, i jej okien oraz jedno dla systemu, gdy menu Omarchy nie jest na pasku | `omarchy plugin enable omarchy.menu-bar` |
| Tytuł ekranu | Wersja Omarchy i wolna pamięć | `omarchy plugin enable omarchy.screen-title` |

Lista okien i pasek menu przywracają też zminimalizowane okna. Bez żadnego z nich dock, który jest wyłączony, wysuwa się, gdy okno jest zminimalizowane.

Menu Omarchy może nieść słowo obok swojego logo, takie jak Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ukrywanie paska

`Super + Shift + Space` wyłącza pasek i włącza go z powrotem. Panele i skróty klawiszowe nadal działają, po prostu odzyskujesz piksele. Jest to też w menu pod _Appearance > Menu Bar > Hide_.

## Plik konfiguracyjny

Wszystko to jest przechowywane w `~/.config/omarchy/shell.json`, pod kluczem `bar`. Oto przycięta wersja:

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Każdy widget to jeden wpis w jednej z pięciu tablic układu, a jego ustawienia siedzą bezpośrednio w tym wpisie. Nie ma oddzielnego pliku ustawień ani podobiektu `config`. `format`, `formatAlt` (to, do czego przełącza kliknięcie prawym przyciskiem) i `verticalFormat` zegara żyją właśnie tam, w `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` zwisają po obu stronach pudełka, dzięki czemu zegar pozostaje dokładnie na środku, nawet gdy pogoda i odznaka aktualizacji przychodzą i odchodzą. Umieść więcej niż jeden widget w `center`, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada, którą warto sobie przyswoić: **gdy masz już własny `shell.json`, to on się liczy**. Dopóki niczego nie dostosujesz, powłoka odczytuje domyślny plik Omarchy. W chwili, gdy przeciągniesz widget, uruchomisz `omarchy bar` lub sam wyedytujesz plik, należy on do ciebie. Omarchy nie łączy swoich ustawień domyślnych z twoim plikiem, więc nowe domyślne widgety w przyszłych wydaniach Omarchy nie pojawią się na twoim pasku automatycznie. `omarchy bar defaults` przywraca dostarczony układ, gdy tylko chcesz mieć czyste konto.

Ten sam plik przechowuje też na najwyższym poziomie, poza kluczem `bar`, twoje czasy bezczynności. Zobacz [bezczynność](16-toggles-idle-screensaver.md#idle).
