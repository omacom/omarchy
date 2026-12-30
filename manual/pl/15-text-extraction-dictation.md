# Wyodrębnianie tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez pisania na klawiaturze: wyciągnij go z czegokolwiek na ekranie albo go wypowiedz.

### Wyodrębnianie tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć obszar na ekranie do wyodrębnienia tekstu. Tesseract, silnik OCR (rozpoznawania tekstu) o otwartym kodzie źródłowym, szybko zamieni to zaznaczenie na tekst i umieści je w schowku. Potem wystarczy nacisnąć `Super + V`, aby wkleić. Znajdziesz to też w _Trigger > Capture_ w menu Omarchy, razem z pozostałymi [narzędziami do przechwytywania](14-screenshots-recording.md).

Bardzo pomaga to przy wyciąganiu adresów ze stopek obrazów albo numerów telefonów osadzonych w nagłówkach stron internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a podyktowany tekst pojawi się w aktywnym polu wprowadzania. Albo naciśnij `Alt + Space`, aby zacząć dyktować, i ponownie, aby przestać.

Obsługiwane są cztery zaplecza dyktowania (programy, które wykonują transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jedno w _Setup > Dictation > Engine_ w menu Omarchy. Wybranie zaplecza zainstaluje je w razie potrzeby i ustawi jako domyślne dla dyktowania.

| Zaplecze | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślne przy świeżych instalacjach w każdym innym języku, korzysta z przetwarzania w chmurze bez pobierania modeli offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze albo lokalne. Jest aktualizowane przez `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Domyślne przy świeżych instalacjach w języku arabskim, chińskim, niderlandzkim, angielskim, francuskim, niemieckim, greckim, włoskim, japońskim, koreańskim, polskim, portugalskim, hiszpańskim i wietnamskim, a samo rozpoznaje, którym z nich mówisz. Działa w całości na twojej maszynie, bez konta ani usługi w tle. Pobieranie 430MB plus około 440MB na Intel Panther Lake, gdzie działa na NPU. Usuwa też „yyy” i fałszywe początki | Nic nie trzeba ustawiać. Wpisuje wszystko naraz, gdy przestaniesz, albo na bieżąco, gdy mówisz, przy użyciu _Setup > Dictation > Live_. Wypisz nazwy i terminy, które rozpoznaje błędnie, w _Setup > Dictation > Words_, po jednym w wierszu. Podczas słuchania muzyka i filmy się wstrzymują, na górnym pasku pojawia się ikona mikrofonu, a poświata podąża za twoim głosem wzdłuż dołu okna |
| [Voxtype](https://voxtype.io/) | Działa na twojej maszynie. Ładuje podstawowy model języka angielskiego, który zajmuje 150MB | Zmień model poleceniem `voxtype setup model`, a inne ustawienia w `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Działa na twojej maszynie. Pobiera swój model mowy podczas konfiguracji i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony w zasobniku na górnym pasku albo uruchamiając `hex`, aby zmienić model i inne ustawienia |

Uruchom `omarchy default dictation`, aby zobaczyć, które jest wybrane.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` uruchamia też dyktowanie, gdy jest używany razem z innym modyfikatorem, więc do skrótów klawiszowych wymagających Alt używaj `Left Alt`.
- W układach klawiatury, w których `Right Alt` to AltGr, także gdy taki układ jest jednym z tych, na które się przełączasz, przytrzymaj go przez chwilę samodzielnie, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje swój znak.
- Wybranie Superwhisper wyłącza jego własny skrót klawiszowy przytrzymania i ustawia jego własny przełącznik na `Ctrl + Alt + Space`, dzięki czemu pozostaje on odrębny od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu klawiszowego nagrywania, a jego skrót klawiszowy anulowania pozostaje dostępny. W `~/.config/hypr/` nie jest potrzebna żadna konfiguracja Superwhisper.
- Jeśli skonfigurowałeś dyktowanie, zanim `Alt + Space` stało się domyślne, możesz nadal mieć `F9` dla push-to-talk albo `Super + Ctrl + X` do przełączania dyktowania. Panel agentów też używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszystkie starsze przypisania dyktowania w _Setup > Keyboard > Keybindings_.

Do własnych skrótów klawiszowych i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Wybrane zaplecze obsługuje nagrywanie i transkrypcję.

### Dodawanie kolejnego zaplecza

Dodatkowe zaplecza mogą się integrować bez zmieniania Omarchy:

- Udostępnij plik wykonywalny o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle` i szybko zwraca wynik, ze statusem niezerowym w przypadku niepowodzenia. `stop` musi się powieść, gdy dostawca jest bezczynny albo niedostępny.
- Udostępnij `omarchy-install-dictation-<backend>` do konfiguracji; `omarchy default dictation <backend>` go uruchamia. Konfiguruje on dostawcę i wywołuje `omarchy-dictation-use <backend>` po pomyślnej konfiguracji, co zatrzymuje poprzednie zaplecze i zapisuje wybór.
- Nazwy zapleczy używają małych liter, cyfr i myślników.
- Dodaj wpis menu pod `setup.dictation.engine` za pośrednictwem rozszerzenia menu Omarchy, aby wywoływał ten selektor.
- Opcjonalna integracja z pulpitem może znajdować się w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
