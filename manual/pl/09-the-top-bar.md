# Górny pasek

Pasek wzdłuż górnej krawędzi ekranu to górny pasek. Pokazuje twoje przestrzenie robocze, zegar oraz stan dźwięku, sieci, baterii i całej reszty, a każda ikona na nim otwiera panel, w którym zmieniasz te rzeczy. To jedyny element pulpitu, który zawsze jest na ekranie, więc warto wiedzieć, co robią wszystkie te małe glify.

Górny pasek jest częścią powłoki Omarchy, tego jednego programu, który rysuje też menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. Dlatego idealnie współgra motywem z całą resztą i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

## Co jest na nim domyślnie

Górny pasek ma trzy sekcje:

- **Po lewej:** logo Omarchy (które otwiera menu Omarchy) i wskaźniki przestrzeni roboczych.
- **Pośrodku:** [wskaźniki](#indicators) stanu, zegar, Elsewhen (zegar światowy), pogoda i plakietka aktualizacji Omarchy.
- **Po prawej:** zasobnik systemowy (ikony działających aplikacji), układ klawiatury, agenci, bluetooth, dźwięk, sieć, ekran i zasilanie.

![Lewa część górnego paska: logo Omarchy i numery przestrzeni roboczych](images/top-bar-left.webp)
![Środek górnego paska: wskaźniki stanu, zegar, zegar światowy i pogoda](images/top-bar-center.webp)

![Prawa część górnego paska: zasobnik, a potem agenci, bluetooth, dźwięk, ekran, sieć i zasilanie](images/top-bar-right.webp)

Kilka z nich pojawia się tylko wtedy, gdy ma coś do powiedzenia:

- Układ klawiatury pojawia się tylko wtedy, gdy skonfigurowałeś więcej niż jeden układ lub metodę wprowadzania.
- Plakietka aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy.
- Po prawej pojawia się widget kamery, gdy twoja kamera internetowa jest w użyciu, z gammą, kontrastem i nasyceniem jej obrazu.
- Po prawej pojawia się widget Shure MV7+, gdy ten mikrofon jest podłączony.

## Klikanie

Niemal każdy widget robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest część, którą ludzie przegapiają: prawy i środkowy przycisk to miejsca, w których kryje się wiele dobrych rzeczy.

| Widget | Lewy | Prawy | Środkowy / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Przestrzenie robocze | Skup się na tej przestrzeni roboczej na tym monitorze | — | Przewijanie: następna/poprzednia przestrzeń robocza |
| Zegar | Wyskakujące okienko kalendarza | Przełączaj format etykiety | Środkowy: wybierak strefy czasowej |
| Zegar światowy | Panel zegara światowego | Odśwież | Środkowy: odśwież |
| Pogoda | Wyskakujące okienko prognozy | Pełna pogoda jako powiadomienie | Środkowy: odśwież |
| Dźwięk | Panel dźwięku | Wycisz | Środkowy: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środkowy: panel dźwięku · przewijanie: głośność wejścia |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Przełącz radio | — |
| Ekran | Panel ekranu | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz procent baterii | — |
| Multimedia | Odtwórz/wstrzymaj | Wyskakujące okienko okładki | Środkowy: następny · przewijanie: poprzedni/następny |
| Agenci | Panel agentów | Uruchom swojego agenta | Środkowy: odśwież zużycie |
| Zasobnik | Najedź, żeby odkryć szufladę | Prawy na strzałce, żeby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko z tej tabeli jest od razu na twoim górnym pasku. Widget multimediów (co właśnie gra, z przewijającym się utworem i wykonawcą) i widget mikrofonu są wbudowane, ale domyślnie wyłączone. Dodaj je, jeśli ich chcesz, tak jak opisano pod [przestawianie paska](#rearranging-the-bar).

## Panele

Kliknięcie ikony na górnym pasku otwiera panel, czyli porządne wyskakujące okienko ze suwakami, listami i nawigacją z klawiatury, a nie podpowiedź. Każdy ma też skrót, więc nigdy nie musisz celować w 16-pikselowy glif:

| Skrót | Panel |
| --- | --- |
| `Super + Ctrl + A` | Dźwięk |
| `Super + Ctrl + N` | Sieć |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ekran |
| `Super + Ctrl + P` | Zasilanie |
| `Super + Ctrl + Alt + D` | Kalendarz |
| `Super + Ctrl + Alt + E` | Zegar światowy |
| `Super + Ctrl + X` | Agenci |
| `Super + Ctrl + 1-9` | Przełącz n-ty panel w prawej sekcji |

Bluetooth, Dźwięk, Ekran i Zasilanie są też w menu Omarchy pod _Setup > Hardware_, a Wi-Fi pod _Setup > Network_, każdy tak długo, jak jego ikona jest na pasku.

Panele nie są tylko odczytami. To miejsca, w których naprawdę robisz tę rzecz:

- **Dźwięk** ma główny suwak głośności, wybierak urządzenia wyjściowego i mikser dla poszczególnych aplikacji, więc możesz ściszyć tę jedną kartę przeglądarki, nie dotykając całej reszty.
- **Sieć** skanuje w poszukiwaniu Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wyświetla listę twoich urządzeń z podłączaniem/rozłączaniem i poziomami baterii. Parowanie nowego urządzenia opisano pod [dźwięk i Bluetooth](#sound-and-bluetooth).
- **Zasilanie** pokazuje naładowanie, rozmiar i kondycję twojej baterii oraz ile baterii zużyło ostatnie uśpienie. Wykreśla ostatnie 24 godziny poziomu baterii i czasu na zasilaniu (najedź na godzinę, żeby zobaczyć, ile zużyła) obok twojego czasu z włączonym ekranem. Ogranicza też ładowanie, żeby oszczędzać baterię (z jednorazowym doładowaniem do 100% na czas podróży), i przełącza profile zasilania (pamięta osobny wybór dla baterii i dla AC).
- **Ekran** pokazuje jeden ekran naraz, z jego jasnością, rozmiarem tekstu, skalą, rozdzielczością i częstotliwością odświeżania. Przy więcej niż jednym ekranie mapa poniżej pokazuje je wszystkie w ich względnych rozmiarach: przeciągnij jeden obok drugiego, żeby je ustawić, kliknij jeden prawym przyciskiem, żeby go obrócić, albo przełącz całą konfigurację między Extend i Mirror. Zobacz [monitory](34-monitors.md), żeby dowiedzieć się więcej.
- **Zegar** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem po miesiącach.
- **Zegar światowy** trzyma wiersz dla każdego miasta, z jego pogodą i tym, jak mija jego dzień. Wyszukiwanie znajduje miejscowości, a także strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie Nowy Jork. Jeśli linia na górze podaje złe miasto, kliknij ją i powiedz, gdzie jesteś. Wybierz miejsce w innej strefie czasowej, a zegar systemowy też się tam przeniesie, co jest przydatne w podróży. Najedź na miasto i kliknij przycisk osoby, żeby powiedzieć, kto tam mieszka: zwykłe imiona, albo identyfikatory GitHub z `@`, żeby zabrać ze sobą ich twarze.

Każdy panel obsługuje klawiaturę tak samo jak mysz: strzałki się poruszają, `Return` aktywuje, `Tab` przechodzi do sąsiedniego panelu, a `Esc` zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając zasobnik, ponieważ nie ma własnego panelu. Numer odpowiada więc ikonie, na którą byś wskazał.

### Tailscale i Dropbox

Dwa kolejne widgety pojawiają się na górnym pasku dopiero, gdy zainstalujesz pasującą usługę z _Install > Service_, i oba robią więcej niż tylko informują o stanie. Zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md), żeby dowiedzieć się więcej o samych usługach.

Panel **Tailscale** łączy i rozłącza twój tailnet (prywatną sieć, którą Tailscale tworzy z twoich maszyn), przełącza między kontami i wybiera węzeł wyjściowy, maszynę, przez którą wychodzi twój ruch internetowy (na tej liście pojawiają się zarówno twoje własne maszyny, jak i regiony Mullvad).

Przegląda też twoje maszyny. Gdy jedna jest wybrana, `s` wysyła do niej pliki przez Taildrop, transfer plików Tailscale, który jest najszybszym sposobem przeniesienia pliku na telefon albo inny laptop. `c` kopiuje IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. Na każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz kliknąć. To samo z terminala to `omarchy tailscale send <machine> [file...]`. Zobacz [sieć](36-networking.md), żeby dowiedzieć się więcej.

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca wykorzystałeś, i wyświetla listę ostatnio zsynchronizowanych plików.

Usunięcie którejkolwiek usługi zdejmuje jej widget z powrotem z górnego paska.

## Dźwięk i Bluetooth

Dwa panele obejmują wszystko, co dotyczy tego, co słyszysz i co słyszy ciebie: Dźwięk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba otwierają się też ze swoich ikon na górnym pasku.

### Podłączanie słuchawek, głośników, myszy i klawiatur Bluetooth

1. Przełącz urządzenie w tryb parowania. Zwykle jest to długie naciśnięcie jego przycisku zasilania lub Bluetooth, aż lampka zacznie migać.
2. Otwórz panel Bluetooth za pomocą `Super + Ctrl + B`. Skanuje, gdy tylko się otworzy. Jeśli Bluetooth jest wyłączony, najpierw włącz go w panelu.
3. Znajdź urządzenie pod _AVAILABLE_ i naciśnij _Pair_.

To wszystko. Urządzenie przesuwa się w górę do _CONNECTED_ i od tej pory samo łączy się ponownie, gdy jest włączone w pobliżu. Gdy jest z dala, zostaje w panelu pod _PAIRED_, gdzie możesz je ręcznie _Connect_, _Disconnect_ albo _Forget_, żeby zacząć od nowa.

Jeśli po podłączeniu słuchawek dźwięk nadal wychodzi z laptopa, wybierz je jako wyjście w panelu Dźwięk.

### Wybieranie, skąd wychodzi i dokąd trafia dźwięk

Panel Dźwięk ma trzy części:

- _OUTPUT_ ma głośność i każde miejsce, dokąd może pójść dźwięk: głośniki laptopa, słuchawki, monitor przez HDMI, głośnik Bluetooth. Kliknij jedno, żeby wysłać tam wszystko, łącznie z tym, co już gra. AirPods z redukcją szumów pokazują tu też swoją baterię i trzy tryby słuchania: _Noiseless_ odcina świat, _Adaptive_ dostosowuje się do niego, a _Transparent_ go wpuszcza.
- _INPUT_ robi to samo dla mikrofonów.
- _SOURCES_ wyświetla listę każdej aplikacji, która właśnie wydaje dźwięk, z własną głośnością, więc możesz ściszyć jedną kartę przeglądarki albo grę, nie dotykając reszty. Pojawia się tylko, gdy coś gra.

Na klawiaturze klawisze głośności i wyciszenia robią to, czego byś oczekiwał, a `Alt` z głośniej lub ciszej porusza się drobniejszymi krokami. `Shift + Mute` przeskakuje do następnego wyjścia, co jest szybkim sposobem przełączania się między głośnikami i słuchawkami. Klawisz wyciszenia mikrofonu wycisza mikrofon.

### Z terminala

| Polecenie | Co robi |
| --- | --- |
| `omarchy bluetooth status` | Czy Bluetooth jest włączony i co jest podłączone |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamiętywane po ponownych uruchomieniach |
| `omarchy bluetooth scan` | Szukaj urządzeń w pobliżu |
| `omarchy bluetooth pair "AirPods Pro"` | Paruj, ufaj i podłączaj urządzenie, po nazwie lub adresie |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To samo co przyciski panelu |
| `omarchy audio output switch` | Przeskocz do następnego wyjścia |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Głośność, albo `+1` i `-1` dla drobnych kroków |
| `omarchy audio input mute` | Wycisz lub wyłącz wyciszenie mikrofonu |

Jeśli dźwięk lub Bluetooth w ogóle przestaną działać, zobacz [rozwiązywanie problemów](50-troubleshooting.md).

## Wskaźniki

Mały klaster pośrodku to widget wskaźników. To glify stanu dla trybów, które włączyłeś: nie przeszkadzać, światło nocne, oczekujące [przypomnienie](13-reminders.md), aktywne nagrywanie ekranu i pozostawanie w czuwaniu, plus czerwone ostrzeżenia, gdy włączone jest sudo bez hasła lub [logowanie bez hasła](49-security.md#passwordless-login). Rozświetlają się, gdy tryb jest aktywny, a poza tym nie rzucają się w oczy. Najedź tuż obok nich, tam, gdzie siedziałyby nieaktywne, a te wyłonią się przygaszone, więc możesz kliknąć jeden, żeby go włączyć, nie znając jego skrótu. Kliknięcie aktywnego wyłącza go z powrotem. Jeszcze jeden służy tylko do informowania o stanie: sesja zdalna świeci się na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff. Same tryby opisano w [przełączniki](16-toggles-idle-screensaver.md).

Jeśli wolałbyś, żeby zawsze były widoczne, ustaw `alwaysShow` na `true` we wpisie `omarchy.indicators` w [pliku konfiguracyjnym](#the-config-file). A jeśli zależy ci tylko na niektórych z nich, wymień te, które chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widget wskaźników, więc różne sekcje mogą pokazywać różne podzbiory.

## Przestawianie paska

Nie musisz otwierać pliku konfiguracyjnego, żeby coś przesunąć. Robisz to myszą:

- **Przesuwanie paska.** Chwyć pusty kawałek paska wokół środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek się tam przeniesie. Lewa, prawa, górna albo dolna — wszystkie działają, a każdy widget się dostosowuje (pionowe paski wracają do kompaktowych form tylko z ikonami). Kliknięcie i przytrzymanie zaczyna to samo przeciąganie.
- **Zmiana jego tła.** Kliknij dwukrotnie lewym przyciskiem ten sam pusty obszar, żeby przełączać tło paska z przezroczystego na szkliste i na nieprzezroczyste.
- **Przesuwanie widgetu.** Przeciągnij dowolny widget, żeby zmienić jego kolejność albo wrzucić go do innej sekcji. Pozostałe widgety rozsuwają się, żeby zrobić miejsce tam, gdzie wyląduje.

Środek paska to pudełko: wszystko, co w nim jest, pozostaje wyśrodkowane jako jedna grupa, a widgety po obu jego stronach zwisają z jego krawędzi. Gdy przeciągasz widget, pudełko pokazuje się jako obrys, albo jako linia w poprzek paska, gdy jest puste, i możesz upuścić do niego albo obok niego. Gdy upuszczenie wylądowałoby w pudełku, pudełko rośnie, żeby przyjąć widget.

Widget, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady zasobnika: przeciągnij go na zasobnik, a szuflada otworzy się, żeby go przyjąć. Siedzi tam za ikonami aplikacji, pojawia się, gdy pojawia się szuflada, i trzyma swoją szufladę otwartą, gdy jego panel jest podniesiony. Przeciągnij go z powrotem na pasek, żeby go tam zwrócić.

Jeśli wolisz wybierać z menu, _Appearance > Menu Bar_ ma pozycję, a _Background_ wybiera, jak pasek jest rysowany: _Opaque_, _Glassy_ (przezroczysty, z rozmyciem tego, co jest za nim), albo _Clear_.

Te same rzeczy mają polecenia, a to jest to, czego chcesz do konfiguracji [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Żeby całkowicie dodać lub usunąć widget, użyj poleceń wtyczek. `omarchy plugin list` wypisuje każdy widget, który zna powłoka, wraz z jego id, a potem:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Pasek zadań albo pasek menu

Trzy kolejne widgety są wbudowane i domyślnie wyłączone, dla paska, który działa jak ten na komputerze, z którego przyszedłeś. Pokazują się na pasku wzdłuż góry albo dołu.

| Widget | Czym jest | Włącz go |
| --- | --- | --- |
| Lista okien | Okna przestrzeni roboczej po ikonie i tytule. Kliknij jedno, żeby się na nim skupić, albo żeby zminimalizować to, w którym jesteś; kliknięcie środkowym przyciskiem je zamyka | `omarchy plugin enable omarchy.window-list` |
| Pasek menu | Menu dla aplikacji, w której jesteś, i jej okien, oraz jedno dla systemu, gdy menu Omarchy nie jest na pasku | `omarchy plugin enable omarchy.menu-bar` |
| Tytuł ekranu | Wersja Omarchy i wolna pamięć | `omarchy plugin enable omarchy.screen-title` |

Lista okien i pasek menu przywracają też zminimalizowane okna. Bez żadnego z nich wyłączony dock wychodzi, gdy okno jest zminimalizowane.

Menu Omarchy może nieść słowo obok swojego logo, takie jak Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ukrywanie paska

`Super + Shift + Space` wyłącza pasek i włącza go z powrotem. Panele i skróty nadal działają, po prostu odzyskujesz piksele. Jest też w menu pod _Appearance > Menu Bar > Hide_.

## Plik konfiguracyjny

Wszystko jest przechowywane w `~/.config/omarchy/shell.json`, pod kluczem `bar`. Oto przycięta wersja:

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

Każdy widget to jeden wpis w jednej z pięciu tablic układu, a jego ustawienia siedzą w linii w tym wpisie. Nie ma osobnego pliku ustawień i nie ma podobiektu `config`. `format`, `formatAlt` (to, do czego przełącza kliknięcie prawym przyciskiem) i `verticalFormat` zegara żyją właśnie tam, w `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` zwisają po obu stronach pudełka, i tak zegar zostaje idealnie pośrodku, nawet gdy pogoda i plakietka aktualizacji przychodzą i odchodzą. Włóż do `center` więcej niż jeden widget, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada, którą warto przyswoić: **gdy masz własny `shell.json`, to on się liczy**. Dopóki niczego nie dostosujesz, powłoka czyta domyślny plik Omarchy. W chwili, gdy przeciągniesz widget, uruchomisz `omarchy bar` albo sam edytujesz plik, jest twój. Omarchy nie łączy swoich ustawień domyślnych z twoim plikiem, więc nowe domyślne widgety w przyszłych wydaniach Omarchy nie pojawią się automatycznie na twoim pasku. `omarchy bar defaults` przywraca dostarczony układ, kiedykolwiek chcesz mieć czystą kartę.

Ten sam plik trzyma też twoje czasy bezczynności na najwyższym poziomie, poza kluczem `bar`. Zobacz [bezczynność](16-toggles-idle-screensaver.md#idle).
