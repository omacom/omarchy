# Górny pasek

Pasek wzdłuż górnej krawędzi ekranu to górny pasek. Pokazuje obszary robocze, zegar oraz stan dźwięku, sieci, baterii i reszty, a każda ikona na nim otwiera panel, w którym zmieniasz te rzeczy. To jedyny element pulpitu, który zawsze jest na ekranie, więc warto wiedzieć, co robią wszystkie te małe glify.

Górny pasek jest częścią powłoki Omarchy, jednego programu, który rysuje też menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. Dlatego idealnie pasuje motywem do całej reszty i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

## Co jest na nim domyślnie

Górny pasek ma trzy sekcje:

- **Lewa:** logo Omarchy (które otwiera menu Omarchy) i wskaźniki obszarów roboczych.
- **Środek:** [wskaźniki](#indicators) statusu, zegar, Elsewhen (zegar światowy), pogoda i plakietka aktualizacji Omarchy.
- **Prawa:** zasobnik systemowy (ikony działających aplikacji), układ klawiatury, agenci, bluetooth, dźwięk, sieć, ekran i zasilanie.

![Lewa strona górnego paska: logo Omarchy i numery obszarów roboczych](images/top-bar-left.webp)
![Środek górnego paska: wskaźniki statusu, zegar, zegar światowy i pogoda](images/top-bar-center.webp)

![Prawa strona górnego paska: zasobnik, a potem agenci, bluetooth, dźwięk, ekran, sieć i zasilanie](images/top-bar-right.webp)

Kilka z nich pojawia się tylko wtedy, gdy mają coś do powiedzenia:

- Układ klawiatury pojawia się tylko wtedy, gdy skonfigurowano więcej niż jeden układ lub metodę wprowadzania.
- Plakietka aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy.
- Widget kamery pojawia się po prawej stronie, gdy kamera internetowa jest w użyciu, z gammą, kontrastem i nasyceniem dla jej obrazu.
- Widget Shure MV7+ pojawia się po prawej stronie, gdy ten mikrofon jest podłączony.

## Klikanie

Prawie każdy widget robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest część, którą ludzie pomijają: prawy i środkowy przycisk to miejsca, w których kryje się wiele dobrych rzeczy.

| Widget | Lewy przycisk | Prawy przycisk | Środkowy przycisk / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Obszary robocze | Przejdź do tego obszaru roboczego na tym monitorze | — | Przewijanie: następny/poprzedni obszar roboczy |
| Zegar | Wyskakujące okienko kalendarza | Przełącz format etykiety | Środkowy przycisk: wybór strefy czasowej |
| Zegar światowy | Panel zegara światowego | Odśwież | Środkowy przycisk: odśwież |
| Pogoda | Wyskakujące okienko prognozy | Pełna pogoda jako powiadomienie | Środkowy przycisk: odśwież |
| Dźwięk | Panel dźwięku | Wycisz | Środkowy przycisk: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środkowy przycisk: panel dźwięku · przewijanie: głośność wejściowa |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Przełącz radio | — |
| Ekran | Panel ekranu | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz procent baterii | — |
| Media | Odtwórz/wstrzymaj | Wyskakujące okienko okładki | Środkowy przycisk: następny · przewijanie: poprzedni/następny |
| Agenci | Panel agentów | Uruchom swojego agenta | Środkowy przycisk: odśwież zużycie |
| Zasobnik | Najedź, aby odsłonić szufladę | Prawy przycisk na strzałce, aby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko w tej tabeli jest domyślnie na górnym pasku. Widget mediów (co jest teraz odtwarzane, z przewijającym się utworem i artystą) i widget mikrofonu są wbudowane, ale domyślnie wyłączone. Dodaj je, jeśli ich chcesz, tak jak opisano w [przestawianiu paska](#rearranging-the-bar).

## Panele

Kliknięcie ikony na górnym pasku otwiera panel, który jest prawdziwym wyskakującym okienkiem ze suwakami, listami i nawigacją z klawiatury, a nie podpowiedzią. Każdy ma też skrót klawiszowy, więc nigdy nie musisz celować w 16-pikselowy glif:

| Skrót klawiszowy | Panel |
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

Bluetooth, Dźwięk, Ekran i Zasilanie są też w menu Omarchy w _Setup > Hardware_, a Wi-Fi w _Setup > Network_, każde tak długo, jak jego ikona jest na pasku.

Panele nie są tylko odczytami. To miejsca, w których naprawdę robisz daną rzecz:

- **Dźwięk** ma główny suwak głośności, wybór urządzenia wyjściowego i mikser dla poszczególnych aplikacji, więc możesz ściszyć tę jedną kartę przeglądarki bez dotykania całej reszty.
- **Sieć** skanuje w poszukiwaniu Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wyświetla urządzenia z łączeniem/rozłączaniem i poziomami baterii. Parowanie nowego urządzenia opisano w [dźwięku i Bluetooth](#sound-and-bluetooth).
- **Zasilanie** pokazuje naładowanie, rozmiar i kondycję baterii oraz ile baterii zużył ostatni sen. Wykreśla ostatnie 24 godziny poziomu baterii i czasu na zasilaniu (najedź na godzinę, aby zobaczyć, ile zużyła) wraz z czasem włączonego ekranu. Ogranicza też ładowanie, aby oszczędzać baterię (z jednorazowym doładowaniem do 100% na podróż), i przełącza profile zasilania (pamięta osobny wybór dla baterii i AC).
- **Ekran** pokazuje jeden ekran naraz, z jego jasnością, rozmiarem tekstu, skalą, rozdzielczością i częstotliwością odświeżania. Przy więcej niż jednym ekranie mapa poniżej pokazuje je wszystkie w ich względnych rozmiarach: przeciągnij jeden obok drugiego, aby je ułożyć, kliknij jeden prawym przyciskiem, aby go obrócić, lub przełącz cały układ między Extend i Mirror. Zobacz [monitory](34-monitors.md), aby dowiedzieć się więcej.
- **Zegar** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem po miesiącach.
- **Zegar światowy** trzyma wiersz dla każdego miasta, z jego pogodą i tym, jak mija jego dzień. Wyszukiwanie znajduje miejscowości, a także strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie New York. Jeśli wiersz na górze podaje złe miasto, kliknij go i powiedz, gdzie jesteś. Wybierz miejsce w innej strefie czasowej, a zegar systemowy też tam się przeniesie, co jest przydatne w podróży. Najedź na miasto i kliknij przycisk osoby, aby powiedzieć, kto tam mieszka: zwykłe imiona lub nazwy użytkownika GitHub z `@`, aby przywołać ich twarze.

Każdy panel obsługuje klawiaturę, a także mysz: strzałki poruszają, `Return` aktywuje, `Tab` przechodzi do sąsiedniego panelu, a `Esc` zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając zasobnik, ponieważ nie ma własnego panelu. Więc numer odpowiada ikonie, na którą byś wskazał.

### Tailscale i Dropbox

Dwa kolejne widgety pojawiają się na górnym pasku dopiero po zainstalowaniu pasującej usługi z _Install > Service_ i oba robią więcej niż raportują status. Zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md), aby dowiedzieć się o samych usługach.

Panel **Tailscale** łączy i rozłącza tailnet (prywatną sieć, którą Tailscale tworzy z twoich maszyn), przełącza między kontami i wybiera węzeł wyjściowy, maszynę, przez którą wychodzi twój ruch internetowy (twoje własne maszyny i regiony Mullvad pojawiają się na tej liście).

Przegląda też twoje maszyny. Przy wybranej maszynie `s` wysyła do niej pliki przez Taildrop, transfer plików Tailscale, co jest najszybszym sposobem przeniesienia pliku na telefon lub inny laptop. `c` kopiuje IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. Na każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz klikać. To samo z terminala to `omarchy tailscale send <machine> [file...]`. Zobacz [sieć](36-networking.md), aby dowiedzieć się więcej.

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca użyto, i wyświetla ostatnio zsynchronizowane pliki.

Usunięcie którejkolwiek usługi zdejmuje jej widget z górnego paska.

## Dźwięk i Bluetooth

Dwa panele pokrywają wszystko o tym, co słyszysz i co słyszy ciebie: Dźwięk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba otwierają się też z ich ikon na górnym pasku.

### Podłączanie słuchawek, głośników, myszy i klawiatur Bluetooth

1. Wprowadź urządzenie w tryb parowania. Zwykle jest to długie naciśnięcie jego przycisku zasilania lub Bluetooth, aż lampka zacznie migać.
2. Otwórz panel Bluetooth za pomocą `Super + Ctrl + B`. Skanuje, jak tylko się otworzy. Jeśli Bluetooth jest wyłączony, najpierw włącz go w panelu.
3. Znajdź urządzenie w _AVAILABLE_ i naciśnij _Pair_.

To wszystko. Urządzenie przenosi się do _CONNECTED_, a od tej pory samo się ponownie łączy, gdy jest włączone w pobliżu. Zostaje w panelu w _PAIRED_, gdy jest z dala, gdzie możesz je ręcznie _Connect_, _Disconnect_ lub _Forget_, aby zacząć od nowa.

Jeśli po podłączeniu słuchawek dźwięk nadal wychodzi z laptopa, wybierz je jako wyjście w panelu Dźwięku.

### Wybieranie, skąd dźwięk wychodzi i dokąd trafia

Panel Dźwięku ma trzy części:

- _OUTPUT_ ma głośność i każde miejsce, dokąd dźwięk może trafić: głośniki laptopa, słuchawki, monitor przez HDMI, głośnik Bluetooth. Kliknij jedno, aby wysłać tam wszystko, łącznie z tym, co już jest odtwarzane.
- _INPUT_ robi to samo dla mikrofonów.
- _SOURCES_ wyświetla każdą aplikację, która właśnie wydaje dźwięk, z jej własną głośnością, więc możesz ściszyć jedną kartę przeglądarki lub grę bez dotykania reszty. Pojawia się tylko, gdy coś jest odtwarzane.

Na klawiaturze klawisze głośności i wyciszenia robią to, czego się spodziewasz, a `Alt` z głośnością w górę lub w dół porusza się drobniejszymi krokami. `Shift + Mute` przeskakuje do następnego wyjścia, co jest szybkim sposobem przełączania między głośnikami a słuchawkami. Klawisz wyciszenia mikrofonu wycisza mikrofon.

### Z terminala

| Polecenie | Co robi |
| --- | --- |
| `omarchy bluetooth status` | Czy Bluetooth jest włączony i co jest podłączone |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamiętywane po ponownych uruchomieniach |
| `omarchy bluetooth scan` | Szukaj pobliskich urządzeń |
| `omarchy bluetooth pair "AirPods Pro"` | Paruj, ufaj i łącz urządzenie, po nazwie lub adresie |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To samo co przyciski panelu |
| `omarchy audio output switch` | Przeskocz do następnego wyjścia |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Głośność lub `+1` i `-1` dla drobnych kroków |
| `omarchy audio input mute` | Wycisz lub wyłącz wyciszenie mikrofonu |

Jeśli dźwięk lub Bluetooth w ogóle przestaną działać, zobacz [rozwiązywanie problemów](50-troubleshooting.md).

## Wskaźniki

Mały klaster na środku to widget wskaźników. Są to glify statusu dla trybów, które włączyłeś: nie przeszkadzać, światło nocne, oczekujące [przypomnienie](13-reminders.md), aktywne nagrywanie ekranu i pozostawanie w gotowości, plus czerwone ostrzeżenia, gdy włączone jest sudo bez hasła lub [logowanie bez hasła](49-security.md#passwordless-login). Świecą się, gdy tryb jest aktywny, a poza tym nie przeszkadzają. Najedź tuż obok nich, tam gdzie siedziałyby nieaktywne, a te pojawią się przygaszone, więc możesz kliknąć jeden, aby go włączyć, bez znajomości jego skrótu. Kliknięcie aktywnego wyłącza go z powrotem. Jeszcze jeden jest tylko statusem: sesja zdalna świeci się na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff. Same tryby opisano w [przełącznikach](16-toggles-idle-screensaver.md).

Jeśli wolisz, aby były zawsze widoczne, ustaw `alwaysShow` na `true` we wpisie `omarchy.indicators` w [pliku konfiguracyjnym](#the-config-file). A jeśli zależy ci tylko na niektórych, wymień te, które chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widget wskaźników, więc różne sekcje mogą pokazywać różne podzbiory.

## Przestawianie paska

Nie musisz otwierać pliku konfiguracyjnego, aby przesuwać rzeczy. Robisz to myszą:

- **Przesuń pasek.** Chwyć pusty fragment paska wokół środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek tam się przeniesie. Lewa, prawa, górna lub dolna — wszystkie działają, a każdy widget się dostosowuje (pionowe paski wracają do kompaktowych form tylko z ikonami). Kliknięcie i przytrzymanie zaczyna to samo przeciąganie.
- **Zmień jego tło.** Dwukrotnie kliknij lewym przyciskiem tę samą pustą przestrzeń, aby przełączać tło paska z przezroczystego na szkliste i nieprzezroczyste.
- **Przesuń widget.** Przeciągnij dowolny widget, aby zmienić jego kolejność lub wrzucić go do innej sekcji. Pozostałe widgety rozsuwają się, aby zrobić miejsce tam, gdzie wyląduje.

Środek paska to pudełko: cokolwiek w nim jest, pozostaje wyśrodkowane jako jedna grupa, a widgety po obu jego stronach zwisają z jego krawędzi. Gdy przeciągasz widget, pudełko pokazuje się jako obrys lub linia w poprzek paska, gdy jest puste, i możesz upuścić do niego lub obok niego. Gdy upuszczenie wylądowałoby w pudełku, pudełko rośnie, aby przyjąć widget.

Widget, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady zasobnika: przeciągnij go na zasobnik, a szuflada otworzy się, aby go przyjąć. Siedzi tam po ikonach aplikacji, pojawia się zawsze, gdy pojawia się szuflada, i trzyma swoją szufladę otwartą, gdy jego panel jest otwarty. Przeciągnij go z powrotem na pasek, aby go przywrócić.

Jeśli wolisz wybierać z menu, _Appearance > Menu Bar_ ma pozycję, a _Background_ wybiera, jak pasek jest rysowany: _Opaque_, _Glassy_ (przezroczysty, z rozmyciem tego, co za nim) lub _Clear_.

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

`Super + Shift + Space` wyłącza pasek i włącza go z powrotem. Panele i skróty nadal działają, po prostu odzyskujesz piksele. Jest też w menu w _Appearance > Menu Bar > Hide_.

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

Każdy widget to jeden wpis w jednej z pięciu tablic układu, a jego ustawienia siedzą bezpośrednio w tym wpisie. Nie ma osobnego pliku ustawień ani podobiektu `config`. `format`, `formatAlt` (to, do czego przechodzi prawy przycisk) i `verticalFormat` zegara żyją właśnie tam, w `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` zwisają po obu stronach pudełka, dzięki czemu zegar zostaje dokładnie na środku, nawet gdy pogoda i plakietka aktualizacji przychodzą i odchodzą. Umieść więcej niż jeden widget w `center`, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada warta przyswojenia: **gdy masz własny `shell.json`, to on się liczy**. Dopóki niczego nie dostosujesz, powłoka czyta domyślny plik Omarchy. W chwili, gdy przeciągniesz widget, uruchomisz `omarchy bar` lub sam wyedytujesz plik, jest twój. Omarchy nie łączy swoich ustawień domyślnych z twoim plikiem, więc nowe domyślne widgety w przyszłych wydaniach Omarchy nie pojawią się automatycznie na twoim pasku. `omarchy bar defaults` przywraca dostarczony układ, kiedykolwiek chcesz czystej karty.

Ten sam plik trzyma też czasy bezczynności na najwyższym poziomie, poza kluczem `bar`. Zobacz [bezczynność](16-toggles-idle-screensaver.md#idle).
