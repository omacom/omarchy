# Górny pasek

Pasek wzdłuż górnej krawędzi ekranu to pasek Omarchy. To nie jest dokręcony pasek stanu, lecz część powłoki Omarchy, tego jednego, długo działającego procesu Quickshell, który rysuje też menu, powiadomienia, wyskakujące okienka OSD i ekran blokady. Dlatego idealnie pasuje motywem do całej reszty i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

To także jedyny element pulpitu, który jest zawsze na ekranie, więc warto wiedzieć, co robią te wszystkie małe glify.

## Co jest na nim domyślnie

Pasek ma trzy sekcje. Po lewej siedzi logo Omarchy (program uruchamiający menu) i wskaźniki obszarów roboczych. Pośrodku masz wskaźniki stanu, zegar, Elsewhen (zegar światowy), pogodę i odznakę aktualizacji Omarchy. Po prawej: zasobnik systemowy, układ klawiatury (gdy skonfigurowano więcej niż jeden układ lub metodę wprowadzania), agentów, bluetooth, audio, sieć, wyświetlacz i zasilanie.

Kilka z nich pojawia się tylko wtedy, gdy mają coś do powiedzenia. Układ klawiatury pojawia się tylko wtedy, gdy skonfigurowałeś więcej niż jeden układ lub metodę wprowadzania. Odznaka aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy. Jeszcze dwa widżety siedzą po prawej i pojawiają się tylko wtedy, gdy mają zastosowanie: widżet kamery, gdy kamera internetowa jest w użyciu, z gammą, kontrastem i nasyceniem dla jej obrazu, oraz widżet Shure MV7+, gdy ten mikrofon jest podłączony.

## Klikanie

Prawie każdy widżet robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest ta część, którą ludzie przegapiają — pod prawym i środkowym przyciskiem kryje się wiele dobrych rzeczy.

| Widget | Lewy przycisk | Prawy przycisk | Środkowy przycisk / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Obszary robocze | Przejdź do tego obszaru roboczego na tym monitorze | — | Przewijanie: następny/poprzedni obszar roboczy |
| Zegar | Wyskakujące okienko kalendarza | Przełącz format etykiety | Środkowy przycisk: wybór strefy czasowej |
| Zegar światowy | Panel zegara światowego | Odśwież | Środkowy przycisk: odśwież |
| Pogoda | Wyskakujące okienko prognozy | Pełna pogoda jako powiadomienie | Środkowy przycisk: odśwież |
| Audio | Panel audio | Wycisz | Środkowy przycisk: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środkowy przycisk: panel audio · przewijanie: głośność wejściowa |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Przełącz moduł radiowy | — |
| Wyświetlacz | Panel wyświetlacza | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz wyświetlanie procentu baterii | — |
| Media | Odtwórz/wstrzymaj | Wyskakujące okienko z okładką | Środkowy przycisk: następny · przewijanie: poprzedni/następny |
| Agenci | Panel agentów | Uruchom swojego agenta | Środkowy przycisk: odśwież użycie |
| Zasobnik | Najedź, aby odsłonić szufladę | Kliknij prawym przyciskiem strzałkę w kształcie szewronu, aby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko z tej tabeli jest na twoim pasku od razu po wyjęciu z pudełka. Widżet multimediów (MPRIS — teraz odtwarzane, z przewijającym się utworem i artystą) oraz widżet mikrofonu są wbudowane, ale domyślnie wyłączone — dodaj je, jeśli chcesz, jak opisano poniżej.

## Panele

Kliknięcie ikony paska otwiera panel, czyli porządne wyskakujące okienko z suwakami, listami i nawigacją z klawiatury, a nie podpowiedź. Każdy ma też skrót klawiszowy, więc nigdy nie musisz celować w 16-pikselowy glif:

| Hotkey | Panel |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Network |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Display |
| `Super + Ctrl + P` | Power |
| `Super + Ctrl + Alt + D` | Calendar |
| `Super + Ctrl + Alt + E` | World clock |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Toggle the nth panel in the right section |

Panele nie służą tylko do odczytu. To tam naprawdę robisz to, co trzeba:

- **Audio** ma główny suwak głośności, wybór urządzenia wyjściowego i mikser dla poszczególnych aplikacji, więc możesz ściszyć tę jedną kartę przeglądarki, nie ruszając całej reszty.
- **Network** skanuje sieci Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wyświetla listę twoich urządzeń wraz z łączeniem/rozłączaniem i poziomami baterii.
- **Power** pokazuje naładowanie, rozmiar i kondycję twojej baterii, rysuje wykres poziomu baterii i czasu na zasilaniu z ostatnich 24 godzin (najedź na godzinę, aby zobaczyć, ile zużyła) wraz z czasem włączenia ekranu, pokazuje, ile baterii zużył ostatni sen, ogranicza ładowanie, aby oszczędzać baterię (z jednorazowym doładowaniem do 100% na czas podróży), i przełącza profile zasilania (pamięta osobny wybór dla baterii i AC).
- **Display** pokazuje jeden wyświetlacz naraz, z jego jasnością, rozmiarem tekstu, skalą, rozdzielczością i częstotliwością odświeżania. Gdy masz więcej niż jeden ekran, mapa poniżej pokazuje je wszystkie w ich względnych rozmiarach: przeciągnij jeden obok drugiego, aby je ułożyć, kliknij jeden prawym przyciskiem, aby go obrócić, albo przełącz całą konfigurację między Extend a Mirror. Zobacz [monitory](33-monitors.md), aby poznać głębszą historię.
- **Clock** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem między miesiącami.
- **World clock** trzyma jeden wiersz na miasto, z jego pogodą i tym, jak mija mu dzień. Wyszukiwanie znajduje miejscowości, a nie tylko strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie New York. Jeśli wiersz na górze podaje złe miasto, kliknij go i powiedz, gdzie jesteś; wybierz miejsce w innej strefie czasowej, a zegar systemowy też się tam przeniesie, co jest przydatne w podróży. Najedź na miasto i kliknij przycisk osoby, aby powiedzieć, kto tam mieszka — zwykłe imiona albo identyfikatory GitHub poprzedzone `@`, aby zabrać ze sobą ich twarze.

Każdy panel przyjmuje zarówno klawiaturę, jak i mysz: strzałki przesuwają, Return aktywuje, Tab przechodzi do sąsiedniego panelu, a Escape zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając zasobnik, ponieważ nie ma własnego panelu. Numer odpowiada więc ikonie, na którą byś wskazał.

### Tailscale i Dropbox

Jeszcze dwa widżety pojawiają się na pasku dopiero po zainstalowaniu pasującej usługi z **Install → Service** i oba warto znać, ponieważ robią więcej niż tylko zgłaszają stan.

Panel **Tailscale** łączy i rozłącza tailnet, przełącza między kontami i wybiera węzeł wyjściowy (na tej liście pojawiają się zarówno twoje własne maszyny, jak i regiony Mullvad). Przegląda też twoje maszyny — a gdy jedna jest wybrana, `s` wysyła do niej pliki przez Taildrop, co jest najszybszym sposobem przeniesienia pliku na telefon lub inny laptop. `c` kopiuje adres IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. W każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz klikać. To samo z terminala to `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca wykorzystałeś, i wyświetla listę ostatnio zsynchronizowanych plików.

Usunięcie którejkolwiek usługi zdejmuje jej widżet z paska.

## Wskaźniki

Mały klaster pośrodku to widżet wskaźników. Są to glify stanu dla włączonych przez ciebie trybów: nie przeszkadzać, światło nocne, oczekujące [przypomnienie](09-reminders.md), aktywne nagrywanie ekranu i pozostawanie w gotowości, plus czerwone ostrzeżenia, gdy włączone jest sudo bez hasła lub [logowanie bez hasła](48-security.md#passwordless-login). Świecą się, gdy tryb jest aktywny, a w przeciwnym razie nie wchodzą w drogę — najedź tuż obok nich, tam gdzie siedziałyby nieaktywne, aby na nie zerknąć. Kliknięcie wskaźnika przełącza ten tryb. Jeszcze jeden służy tylko do zgłaszania stanu: sesja zdalna świeci się na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff.

Jeśli wolisz, aby były zawsze widoczne, ustaw `alwaysShow` na `true` w widżecie. A jeśli zależy ci tylko na niektórych z nich, wypisz te, które chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widżet wskaźników, więc różne sekcje mogą pokazywać różne podzbiory.

## Przestawianie paska

Pasek konfiguruje się sam. Nie musisz otwierać pliku konfiguracyjnego, aby coś przenieść.

Chwyć pusty fragment paska wokół środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek się tam przeniesie — lewa, prawa, górna i dolna krawędź działają, a każdy widżet się dostosowuje (pionowe paski przechodzą na kompaktowe formy tylko z ikonami). Kliknięcie i przytrzymanie rozpoczyna to samo przeciąganie. Kliknij dwukrotnie lewym przyciskiem ten sam pusty obszar, aby przełączać tło paska między przezroczystym, szklistym i nieprzezroczystym. Przeciągnij dowolny widżet, aby zmienić jego kolejność albo wrzucić go do innej sekcji; pozostałe widżety rozsuną się, aby zrobić miejsce tam, gdzie wyląduje.

Środek paska to pudełko: wszystko, co w nim jest, pozostaje wyśrodkowane jako jedna grupa, a widżety po obu jego stronach zwisają z jego krawędzi. Gdy przeciągasz widżet, pudełko pokazuje się jako kontur albo jako linia w poprzek paska, gdy jest puste, i możesz upuścić widżet do niego albo obok niego. Gdy upuszczenie miałoby wylądować w pudełku, pudełko rośnie, aby przyjąć widżet.

Widżet, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady zasobnika: przeciągnij go na zasobnik, a szuflada otworzy się, aby go przyjąć. Siedzi tam za ikonami aplikacji, pojawia się, gdy pojawia się szuflada, i utrzymuje szufladę otwartą, gdy jego panel jest otwarty. Przeciągnij go z powrotem na pasek, aby go przywrócić.

Jeśli wolisz wybrać z menu, **Appearance → Menu Bar** ma pozycję, a **Bar Background** wybiera, jak pasek jest rysowany: **Opaque Bar**, **Glassy Bar** (przezroczysty, z rozmytym tym, co za nim) albo **Clear Bar**.

Te same rzeczy mają polecenia, a to właśnie chcesz mieć w konfiguracji [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Aby dodać lub usunąć widżet całkowicie, użyj poleceń wtyczek. `omarchy plugin list` wypisuje każdy widżet znany powłoce wraz z jego identyfikatorem, a potem:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ukrywanie paska

`Super + Shift + Space` wyłącza pasek i włącza go z powrotem bez zabijania powłoki — panele i skróty klawiszowe nadal działają, po prostu odzyskujesz piksele. Jest to też w menu w **Appearance → Menu Bar → Hide Bar**.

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

Każdy widżet to jeden wpis w jednej z pięciu tablic układu, a jego ustawienia siedzą bezpośrednio w tym wpisie — nie ma osobnego pliku ustawień ani podobiektu `config`. `format`, `formatAlt` (to, do czego przełącza kliknięcie prawym przyciskiem) i `verticalFormat` zegara mieszkają właśnie tam, w `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` zwisają z obu stron pudełka i właśnie dlatego zegar pozostaje idealnie pośrodku, nawet gdy pogoda i odznaka aktualizacji pojawiają się i znikają. Umieść więcej niż jeden widżet w `center`, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada, którą warto sobie przyswoić: **gdy masz własny `shell.json`, to on jest kanoniczny**. Dopóki niczego nie dostosujesz, powłoka czyta domyślny plik Omarchy. W chwili, gdy przeciągniesz widżet, uruchomisz `omarchy bar` albo sam edytujesz plik, należy on do ciebie — nie ma głębokiego scalania, więc nowe domyślne widżety w przyszłych wydaniach Omarchy nie pojawią się na twoim pasku automatycznie. `omarchy bar defaults` przywraca dostarczony układ, gdy tylko chcesz zacząć od czystej kartki.

Ten sam plik przechowuje też twoje czasy bezczynności na najwyższym poziomie, poza kluczem `bar`: `idle.screensaver` i `idle.lock`, oba w sekundach od momentu przejścia w stan bezczynności. Domyślny wygaszacz ekranu włącza się więc po 150 sekundach, a blokada po 300.
