# Wyodrębnianie tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez pisania na klawiaturze: wyciągnij go z czegokolwiek na ekranie albo go podyktuj.

### Wyodrębnianie tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć obszar ekranu do wyodrębnienia tekstu. Tesseract, silnik OCR (rozpoznawania tekstu) o otwartym kodzie źródłowym, szybko przekształci to zaznaczenie w tekst i umieści je w schowku. Potem wystarczy nacisnąć `Super + V`, aby wkleić. Znajdziesz to też w menu Omarchy w _Wyzwalacz > Przechwytywanie_, razem z resztą [narzędzi do przechwytywania](14-screenshots-recording.md).

Bardzo się to przydaje do wyciągania adresów ze stopek obrazów albo numerów telefonów osadzonych w nagłówkach na stronach internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a podyktowany tekst pojawi się w aktywnym polu wprowadzania. Możesz też nacisnąć `Alt + Space`, aby zacząć dyktować, i nacisnąć ponownie, aby zakończyć.

Obsługiwane są trzy backendy dyktowania (programy, które wykonują transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jeden w menu Omarchy w _Konfiguracja > Dyktowanie > Silnik_. Wybranie backendu zainstaluje go w razie potrzeby i ustawi jako domyślny dla dyktowania.

| Backend | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślny na świeżych instalacjach we wszystkich pozostałych językach, gdzie pierwsze naciśnięcie `Alt + Space` go instaluje (pobieranie 65MB). Korzysta z przetwarzania w chmurze, bez pobierania modeli do pracy offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze albo lokalne. Jest aktualizowany przez `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Domyślny na świeżych instalacjach w językach: arabskim, chińskim, niderlandzkim, angielskim, francuskim, niemieckim, greckim, włoskim, japońskim, koreańskim, polskim, portugalskim, hiszpańskim i wietnamskim, i sam rozpoznaje, którym z nich mówisz. Działa w całości na Twoim komputerze, bez konta ani usługi w tle. Pobieranie 430MB, a do tego około 440MB na Intel Panther Lake, gdzie działa na NPU. Usuwa też „yyy” i urwane początki zdań | Nic do skonfigurowania. Wpisuje wszystko naraz, gdy przestaniesz mówić, albo na bieżąco, gdy mówisz, z opcją _Konfiguracja > Dyktowanie > Na żywo_. Nazwy z okna, do którego dyktujesz, wychodzą poprawnie, ponieważ odczytuje okno, gdy mówisz, niczego przy tym nie przechowując ani nie wysyłając. Inne nazwy i terminy, które przekręca, wypisz w _Konfiguracja > Dyktowanie > Słowa_, po jednym w wierszu. Gdy słucha, muzyka i filmy się pauzują, na górnym pasku pojawia się ikona mikrofonu, a u dołu okna za Twoim głosem podąża poświata |
| [Hex](https://anoma.ly/hex/) | Działa na Twoim komputerze. Podczas konfiguracji pobiera swój model mowy i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony w zasobniku na górnym pasku albo uruchom `hex`, aby zmienić model i inne ustawienia |

Uruchom `omarchy default dictation`, aby zobaczyć, który jest wybrany.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` uruchamia też dyktowanie, gdy jest używany razem z innym modyfikatorem, więc do skrótów klawiszowych wymagających Alt używaj `Left Alt`.
- Na układach klawiatury, w których `Right Alt` to AltGr, także gdy taki układ jest jednym z układów, na które się przełączasz, przytrzymaj go przez chwilę samego, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje jego znak.
- Wybranie Superwhisper wyłącza jego własny skrót przytrzymania i ustawia jego własny przełącznik na `Ctrl + Alt + Space`, oddzielając go od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu nagrywania, a jego skrót anulowania pozostaje dostępny. W `~/.config/hypr/` nie jest potrzebna żadna konfiguracja Superwhisper.
- Jeśli skonfigurowałeś dyktowanie, zanim `Alt + Space` stało się domyślne, możesz nadal mieć `F9` jako push-to-talk albo `Super + Ctrl + X` do przełączania dyktowania. Panel agentów także używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszelkie starsze przypisania dyktowania w _Konfiguracja > Klawiatura > Przypisania klawiszy_.

Do własnych skrótów klawiszowych i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Wybrany backend obsługuje nagrywanie i transkrypcję.

### Dodawanie kolejnego backendu

Dodatkowe backendy mogą integrować się bez zmieniania Omarchy:

- Udostępnij plik wykonywalny o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle`, szybko zwraca wynik i zwraca niezerowy status w przypadku niepowodzenia. `stop` musi kończyć się powodzeniem, gdy dostawca jest bezczynny albo niedostępny.
- Udostępnij `omarchy-install-dictation-<backend>` na potrzeby konfiguracji; uruchamia go `omarchy default dictation <backend>`. Konfiguruje dostawcę, a po pomyślnej konfiguracji wywołuje `omarchy-dictation-use <backend>`, co zatrzymuje poprzedni backend i zapisuje wybór.
- Nazwy backendów składają się z małych liter, cyfr i myślników.
- Dodaj wpis menu pod `setup.dictation.engine` przez rozszerzenie menu Omarchy, aby wywoływał ten selektor.
- Opcjonalna integracja z pulpitem może znajdować się w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
