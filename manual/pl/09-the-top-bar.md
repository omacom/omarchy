# Górny pasek

Pasek wzdłuż górnej krawędzi ekranu to górny pasek. Pokazuje twoje przestrzenie robocze, zegar oraz stan dźwięku, sieci, baterii i całej reszty, a każda ikona na nim otwiera panel, w którym te rzeczy zmieniasz. To jedyny element pulpitu, który jest zawsze na ekranie, więc warto wiedzieć, co robią te wszystkie małe glify.

Górny pasek jest częścią powłoki Omarchy, jednego programu, który rysuje też menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. Dlatego idealnie pasuje motywem do całej reszty i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

## Co jest na nim domyślnie

Górny pasek ma trzy sekcje:

- **Lewa:** logo Omarchy (które otwiera menu Omarchy) i wskaźniki przestrzeni roboczych.
- **Środek:** [wskaźniki](#indicators) stanu, zegar, Elsewhen (zegar światowy), pogodę i plakietkę aktualizacji Omarchy.
- **Prawa:** zasobnik systemowy (ikony z działających aplikacji), układ klawiatury, agentów, bluetooth, audio, sieć, ekran i zasilanie.

![Lewa strona górnego paska: logo Omarchy i numery przestrzeni roboczych](images/top-bar-left.webp)
![Środek górnego paska: wskaźniki stanu, zegar, zegar światowy i pogoda](images/top-bar-center.webp)

![Prawa strona górnego paska: zasobnik, potem agenci, bluetooth, audio, ekran, sieć i zasilanie](images/top-bar-right.webp)

Kilka z nich pojawia się tylko wtedy, gdy ma coś do powiedzenia:

- Układ klawiatury pojawia się tylko wtedy, gdy skonfigurowałeś więcej niż jeden układ lub metodę wprowadzania.
- Plakietka aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy.
- Po prawej stronie pojawia się widżet kamery, gdy twoja kamera internetowa jest w użyciu, z opcjami gamma, kontrastu i nasycenia jej obrazu.
- Po prawej stronie pojawia się widżet Shure MV7+, gdy ten mikrofon jest podłączony.

## Klikanie

Prawie każdy widżet robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest część, którą ludzie pomijają: na prawym i środkowym przycisku kryje się wiele dobrych rzeczy.

| Widżet | Lewy | Prawy | Środkowy / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Przestrzenie robocze | Przełącz skupienie na tę przestrzeń roboczą na tym monitorze | — | Przewijanie: następna/poprzednia przestrzeń robocza |
| Zegar | Wyskakujące okienko kalendarza | Przełącz format etykiety | Środkowy: wybór strefy czasowej |
| Zegar światowy | Panel zegara światowego | Odśwież | Środkowy: odśwież |
| Pogoda | Wyskakujące okienko prognozy | Pełna pogoda jako powiadomienie | Środkowy: odśwież |
| Audio | Panel audio | Wycisz | Środkowy: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środkowy: panel audio · przewijanie: głośność wejścia |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Przełącz radio | — |
| Ekran | Panel ekranu | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz procent baterii | — |
| Media | Odtwarzaj/wstrzymaj | Wyskakujące okienko okładki | Środkowy: następny · przewijanie: poprzedni/następny |
| Agenci | Panel agentów | Uruchom swojego agenta | Środkowy: odśwież zużycie |
| Zasobnik | Najedź, aby odsłonić szufladę | Kliknij prawym przyciskiem strzałkę, aby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko z tej tabeli jest na twoim górnym pasku od razu po wyjęciu z pudełka. Widżet multimediów (co jest teraz odtwarzane, z przewijającym się utworem i wykonawcą) oraz widżet mikrofonu są wbudowane, ale domyślnie wyłączone. Dodaj je, jeśli ich chcesz, tak jak opisano w sekcji [przestawianie paska](#rearranging-the-bar).

## Panele

Kliknięcie ikony na górnym pasku otwiera panel, który jest proper wyskakującym okienkiem ze suwakami, listami i nawigacją z klawiatury, a nie podpowiedzią. Każdy ma też skrót klawiszowy, więc nigdy nie musisz celować w 16-pikselowy glif:

| Skrót klawiszowy | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Sieć |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ekran |
| `Super + Ctrl + P` | Zasilanie |
| `Super + Ctrl + Alt + D` | Kalendarz |
| `Super + Ctrl + Alt + E` | Zegar światowy |
| `Super + Ctrl + X` | Agenci |
| `Super + Ctrl + 1-9` | Przełącz n-ty panel w prawej sekcji |

Bluetooth, Audio, Ekran i Zasilanie są też w menu Omarchy w _Setup > Hardware_, a Wi-Fi w _Setup > Network_, każde tak długo, jak długo jego ikona jest na pasku.

Panele nie są tylko odczytami. To właśnie w nich naprawdę robisz daną rzecz:

- **Audio** ma główny suwak głośności, wybór urządzenia wyjściowego i mikser dla poszczególnych aplikacji, więc możesz ściszyć tę jedną kartę przeglądarki bez ruszania całej reszty.
- **Sieć** skanuje w poszukiwaniu Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wyświetla twoje urządzenia z opcjami połącz/rozłącz i poziomami baterii. Parowanie nowego urządzenia jest opisane w sekcji [dźwięk i Bluetooth](#sound-and-bluetooth).
- **Zasilanie** pokazuje poziom naładowania, rozmiar i kondycję baterii oraz ile baterii zużył ostatni sen. Wykreśla ostatnie 24 godziny poziomu baterii i czasu na zasilaniu (najedź na godzinę, aby zobaczyć, ile zużyła) obok czasu z włączonym ekranem. Ogranicza też ładowanie, aby oszczędzać baterię (z jednorazowym doładowaniem do 100% na czas podróży), i przełącza profile zasilania (zapamiętuje osobny wybór dla baterii i AC).
- **Ekran** pokazuje jeden ekran naraz, z jego jasnością, rozmiarem tekstu, skalą, rozdzielczością i częstotliwością odświeżania. Gdy masz więcej niż jeden ekran, mapa poniżej pokazuje je wszystkie w ich względnych rozmiarach: przeciągnij jeden obok drugiego, aby je ułożyć, kliknij jeden prawym przyciskiem, aby go obrócić, lub przełącz całą konfigurację między Rozszerz a Klonuj. Zobacz [monitory](34-monitors.md), aby dowiedzieć się więcej.
- **Zegar** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem między miesiącami.
- **Zegar światowy** trzyma jeden wiersz na miasto, z jego pogodą i tym, jak mija jego dzień. Wyszukiwanie znajduje miejscowości, a także strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie New York. Jeśli wiersz na górze podaje złe miasto, kliknij go i powiedz, gdzie jesteś. Wybierz miejsce w innej strefie czasowej, a zegar systemowy też tam się przeniesie, co jest przydatne w podróży. Najedź na miasto i kliknij przycisk z osobą, aby powiedzieć, kto tam mieszka: zwykłe imiona lub nazwy użytkownika GitHub poprzedzone `@`, aby zabrać ze sobą ich twarze.

Każdy panel obsługuje klawiaturę, a nie tylko mysz: strzałki poruszają, `Return` aktywuje, `Tab` przechodzi do sąsiedniego panelu, a `Esc` zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając zasobnik, ponieważ nie ma on własnego panelu. Więc numer pasuje do ikony, na którą byś wskazał.

### Tailscale i Dropbox

Dwa kolejne widżety pojawiają się na górnym pasku dopiero po zainstalowaniu pasującej usługi z _Install > Service_ i oba robią więcej niż raportowanie stanu. Zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md), aby dowiedzieć się o samych usługach.

Panel **Tailscale** łączy i rozłącza twoją sieć tailnet (prywatną sieć, którą Tailscale tworzy z twoich maszyn), przełącza między kontami i wybiera węzeł wyjściowy, maszynę, przez którą wychodzi twój ruch internetowy (na tej liście pojawiają się zarówno twoje własne maszyny, jak i regiony Mullvad).

Przegląda też twoje maszyny. Gdy jedna jest wybrana, `s` wysyła do niej pliki przez Taildrop, transfer plików Tailscale, co jest najszybszym sposobem przesłania pliku na telefon lub innego laptopa. `c` kopiuje adres IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. Na każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz klikać. To samo z terminala to `omarchy tailscale send <machine> [file...]`. Zobacz [sieć](36-networking.md), aby dowiedzieć się więcej.

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca wykorzystałeś, i wyświetla ostatnio zsynchronizowane pliki.

Usunięcie którejkolwiek usługi zabiera jej widżet z powrotem z górnego paska.

## Dźwięk i Bluetooth

Dwa panele obejmują wszystko, co dotyczy tego, co słyszysz i co słyszy ciebie: Audio na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba otwierają się też z ich ikon na górnym pasku.

### Podłączanie słuchawek, głośników, myszy i klawiatur Bluetooth

1. Przełącz urządzenie w tryb parowania. Zwykle jest to długie naciśnięcie jego przycisku zasilania lub Bluetooth, aż światełko zacznie migać.
2. Otwórz panel Bluetooth za pomocą `Super + Ctrl + B`. Skanuje, gdy tylko się otworzy. Jeśli Bluetooth jest wyłączony, najpierw włącz go w panelu.
3. Znajdź urządzenie w sekcji _AVAILABLE_ i naciśnij _Pair_.

To wszystko. Urządzenie przesuwa się do _CONNECTED_ i od tej pory łączy się ponownie samo, gdy jest włączone w pobliżu. Pozostaje w panelu w sekcji _PAIRED_, gdy jest z dala, gdzie możesz je ręcznie _Connect_, _Disconnect_ lub _Forget_, aby zacząć od nowa.

Jeśli dźwięk nadal wychodzi z laptopa po podłączeniu słuchawek, wybierz je jako wyjście w panelu Audio.

### Wybieranie, skąd wychodzi dźwięk i dokąd trafia

Panel Audio ma trzy części:

- _OUTPUT_ ma głośność i każde miejsce, do którego może trafić dźwięk: głośniki laptopa, słuchawki, monitor przez HDMI, głośnik Bluetooth. Kliknij jedno, aby wysłać wszystko tam, w tym to, co już jest odtwarzane. AirPods z redukcją szumów pokazują też tutaj swoją baterię i trzy tryby słuchania: _Noiseless_ odgradza cię od świata, _Adaptive_ dostosowuje się do niego, a _Transparent_ go wpuszcza.
- _INPUT_ robi to samo dla mikrofonów.
- _SOURCES_ wyświetla każdą aplikację, która teraz wydaje dźwięk, z jej własną głośnością, więc możesz ściszyć jedną kartę przeglądarki lub grę bez ruszania reszty. Pojawia się tylko wtedy, gdy coś jest odtwarzane.

Na klawiaturze klawisze głośności i wyciszenia robią to, czego się spodziewasz, a `Alt` z podgłaśnianiem lub ściszaniem porusza się drobniejszymi krokami. `Shift + Mute` przeskakuje do następnego wyjścia, co jest szybkim sposobem przełączania między głośnikami a słuchawkami. Klawisz wyciszenia mikrofonu wycisza mikrofon.

### Z terminala

| Polecenie | Co robi |
| --- | --- |
| `omarchy bluetooth status` | Czy Bluetooth jest włączony i co jest podłączone |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamiętywane po ponownych uruchomieniach |
| `omarchy bluetooth scan` | Szukaj urządzeń w pobliżu |
| `omarchy bluetooth pair "AirPods Pro"` | Sparuj, zaufaj i połącz urządzenie, po nazwie lub adresie |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To samo co przyciski panelu |
| `omarchy audio output switch` | Przeskocz do następnego wyjścia |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Głośność lub `+1` i `-1` dla drobnych kroków |
| `omarchy audio input mute` | Wycisz lub wyłącz wyciszenie mikrofonu |

Jeśli dźwięk lub Bluetooth całkowicie przestaną działać, zobacz [rozwiązywanie problemów](50-troubleshooting.md).

## Wskaźniki

Mała grupa na środku to widżet wskaźników. Są to glify stanu dla trybów, które włączyłeś: nie przeszkadzać, światło nocne, oczekujące [przypomnienie](13-reminders.md), aktywne nagrywanie ekranu i czuwanie, plus czerwone ostrzeżenia, gdy włączone jest sudo bez hasła lub [logowanie bez hasła](49-security.md#passwordless-login). Rozświetlają się, gdy tryb jest aktywny, a w przeciwnym razie nie przeszkadzają. Najedź tuż obok nich, tam gdzie siedziałyby nieaktywne, a te wyłonią się przyciemnione, więc możesz kliknąć jeden, aby go włączyć, bez znajomości jego skrótu klawiszowego. Kliknięcie aktywnego wyłącza go z powrotem. Jeszcze jeden jest tylko od stanu: sesja zdalna świeci na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff. Same tryby są opisane w sekcji [przełączniki](16-toggles-idle-screensaver.md).

Jeśli wolałbyś, aby były zawsze widoczne, ustaw `alwaysShow` na `true` we wpisie `omarchy.indicators` w [pliku konfiguracyjnym](#the-config-file). A jeśli zależy ci tylko na niektórych z nich, wypisz te, które chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widżet wskaźników, więc różne sekcje mogą pokazywać różne podzbiory.

## Przestawianie paska

Nie musisz otwierać pliku konfiguracyjnego, aby coś przenieść. Robisz to myszą:

- **Przenieś pasek.** Chwyć pusty kawałek paska wokół środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek tam się przeniesie. Lewa, prawa, górna i dolna działają, a każdy widżet się dostosowuje (pionowe paski wracają do kompaktowych form z samymi ikonami). Kliknięcie i przytrzymanie zaczyna to samo przeciąganie.
- **Zmień jego tło.** Kliknij dwukrotnie lewym przyciskiem ten sam pusty obszar, aby przełączyć tło paska z przezroczystego na szkliste i nieprzezroczyste.
- **Przenieś widżet.** Przeciągnij dowolny widżet, aby zmienić jego kolejność lub wrzucić go do innej sekcji. Pozostałe widżety rozsuwają się, aby zrobić miejsce tam, gdzie wyląduje.

Środek paska to pudełko: cokolwiek w nim jest, pozostaje wyśrodkowane jako jedna grupa, a widżety po obu jego stronach trzymają się jego krawędzi. Gdy przeciągasz widżet, pudełko pokazuje się jako obrys lub linia przez pasek, gdy jest puste, i możesz upuścić do niego lub obok niego. Gdy upuszczenie wylądowałoby w pudełku, pudełko rośnie, aby przyjąć widżet.

Widżet, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady zasobnika: przeciągnij go na zasobnik, a szuflada otworzy się, aby go przyjąć. Siedzi tam po ikonach aplikacji, pojawia się za każdym razem, gdy pojawia się szuflada, i trzyma swoją szufladę otwartą, gdy jego panel jest otwarty. Przeciągnij go z powrotem na pasek, aby go przywrócić.

Jeśli wolałbyś wybrać z menu, _Appearance > Menu Bar_ ma pozycję, a _Background_ wybiera, jak pasek jest rysowany: _Opaque_, _Glassy_ (przezroczysty, z rozmyciem tego, co jest za nim) lub _Clear_.

Te same rzeczy mają polecenia, co jest tym, czego chcesz do konfiguracji [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Aby dodać lub usunąć widżet całkowicie, użyj poleceń wtyczek. `omarchy plugin list` wypisuje każdy widżet, który zna powłoka, wraz z jego id, a potem:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Pasek zadań albo pasek menu

Trzy kolejne widżety są wbudowane i domyślnie wyłączone, dla paska, który działa jak ten na komputerze, z którego przyszedłeś. Pokazują się na pasku wzdłuż góry lub dołu.

| Widżet | Co to jest | Włącz go |
| --- | --- | --- |
| Lista okien | Okna przestrzeni roboczej według ikony i tytułu. Kliknij jedno, aby je skupić lub zminimalizować to, w którym jesteś; kliknięcie środkowym przyciskiem je zamyka | `omarchy plugin enable omarchy.window-list` |
| Pasek menu | Menu dla aplikacji, w której jesteś, i jej okien oraz jedno dla systemu, gdy menu Omarchy nie jest na pasku | `omarchy plugin enable omarchy.menu-bar` |
| Tytuł ekranu | Wersja Omarchy i wolna pamięć | `omarchy plugin enable omarchy.screen-title` |

Lista okien i pasek menu przywracają też zminimalizowane okna, więc przy włączonym którymkolwiek z nich możesz wyłączyć dock i nadal minimalizować.

Menu Omarchy może mieć słowo obok swojego logo, na przykład Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ukrywanie paska

`Super + Shift + Space` wyłącza pasek i włącza go z powrotem. Panele i skróty klawiszowe nadal działają, po prostu odzyskujesz piksele. Jest to też w menu w _Appearance > Menu Bar > Hide_.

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

Każdy widżet to jeden wpis w jednej z pięciu tablic układu, a jego ustawienia siedzą w tym wpisie. Nie ma osobnego pliku ustawień ani podobiektu `config`. Zegarowe `format`, `formatAlt` (to, do czego przełącza kliknięcie prawym przyciskiem) i `verticalFormat` żyją właśnie tam, w `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` trzymają się obu stron pudełka, dzięki czemu zegar pozostaje dokładnie na środku, nawet gdy pogoda i plakietka aktualizacji przychodzą i odchodzą. Umieść więcej niż jeden widżet w `center`, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada, którą warto sobie przyswoić: **gdy masz własny `shell.json`, to on się liczy**. Dopóki niczego nie dostosujesz, powłoka czyta domyślny plik Omarchy. W chwili, gdy przeciągniesz widżet, uruchomisz `omarchy bar` lub sam wyedytujesz plik, jest twój. Omarchy nie scala swoich ustawień domyślnych z twoim plikiem, więc nowe domyślne widżety w przyszłych wydaniach Omarchy nie pojawią się na twoim pasku automatycznie. `omarchy bar defaults` przywraca dostarczony układ, kiedykolwiek chcesz mieć czystą kartkę.

Ten sam plik przechowuje też twoje czasy bezczynności na najwyższym poziomie, poza kluczem `bar`. Zobacz [bezczynność](16-toggles-idle-screensaver.md#idle).
