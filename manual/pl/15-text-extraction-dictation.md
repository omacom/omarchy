# Wyodrębnianie tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez wpisywania go: wyciągnij go z czegokolwiek na ekranie albo go podyktuj.

### Wyodrębnianie tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć obszar na ekranie do wyodrębnienia tekstu. Tesseract, otwartoźródłowy silnik OCR (rozpoznawania tekstu), szybko zamieni potem to zaznaczenie na tekst i umieści go w schowku. Potem wystarczy nacisnąć `Super + V`, aby wkleić. Znajdziesz to też w menu Omarchy pod _Trigger > Capture_, wraz z resztą [narzędzi do przechwytywania](14-screenshots-recording.md).

Bardzo się to przydaje do wyciągania adresów ze stopek obrazów albo numerów telefonów osadzonych w nagłówkach stron internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a podyktowany tekst pojawi się w aktywnym polu wprowadzania. Albo naciśnij `Alt + Space`, aby zacząć dyktować, i ponownie, aby przestać.

Obsługiwane są cztery backendy dyktowania (programy, które wykonują transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jeden w menu Omarchy pod _Setup > Dictation > Engine_. Wybranie backendu zainstaluje go w razie potrzeby i ustawi go jako domyślny dla dyktowania.

| Backend | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślny przy świeżych instalacjach w każdym innym języku, korzysta z przetwarzania w chmurze bez pobierania modeli offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze lub lokalne. Aktualizuje go `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Domyślny przy świeżych instalacjach w języku arabskim, chińskim, niderlandzkim, angielskim, francuskim, niemieckim, greckim, włoskim, japońskim, koreańskim, polskim, portugalskim, hiszpańskim i wietnamskim, i sam rozpoznaje, którym z nich mówisz. Działa w całości na Twoim komputerze, bez konta ani usługi w tle. Pobieranie 430MB, plus około 440MB na Intel Panther Lake, gdzie działa na NPU. Usuwa też „um” i fałszywe starty | Nic do ustawiania. Wpisuje wszystko naraz, gdy przestaniesz, albo na bieżąco, gdy mówisz, przy użyciu _Setup > Dictation > Live_. Nazwy w oknie, do którego dyktujesz, wychodzą poprawnie, ponieważ czyta to okno, gdy mówisz, niczego nie przechowując ani nie wysyłając. Wypisz inne nazwy i terminy, które przekręca, pod _Setup > Dictation > Words_, po jednym w linii. Gdy słucha, muzyka i filmy się wstrzymują, na górnym pasku pojawia się ikona mikrofonu, a wzdłuż dołu okna za Twoim głosem podąża poświata |
| [Voxtype](https://voxtype.io/) | Działa na Twoim komputerze. Ładuje podstawowy model angielski, który zajmuje 150MB | Zmień model poleceniem `voxtype setup model`, a inne ustawienia w `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Działa na Twoim komputerze. Pobiera swój model mowy podczas konfiguracji i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony w zasobniku na górnym pasku albo uruchamiając `hex`, aby zmienić model i inne ustawienia |

Uruchom `omarchy default dictation`, aby zobaczyć, który jest wybrany.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` uruchamia dyktowanie także wtedy, gdy jest użyty razem z innym modyfikatorem, więc do skrótów klawiszowych wymagających Alt używaj `Left Alt`.
- Na układach klawiatury, na których `Right Alt` to AltGr, także wtedy, gdy taki układ jest jednym z tych, na które się przełączasz, przytrzymaj go przez chwilę samego, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje swój znak.
- Wybranie Superwhisper wyłącza jego własny skrót przytrzymania i ustawia jego własny przełącznik na `Ctrl + Alt + Space`, utrzymując go oddzielnie od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu nagrywania, a jego skrót anulowania pozostaje dostępny. W `~/.config/hypr/` nie jest potrzebna żadna konfiguracja Superwhisper.
- Jeśli skonfigurowałeś dyktowanie, zanim `Alt + Space` stało się domyślne, możesz nadal mieć `F9` do funkcji push-to-talk albo `Super + Ctrl + X` do przełączania dyktowania. Panel agentów też używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszystkie starsze przypisania dyktowania pod _Setup > Keyboard > Keybindings_.

Do własnych skrótów klawiszowych i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Wybrany backend obsługuje nagrywanie i transkrypcję.

### Dodawanie kolejnego backendu

Dodatkowe backendy mogą się integrować bez zmieniania Omarchy:

- Udostępnij wykonywalny plik o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle` oraz szybko zwraca wynik, ze statusem niezerowym w przypadku niepowodzenia. `stop` musi zakończyć się powodzeniem, gdy dostawca jest bezczynny albo niedostępny.
- Udostępnij `omarchy-install-dictation-<backend>` do konfiguracji; uruchamia go `omarchy default dictation <backend>`. Konfiguruje on dostawcę i po pomyślnej konfiguracji wywołuje `omarchy-dictation-use <backend>`, co zatrzymuje poprzedni backend i zapisuje wybór.
- Nazwy backendów używają małych liter, cyfr i myślników.
- Dodaj wpis menu pod `setup.dictation.engine` za pomocą rozszerzenia menu Omarchy, aby wywoływać ten selektor.
- Opcjonalna integracja z pulpitem może mieszkać w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
