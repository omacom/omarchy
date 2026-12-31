# Górny pasek

Pasek wzdłuż góry ekranu to górny pasek. Pokazuje Twoje obszary robocze, zegar oraz stan dźwięku, sieci, baterii i całej reszty, a każda ikona na nim otwiera panel, w którym zmieniasz te rzeczy. To jedyny element pulpitu, który zawsze jest na ekranie, więc warto wiedzieć, co robią te wszystkie małe glify.

Górny pasek jest częścią powłoki Omarchy, tego samego programu, który rysuje też menu, powiadomienia, wyskakujące okna głośności i jasności oraz ekran blokady. Dlatego idealnie pasuje motywem do całej reszty i dlatego panel otwiera się natychmiast, zamiast uruchamiać nową aplikację.

## Co jest na nim domyślnie

Górny pasek ma trzy sekcje:

- **Lewa:** logo Omarchy (które otwiera menu Omarchy) i wskaźniki obszarów roboczych.
- **Środek:** [wskaźniki](#indicators) stanu, zegar, Elsewhen (zegar światowy), pogoda i plakietka aktualizacji Omarchy.
- **Prawa:** zasobnik systemowy (ikony działających aplikacji), układ klawiatury, agenci, Bluetooth, dźwięk, sieć, ekran i zasilanie.

![Lewa strona górnego paska: logo Omarchy i numery obszarów roboczych](images/top-bar-left.webp)
![Środek górnego paska: wskaźniki stanu, zegar, zegar światowy i pogoda](images/top-bar-center.webp)

![Prawa strona górnego paska: zasobnik, potem agenci, Bluetooth, dźwięk, ekran, sieć i zasilanie](images/top-bar-right.webp)

Kilka z nich pojawia się tylko wtedy, gdy mają coś do powiedzenia:

- Układ klawiatury pojawia się tylko wtedy, gdy skonfigurowałeś więcej niż jeden układ lub metodę wprowadzania.
- Plakietka aktualizacji pojawia się tylko wtedy, gdy czeka aktualizacja Omarchy.
- Widżet kamery pojawia się po prawej stronie, gdy Twoja kamera internetowa jest w użyciu, z opcjami gamma, kontrastu i nasycenia jej obrazu.
- Widżet Shure MV7+ pojawia się po prawej stronie, gdy ten mikrofon jest podłączony.

## Klikanie

Prawie każdy widżet robi coś po kliknięciu lewym, prawym i środkowym przyciskiem, a kilka reaguje na przewijanie. To jest część, którą ludzie pomijają: prawy i środkowy przycisk to miejsca, w których kryje się wiele dobrych rzeczy.

| Widżet | Lewe | Prawe | Środkowe / przewijanie |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nowy terminal | — |
| Obszary robocze | Przejdź do tego obszaru roboczego na tym monitorze | — | Przewijanie: następny/poprzedni obszar roboczy |
| Zegar | Wyskakujące okno kalendarza | Przełącz format etykiety | Środkowe: wybór strefy czasowej |
| Zegar światowy | Panel zegara światowego | Odśwież | Środkowe: odśwież |
| Pogoda | Wyskakujące okno prognozy | Pełna pogoda jako powiadomienie | Środkowe: odśwież |
| Dźwięk | Panel dźwięku | Wycisz | Środkowe: panel · przewijanie: głośność |
| Mikrofon | Wycisz mikrofon | — | Środkowe: panel dźwięku · przewijanie: głośność wejściowa |
| Sieć | Panel sieci | — | — |
| Bluetooth | Panel Bluetooth | Przełącz radio | — |
| Ekran | Panel ekranu | — | Przewijanie: jasność |
| Zasilanie | Panel zasilania | Przełącz procent baterii | — |
| Media | Odtwarzaj/wstrzymuj | Wyskakujące okno okładki | Środkowe: następny · przewijanie: poprzedni/następny |
| Agenci | Panel agentów | Uruchom swojego agenta | Środkowe: odśwież zużycie |
| Zasobnik | Najedź, aby odsłonić szufladę | Kliknij prawym przyciskiem na chevron, aby zarządzać | — |
| Aktualizacja Omarchy | Uruchom aktualizację | — | — |

Nie wszystko z tej tabeli jest od razu na Twoim górnym pasku. Widżet mediów (co jest teraz odtwarzane, z przewijającym się utworem i artystą) oraz widżet mikrofonu są wbudowane, ale domyślnie wyłączone. Dodaj je, jeśli ich chcesz, jak opisano w sekcji [przestawianie paska](#rearranging-the-bar).

## Panele

Kliknięcie ikony na górnym pasku otwiera panel, który jest prawdziwym wyskakującym oknem ze suwakami, listami i nawigacją z klawiatury, a nie podpowiedzią. Każdy ma też skrót klawiszowy, więc nigdy nie musisz celować w 16-pikselowy glif:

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

Bluetooth, Dźwięk, Ekran i Zasilanie znajdują się też w menu Omarchy w _Setup > Hardware_, a Wi-Fi w _Setup > Network_, każde tak długo, jak jego ikona jest na pasku.

Panele nie są tylko odczytami. To miejsca, w których faktycznie robisz daną rzecz:

- **Dźwięk** ma główny suwak głośności, wybór urządzenia wyjściowego i mikser dla poszczególnych aplikacji, więc możesz ściszyć tę jedną kartę przeglądarki bez dotykania całej reszty.
- **Sieć** skanuje w poszukiwaniu Wi-Fi, pokazuje siłę sygnału, łączy i pozwala wybrać dostawcę DNS.
- **Bluetooth** wyświetla listę Twoich urządzeń z łączeniem/rozłączaniem i poziomami baterii. Parowanie nowego urządzenia opisano w sekcji [dźwięk i Bluetooth](#sound-and-bluetooth).
- **Zasilanie** pokazuje poziom naładowania Twojej baterii, jej rozmiar i kondycję oraz ile baterii zużyło ostatnie uśpienie. Wykreśla ostatnie 24 godziny poziomu baterii i czasu na zasilaniu (najedź na godzinę, aby zobaczyć, ile zużyła) obok Twojego czasu włączenia ekranu. Ogranicza też ładowanie, aby oszczędzać baterię (z jednorazowym doładowaniem do 100% na czas podróży), i przełącza profile zasilania (pamięta osobny wybór dla baterii i AC).
- **Ekran** pokazuje jeden ekran naraz, z jego jasnością, rozmiarem tekstu, skalą, rozdzielczością i częstotliwością odświeżania. Przy więcej niż jednym ekranie mapa poniżej pokazuje je wszystkie w ich względnych rozmiarach: przeciągnij jeden obok drugiego, aby je ułożyć, kliknij jeden prawym przyciskiem, aby go obrócić, lub przełącz całą konfigurację między Extend a Mirror. Zobacz [monitory](34-monitors.md), aby dowiedzieć się więcej.
- **Zegar** otwiera siatkę miesiąca z numerami tygodni ISO i przechodzeniem po miesiącach.
- **Zegar światowy** trzyma jeden wiersz na miasto, z jego pogodą i tym, jak mija mu dzień. Wyszukiwanie znajduje miejscowości, a także strefy czasowe, więc Fort Lauderdale to Fort Lauderdale, a nie New York. Jeśli linia na górze podaje złe miasto, kliknij ją i powiedz, gdzie jesteś. Wybierz miejsce w innej strefie czasowej, a zegar systemowy też tam się przeniesie, co jest przydatne, gdy podróżujesz. Najedź na miasto i kliknij przycisk osoby, aby powiedzieć, kto tam mieszka: zwykłe imiona lub nazwy `@` GitHub, aby dodać też ich twarze.

Każdy panel obsługuje klawiaturę, a nie tylko mysz: strzałki poruszają, `Return` aktywuje, `Tab` przechodzi do sąsiedniego panelu, a `Esc` zamyka.

`Super + Ctrl + 1-9` liczy panele od lewej do prawej w prawej sekcji, pomijając zasobnik, ponieważ nie ma własnego panelu. Numer odpowiada więc ikonie, na którą byś wskazał.

### Tailscale i Dropbox

Dwa kolejne widżety pojawiają się na górnym pasku dopiero po zainstalowaniu pasującej usługi z _Install > Service_, a oba robią więcej niż raportowanie stanu. Zobacz [komercyjne aplikacje i usługi](22-commercial-apps-services.md), aby dowiedzieć się więcej o samych usługach.

Panel **Tailscale** łączy Cię z Twoją siecią tailnet (prywatną siecią, którą Tailscale tworzy z Twoich maszyn) i rozłącza z nią, przełącza między kontami i wybiera węzeł wyjściowy, maszynę, przez którą wychodzi Twój ruch internetowy (na tej liście pojawiają się zarówno Twoje własne maszyny, jak i regiony Mullvad).

Przegląda też Twoje maszyny. Gdy jedna jest wybrana, `s` wysyła do niej pliki przez Taildrop, transfer plików Tailscale, który jest najszybszym sposobem przeniesienia pliku na Twój telefon lub inny laptop. `c` kopiuje adres IP maszyny, `n` jej nazwę, a `d` jej pełną nazwę DNS. W każdym wierszu maszyny jest też przycisk wysyłania, jeśli wolisz kliknąć. To samo z terminala to `omarchy tailscale send <machine> [file...]`. Zobacz [sieć](36-networking.md), aby dowiedzieć się więcej.

Panel **Dropbox** obsługuje logowanie, pokazuje, ile miejsca wykorzystałeś, i wyświetla listę ostatnio zsynchronizowanych plików.

Usunięcie którejkolwiek usługi zdejmuje jej widżet z powrotem z górnego paska.

## Dźwięk i Bluetooth

Dwa panele pokrywają wszystko, co dotyczy tego, co słyszysz i co słyszy Ciebie: Dźwięk na `Super + Ctrl + A` i Bluetooth na `Super + Ctrl + B`. Oba otwierają się też z ich ikon na górnym pasku.

### Podłączanie słuchawek, głośników, myszy i klawiatur Bluetooth

1. Przełącz urządzenie w tryb parowania. Zazwyczaj jest to długie naciśnięcie jego przycisku zasilania lub Bluetooth, aż lampka zacznie migać.
2. Otwórz panel Bluetooth za pomocą `Super + Ctrl + B`. Skanowanie zaczyna się od razu po otwarciu. Jeśli Bluetooth jest wyłączone, najpierw włącz je w panelu.
3. Znajdź urządzenie w sekcji _AVAILABLE_ i naciśnij _Pair_.

To wszystko. Urządzenie przenosi się do _CONNECTED_, a od tej pory samo łączy się ponownie, gdy jest włączone w pobliżu. Gdy jest z dala, pozostaje w panelu w sekcji _PAIRED_, gdzie możesz je ręcznie _Connect_, _Disconnect_ lub _Forget_, aby zacząć od nowa.

Jeśli po podłączeniu słuchawek dźwięk nadal wydobywa się z laptopa, wybierz je jako wyjście w panelu Dźwięk.

### Wybieranie, skąd wychodzi i dokąd wchodzi dźwięk

Panel Dźwięk ma trzy części:

- _OUTPUT_ ma głośność i każde miejsce, do którego może trafić dźwięk: głośniki laptopa, słuchawki, monitor przez HDMI, głośnik Bluetooth. Kliknij jedno, aby wysłać tam wszystko, łącznie z tym, co już jest odtwarzane. AirPods z redukcją szumów pokazują tu też swoją baterię i trzy tryby słuchania: _Noiseless_ blokuje świat, _Adaptive_ dopasowuje się do niego, a _Transparent_ go wpuszcza.
- _INPUT_ robi to samo dla mikrofonów.
- _SOURCES_ wyświetla każdą aplikację, która właśnie wydaje dźwięk, z własną głośnością, więc możesz ściszyć jedną kartę przeglądarki lub grę bez dotykania reszty. Pojawia się tylko, gdy coś jest odtwarzane.

Na klawiaturze klawisze głośności i wyciszenia robią to, czego się spodziewasz, a `Alt` ze zwiększaniem lub zmniejszaniem głośności porusza się w mniejszych krokach. `Shift + Mute` przeskakuje do następnego wyjścia, co jest szybkim sposobem przełączania się między głośnikami a słuchawkami. Klawisz wyciszenia mikrofonu wycisza mikrofon.

### Z terminala

| Polecenie | Co robi |
| --- | --- |
| `omarchy bluetooth status` | Czy Bluetooth jest włączone i co jest podłączone |
| `omarchy bluetooth on`, `off`, `toggle` | Radio Bluetooth, zapamiętywane po ponownych uruchomieniach |
| `omarchy bluetooth scan` | Szukaj urządzeń w pobliżu |
| `omarchy bluetooth pair "AirPods Pro"` | Sparuj urządzenie, zaufaj mu i połącz się z nim, według nazwy lub adresu |
| `omarchy bluetooth connect`, `disconnect`, `forget` | To samo co przyciski w panelu |
| `omarchy audio output switch` | Przeskocz do następnego wyjścia |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Głośność, lub `+1` i `-1` dla dokładnych kroków |
| `omarchy audio input mute` | Wycisz lub wyłącz wyciszenie mikrofonu |

Jeśli dźwięk lub Bluetooth całkowicie przestaną działać, zobacz [rozwiązywanie problemów](50-troubleshooting.md).

## Wskaźniki

Mały klaster na środku to widżet wskaźników. Są to glify stanu dla trybów, które włączyłeś: nie przeszkadzać, światło nocne, zakolejkowane [przypomnienie](13-reminders.md), aktywne nagrywanie ekranu i czuwanie, plus ostrzeżenia, czerwone w większości motywów, gdy włączone jest sudo bez hasła lub [logowanie bez hasła](49-security.md#passwordless-login). Świecą się, gdy tryb jest aktywny, a poza tym nie wchodzą w drogę. Najedź tuż obok nich, tam, gdzie znajdowałyby się nieaktywne, a te pojawią się przyciemnione, więc możesz kliknąć jeden, aby go włączyć, bez znajomości jego skrótu klawiszowego. Kliknięcie aktywnego wyłącza go z powrotem. Jeszcze jeden ma charakter wyłącznie statusowy: sesja zdalna świeci się na czerwono, gdy ktoś jest połączony z tą maszyną przez gliff. Same tryby opisano w [przełącznikach](16-toggles-idle-screensaver.md).

Gdy [Omarchy Dictation](15-text-extraction-dictation.md) nasłuchuje, na pasku pojawia się mikrofon. Kliknij go, aby zatrzymać nagrywanie i wkleić tekst.

Jeśli wolisz, aby były zawsze widoczne, ustaw `alwaysShow` na `true` we wpisie `omarchy.indicators` w [pliku konfiguracyjnym](#the-config-file). A jeśli zależy Ci tylko na niektórych z nich, wylistuj te, których chcesz, w `items`: `["Dnd", "Reminder", "NightLight"]`. Możesz mieć więcej niż jeden widżet wskaźników, więc różne sekcje mogą pokazywać różne podzbiory.

## Przestawianie paska

Nie musisz otwierać pliku konfiguracyjnego, aby przesuwać rzeczy. Robisz to myszą:

- **Przesuwanie paska.** Chwyć pusty fragment paska wokół środka i przeciągnij go w stronę innej krawędzi ekranu, a pasek tam się przeniesie. Lewa, prawa, górna i dolna działają, a każdy widżet się dopasowuje (pionowe paski przechodzą na kompaktowe formy tylko z ikonami). Kliknięcie i przytrzymanie rozpoczyna to samo przeciąganie.
- **Zmiana jego tła.** Kliknij dwukrotnie lewym przyciskiem tę samą pustą przestrzeń, aby przełączać tło paska między przezroczystym, szklistym a nieprzezroczystym.
- **Przesuwanie widżetu.** Przeciągnij dowolny widżet, aby zmienić jego kolejność lub wrzucić go do innej sekcji. Pozostałe widżety rozsuwają się, aby zrobić miejsce tam, gdzie wyląduje.

Środek paska to pudełko: wszystko, co w nim jest, pozostaje wyśrodkowane jako jedna grupa, a widżety po obu jego stronach zwisają z jego krawędzi. Gdy przeciągasz widżet, pudełko pokazuje się jako obrys lub linia w poprzek paska, gdy jest puste, i możesz upuścić widżet do niego lub obok niego. Gdy upuszczenie miałoby wylądować w pudełku, pudełko rośnie, aby przyjąć widżet.

Widżet, który chcesz mieć pod ręką, ale nie zawsze na widoku, może trafić do szuflady zasobnika: przeciągnij go na zasobnik, a szuflada otworzy się, aby go przyjąć. Siedzi tam za ikonami aplikacji, pojawia się, gdy pojawia się szuflada, i utrzymuje swoją szufladę otwartą, gdy jego panel jest otwarty. Przeciągnij go z powrotem na pasek, aby go przywrócić.

Jeśli wolisz wybierać z menu, _Appearance > Menu Bar_ ma pozycję, a _Background_ wybiera, jak pasek jest rysowany: _Opaque_, _Glassy_ (przezroczysty, z rozmyciem tego, co za nim) lub _Clear_.

Te same rzeczy mają polecenia, co jest tym, czego potrzebujesz do konfiguracji [dotfiles](44-dotfiles.md):

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Aby dodać lub usunąć widżet całkowicie, użyj poleceń wtyczek. `omarchy plugin list` wypisuje każdy widżet, o którym wie powłoka, wraz z jego id, a potem:

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Pasek zadań lub pasek menu

Trzy kolejne widżety są wbudowane i domyślnie wyłączone, dla paska, który działa jak ten na komputerze, z którego przesiadłeś się. Pokazują się na pasku wzdłuż góry lub dołu.

| Widżet | Czym jest | Włącz go |
| --- | --- | --- |
| Lista okien | Okna obszaru roboczego według ikony i tytułu. Kliknij jedno, aby przejść do niego lub zminimalizować to, w którym jesteś; kliknięcie środkowym przyciskiem je zamyka | `omarchy plugin enable omarchy.window-list` |
| Pasek menu | Menu dla aplikacji, w której jesteś, i jej okien, a także jedno dla systemu, gdy menu Omarchy nie jest na pasku | `omarchy plugin enable omarchy.menu-bar` |
| Tytuł ekranu | Wersja Omarchy i wolna pamięć | `omarchy plugin enable omarchy.screen-title` |

Lista okien i pasek menu przywracają też zminimalizowane okna. Bez żadnego z nich dock, który jest wyłączony, wysuwa się, gdy okno jest zminimalizowane.

Menu Omarchy może nieść słowo obok swojego logo, na przykład Start:

```bash
omarchy bar set omarchy.menu label Start
```

Menu otwiera się na środku ekranu. Aby zamiast tego otwierało się przy swoim przycisku, jak robi to menu start:

```bash
omarchy bar set omarchy.menu attached true --json
```

## Ukrywanie paska

`Super + Shift + Space` wyłącza pasek i włącza go z powrotem. Panele i skróty klawiszowe nadal działają, po prostu odzyskujesz piksele. Jest też w menu w _Appearance > Menu Bar > Hide_.

## Plik konfiguracyjny

Całość jest przechowywana w `~/.config/omarchy/shell.json`, pod kluczem `bar`. Oto przycięta wersja:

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

Każdy widżet to jeden wpis w jednej z pięciu tablic układu, a jego ustawienia znajdują się bezpośrednio w tym wpisie. Nie ma osobnego pliku ustawień ani podobiektu `config`. `format`, `formatAlt` (to, na co przełącza kliknięcie prawym przyciskiem) i `verticalFormat` zegara żyją właśnie tam, w `{ "id": "omarchy.clock" }`.

`center` to pudełko na środku paska: wszystko w nim jest wyśrodkowane na ekranie jako jedna grupa. `centerBegin` i `centerEnd` zwisają po obu stronach pudełka, dzięki czemu zegar pozostaje dokładnie na środku, nawet gdy pogoda i plakietka aktualizacji pojawiają się i znikają. Umieść więcej niż jeden widżet w `center`, a będą wyśrodkowane razem; zostaw je puste, a `centerBegin` i `centerEnd` spotkają się na środku paska.

Jedna zasada warta zapamiętania: **gdy masz własny `shell.json`, to on się liczy**. Dopóki niczego nie dostosujesz, powłoka czyta domyślny plik Omarchy. W momencie, gdy przeciągniesz widżet, uruchomisz `omarchy bar` lub sam edytujesz plik, jest Twój. Omarchy nie łączy swoich wartości domyślnych z Twoim plikiem, więc nowe domyślne widżety w przyszłych wydaniach Omarchy nie pojawią się automatycznie na Twoim pasku. `omarchy bar defaults` przywraca dostarczony układ, gdy tylko chcesz zacząć z czystą kartą.

Ten sam plik przechowuje też Twoje czasy bezczynności na najwyższym poziomie, poza kluczem `bar`. Zobacz [bezczynność](16-toggles-idle-screensaver.md#idle).
