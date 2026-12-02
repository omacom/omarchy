# Górny pasek

Pasek wzdłuż górnej krawędzi ekranu to pasek Omarchy. To nie jest doczepiony na siłę pasek stanu, lecz część powłoki Omarchy, jednego długo działającego procesu Quickshell, który rysuje też menu, powiadomienia, wyskakujące okna OSD i ekran blokady. Dlatego idealnie pasuje motywem do całej reszty i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

To także jedyny element pulpitu, który jest zawsze na ekranie, więc warto wiedzieć, co robią te wszystkie małe glify.

## Co znajduje się na nim domyślnie

Pasek ma trzy sekcje. Po lewej znajduje się logo Omarchy (program uruchamiający menu) oraz wskaźniki obszarów roboczych. W środku znajdują się wskaźniki stanu, zegar, Elsewhen (zegar świata), pogoda oraz znaczek aktualizacji Omarchy. Po prawej: zasobnik systemowy, układ klawiatury (gdy skonfigurowano więcej niż jeden układ lub metodę wprowadzania), agenty, bluetooth, sieć, dźwięk, ekran i zasilanie.

Kilka z nich pojawia się tylko wtedy, gdy ma coś do powiedzenia. Układ klawiatury pojawia się tylko wtedy, gdy skonfigurowałeś więcej niż jeden układ lub metodę wprowadzania. Znaczek aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy.

## Klikanie

Prawie każdy widżet robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest część, którą ludzie pomijają — pod prawym i środkowym przyciskiem kryje się wiele dobrych rzeczy.

| Widżet | Lewy | Prawy | Środkowy / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Obszary robocze | Przejdź do tego obszaru roboczego na tym monitorze | — | Przewijanie: następny/poprzedni obszar roboczy |
| Zegar | Wyskakujące okno kalendarza | Przełączaj format etykiety | Środkowy: wybór strefy czasowej |
| Zegar świata | Panel zegara świata | Odśwież | Środkowy: odśwież |
| Pogoda | Wyskakujące okno prognozy | Pełna pogoda jako powiadomienie | Środkowy: odśwież |
| Dźwięk | Panel dźwięku | Wycisz | Środkowy: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środkowy: panel dźwięku · przewijanie: głośność wejściowa |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Przełącz radio | — |
| Ekran | Panel ekranu | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz procent baterii | — |
| Media | Odtwarzaj/wstrzymaj | Wyskakujące okno okładki | Środkowy: następny · przewijanie: poprzedni/następny |
| Agenty | Panel agentów | Uruchom swojego agenta | Środkowy: odśwież zużycie |
| Zasobnik | Najedź, aby odsłonić szufladę | Kliknij prawym przyciskiem szewron, aby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko z tej tabeli znajduje się domyślnie na Twoim pasku. Widżet mediów (MPRIS „teraz odtwarzane”, z przewijanym utworem i wykonawcą) oraz widżet mikrofonu są wbudowane, ale domyślnie wyłączone — dodaj je, jeśli chcesz, tak jak opisano poniżej.

## Panele

Kliknięcie ikony na pasku otwiera panel, czyli porządne wyskakujące okno ze suwakami, listami i nawigacją z klawiatury, a nie podpowiedź. Każdy ma też skrót klawiszowy, więc nigdy nie musisz celować w 16-pikselowy glif:

| Skrót klawiszowy | Panel |
| --- | --- |
| `Super + Ctrl + A` | Dźwięk |
| `Super + Ctrl + N` | Sieć |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Ekran |
| `Super + Ctrl + P` | Zasilanie |
| `Super + Ctrl + Alt + D` | Kalendarz |
| `Super + Ctrl + Alt + E` | Zegar świata |
| `Super + Ctrl + X` | Agenty |
| `Super + Ctrl + 1-9` | Przełącz n-ty panel w prawej sekcji |

Panele nie są tylko odczytami. To miejsca, w których naprawdę robisz daną rzecz:

- **Dźwięk** ma główny suwak głośności, wybór urządzenia wyjściowego i mikser dla poszczególnych aplikacji, dzięki czemu możesz ściszyć tę jedną kartę przeglądarki, nie ruszając całej reszty.
- **Sieć** skanuje w poszukiwaniu Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wyświetla listę Twoich urządzeń wraz z opcjami łączenia/rozłączania i poziomami baterii.
- **Zasilanie** pokazuje statystyki baterii, wykres poziomu baterii i czasu na zasilaniu z ostatnich 24 godzin (najedź na godzinę, aby zobaczyć, co zużyła) wraz z czasem włączonego ekranu, ogranicza ładowanie, aby oszczędzać baterię, przełącza profile zasilania (pamięta osobny wybór dla baterii i AC) i wyświetla trochę informacji o systemie.
- **Ekran** zawiera suwak jasności, rozmiar tekstu, presety skalowania monitora oraz — gdy masz więcej niż jeden ekran — elementy sterujące dla poszczególnych monitorów. Zobacz [monitory](33-monitors.md), aby dowiedzieć się więcej.
- **Zegar** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem między miesiącami.
- **Zegar świata** trzyma po jednym wierszu na miasto, wraz z jego pogodą i tym, jak mija mu dzień. Wyszukiwanie znajduje miejscowości, a nie tylko strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie Nowy Jork. Jeśli wiersz na górze podaje niewłaściwe miasto, kliknij go i powiedz, gdzie jesteś; wybierz miejsce w innej strefie czasowej, a zegar systemowy też tam się przeniesie, co przydaje się w podróży. Najedź na miasto i kliknij przycisk osoby, aby powiedzieć, kto tam mieszka — zwykłe imiona lub nazwy użytkownika GitHub z `@`, aby dołączyć też ich twarze.

Każdy panel obsługuje klawiaturę równie dobrze jak mysz: strzałki poruszają, Return aktywuje, Tab przechodzi do sąsiedniego panelu, a Escape zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając zasobnik, ponieważ nie ma on własnego panelu. Numer odpowiada więc ikonie, na którą byś wskazał.

### Tailscale i Dropbox

Dwa kolejne widżety pojawiają się na pasku dopiero po zainstalowaniu odpowiedniej usługi z **Instalacja → Usługa** i oba warto znać, ponieważ robią więcej niż tylko zgłaszają stan.

Panel **Tailscale** łączy i rozłącza tailnet, przełącza między kontami i wybiera węzeł wyjściowy (na tej liście pojawiają się zarówno Twoje własne maszyny, jak i regiony Mullvad). Przegląda też Twoje maszyny — a gdy jedna jest zaznaczona, `s` wysyła do niej pliki przez Taildrop, co jest najszybszym sposobem przeniesienia pliku na telefon lub inny laptop. `c` kopiuje adres IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. W każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz kliknąć. To samo z terminala to `omarchy tailscale send <machine> [file...]`.

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca wykorzystałeś, i wyświetla listę ostatnio zsynchronizowanych plików.

Usunięcie którejkolwiek usługi zdejmuje jej widżet z paska.

## Wskaźniki

Mały klaster w środku to widżet wskaźników. Są to glify stanu trybów, które włączyłeś: nie przeszkadzać, światło nocne, oczekujące [przypomnienie](09-reminders.md), aktywne nagrywanie ekranu i czuwanie, a także ostrzeżenia, gdy włączone jest sudo bez hasła lub ktoś jest połączony z sesją zdalną. Podświetlają się, gdy tryb jest aktywny, a poza tym nie przeszkadzają — najedź tuż obok nich, tam, gdzie znajdowałyby się nieaktywne, aby je podejrzeć. Kliknięcie wskaźnika przełącza ten tryb. Jeden jest tylko wskaźnikiem stanu: sesja zdalna świeci na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff.

Jeśli wolisz, aby były zawsze widoczne, ustaw `alwaysShow` na `true` w widżecie. A jeśli interesują Cię tylko niektóre z nich, wypisz te, które chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widżet wskaźników, więc różne sekcje mogą pokazywać różne podzbiory.

## Przestawianie paska

Pasek konfiguruje się sam. Nie musisz otwierać pliku konfiguracyjnego, aby poprzestawiać rzeczy.

Chwyć pusty fragment paska w okolicy środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek tam się przeniesie — lewa, prawa, górna i dolna działają, a każdy widżet się dostosowuje (pionowe paski przechodzą na kompaktowe formy zawierające tylko ikony). Kliknięcie i przytrzymanie rozpoczyna to samo przeciąganie. Kliknij dwukrotnie lewym przyciskiem to samo puste miejsce, aby cyklicznie przełączać tło paska z przezroczystego na szklane i nieprzezroczyste. Przeciągaj też dowolny widżet, aby zmienić jego kolejność lub wrzucić go do innej sekcji; pozostałe widżety rozsuwają się, aby zrobić miejsce tam, gdzie wyląduje.

Środek paska to pudełko: wszystko, co się w nim znajduje, pozostaje wyśrodkowane jako jedna grupa, a widżety po obu jego stronach wiszą na jego krawędziach. Gdy przeciągasz widżet, pudełko pokazuje się jako obrys, a gdy jest puste — jako linia w poprzek paska, i możesz upuścić widżet do niego lub obok niego. Gdy upuszczenie miałoby trafić do pudełka, pudełko powiększa się, aby przyjąć widżet.

Widżet, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady zasobnika: przeciągnij go na zasobnik, a szuflada otworzy się, aby go przyjąć. Siedzi tam za ikonami aplikacji, pojawia się zawsze, gdy pojawia się szuflada, i utrzymuje swoją szufladę otwartą, gdy jego panel jest otwarty. Przeciągnij go z powrotem na pasek, aby go przywrócić.

Jeśli wolisz wybierać z menu, **Wygląd → Pasek menu** zawiera pozycję, a **Tło paska** wybiera sposób rysowania paska: **Nieprzezroczysty pasek**, **Szklany pasek** (przezroczysty, z rozmyciem tego, co jest za nim) lub **Przezroczysty pasek**.

Te same rzeczy mają polecenia, a to jest to, czego potrzebujesz do konfiguracji [dotfiles](31-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Aby całkowicie dodać lub usunąć widżet, użyj poleceń wtyczek. `omarchy plugin list` wypisuje każdy widżet znany powłoce wraz z jego id, a następnie:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Ukrywanie paska

`Super + Shift + Space` wyłącza pasek i włącza go z powrotem bez zabijania powłoki — panele i skróty klawiszowe nadal działają, po prostu odzyskujesz piksele. Znajduje się to też w menu w **Wygląd → Pasek menu → Ukryj pasek**.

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

Każdy widżet to jeden wpis w jednej z pięciu tablic układu, a jego ustawienia znajdują się w wierszu tego wpisu — nie ma osobnego pliku ustawień ani podobiektu `config`. `format`, `formatAlt` (to, do czego przełącza kliknięcie prawym przyciskiem) i `verticalFormat` zegara znajdują się właśnie tam w `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` wiszą po obu stronach pudełka, dzięki czemu zegar pozostaje dokładnie na środku, nawet gdy pogoda i znaczek aktualizacji pojawiają się i znikają. Umieść więcej niż jeden widżet w `center`, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada, którą warto sobie przyswoić: **gdy masz już własny `shell.json`, jest on kanoniczny**. Dopóki niczego nie dostosujesz, powłoka odczytuje domyślny plik Omarchy. W chwili, gdy przeciągniesz widżet, uruchomisz `omarchy bar` lub sam edytujesz plik, jest on Twój — nie ma głębokiego scalania, więc nowe domyślne widżety w przyszłych wydaniach Omarchy nie pojawią się automatycznie na Twoim pasku. `omarchy bar defaults` przywraca dostarczony układ zawsze, gdy chcesz zacząć od czystej kartki.

Ten sam plik przechowuje też czasy bezczynności na najwyższym poziomie, poza kluczem `bar`: `idle.screensaver` i `idle.lock`, oba w sekundach od przejścia w stan bezczynności. Domyślny wygaszacz ekranu włącza się więc po 150 sekundach, a blokada po 300.
