# Górny pasek

Pasek wzdłuż górnej krawędzi ekranu to górny pasek. Pokazuje obszary robocze, zegar oraz stan dźwięku, sieci, baterii i całej reszty, a każda ikona na nim otwiera panel, w którym zmieniasz te rzeczy. To jedyny element pulpitu, który jest zawsze na ekranie, więc warto wiedzieć, co robią wszystkie te małe glify.

Górny pasek jest częścią powłoki Omarchy, jednego programu, który rysuje też menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. Dlatego idealnie pasuje motywem do całej reszty i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

## Co jest na nim domyślnie

Górny pasek ma trzy sekcje:

- **Po lewej:** logo Omarchy (które otwiera menu Omarchy) i wskaźniki obszarów roboczych.
- **Na środku:** [wskaźniki](#indicators) stanu, zegar, Elsewhen (zegar światowy), pogoda i plakietka aktualizacji Omarchy.
- **Po prawej:** zasobnik systemowy (ikony uruchomionych aplikacji), układ klawiatury, agenci, Bluetooth, dźwięk, sieć, ekran i zasilanie.

![Lewa strona górnego paska: logo Omarchy i numery obszarów roboczych](images/top-bar-left.webp)
![Środek górnego paska: wskaźniki stanu, zegar, zegar światowy i pogoda](images/top-bar-center.webp)

![Prawa strona górnego paska: zasobnik, potem agenci, Bluetooth, dźwięk, ekran, sieć i zasilanie](images/top-bar-right.webp)

Kilka z nich pojawia się tylko wtedy, gdy mają coś do powiedzenia:

- Układ klawiatury pojawia się tylko wtedy, gdy skonfigurowałeś więcej niż jeden układ lub metodę wprowadzania.
- Plakietka aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy.
- Widżet kamery pojawia się po prawej stronie, gdy kamera internetowa jest w użyciu, wraz z ustawieniami gamma, kontrastu i nasycenia jej obrazu.
- Widżet Shure MV7+ pojawia się po prawej stronie, gdy ten mikrofon jest podłączony.

## Klikanie

Prawie każdy widżet robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest część, którą ludzie pomijają: pod prawym i środkowym przyciskiem kryje się wiele dobrych rzeczy.

| Widżet | Lewy | Prawy | Środkowy / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Obszary robocze | Skup się na tym obszarze roboczym na tym monitorze | — | Przewijanie: następny/poprzedni obszar roboczy |
| Zegar | Wyskakujący kalendarz | Przełącz format etykiety | Środkowy: wybór strefy czasowej |
| Zegar światowy | Panel zegara światowego | Odśwież | Środkowy: odśwież |
| Pogoda | Wyskakująca prognoza | Pełna pogoda jako powiadomienie | Środkowy: odśwież |
| Dźwięk | Panel dźwięku | Wycisz | Środkowy: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środkowy: panel dźwięku · przewijanie: głośność wejściowa |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Przełącz radio | — |
| Ekran | Panel ekranu | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz procent baterii | — |
| Multimedia | Odtwórz/wstrzymaj | Wyskakująca okładka | Środkowy: następny · przewijanie: poprzedni/następny |
| Agenci | Panel agentów | Uruchom swojego agenta | Środkowy: odśwież użycie |
| Zasobnik | Najedź, aby odsłonić szufladę | Kliknij prawym na strzałkę, aby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko z tej tabeli jest na górnym pasku od razu po instalacji. Widżet multimediów (co jest teraz odtwarzane, z przewijającym się utworem i wykonawcą) i widżet mikrofonu są wbudowane, ale domyślnie wyłączone. Dodaj je, jeśli chcesz, jak opisano w sekcji [przestawianie paska](#rearranging-the-bar).

## Panele

Kliknięcie ikony na górnym pasku otwiera panel, czyli porządne wyskakujące okno ze suwakami, listami i nawigacją klawiaturą, a nie podpowiedź. Każdy ma też skrót klawiszowy, więc nigdy nie musisz celować w 16-pikselowy glif:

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

Bluetooth, Dźwięk, Ekran i Zasilanie są też w menu Omarchy w _Konfiguracja > Sprzęt_, a Wi-Fi w _Konfiguracja > Sieć_, każde tak długo, jak jego ikona jest na pasku.

Panele nie są tylko odczytami. To tam faktycznie robisz daną rzecz:

- **Dźwięk** ma główny suwak głośności, wybór urządzenia wyjściowego i mikser dla poszczególnych aplikacji, więc możesz ściszyć tę jedną kartę przeglądarki, nie dotykając całej reszty.
- **Sieć** skanuje w poszukiwaniu Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wymienia urządzenia wraz z połączeniem/rozłączeniem i poziomami baterii. Parowanie nowego urządzenia opisano w sekcji [dźwięk i Bluetooth](#sound-and-bluetooth).
- **Zasilanie** pokazuje naładowanie, rozmiar i kondycję baterii oraz ile baterii zużył ostatni sen. Wykreśla ostatnie 24 godziny poziomu baterii i czasu na zasilaniu (najedź na godzinę, aby zobaczyć, ile zużyła) wraz z czasem włączonego ekranu. Ogranicza też ładowanie, aby oszczędzać baterię (z jednorazowym doładowaniem do 100% na podróż), i przełącza profile zasilania (pamięta osobny wybór dla baterii i AC).
- **Ekran** pokazuje jeden ekran naraz, wraz z jego jasnością, rozmiarem tekstu, skalą, rozdzielczością i częstotliwością odświeżania. Przy więcej niż jednym ekranie mapa poniżej pokazuje je wszystkie w ich względnych rozmiarach: przeciągnij jeden obok drugiego, aby je ułożyć, kliknij jeden prawym przyciskiem, aby go obrócić, albo przełącz całą konfigurację między Rozszerz a Lustro. Zobacz [monitory](34-monitors.md), aby dowiedzieć się więcej.
- **Zegar** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem po miesiącach.
- **Zegar światowy** trzyma jeden wiersz na miasto, wraz z jego pogodą i tym, jak mija jego dzień. Wyszukiwanie znajduje miejscowości, a także strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie Nowy Jork. Jeśli wiersz na górze podaje złe miasto, kliknij go i powiedz, gdzie jesteś. Wybierz miejsce w innej strefie czasowej, a zegar systemowy też się tam przeniesie, co jest przydatne w podróży. Najedź na miasto i kliknij przycisk osoby, aby powiedzieć, kto tam mieszka: zwykłe nazwy lub nazwy użytkowników GitHub `@`, aby zabrać ich twarze ze sobą.

Każdy panel obsługuje klawiaturę tak samo jak mysz: strzałki poruszają, `Return` aktywuje, `Tab` przechodzi do sąsiedniego panelu, a `Esc` zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając zasobnik, ponieważ nie ma własnego panelu. Więc numer odpowiada ikonie, na którą byś wskazał.

### Tailscale i Dropbox

Dwa kolejne widżety pojawiają się na górnym pasku dopiero po zainstalowaniu pasującej usługi z _Instalacja > Usługa_, i oba robią więcej niż raportowanie stanu. Zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md), aby dowiedzieć się o samych usługach.

Panel **Tailscale** łączy i rozłącza tailnet (prywatną sieć, którą Tailscale tworzy z twoich maszyn), przełącza między kontami i wybiera węzeł wyjściowy, maszynę, przez którą wychodzi twój ruch internetowy (na tej liście pojawiają się zarówno twoje własne maszyny, jak i regiony Mullvad).

Przegląda też twoje maszyny. Przy wybranej maszynie `s` wysyła do niej pliki przez Taildrop, transfer plików Tailscale, który jest najszybszym sposobem przeniesienia pliku na telefon lub inny laptop. `c` kopiuje IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. Na każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz kliknąć. To samo z terminala to `omarchy tailscale send <machine> [file...]`. Zobacz [sieć](36-networking.md), aby dowiedzieć się więcej.

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca użyłeś, i wymienia ostatnio zsynchronizowane pliki.

Usunięcie którejkolwiek usługi zabiera jej widżet z powrotem z górnego paska.

## Dźwięk i Bluetooth

Dwa panele obejmują wszystko o tym, co słyszysz i co słyszy ciebie: Dźwięk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba otwierają się też z ich ikon na górnym pasku.

### Podłączanie słuchawek, głośników, myszy i klawiatur Bluetooth

1. Przełącz urządzenie w tryb parowania. To zwykle długie naciśnięcie jego przycisku zasilania lub Bluetooth, aż lampka zacznie migać.
2. Otwórz panel Bluetooth za pomocą `Super + Ctrl + B`. Skanuje, gdy tylko się otworzy. Jeśli Bluetooth jest wyłączony, najpierw włącz go w panelu.
3. Znajdź urządzenie w sekcji _DOSTĘPNE_ i naciśnij _Sparuj_.

To wszystko. Urządzenie przenosi się do _POŁĄCZONE_, a od tego momentu samo się ponownie łączy, gdy jest włączone w pobliżu. Gdy jest z dala, zostaje w panelu w sekcji _SPAROWANE_, gdzie możesz je ręcznie _Połączyć_, _Rozłączyć_ lub _Zapomnieć_, aby zacząć od nowa.

Jeśli po podłączeniu słuchawek dźwięk nadal wychodzi z laptopa, wybierz je jako wyjście w panelu Dźwięk.

### Wybieranie, skąd dźwięk wychodzi i dokąd wchodzi

Panel Dźwięk ma trzy części:

- _WYJŚCIE_ ma głośność i każde miejsce, dokąd może iść dźwięk: głośniki laptopa, słuchawki, monitor przez HDMI, głośnik Bluetooth. Kliknij jedno, aby wysłać tam wszystko, łącznie z tym, co już gra. AirPods z redukcją szumów pokazują tu też swoją baterię i trzy tryby słuchania: _Noiseless_ odcina świat, _Adaptive_ dostosowuje się do niego, a _Transparent_ go wpuszcza.
- _WEJŚCIE_ robi to samo dla mikrofonów.
- _ŹRÓDŁA_ wymienia każdą aplikację, która właśnie wydaje dźwięk, z własną głośnością, więc możesz ściszyć jedną kartę przeglądarki lub grę, nie dotykając reszty. Pojawia się tylko, gdy coś gra.

Na klawiaturze klawisze głośności i wyciszenia robią to, czego się spodziewasz, a `Alt` z podgłośnieniem lub ściszeniem porusza się mniejszymi krokami. `Shift + Mute` przechodzi do następnego wyjścia, co jest szybkim sposobem przełączania między głośnikami a słuchawkami. Klawisz wyciszenia mikrofonu wycisza mikrofon.

### Z terminala

| Polecenie | Co robi |
| --- | --- |
| `omarchy bluetooth status` | Czy Bluetooth jest włączony i co jest połączone |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamiętywane między ponownymi uruchomieniami |
| `omarchy bluetooth scan` | Szukaj pobliskich urządzeń |
| `omarchy bluetooth pair "AirPods Pro"` | Sparuj, zaufaj i połącz urządzenie, po nazwie lub adresie |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To samo co przyciski panelu |
| `omarchy audio output switch` | Przeskocz do następnego wyjścia |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Głośność, lub `+1` i `-1` dla drobnych kroków |
| `omarchy audio input mute` | Wycisz lub wyłącz wyciszenie mikrofonu |

Jeśli dźwięk lub Bluetooth całkowicie przestaną działać, zobacz [rozwiązywanie problemów](50-troubleshooting.md).

## Wskaźniki

Mały klaster na środku to widżet wskaźników. To glify stanu dla trybów, które włączyłeś: nie przeszkadzać, światło nocne, oczekujące [przypomnienie](13-reminders.md), aktywne nagrywanie ekranu i tryb czuwania, plus ostrzeżenia, czerwone w większości motywów, gdy włączone jest sudo bez hasła lub [logowanie bez hasła](49-security.md#passwordless-login). Podświetlają się, gdy tryb jest aktywny, a w przeciwnym razie nie przeszkadzają. Najedź tuż obok nich, tam gdzie siedziałyby nieaktywne, a te wyblakłe się pojawią, więc możesz kliknąć jeden, aby go włączyć, nie znając jego skrótu. Kliknięcie aktywnego wyłącza go z powrotem. Jeszcze jeden jest tylko od stanu: zdalna sesja świeci się na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff. Same tryby opisano w [przełącznikach](16-toggles-idle-screensaver.md).

Gdy [Omarchy Dictation](15-text-extraction-dictation.md) słucha, w pasku pojawia się mikrofon. Kliknij go, aby zatrzymać nagrywanie i wkleić tekst.

Jeśli wolisz, aby były zawsze widoczne, ustaw `alwaysShow` na `true` w wpisie `omarchy.indicators` w [pliku konfiguracyjnym](#the-config-file). A jeśli zależy ci tylko na niektórych z nich, wymień te, które chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widżet wskaźników, więc różne sekcje mogą pokazywać różne podzbiory.

## Przestawianie paska

Nie musisz otwierać pliku konfiguracyjnego, aby przesuwać rzeczy. Robisz to myszą:

- **Przesuń pasek.** Chwyć pusty fragment paska wokół środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek się tam przeniesie. Lewa, prawa, górna i dolna działają, a każdy widżet się dostosowuje (pionowe paski wracają do kompaktowych form tylko z ikonami). Kliknięcie i przytrzymanie zaczyna to samo przeciąganie.
- **Zmień jego tło.** Kliknij dwukrotnie lewym przyciskiem tę samą pustą przestrzeń, aby przełączać cyklicznie tło paska z przezroczystego na szkliste i nieprzezroczyste.
- **Przesuń widżet.** Przeciągnij dowolny widżet, aby zmienić jego kolejność lub wrzucić go do innej sekcji. Pozostałe widżety rozsuwają się, aby zrobić miejsce tam, gdzie wyląduje.

Środek paska to pudełko: co jest w środku, zostaje wyśrodkowane jako jedna grupa, a widżety po obu jego stronach przylegają do jego krawędzi. Podczas przeciągania widżetu pudełko pokazuje się jako obrys lub linia w poprzek paska, gdy jest puste, i możesz upuścić do niego lub obok niego. Gdy upuszczenie wylądowałoby w pudełku, pudełko rośnie, aby przyjąć widżet.

Widżet, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady zasobnika: przeciągnij go na zasobnik, a szuflada otworzy się, aby go przyjąć. Siedzi tam po ikonach aplikacji, pojawia się, gdy pojawia się szuflada, i trzyma szufladę otwartą, gdy jego panel jest otwarty. Przeciągnij go z powrotem na pasek, aby go przywrócić.

Jeśli wolisz wybrać z menu, _Wygląd > Pasek menu_ ma pozycję, a _Tło_ wybiera, jak pasek jest rysowany: _Nieprzezroczyste_, _Szkliste_ (przezroczyste, z rozmyciem tego, co za nim) lub _Przezroczyste_.

Te same rzeczy mają polecenia, czego chcesz do konfiguracji [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Aby całkowicie dodać lub usunąć widżet, użyj poleceń wtyczek. `omarchy plugin list` wypisuje każdy widżet, który powłoka zna, wraz z jego id, a potem:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Pasek zadań lub pasek menu

Trzy kolejne widżety są wbudowane i domyślnie wyłączone, dla paska, który działa jak ten na komputerze, z którego przyszedłeś. Pokazują się na pasku wzdłuż góry lub dołu.

| Widżet | Co to jest | Włącz go |
| --- | --- | --- |
| Lista okien | Okna obszaru roboczego według ikony i tytułu. Kliknij jedno, aby je skupić, albo aby zminimalizować to, w którym jesteś; kliknięcie środkowym zamyka je | `omarchy plugin enable omarchy.window-list` |
| Pasek menu | Menu dla aplikacji, w której jesteś, i jej okien oraz jedno dla systemu, gdy menu Omarchy nie jest na pasku | `omarchy plugin enable omarchy.menu-bar` |
| Tytuł ekranu | Wersja Omarchy i wolna pamięć | `omarchy plugin enable omarchy.screen-title` |

Lista okien i pasek menu przywracają też zminimalizowane okna. Bez żadnego z nich wyłączony dock pojawia się, gdy okno jest zminimalizowane.

Menu Omarchy może nosić słowo obok swojego logo, na przykład Start:

```bash
omarchy bar set omarchy.menu label Start
```

## Ukrywanie paska

`Super + Shift + Space` przełącza widoczność paska. Panele i skróty nadal działają, po prostu odzyskujesz piksele. Jest też w menu w _Wygląd > Pasek menu > Ukryj_.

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

Każdy widżet to jeden wpis w jednej z pięciu tablic układu, a jego ustawienia siedzą w linii w tym wpisie. Nie ma osobnego pliku ustawień ani podobiektu `config`. `format`, `formatAlt` (to, do czego przechodzi kliknięcie prawym) i `verticalFormat` zegara żyją właśnie tam w `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` przylegają po obu stronach pudełka, dzięki czemu zegar zostaje dokładnie na środku, nawet gdy pogoda i plakietka aktualizacji przychodzą i odchodzą. Umieść więcej niż jeden widżet w `center`, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada warta przyswojenia: **gdy masz własny `shell.json`, to on się liczy**. Dopóki niczego nie dostosujesz, powłoka czyta domyślny plik Omarchy. W momencie, gdy przeciągniesz widżet, uruchomisz `omarchy bar` lub sam wyedytujesz plik, jest twój. Omarchy nie łączy swoich ustawień domyślnych z twoim plikiem, więc nowe domyślne widżety w przyszłych wydaniach Omarchy nie pojawią się automatycznie na twoim pasku. `omarchy bar defaults` przywraca dostarczony układ, kiedykolwiek chcesz czystej karty.

Ten sam plik trzyma też twoje czasy bezczynności na najwyższym poziomie, poza kluczem `bar`. Zobacz [bezczynność](16-toggles-idle-screensaver.md#idle).
