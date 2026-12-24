# Górny pasek

Pasek wzdłuż górnej krawędzi ekranu to górny pasek. Pokazuje Twoje przestrzenie robocze, zegar oraz stan dźwięku, sieci, baterii i całej reszty, a każda ikona na nim otwiera panel, w którym zmieniasz te rzeczy. To jedyny element pulpitu, który zawsze jest na ekranie, więc warto wiedzieć, co robią wszystkie te małe glify.

Górny pasek jest częścią powłoki Omarchy, tego jednego programu, który rysuje też menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. Dlatego idealnie współgra motywem ze wszystkim innym i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

## Co jest na nim domyślnie

Górny pasek ma trzy sekcje:

- **Lewa:** logo Omarchy (które otwiera menu Omarchy) oraz wskaźniki przestrzeni roboczych.
- **Środek:** [wskaźniki](#indicators) stanu, zegar, Elsewhen (zegar światowy), pogoda oraz plakietka aktualizacji Omarchy.
- **Prawa:** zasobnik systemowy (ikony działających aplikacji), układ klawiatury, agenci, bluetooth, dźwięk, sieć, wyświetlacz i zasilanie.

![Lewa strona górnego paska: logo Omarchy i numery przestrzeni roboczych](images/top-bar-left.webp)
![Środek górnego paska: wskaźniki stanu, zegar, zegar światowy i pogoda](images/top-bar-center.webp)

![Prawa strona górnego paska: zasobnik, a potem agenci, bluetooth, dźwięk, wyświetlacz, sieć i zasilanie](images/top-bar-right.webp)

Kilka z nich pokazuje się tylko wtedy, gdy ma coś do powiedzenia:

- Układ klawiatury pojawia się tylko wtedy, gdy masz skonfigurowany więcej niż jeden układ lub metodę wprowadzania.
- Plakietka aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy.
- Po prawej stronie pojawia się widget kamery, gdy kamera internetowa jest w użyciu, z ustawieniami gamma, kontrastu i nasycenia jej obrazu.
- Po prawej stronie pojawia się widget Shure MV7+, gdy ten mikrofon jest podłączony.

## Klikanie

Prawie każdy widget robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest ta część, którą ludzie pomijają: prawy i środkowy przycisk to miejsca, w których kryje się sporo dobrego.

| Widget | Lewy | Prawy | Środek / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Przestrzenie robocze | Przejdź do tej przestrzeni roboczej na tym monitorze | — | Przewijanie: następna/poprzednia przestrzeń robocza |
| Zegar | Wyskakujące okienko kalendarza | Przełącz format etykiety | Środek: wybór strefy czasowej |
| Zegar światowy | Panel zegara światowego | Odśwież | Środek: odśwież |
| Pogoda | Wyskakujące okienko prognozy | Pełna pogoda jako powiadomienie | Środek: odśwież |
| Dźwięk | Panel dźwięku | Wycisz | Środek: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środek: panel dźwięku · przewijanie: głośność wejścia |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Przełącz radio | — |
| Wyświetlacz | Panel wyświetlacza | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz procent baterii | — |
| Media | Odtwórz/wstrzymaj | Wyskakujące okienko okładki | Środek: następny · przewijanie: poprzedni/następny |
| Agenci | Panel agentów | Uruchom swojego agenta | Środek: odśwież zużycie |
| Zasobnik | Najedź, aby odsłonić szufladę | Prawy przycisk na strzałce, aby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko z tej tabeli jest na Twoim górnym pasku od razu po wyjęciu z pudełka. Widget multimediów (co właśnie gra, z przewijanym utworem i wykonawcą) oraz widget mikrofonu są wbudowane, ale domyślnie wyłączone. Dodaj je, jeśli ich chcesz, tak jak opisano w sekcji [przearanżowanie paska](#rearranging-the-bar).

## Panele

Kliknięcie ikony na górnym pasku otwiera panel, czyli porządne wyskakujące okienko ze suwakami, listami i nawigacją z klawiatury, a nie podpowiedź. Każdy ma też skrót klawiszowy, więc nigdy nie musisz celować w 16-pikselowy glif:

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

Panele nie są tylko odczytami. To miejsca, w których naprawdę robisz daną rzecz:

- **Dźwięk** ma główny suwak głośności, wybór urządzenia wyjściowego i mikser dla poszczególnych aplikacji, więc możesz ściszyć tę jedną kartę przeglądarki, nie dotykając całej reszty.
- **Sieć** skanuje w poszukiwaniu Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wyświetla Twoje urządzenia wraz z łączeniem/rozłączaniem i poziomami baterii. Parowanie nowego urządzenia opisano w sekcji [dźwięk i Bluetooth](#sound-and-bluetooth).
- **Zasilanie** pokazuje naładowanie, rozmiar i kondycję baterii oraz ile baterii zużył ostatni sen. Wykreśla ostatnie 24 godziny poziomu baterii i czasu na zasilaniu (najedź na godzinę, aby zobaczyć, ile zużyła) obok czasu z włączonym ekranem. Ogranicza też ładowanie, aby oszczędzać baterię (z jednorazowym doładowaniem do 100% na czas podróży), i przełącza profile zasilania (pamięta osobny wybór dla baterii i AC).
- **Wyświetlacz** pokazuje jeden wyświetlacz naraz, z jego jasnością, rozmiarem tekstu, skalą, rozdzielczością i częstotliwością odświeżania. Przy więcej niż jednym ekranie mapa poniżej pokazuje je wszystkie w ich względnych rozmiarach: przeciągnij jeden obok drugiego, aby je ułożyć, kliknij jeden prawym przyciskiem, aby go obrócić, albo przełącz całą konfigurację między Rozszerz a Klonuj. Więcej znajdziesz w sekcji [monitory](34-monitors.md).
- **Zegar** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem między miesiącami.
- **Zegar światowy** trzyma jeden wiersz na miasto, z jego pogodą i tym, jak mija jego dzień. Wyszukiwanie znajduje też miejscowości, a nie tylko strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie New York. Jeśli linia na górze podaje złe miasto, kliknij ją i powiedz, gdzie jesteś. Wybierz miejsce w innej strefie czasowej, a zegar systemowy też tam się przeniesie, co przydaje się w podróży. Najedź na miasto i kliknij przycisk osoby, aby powiedzieć, kto tam mieszka: zwykłe imiona albo uchwyty GitHub poprzedzone `@`, aby zabrać ze sobą ich twarze.

Każdy panel obsługuje klawiaturę równie dobrze jak mysz: strzałki poruszają, `Return` aktywuje, `Tab` przechodzi do sąsiedniego panelu, a `Esc` zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając zasobnik, ponieważ nie ma on własnego panelu. Dzięki temu numer odpowiada ikonie, na którą byś wskazał.

### Tailscale i Dropbox

Jeszcze dwa widgety pojawiają się na górnym pasku dopiero po zainstalowaniu pasującej usługi z _Install > Service_, i oba robią więcej niż tylko raportują stan. Same usługi znajdziesz w sekcji [aplikacje i usługi komercyjne](22-commercial-apps-services.md).

Panel **Tailscale** łączy i rozłącza Twój tailnet (prywatną sieć, którą Tailscale tworzy z Twoich maszyn), przełącza między kontami i wybiera węzeł wyjściowy, maszynę, przez którą wychodzi Twój ruch internetowy (na tej liście pokazują się zarówno Twoje własne maszyny, jak i regiony Mullvad).

Przegląda też Twoje maszyny. Gdy jedna jest wybrana, `s` wysyła do niej pliki przez Taildrop, transfer plików Tailscale, co jest najszybszym sposobem przeniesienia pliku na telefon lub inny laptop. `c` kopiuje adres IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. Na każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz klikać. To samo z terminala to `omarchy tailscale send <machine> [file...]`. Więcej znajdziesz w sekcji [sieć](36-networking.md).

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca wykorzystałeś, i wyświetla ostatnio zsynchronizowane pliki.

Usunięcie którejkolwiek usługi zdejmuje jej widget z powrotem z górnego paska.

## Dźwięk i Bluetooth

Dwa panele obejmują wszystko, co dotyczy tego, co słyszysz i co słyszy Ciebie: Dźwięk pod `Super + Ctrl + A` i Bluetooth pod `Super + Ctrl + B`. Oba otwierają się też z ich ikon na górnym pasku.

### Podłączanie słuchawek, głośników, myszy i klawiatur Bluetooth

1. Przełącz urządzenie w tryb parowania. Zwykle jest to długie naciśnięcie jego przycisku zasilania lub Bluetooth, aż lampka zacznie migać.
2. Otwórz panel Bluetooth skrótem `Super + Ctrl + B`. Skanuje, gdy tylko się otworzy. Jeśli Bluetooth jest wyłączony, najpierw włącz go w panelu.
3. Znajdź urządzenie w sekcji _AVAILABLE_ i naciśnij _Pair_.

To wszystko. Urządzenie przenosi się do sekcji _CONNECTED_, a od tej pory samo łączy się ponownie, gdy jest włączone w pobliżu. Gdy jest z dala, zostaje w panelu w sekcji _PAIRED_, gdzie możesz je ręcznie _Connect_, _Disconnect_ albo _Forget_, aby zacząć od nowa.

Jeśli po podłączeniu słuchawek dźwięk nadal wydobywa się z laptopa, wybierz je jako wyjście w panelu Dźwięk.

### Wybieranie, skąd dźwięk wychodzi i dokąd wchodzi

Panel Dźwięk ma trzy części:

- _OUTPUT_ ma głośność i każde miejsce, do którego może trafić dźwięk: głośniki laptopa, słuchawki, monitor przez HDMI, głośnik Bluetooth. Kliknij jedno, aby wysłać tam wszystko, łącznie z tym, co już gra.
- _INPUT_ robi to samo dla mikrofonów.
- _SOURCES_ wyświetla każdą aplikację, która właśnie wydaje dźwięk, z jej własną głośnością, więc możesz ściszyć jedną kartę przeglądarki albo grę, nie dotykając reszty. Pokazuje się tylko wtedy, gdy coś gra.

Na klawiaturze klawisze głośności i wyciszenia robią to, czego się spodziewasz, a `Alt` z podgłaśnianiem lub ściszaniem porusza się drobniejszymi krokami. `Shift + Mute` przeskakuje do następnego wyjścia, co jest szybkim sposobem przełączania między głośnikami a słuchawkami. Klawisz wyciszenia mikrofonu wycisza mikrofon.

### Z terminala

| Polecenie | Co robi |
| --- | --- |
| `omarchy bluetooth status` | Czy Bluetooth jest włączony i co jest połączone |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamiętywane po ponownych uruchomieniach |
| `omarchy bluetooth scan` | Szukaj urządzeń w pobliżu |
| `omarchy bluetooth pair "AirPods Pro"` | Sparuj, zaufaj i połącz urządzenie, po nazwie lub adresie |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To samo co przyciski w panelu |
| `omarchy audio output switch` | Przeskocz do następnego wyjścia |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Głośność albo `+1` i `-1` dla drobnych kroków |
| `omarchy audio input mute` | Wycisz lub wyłącz wyciszenie mikrofonu |

Jeśli dźwięk lub Bluetooth całkowicie przestaną działać, zobacz [rozwiązywanie problemów](50-troubleshooting.md).

## Wskaźniki

Mały klaster na środku to widget wskaźników. Są to glify stanu dla włączonych przez Ciebie trybów: nie przeszkadzać, światło nocne, oczekujące [przypomnienie](13-reminders.md), aktywne nagrywanie ekranu i nie zasypiaj, a do tego czerwone ostrzeżenia, gdy włączone jest sudo bez hasła lub [logowanie bez hasła](49-security.md#passwordless-login). Podświetlają się, gdy tryb jest aktywny, a poza tym nie wchodzą w drogę. Najedź tuż obok nich, tam gdzie siedziałyby nieaktywne, a te pojawią się przyciemnione, więc możesz kliknąć jeden, aby go włączyć, nie znając jego skrótu klawiszowego. Kliknięcie aktywnego wyłącza go z powrotem. Jeszcze jeden jest tylko od stanu: sesja zdalna świeci się na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff. Same tryby opisano w sekcji [przełączniki](16-toggles-idle-screensaver.md).

Jeśli wolisz, aby były zawsze widoczne, ustaw `alwaysShow` na `true` we wpisie `omarchy.indicators` w [pliku konfiguracyjnym](#the-config-file). A jeśli zależy Ci tylko na niektórych z nich, wypisz te, które chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widget wskaźników, więc różne sekcje mogą pokazywać różne podzbiory.

## Przearanżowanie paska

Nie musisz otwierać pliku konfiguracyjnego, aby coś przenieść. Robisz to myszą:

- **Przenieś pasek.** Chwyć pusty fragment paska wokół środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek tam się przeniesie. Działają lewa, prawa, górna i dolna, a każdy widget się dostosowuje (pionowe paski przechodzą na kompaktowe formy tylko z ikonami). Kliknięcie i przytrzymanie rozpoczyna to samo przeciąganie.
- **Zmień jego tło.** Kliknij dwukrotnie lewym przyciskiem tę samą pustą przestrzeń, aby przełączać tło paska z przezroczystego na szkliste i nieprzezroczyste.
- **Przenieś widget.** Przeciągnij dowolny widget, aby zmienić jego kolejność albo wrzucić go do innej sekcji. Pozostałe widgety rozsuną się, aby zrobić miejsce tam, gdzie wyląduje.

Środek paska to pudełko: wszystko, co w nim jest, zostaje wyśrodkowane jako jedna grupa, a widgety po obu jego stronach zwisają z jego krawędzi. Gdy przeciągasz widget, pudełko pokazuje się jako kontur, albo jako linia w poprzek paska, gdy jest puste, i możesz upuścić widget do niego albo obok niego. Gdy upuszczenie wylądowałoby w pudełku, pudełko rośnie, aby przyjąć widget.

Widget, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady zasobnika: przeciągnij go na zasobnik, a szuflada otworzy się, aby go przyjąć. Siedzi tam za ikonami aplikacji, pokazuje się za każdym razem, gdy pokazuje się szuflada, i trzyma swoją szufladę otwartą, gdy jego panel jest otwarty. Przeciągnij go z powrotem na pasek, aby go tam przywrócić.

Jeśli wolisz wybrać z menu, _Appearance > Menu Bar_ ma pozycję, a _Background_ wybiera, jak pasek jest rysowany: _Opaque_, _Glassy_ (przezroczyste, z rozmyciem tego, co za nim) albo _Clear_.

Te same rzeczy mają polecenia, a to właśnie chcesz mieć w konfiguracji [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Aby dodać lub usunąć widget całkowicie, użyj poleceń wtyczek. `omarchy plugin list` wypisuje każdy widget, który zna powłoka, wraz z jego id, a potem:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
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

Każdy widget to jeden wpis w jednej z pięciu tablic układu, a jego ustawienia siedzą bezpośrednio w tym wpisie. Nie ma osobnego pliku ustawień ani podobiektu `config`. `format`, `formatAlt` (to, do czego przełącza prawy przycisk) i `verticalFormat` zegara mieszkają właśnie tam, w `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` zwisają po obu stronach pudełka, i właśnie dlatego zegar zostaje dokładnie na środku, nawet gdy pogoda i plakietka aktualizacji przychodzą i odchodzą. Umieść więcej niż jeden widget w `center`, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada, którą warto sobie przyswoić: **gdy masz już własny `shell.json`, to on się liczy**. Dopóki niczego nie dostosujesz, powłoka czyta domyślny plik Omarchy. W chwili, gdy przeciągniesz widget, uruchomisz `omarchy bar` albo sam edytujesz plik, jest Twój. Omarchy nie scala swoich ustawień domyślnych z Twoim plikiem, więc nowe domyślne widgety w przyszłych wydaniach Omarchy nie pojawią się na Twoim pasku automatycznie. `omarchy bar defaults` przywraca dostarczony układ, kiedykolwiek chcesz mieć czystą kartę.

Ten sam plik przechowuje też Twoje czasy bezczynności na najwyższym poziomie, poza kluczem `bar`. Zobacz [bezczynność](16-toggles-idle-screensaver.md#idle).
