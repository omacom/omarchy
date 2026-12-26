# Górny pasek

Pasek wzdłuż górnej krawędzi ekranu to górny pasek. Pokazuje Twoje obszary robocze, zegar oraz stan dźwięku, sieci, baterii i reszty, a każda ikona na nim otwiera panel, w którym zmieniasz te rzeczy. To jedyny element pulpitu, który zawsze jest na ekranie, więc warto wiedzieć, co robią wszystkie te małe symbole.

Górny pasek jest częścią powłoki Omarchy, tego jednego programu, który rysuje też menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. Dlatego idealnie współgra tematycznie ze wszystkim innym i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

## Co jest na nim domyślnie

Górny pasek ma trzy sekcje:

- **Lewa:** logo Omarchy (które otwiera menu Omarchy) oraz wskaźniki obszarów roboczych.
- **Środek:** [wskaźniki](#indicators) stanu, zegar, Elsewhen (zegar światowy), pogodę i odznakę aktualizacji Omarchy.
- **Prawa:** tacka systemowa (ikony uruchomionych aplikacji), układ klawiatury, agenci, bluetooth, dźwięk, sieć, wyświetlacz i zasilanie.

![Lewa strona górnego paska: logo Omarchy i numery obszarów roboczych](images/top-bar-left.webp)
![Środek górnego paska: wskaźniki stanu, zegar, zegar światowy i pogoda](images/top-bar-center.webp)

![Prawa strona górnego paska: tacka, potem agenci, bluetooth, dźwięk, wyświetlacz, sieć i zasilanie](images/top-bar-right.webp)

Kilka z nich pojawia się tylko wtedy, gdy mają coś do powiedzenia:

- Układ klawiatury pojawia się tylko wtedy, gdy skonfigurowano więcej niż jeden układ lub metodę wprowadzania.
- Odznaka aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy.
- Widget kamery pojawia się po prawej stronie, gdy kamera internetowa jest używana, wraz z gammą, kontrastem i nasyceniem jej obrazu.
- Widget Shure MV7+ pojawia się po prawej stronie, gdy ten mikrofon jest podłączony.

## Klikanie

Niemal każdy widget robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest część, którą ludzie pomijają: pod prawym i środkowym przyciskiem kryje się wiele dobrych rzeczy.

| Widget | Lewy | Prawy | Środkowy / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Obszary robocze | Skup ten obszar roboczy na tym monitorze | — | Przewijanie: następny/poprzedni obszar roboczy |
| Zegar | Wyskakujące okienko kalendarza | Przełącz format etykiety | Środkowy: wybór strefy czasowej |
| Zegar światowy | Panel zegara światowego | Odśwież | Środkowy: odśwież |
| Pogoda | Wyskakujące okienko prognozy | Pełna pogoda jako powiadomienie | Środkowy: odśwież |
| Dźwięk | Panel dźwięku | Wycisz | Środkowy: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środkowy: panel dźwięku · przewijanie: głośność wejściowa |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Włącz/wyłącz radio | — |
| Wyświetlacz | Panel wyświetlacza | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz procent baterii | — |
| Multimedia | Odtwórz/wstrzymaj | Wyskakujące okienko okładki | Środkowy: następny · przewijanie: poprzedni/następny |
| Agenci | Panel agentów | Uruchom swojego agenta | Środkowy: odśwież użycie |
| Tacka | Najedź, aby odsłonić szufladę | Kliknij prawym przyciskiem strzałkę, aby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko z tej tabeli jest na Twoim górnym pasku od razu po wyjęciu z pudełka. Widget multimediów (co jest teraz odtwarzane, z przewijającym się utworem i artystą) oraz widget mikrofonu są oba wbudowane, ale domyślnie wyłączone. Dodaj je, jeśli chcesz, tak jak opisano w sekcji [przestawiania paska](#rearranging-the-bar).

## Panele

Kliknięcie ikony na górnym pasku otwiera panel, czyli porządne wyskakujące okienko ze suwakami, listami i nawigacją klawiaturą, a nie podpowiedź. Każdy ma też skrót klawiszowy, więc nigdy nie musisz celować w symbol o rozmiarze 16 pikseli:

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

Panele nie są tylko odczytami. To tam faktycznie robisz daną rzecz:

- **Dźwięk** ma główny suwak głośności, wybór urządzenia wyjściowego i mikser dla poszczególnych aplikacji, więc możesz ściszyć tę jedną kartę przeglądarki bez dotykania całej reszty.
- **Sieć** skanuje Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wyświetla listę Twoich urządzeń wraz z łączeniem/rozłączaniem i poziomami baterii. Parowanie nowego urządzenia opisano w sekcji [dźwięk i Bluetooth](#sound-and-bluetooth).
- **Zasilanie** pokazuje poziom naładowania, rozmiar i kondycję Twojej baterii oraz ile baterii zużył ostatni sen. Wykreśla ostatnie 24 godziny poziomu baterii i czasu na zasilaniu (najedź na godzinę, aby zobaczyć, ile zużyła) wraz z czasem włączenia ekranu. Ogranicza też ładowanie, aby oszczędzać baterię (z jednorazowym doładowaniem do 100% na czas podróży), oraz przełącza profile zasilania (zapamiętuje osobny wybór dla baterii i AC).
- **Wyświetlacz** pokazuje jeden wyświetlacz na raz, wraz z jego jasnością, rozmiarem tekstu, skalą, rozdzielczością i częstotliwością odświeżania. Przy więcej niż jednym ekranie mapa poniżej pokazuje je wszystkie w ich względnych rozmiarach: przeciągnij jeden obok drugiego, aby je ułożyć, kliknij jeden prawym przyciskiem, aby go obrócić, lub przełącz całą konfigurację między Extend a Mirror. Zobacz [monitory](34-monitors.md), aby dowiedzieć się więcej.
- **Zegar** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem między miesiącami.
- **Zegar światowy** utrzymuje wiersz dla każdego miasta, wraz z jego pogodą i tym, jak mija jego dzień. Wyszukiwanie znajduje miejscowości równie dobrze jak strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie New York. Jeśli wiersz na górze podaje złe miasto, kliknij go i powiedz, gdzie jesteś. Wybierz miejsce w innej strefie czasowej, a zegar systemowy też tam się przeniesie, co jest przydatne w podróży. Najedź na miasto i kliknij przycisk osoby, aby powiedzieć, kto tam mieszka: zwykłe imiona lub nazwy użytkowników `@` GitHub, aby dołączyć ich twarze.

Każdy panel obsługuje klawiaturę równie dobrze jak mysz: strzałki poruszają, `Return` aktywuje, `Tab` przechodzi do sąsiedniego panelu, a `Esc` zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając tackę, ponieważ nie ma własnego panelu. Numer odpowiada więc ikonie, na którą byś wskazał.

### Tailscale i Dropbox

Jeszcze dwa widgety pojawiają się na górnym pasku dopiero po zainstalowaniu pasującej usługi z _Install > Service_ i oba robią więcej niż raportowanie stanu. Zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md), aby dowiedzieć się więcej o samych usługach.

Panel **Tailscale** łączy i rozłącza Twoją sieć tailnet (prywatną sieć, którą Tailscale tworzy z Twoich maszyn), przełącza między kontami i wybiera węzeł wyjściowy, maszynę, przez którą wychodzi Twój ruch internetowy (na tej liście pojawiają się zarówno Twoje własne maszyny, jak i regiony Mullvad).

Przegląda też Twoje maszyny. Gdy jedna jest wybrana, `s` wysyła do niej pliki przez Taildrop, transfer plików Tailscale, co jest najszybszym sposobem przeniesienia pliku na telefon lub inny laptop. `c` kopiuje adres IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. Na każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz kliknąć. To samo z terminala to `omarchy tailscale send <machine> [file...]`. Zobacz [sieć](36-networking.md), aby dowiedzieć się więcej.

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca użyłeś, i wyświetla listę ostatnio zsynchronizowanych plików.

Usunięcie którejkolwiek usługi zdejmuje jej widget z powrotem z górnego paska.

## Dźwięk i Bluetooth

Dwa panele obejmują wszystko, co dotyczy tego, co słyszysz i co słyszy Ciebie: Dźwięk pod `Super + Ctrl + A` i Bluetooth pod `Super + Ctrl + B`. Oba otwierają się też z ich ikon na górnym pasku.

### Podłączanie słuchawek, głośników, myszy i klawiatur Bluetooth

1. Przełącz urządzenie w tryb parowania. To zwykle długie naciśnięcie jego przycisku zasilania lub Bluetooth, aż lampka zacznie migać.
2. Otwórz panel Bluetooth za pomocą `Super + Ctrl + B`. Skanuje, gdy tylko się otworzy. Jeśli Bluetooth jest wyłączony, najpierw włącz go w panelu.
3. Znajdź urządzenie pod _AVAILABLE_ i naciśnij _Pair_.

To wszystko. Urządzenie przesuwa się w górę do _CONNECTED_, a od tej pory samo łączy się ponownie, gdy jest włączone w pobliżu. Pozostaje w panelu pod _PAIRED_, gdy jest z dala, gdzie możesz je _Connect_ ręcznie, _Disconnect_ lub _Forget_, aby zacząć od nowa.

Jeśli po podłączeniu słuchawek dźwięk nadal wychodzi z laptopa, wybierz je jako wyjście w panelu Dźwięku.

### Wybieranie, skąd wychodzi i dokąd trafia dźwięk

Panel Dźwięku ma trzy części:

- _OUTPUT_ ma głośność i każde miejsce, do którego może trafić dźwięk: głośniki laptopa, słuchawki, monitor przez HDMI, głośnik Bluetooth. Kliknij jedno, aby wysłać wszystko tam, w tym to, co już jest odtwarzane. AirPods z redukcją szumów pokazują tu też swoją baterię i trzy tryby słuchania: _Noiseless_ odcina świat, _Adaptive_ dostosowuje się do niego, a _Transparent_ wpuszcza go.
- _INPUT_ robi to samo dla mikrofonów.
- _SOURCES_ wyświetla każdą aplikację, która właśnie wydaje dźwięk, z własną głośnością, więc możesz ściszyć jedną kartę przeglądarki lub grę bez dotykania reszty. Pojawia się tylko, gdy coś jest odtwarzane.

Na klawiaturze klawisze głośności i wyciszenia robią to, czego się spodziewasz, a `Alt` z podgłaśnianiem lub ściszaniem porusza się w mniejszych krokach. `Shift + Mute` przeskakuje do następnego wyjścia, co jest szybkim sposobem przełączania między głośnikami a słuchawkami. Klawisz wyciszenia mikrofonu wycisza mikrofon.

### Z terminala

| Polecenie | Co robi |
| --- | --- |
| `omarchy bluetooth status` | Czy Bluetooth jest włączony i co jest podłączone |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamiętywane między ponownymi uruchomieniami |
| `omarchy bluetooth scan` | Szukaj pobliskich urządzeń |
| `omarchy bluetooth pair "AirPods Pro"` | Sparuj, zaufaj i połącz urządzenie, według nazwy lub adresu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To samo co przyciski panelu |
| `omarchy audio output switch` | Przeskocz do następnego wyjścia |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Głośność, lub `+1` i `-1` dla drobnych kroków |
| `omarchy audio input mute` | Wycisz lub wyłącz wyciszenie mikrofonu |

Jeśli dźwięk lub Bluetooth w ogóle przestaną działać, zobacz [rozwiązywanie problemów](50-troubleshooting.md).

## Wskaźniki

Mała grupa na środku to widget wskaźników. To symbole stanu dla trybów, które włączyłeś: nie przeszkadzać, światło nocne, oczekujące [przypomnienie](13-reminders.md), aktywne nagrywanie ekranu i czuwanie, a także czerwone ostrzeżenia, gdy włączone jest sudo bez hasła lub [logowanie bez hasła](49-security.md#passwordless-login). Rozświetlają się, gdy tryb jest aktywny, a poza tym nie rzucają się w oczy. Najedź tuż obok nich, tam gdzie znajdowałyby się nieaktywne, a te pojawią się przyciemnione, więc możesz kliknąć jeden, aby go włączyć, bez znajomości jego skrótu klawiszowego. Kliknięcie aktywnego wyłącza go z powrotem. Jeszcze jeden jest tylko statusowy: sesja zdalna świeci się na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff. Same tryby opisano w [przełącznikach](16-toggles-idle-screensaver.md).

Jeśli wolisz, aby były zawsze widoczne, ustaw `alwaysShow` na `true` we wpisie `omarchy.indicators` w [pliku konfiguracyjnym](#the-config-file). A jeśli zależy Ci tylko na niektórych z nich, wypisz te, które chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widget wskaźników, więc różne sekcje mogą pokazywać różne podzbiory.

## Przestawianie paska

Nie musisz otwierać pliku konfiguracyjnego, aby coś przenieść. Robisz to myszą:

- **Przenieś pasek.** Chwyć pusty fragment paska wokół środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek tam się przeniesie. Lewa, prawa, górna lub dolna — wszystkie działają, a każdy widget się dostosowuje (paski pionowe przechodzą do kompaktowych form tylko z ikonami). Kliknięcie i przytrzymanie zaczyna to samo przeciąganie.
- **Zmień jego tło.** Kliknij dwukrotnie lewym przyciskiem to samo puste miejsce, aby przełączać tło paska z przezroczystego na szkliste i nieprzezroczyste.
- **Przenieś widget.** Przeciągnij dowolny widget, aby zmienić jego kolejność lub wrzucić go do innej sekcji. Pozostałe widgety rozsuwają się, aby zrobić miejsce tam, gdzie wyląduje.

Środek paska to pudełko: wszystko, co w nim jest, pozostaje wyśrodkowane jako jedna grupa, a widgety po obu jego stronach zwisają z jego krawędzi. Gdy przeciągasz widget, pudełko pokazuje się jako obrys, lub linia w poprzek paska, gdy jest puste, i możesz upuścić do niego lub obok niego. Gdy upuszczenie wylądowałoby w pudełku, pudełko rośnie, aby przyjąć widget.

Widget, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady tacki: przeciągnij go na tackę, a szuflada otworzy się, aby go przyjąć. Siedzi tam za ikonami aplikacji, pojawia się zawsze, gdy pojawia się szuflada, i utrzymuje swoją szufladę otwartą, gdy jego panel jest otwarty. Przeciągnij go z powrotem na pasek, aby go przywrócić.

Jeśli wolisz wybierać z menu, _Appearance > Menu Bar_ ma położenie, a _Background_ wybiera, jak pasek jest rysowany: _Opaque_, _Glassy_ (przezroczysty, z rozmyciem tego, co za nim) lub _Clear_.

Te same rzeczy mają polecenia, co jest tym, czego chcesz przy konfiguracji [dotfiles](44-dotfiles.md):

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

Każdy widget to jeden wpis w jednej z pięciu tablic układu, a jego ustawienia siedzą w wierszu tego wpisu. Nie ma osobnego pliku ustawień ani podobiektu `config`. `format`, `formatAlt` (to, do czego przełącza kliknięcie prawym przyciskiem) i `verticalFormat` zegara wszystkie mieszkają właśnie tam, w `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` zwisają po obu stronach pudełka, dzięki czemu zegar pozostaje dokładnie na środku, nawet gdy pogoda i odznaka aktualizacji przychodzą i odchodzą. Umieść więcej niż jeden widget w `center`, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada warta przyswojenia: **gdy masz już własny `shell.json`, to on się liczy**. Dopóki niczego nie dostosujesz, powłoka odczytuje domyślny plik Omarchy. W chwili, gdy przeciągniesz widget, uruchomisz `omarchy bar` lub sam edytujesz plik, jest Twój. Omarchy nie łączy swoich ustawień domyślnych z Twoim plikiem, więc nowe domyślne widgety w przyszłych wydaniach Omarchy nie pojawią się na Twoim pasku automatycznie. `omarchy bar defaults` przywraca dostarczony układ, gdy tylko chcesz czystej karty.

Ten sam plik przechowuje też Twoje czasy bezczynności na najwyższym poziomie, poza kluczem `bar`. Zobacz [bezczynność](16-toggles-idle-screensaver.md#idle).
