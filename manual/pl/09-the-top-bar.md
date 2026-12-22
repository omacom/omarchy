# Górny pasek

Pasek wzdłuż górnej krawędzi ekranu to górny pasek. Pokazuje obszary robocze, zegar oraz stan dźwięku, sieci, baterii i całej reszty, a każda ikona na nim otwiera panel, w którym zmieniasz te rzeczy. To jedyny element pulpitu, który jest zawsze na ekranie, więc warto wiedzieć, co robią wszystkie te małe glify.

Górny pasek jest częścią powłoki Omarchy, jednego programu, który rysuje też menu, powiadomienia, wyskakujące okienka głośności i jasności oraz ekran blokady. Dlatego idealnie pasuje motywem do całej reszty i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

## Co jest na nim domyślnie

Górny pasek ma trzy sekcje:

- **Lewa:** logo Omarchy (które otwiera menu Omarchy) i wskaźniki obszarów roboczych.
- **Środek:** [wskaźniki](#indicators) stanu, zegar, Elsewhen (zegar światowy), pogoda i plakietka aktualizacji Omarchy.
- **Prawa:** zasobnik systemowy (ikony uruchomionych aplikacji), układ klawiatury, agenci, bluetooth, dźwięk, sieć, ekran i zasilanie.

![Lewa strona górnego paska: logo Omarchy i numery obszarów roboczych](images/top-bar-left.webp)
![Środek górnego paska: wskaźniki stanu, zegar, zegar światowy i pogoda](images/top-bar-center.webp)

![Prawa strona górnego paska: zasobnik, potem agenci, bluetooth, dźwięk, ekran, sieć i zasilanie](images/top-bar-right.webp)

Kilka z nich pojawia się tylko wtedy, gdy mają coś do powiedzenia:

- Układ klawiatury pojawia się tylko wtedy, gdy skonfigurowano więcej niż jeden układ lub metodę wprowadzania.
- Plakietka aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy.
- Po prawej stronie pojawia się widżet kamery, gdy kamera internetowa jest w użyciu, z gammą, kontrastem i nasyceniem jej obrazu.
- Po prawej stronie pojawia się widżet Shure MV7+, gdy ten mikrofon jest podłączony.

## Klikanie tu i tam

Prawie każdy widżet robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest część, która ludziom umyka: pod prawym i środkowym przyciskiem kryje się wiele dobrego.

| Widżet | Lewy | Prawy | Środkowy / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Obszary robocze | Przejdź do tego obszaru roboczego na tym monitorze | — | Przewijanie: następny/poprzedni obszar roboczy |
| Zegar | Wyskakujący kalendarz | Przełącz format etykiety | Środkowy: wybór strefy czasowej |
| Zegar światowy | Panel zegara światowego | Odśwież | Środkowy: odśwież |
| Pogoda | Wyskakująca prognoza | Pełna pogoda jako powiadomienie | Środkowy: odśwież |
| Dźwięk | Panel dźwięku | Wycisz | Środkowy: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środkowy: panel dźwięku · przewijanie: głośność wejściowa |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Przełącz radio | — |
| Ekran | Panel ekranu | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz procent baterii | — |
| Media | Odtwórz/wstrzymaj | Wyskakująca okładka | Środkowy: następny · przewijanie: poprzedni/następny |
| Agenci | Panel agentów | Uruchom swojego agenta | Środkowy: odśwież użycie |
| Zasobnik | Najedź, aby odsłonić szufladę | Kliknij prawym strzałkę, aby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko z tej tabeli jest na górnym pasku od razu po wyjęciu z pudełka. Widżet multimediów (co właśnie gra, z przewijającym się utworem i wykonawcą) i widżet mikrofonu są wbudowane, ale domyślnie wyłączone. Dodaj je, jeśli ich chcesz, jak opisano w sekcji [przestawiania paska](#rearranging-the-bar).

## Panele

Kliknięcie ikony na górnym pasku otwiera panel, czyli porządne wyskakujące okienko z suwakami, listami i nawigacją z klawiatury, a nie podpowiedź. Każdy ma też skrót klawiszowy, więc nigdy nie musisz celować w 16-pikselowy glif:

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

Panele nie są tylko odczytami. To w nich faktycznie robisz daną rzecz:

- **Dźwięk** ma główny suwak głośności, wybór urządzenia wyjściowego i mikser dla poszczególnych aplikacji, więc możesz ściszyć tę jedną kartę przeglądarki, nie dotykając całej reszty.
- **Sieć** skanuje w poszukiwaniu Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wyświetla urządzenia z możliwością łączenia/rozłączania i poziomami baterii. Parowanie nowego urządzenia opisano w sekcji [dźwięk i Bluetooth](#sound-and-bluetooth).
- **Zasilanie** pokazuje naładowanie, rozmiar i kondycję baterii oraz ile baterii zużył ostatni sen. Wykreśla ostatnie 24 godziny poziomu baterii i czasu na zasilaniu (najedź na godzinę, aby zobaczyć, ile zużyła) wraz z czasem włączonego ekranu. Ogranicza też ładowanie, aby oszczędzać baterię (z jednorazowym doładowaniem do 100% na czas podróży), i przełącza profile zasilania (zapamiętuje osobny wybór dla baterii i AC).
- **Ekran** pokazuje jeden ekran naraz, z jego jasnością, rozmiarem tekstu, skalą, rozdzielczością i częstotliwością odświeżania. Przy więcej niż jednym ekranie mapa poniżej pokazuje wszystkie w ich względnych rozmiarach: przeciągnij jeden obok drugiego, aby je ułożyć, kliknij jeden prawym przyciskiem, aby go obrócić, albo przełącz całą konfigurację między Rozszerz a Klonuj. Zobacz [monitory](34-monitors.md), aby dowiedzieć się więcej.
- **Zegar** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem po miesiącach.
- **Zegar światowy** trzyma wiersz dla każdego miasta, z jego pogodą i tym, jak mija jego dzień. Wyszukiwanie znajduje miejscowości, a nie tylko strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie Nowy Jork. Jeśli wiersz na górze podaje niewłaściwe miasto, kliknij go i powiedz, gdzie jesteś. Wybierz miejsce w innej strefie czasowej, a zegar systemowy też się tam przeniesie, co przydaje się w podróży. Najedź na miasto i kliknij przycisk osoby, aby powiedzieć, kto tam mieszka: zwykłe imiona albo nazwy użytkownika GitHub z `@`, aby przyciągnąć wraz z nimi ich twarze.

Każdy panel obsługuje klawiaturę równie dobrze jak mysz: strzałki poruszają, `Return` aktywuje, `Tab` przechodzi do sąsiedniego panelu, a `Esc` zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając zasobnik, ponieważ nie ma własnego panelu. Liczba odpowiada więc ikonie, na którą byś wskazał.

### Tailscale i Dropbox

Dwa kolejne widżety pojawiają się na górnym pasku dopiero po zainstalowaniu pasującej usługi z _Zainstaluj > Usługa_ i oba robią więcej niż tylko raportują stan. Zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md), aby dowiedzieć się więcej o samych usługach.

Panel **Tailscale** łączy i rozłącza tailnet (prywatną sieć, którą Tailscale tworzy z twoich maszyn), przełącza między kontami i wybiera węzeł wyjściowy, maszynę, przez którą wychodzi twój ruch internetowy (na tej liście pojawiają się zarówno twoje własne maszyny, jak i regiony Mullvad).

Przegląda też twoje maszyny. Przy wybranej maszynie `s` wysyła do niej pliki przez Taildrop, transfer plików Tailscale, co jest najszybszym sposobem przeniesienia pliku na telefon lub inny laptop. `c` kopiuje IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. Na każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz klikać. To samo z terminala to `omarchy tailscale send <machine> [file...]`. Zobacz [sieć](36-networking.md), aby dowiedzieć się więcej.

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca wykorzystano, i wyświetla ostatnio zsynchronizowane pliki.

Usunięcie którejkolwiek usługi zdejmie jej widżet z powrotem z górnego paska.

## Dźwięk i Bluetooth

Dwa panele obejmują wszystko, co dotyczy tego, co słyszysz i co słyszy ciebie: Dźwięk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba otwierają się też z ich ikon na górnym pasku.

### Podłączanie słuchawek, głośników, myszy i klawiatur Bluetooth

1. Przełącz urządzenie w tryb parowania. Zazwyczaj oznacza to długie naciśnięcie przycisku zasilania lub Bluetooth, aż lampka zacznie migać.
2. Otwórz panel Bluetooth skrótem `Super + Ctrl + B`. Skanuje, gdy tylko się otworzy. Jeśli Bluetooth jest wyłączone, włącz je najpierw w panelu.
3. Znajdź urządzenie w sekcji _DOSTĘPNE_ i naciśnij _Sparuj_.

To wszystko. Urządzenie przenosi się do sekcji _POŁĄCZONE_, a od tej pory łączy się samo, gdy zostanie włączone w pobliżu. Gdy jest z dala, pozostaje w panelu w sekcji _SPAROWANE_, gdzie możesz je ręcznie _Połączyć_, _Rozłączyć_ albo _Zapomnieć_, aby zacząć od nowa.

Jeśli po podłączeniu słuchawek dźwięk nadal wydobywa się z laptopa, wybierz je jako wyjście w panelu Dźwięk.

### Wybieranie, skąd wydobywa się dźwięk i dokąd trafia

Panel Dźwięk ma trzy części:

- _WYJŚCIE_ ma głośność i każde miejsce, do którego może trafić dźwięk: głośniki laptopa, słuchawki, monitor przez HDMI, głośnik Bluetooth. Kliknij jedno, aby wysłać tam wszystko, łącznie z tym, co już gra.
- _WEJŚCIE_ robi to samo dla mikrofonów.
- _ŹRÓDŁA_ wyświetla każdą aplikację, która właśnie wydaje dźwięk, z jej własną głośnością, więc możesz ściszyć jedną kartę przeglądarki lub grę, nie dotykając reszty. Pojawia się tylko wtedy, gdy coś gra.

Na klawiaturze klawisze głośności i wyciszenia robią to, czego się spodziewasz, a `Alt` z podnoszeniem lub obniżaniem głośności porusza się w drobniejszych krokach. `Shift + Mute` przechodzi do następnego wyjścia, co jest szybkim sposobem przełączania między głośnikami a słuchawkami. Klawisz wyciszenia mikrofonu wycisza mikrofon.

### Z terminala

| Polecenie | Co robi |
| --- | --- |
| `omarchy bluetooth status` | Czy Bluetooth jest włączone i co jest podłączone |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamiętywane po ponownych uruchomieniach |
| `omarchy bluetooth scan` | Szuka pobliskich urządzeń |
| `omarchy bluetooth pair "AirPods Pro"` | Paruje, ufa i łączy urządzenie, po nazwie lub adresie |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To samo co przyciski panelu |
| `omarchy audio output switch` | Przechodzi do następnego wyjścia |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Głośność, albo `+1` i `-1` dla drobnych kroków |
| `omarchy audio input mute` | Wycisza lub odciska mikrofon |

Jeśli dźwięk lub Bluetooth całkowicie przestaną działać, zobacz [rozwiązywanie problemów](50-troubleshooting.md).

## Wskaźniki

Mała grupa w środku to widżet wskaźników. Są to glify stanu dla trybów, które włączono: nie przeszkadzać, światło nocne, oczekujące [przypomnienie](13-reminders.md), aktywne nagrywanie ekranu i czuwanie, plus czerwone ostrzeżenia, gdy włączone jest sudo bez hasła lub [logowanie bez hasła](49-security.md#passwordless-login). Podświetlają się, gdy tryb jest aktywny, a poza tym pozostają z boku. Najedź tuż obok nich, tam, gdzie siedziałyby nieaktywne, a te pojawią się przyciemnione, więc możesz kliknąć jeden, aby go włączyć, bez znajomości jego skrótu klawiszowego. Kliknięcie aktywnego wyłącza go z powrotem. Jeszcze jeden jest tylko stanem: sesja zdalna podświetla się na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff. Same tryby opisano w sekcji [przełączniki](16-toggles-idle-screensaver.md).

Jeśli wolisz, aby były zawsze widoczne, ustaw `alwaysShow` na `true` przy wpisie `omarchy.indicators` w [pliku konfiguracyjnym](#the-config-file). A jeśli zależy ci tylko na niektórych z nich, wymień te, które chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widżet wskaźników, więc różne sekcje mogą pokazywać różne podzbiory.

## Przestawianie paska

Nie musisz otwierać pliku konfiguracyjnego, aby przesuwać rzeczy. Robisz to myszą:

- **Przesuń pasek.** Chwyć pusty fragment paska wokół środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek się tam przeniesie. Działa lewa, prawa, górna i dolna, a każdy widżet się dostosowuje (pionowe paski przechodzą do kompaktowych form tylko z ikonami). Kliknięcie i przytrzymanie rozpoczyna to samo przeciąganie.
- **Zmień jego tło.** Dwukrotnie kliknij lewym przyciskiem tę samą pustą przestrzeń, aby przełączać tło paska od przezroczystego przez szklane po nieprzezroczyste.
- **Przesuń widżet.** Przeciągnij dowolny widżet, aby zmienić jego kolejność lub wrzucić go do innej sekcji. Pozostałe widżety rozsuną się, aby zrobić miejsce tam, gdzie ma wylądować.

Środek paska to pudełko: wszystko, co w nim jest, pozostaje wyśrodkowane jako jedna grupa, a widżety po obu jego stronach zwisają z jego krawędzi. Gdy przeciągasz widżet, pudełko pokazuje się jako obrys, albo jako linia w poprzek paska, gdy jest puste, i możesz upuścić do niego lub obok niego. Gdy upuszczenie miałoby wylądować w pudełku, pudełko rośnie, aby przyjąć widżet.

Widżet, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady zasobnika: przeciągnij go na zasobnik, a szuflada otworzy się, aby go przyjąć. Siedzi tam za ikonami aplikacji, pojawia się, gdy tylko pojawia się szuflada, i utrzymuje szufladę otwartą, gdy jego panel jest otwarty. Przeciągnij go z powrotem na pasek, aby go tam przywrócić.

Jeśli wolisz wybierać z menu, _Wygląd > Pasek menu_ ma pozycję, a _Tło paska_ wybiera, jak pasek jest rysowany: _Nieprzezroczysty pasek_, _Szklany pasek_ (przezroczysty, z rozmyciem tego, co za nim) albo _Przezroczysty pasek_.

Te same rzeczy mają polecenia, co jest tym, czego chcesz do konfiguracji z [dotfiles](44-dotfiles.md):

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

## Ukrywanie paska

`Super + Shift + Space` wyłącza pasek i włącza go z powrotem. Panele i skróty klawiszowe nadal działają, po prostu odzyskujesz piksele. Jest to też w menu w sekcji _Wygląd > Pasek menu > Ukryj pasek_.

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

Każdy widżet to jeden wpis w jednej z pięciu tablic układu, a jego ustawienia siedzą w wierszu tego wpisu. Nie ma osobnego pliku ustawień ani podobiektu `config`. `format`, `formatAlt` (to, do czego przełącza kliknięcie prawym przyciskiem) i `verticalFormat` zegara żyją wszystkie właśnie tam, przy `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` zwisają po obu stronach pudełka, co sprawia, że zegar pozostaje dokładnie na środku, nawet gdy pogoda i plakietka aktualizacji przychodzą i odchodzą. Umieść w `center` więcej niż jeden widżet, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada, którą warto przyswoić: **gdy masz już własny `shell.json`, to właśnie on się liczy**. Dopóki niczego nie dostosujesz, powłoka odczytuje domyślny plik Omarchy. W chwili, gdy przeciągniesz widżet, uruchomisz `omarchy bar` albo sam wyedytujesz plik, należy on do ciebie. Omarchy nie łączy swoich ustawień domyślnych z twoim plikiem, więc nowe domyślne widżety w przyszłych wydaniach Omarchy nie pojawią się na twoim pasku automatycznie. `omarchy bar defaults` przywraca dostarczony układ, gdy tylko chcesz zacząć z czystą kartą.

Ten sam plik przechowuje też czasy bezczynności na najwyższym poziomie, poza kluczem `bar`. Zobacz [bezczynność](16-toggles-idle-screensaver.md#idle).
