# Pasek górny

Pasek wzdłuż górnej krawędzi ekranu to pasek górny. Pokazuje Twoje obszary robocze, zegar oraz stan dźwięku, sieci, baterii i reszty, a każda ikona na nim otwiera panel, w którym zmieniasz te rzeczy. To jedyny element pulpitu, który zawsze jest na ekranie, więc warto wiedzieć, co robią wszystkie te małe glify.

Pasek górny jest częścią powłoki Omarchy, tego jednego programu, który rysuje też menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. Dlatego idealnie współgra tematycznie ze wszystkim innym i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

## Co jest na nim domyślnie

Pasek górny ma trzy sekcje:

- **Lewa:** logo Omarchy (które otwiera menu Omarchy) oraz wskaźniki obszarów roboczych.
- **Środek:** [wskaźniki](#indicators) stanu, zegar, Elsewhen (zegar światowy), pogoda oraz odznaka aktualizacji Omarchy.
- **Prawa:** tacka systemowa (ikony uruchomionych aplikacji), układ klawiatury, agenci, bluetooth, dźwięk, sieć, wyświetlacz i zasilanie. Gdy kilka osób [współdzieli komputer](49-security.md#sharing-a-computer), na końcu jest ikona do przełączania się między nimi.

![Lewa strona paska górnego: logo Omarchy i numery obszarów roboczych](images/top-bar-left.webp)
![Środek paska górnego: wskaźniki stanu, zegar, zegar światowy i pogoda](images/top-bar-center.webp)

![Prawa strona paska górnego: tacka, potem agenci, bluetooth, dźwięk, wyświetlacz, sieć i zasilanie](images/top-bar-right.webp)

Kilka z nich pojawia się tylko wtedy, gdy mają coś do powiedzenia:

- Układ klawiatury pojawia się tylko wtedy, gdy skonfigurowano więcej niż jeden układ lub metodę wprowadzania.
- Odznaka aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy.
- Widżet kamery pojawia się po prawej stronie, gdy kamera internetowa jest używana, z gammą, kontrastem i nasyceniem jej obrazu.
- Widżet Shure MV7+ pojawia się po prawej stronie, gdy ten mikrofon jest podłączony.

## Klikanie

Prawie każdy widżet robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest część, którą ludzie pomijają: prawy i środkowy przycisk to miejsca, w których kryje się wiele dobrych rzeczy.

| Widżet | Lewy | Prawy | Środkowy / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Obszary robocze | Ustaw ostrość na tym obszarze roboczym na tym monitorze | — | Przewijanie: następny/poprzedni obszar roboczy |
| Zegar | Wyskakujące okienko kalendarza | Przełącz format etykiety | Środkowy: wybór strefy czasowej |
| Zegar światowy | Panel zegara światowego | Odśwież | Środkowy: odśwież |
| Pogoda | Wyskakujące okienko prognozy | Pełna pogoda jako powiadomienie | Środkowy: odśwież |
| Dźwięk | Panel dźwięku | Wycisz | Środkowy: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środkowy: panel dźwięku · przewijanie: głośność wejściowa |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Przełącz radio | — |
| Wyświetlacz | Panel wyświetlacza | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz procent baterii | — |
| Media | Odtwórz/wstrzymaj | Wyskakujące okienko okładki | Środkowy: następny · przewijanie: poprzedni/następny |
| Agenci | Panel agentów | Uruchom swojego agenta | Środkowy: odśwież użycie |
| Tacka | Najedź, aby odsłonić szufladę | Kliknij prawym przyciskiem strzałkę w jodełkę, aby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko z tej tabeli jest domyślnie na Twoim pasku górnym. Widżet multimediów (co jest teraz odtwarzane, z przewijającym się utworem i artystą) oraz widżet mikrofonu są wbudowane, ale domyślnie wyłączone. Dodaj je, jeśli chcesz, jak opisano w sekcji [zmiany układu paska](#rearranging-the-bar).

## Panele

Kliknięcie ikony na pasku górnym otwiera panel, czyli porządne wyskakujące okienko ze suwakami, listami i nawigacją z klawiatury, a nie podpowiedź. Każdy ma też skrót klawiszowy, więc nigdy nie musisz celować w 16-pikselowy glif:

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

Bluetooth, Dźwięk, Wyświetlacz i Zasilanie są też w menu Omarchy w _Setup > Hardware_, a Wi-Fi w _Setup > Network_, każde tak długo, jak jego ikona jest na pasku.

Panele nie są tylko odczytami. To miejsca, w których naprawdę robisz daną rzecz:

- **Dźwięk** ma główny suwak głośności, wybór urządzenia wyjściowego i mikser dla poszczególnych aplikacji, dzięki czemu możesz ściszyć tę jedną kartę przeglądarki bez dotykania wszystkiego innego.
- **Sieć** skanuje Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wyświetla listę Twoich urządzeń z łączeniem/rozłączaniem i poziomami baterii. Parowanie nowego jest opisane w sekcji [dźwięk i Bluetooth](#sound-and-bluetooth).
- **Zasilanie** pokazuje poziom naładowania, rozmiar i kondycję baterii oraz ile baterii zużył ostatni sen. Wykreśla ostatnie 24 godziny poziomu baterii i czasu na zasilaniu (najedź na godzinę, aby zobaczyć, co zużyła) wraz z czasem włączonego ekranu. Ogranicza też ładowanie, aby oszczędzać baterię (z jednorazowym doładowaniem do 100% na czas podróży), i przełącza profile zasilania (zapamiętuje osobny wybór dla baterii i AC).
- **Wyświetlacz** pokazuje jeden wyświetlacz naraz, z jego jasnością, rozmiarem tekstu, skalą, rozdzielczością i częstotliwością odświeżania. Przy więcej niż jednym ekranie mapa poniżej pokazuje je wszystkie w ich względnych rozmiarach: przeciągnij jeden obok drugiego, aby je ułożyć, kliknij jeden prawym przyciskiem, aby go obrócić, lub przełącz cały układ między Extend i Mirror. Zobacz [monitory](34-monitors.md), aby dowiedzieć się więcej.
- **Zegar** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem między miesiącami.
- **Zegar światowy** utrzymuje wiersz dla każdego miasta, z jego pogodą i tym, jak mija jego dzień. Wyszukiwanie znajduje miejscowości, a także strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie New York. Jeśli wiersz na górze podaje niewłaściwe miasto, kliknij go i powiedz, gdzie jesteś. Wybierz miejsce w innej strefie czasowej, a zegar systemowy też tam się przeniesie, co przydaje się w podróży. Najedź na miasto i kliknij przycisk osoby, aby powiedzieć, kto tam mieszka: zwykłe imiona lub `@` nazwy użytkowników GitHub, aby zabrać ze sobą ich twarze.

Każdy panel obsługuje klawiaturę, a także mysz: strzałki poruszają, `Return` aktywuje, `Tab` przechodzi do sąsiedniego panelu, a `Esc` zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając tackę, ponieważ nie ma własnego panelu. Dzięki temu numer odpowiada ikonie, na którą byś wskazał.

### Tailscale i Dropbox

Dwa kolejne widżety pojawiają się na pasku górnym dopiero po zainstalowaniu odpowiedniej usługi z _Install > Service_ i oba robią więcej niż tylko zgłaszają stan. Zobacz [aplikacje i usługi komercyjne](22-commercial-apps-services.md), aby dowiedzieć się więcej o samych usługach.

Panel **Tailscale** łączy i rozłącza Twój tailnet (prywatną sieć, którą Tailscale tworzy z Twoich maszyn), przełącza między kontami i wybiera węzeł wyjściowy, maszynę, przez którą wychodzi Twój ruch internetowy (na tej liście pojawiają się zarówno Twoje własne maszyny, jak i regiony Mullvad).

Przegląda też Twoje maszyny. Gdy jedna jest wybrana, `s` wysyła do niej pliki przez Taildrop, transfer plików Tailscale, co jest najszybszym sposobem przeniesienia pliku na telefon lub inny laptop. `c` kopiuje IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. Na każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz klikać. To samo z terminala to `omarchy tailscale send <machine> [file...]`. Zobacz [sieć](36-networking.md), aby dowiedzieć się więcej.

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca wykorzystałeś, i wyświetla listę ostatnio zsynchronizowanych plików.

Usunięcie którejkolwiek usługi zdejmuje jej widżet z powrotem z paska górnego.

## Dźwięk i Bluetooth

Dwa panele obejmują wszystko, co dotyczy tego, co słyszysz i co słyszy Ciebie: Dźwięk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba otwierają się też z ich ikon na pasku górnym.

### Podłączanie słuchawek, głośników, myszy i klawiatur Bluetooth

1. Przełącz urządzenie w tryb parowania. Zwykle jest to długie naciśnięcie jego przycisku zasilania lub Bluetooth, aż lampka zacznie migać.
2. Otwórz panel Bluetooth za pomocą `Super + Ctrl + B`. Skanuje, gdy tylko się otworzy. Jeśli Bluetooth jest wyłączony, najpierw włącz go w panelu.
3. Znajdź urządzenie w _AVAILABLE_ i naciśnij _Pair_.

To wszystko. Urządzenie przesuwa się w górę do _CONNECTED_ i od tego momentu samo łączy się ponownie, gdy jest włączone w pobliżu. Pozostaje w panelu w _PAIRED_, gdy jest z dala, gdzie możesz je ręcznie _Connect_, _Disconnect_ lub _Forget_, aby zacząć od nowa.

Jeśli po podłączeniu słuchawek dźwięk nadal wydobywa się z laptopa, wybierz je jako wyjście w panelu Dźwięk.

### Wybieranie, skąd wychodzi i dokąd trafia dźwięk

Panel Dźwięk ma trzy części:

- _OUTPUT_ ma głośność i każde miejsce, do którego może trafić dźwięk: głośniki laptopa, słuchawki, monitor przez HDMI, głośnik Bluetooth. Kliknij jedno, aby wysłać tam wszystko, łącznie z tym, co już gra. AirPods z redukcją szumów pokazują tu też swoją baterię i trzy tryby słuchania: _Noiseless_ odcina świat, _Adaptive_ dostosowuje się do niego, a _Transparent_ go przepuszcza.
- _INPUT_ robi to samo dla mikrofonów.
- _SOURCES_ wyświetla każdą aplikację, która właśnie wydaje dźwięk, z jej własną głośnością, dzięki czemu możesz ściszyć jedną kartę przeglądarki lub grę bez dotykania reszty. Pojawia się tylko wtedy, gdy coś gra.

Na klawiaturze klawisze głośności i wyciszenia robią to, czego się spodziewasz, a `Alt` z podnoszeniem lub obniżaniem głośności porusza się w drobniejszych krokach. `Shift + Mute` przeskakuje do następnego wyjścia, co jest szybkim sposobem przełączania między głośnikami a słuchawkami. Klawisz wyciszenia mikrofonu wycisza mikrofon.

### Z terminala

| Polecenie | Co robi |
| --- | --- |
| `omarchy bluetooth status` | Czy Bluetooth jest włączony i co jest połączone |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamiętywane między ponownymi uruchomieniami |
| `omarchy bluetooth scan` | Szukaj pobliskich urządzeń |
| `omarchy bluetooth pair "AirPods Pro"` | Sparuj, zaufaj i połącz urządzenie, według nazwy lub adresu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To samo, co przyciski w panelu |
| `omarchy audio output switch` | Przeskocz do następnego wyjścia |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Głośność, lub `+1` i `-1` dla drobnych kroków |
| `omarchy audio input mute` | Wycisz lub wyłącz wyciszenie mikrofonu |

Jeśli dźwięk lub Bluetooth całkowicie przestaną działać, zobacz [rozwiązywanie problemów](50-troubleshooting.md).

## Wskaźniki

Mała grupa na środku to widżet wskaźników. Są to glify stanu dla włączonych przez Ciebie trybów: nie przeszkadzać, światło nocne, oczekujące [przypomnienie](13-reminders.md), aktywne nagrywanie ekranu i nie zasypiaj, a także ostrzeżenia, czerwone w większości motywów, gdy włączone jest sudo bez hasła lub [logowanie bez hasła](49-security.md#passwordless-login). Rozświetlają się, gdy tryb jest aktywny, a poza tym nie przeszkadzają. Najedź tuż obok nich, tam, gdzie siedziałyby nieaktywne, a te pojawią się przyciemnione, dzięki czemu możesz kliknąć jeden, aby go włączyć, bez znajomości jego skrótu klawiszowego. Kliknięcie aktywnego wyłącza go z powrotem. Jeszcze jeden jest tylko stanem: sesja zdalna świeci się na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff. Same tryby są opisane w [przełącznikach](16-toggles-idle-screensaver.md).

Gdy [Omarchy Dictation](15-text-extraction-dictation.md) słucha, w pasku pojawia się mikrofon. Kliknij go, aby zatrzymać nagrywanie i wkleić tekst.

Jeśli wolisz, aby były zawsze widoczne, ustaw `alwaysShow` na `true` we wpisie `omarchy.indicators` w [pliku konfiguracyjnym](#the-config-file). A jeśli zależy Ci tylko na niektórych z nich, wymień te, które chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widżet wskaźników, dzięki czemu różne sekcje mogą pokazywać różne podzbiory.

## Zmiana układu paska

Nie musisz otwierać pliku konfiguracyjnego, aby przenieść rzeczy. Robisz to myszą:

- **Przenoszenie paska.** Chwyć pusty fragment paska wokół środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek tam się przeniesie. Lewa, prawa, górna lub dolna — wszystkie działają, a każdy widżet się dostosowuje (pionowe paski przechodzą do kompaktowych form tylko z ikonami). Kliknięcie i przytrzymanie zaczyna to samo przeciąganie.
- **Zmiana jego tła.** Kliknij dwukrotnie lewym przyciskiem ten sam pusty obszar, aby przełączać tło paska z przezroczystego na szkliste i nieprzezroczyste.
- **Przenoszenie widżetu.** Przeciągnij dowolny widżet, aby zmienić jego kolejność lub wrzucić go do innej sekcji. Pozostałe widżety rozsuną się, aby zrobić miejsce tam, gdzie wyląduje.

Środek paska to pudełko: wszystko, co w nim jest, pozostaje wyśrodkowane jako jedna grupa, a widżety po obu jego stronach zwisają z jego krawędzi. Gdy przeciągasz widżet, pudełko pokazuje się jako obrys lub jako linia w poprzek paska, gdy jest puste, i możesz upuścić do niego lub obok niego. Gdy upuszczenie wylądowałoby w pudełku, pudełko rośnie, aby przyjąć widżet.

Widżet, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady tacki: przeciągnij go na tackę, a szuflada otworzy się, aby go przyjąć. Siedzi tam za ikonami aplikacji, pojawia się zawsze, gdy pojawia się szuflada, i utrzymuje swoją szufladę otwartą, gdy jego panel jest otwarty. Przeciągnij go z powrotem na pasek, aby go przywrócić.

Jeśli wolisz wybierać z menu, _Appearance > Menu Bar_ ma pozycję, a _Background_ wybiera, jak pasek jest rysowany: _Opaque_, _Glassy_ (przezroczysty, z rozmyciem tego, co za nim) lub _Clear_.

Te same rzeczy mają polecenia, czego właśnie chcesz przy konfiguracji [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Aby całkowicie dodać lub usunąć widżet, użyj poleceń wtyczek. `omarchy plugin list` wypisuje każdy widżet znany powłoce wraz z jego id, a potem:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Pasek zadań lub pasek menu

Trzy kolejne widżety są wbudowane i domyślnie wyłączone, dla paska działającego jak ten na komputerze, z którego przyszedłeś. Pokazują się na pasku wzdłuż góry lub dołu.

| Widżet | Czym jest | Jak go włączyć |
| --- | --- | --- |
| Lista okien | Okna obszaru roboczego według ikony i tytułu. Kliknij jedno, aby ustawić na nim ostrość lub zminimalizować to, w którym jesteś; kliknięcie środkowym przyciskiem je zamyka | `omarchy plugin enable omarchy.window-list` |
| Pasek menu | Menu aplikacji, w której jesteś, i jej okien oraz jedno dla systemu, gdy menu Omarchy nie jest na pasku | `omarchy plugin enable omarchy.menu-bar` |
| Tytuł ekranu | Wersja Omarchy i wolna pamięć | `omarchy plugin enable omarchy.screen-title` |

Lista okien i pasek menu przywracają też zminimalizowane okna. Bez żadnego z nich dok, który jest wyłączony, wysuwa się, gdy okno jest zminimalizowane.

Menu Omarchy może mieć słowo obok swojego logo, takie jak Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menu otwiera się na środku ekranu. Aby zamiast tego otwierało się przy swoim przycisku, jak robi to menu startowe:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Ukrywanie paska

`Super + Shift + Space` wyłącza pasek i włącza go z powrotem. Panele i skróty klawiszowe nadal działają, odzyskujesz po prostu piksele. Jest to też w menu w _Appearance > Menu Bar > Hide_.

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

Każdy widżet jest jednym wpisem w jednej z pięciu tablic układu, a jego ustawienia siedzą bezpośrednio w tym wpisie. Nie ma osobnego pliku ustawień i nie ma podobiektu `config`. `format`, `formatAlt` (to, do czego przełącza kliknięcie prawym przyciskiem) i `verticalFormat` zegara mieszkają właśnie tam, w `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` zwisają po obu stronach pudełka, dzięki czemu zegar pozostaje dokładnie na środku, nawet gdy pogoda i odznaka aktualizacji przychodzą i odchodzą. Umieść więcej niż jeden widżet w `center`, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada, którą warto przyswoić: **gdy masz własny `shell.json`, to on się liczy**. Dopóki niczego nie dostosujesz, powłoka czyta domyślny plik Omarchy. W chwili, gdy przeciągniesz widżet, uruchomisz `omarchy bar` lub sam edytujesz plik, należy on do Ciebie. Omarchy nie scala swoich domyślnych wartości z Twoim plikiem, więc nowe domyślne widżety w przyszłych wydaniach Omarchy nie pojawią się automatycznie na Twoim pasku. `omarchy bar defaults` przywraca dostarczony układ, gdy tylko chcesz czystej karty.

Ten sam plik przechowuje też Twoje czasy bezczynności na najwyższym poziomie, poza kluczem `bar`. Zobacz [bezczynność](16-toggles-idle-screensaver.md#idle).
