# Ekstrakcja tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez pisania: wydobądź go z czegokolwiek na ekranie albo po prostu go podyktuj.

### Ekstrakcja tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć obszar ekranu do ekstrakcji tekstu. Tesseract, silnik OCR (rozpoznawania tekstu) o otwartym kodzie źródłowym, szybko przekształci to zaznaczenie w tekst i umieści je w schowku. Potem po prostu naciśnij `Super + V`, aby wkleić. Znajdziesz to też w menu Omarchy pod _Trigger > Capture_, razem z pozostałymi [narzędziami do przechwytywania](14-screenshots-recording.md).

To bardzo pomaga przy wyciąganiu adresów ze stopek obrazów albo numerów telefonów osadzonych w nagłówkach stron internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a podyktowany tekst pojawi się w aktywnym polu wprowadzania. Albo naciśnij `Alt + Space`, aby zacząć dyktować, i jeszcze raz, aby zakończyć.

Obsługiwane są cztery backendy dyktowania (programy, które wykonują transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jeden w menu Omarchy pod _Setup > Defaults > Dictation_. Wybranie backendu instaluje go w razie potrzeby i ustawia jako domyślny dla dyktowania.

| Backend | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślny przy świeżych instalacjach w każdym innym języku, korzysta z przetwarzania w chmurze bez pobierania modeli offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze albo lokalne. Jest aktualizowany przez `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Domyślny przy świeżych instalacjach w języku arabskim, chińskim, niderlandzkim, angielskim, francuskim, niemieckim, greckim, włoskim, japońskim, koreańskim, polskim, portugalskim, hiszpańskim i wietnamskim, i sam rozpoznaje ze słuchu, którym z nich mówisz. Działa w całości na Twoim komputerze, bez konta ani usługi w tle. Pobieranie o rozmiarze 430MB, plus około 440MB na Intel Panther Lake, gdzie działa na NPU. Usuwa też „eee” i fałszywe starty | Nic do ustawiania. Wpisuje tekst przy każdej pauzie podczas mówienia. Gdy słucha, muzyka i filmy pauzują, na górnym pasku pojawia się ikona mikrofonu, a u dołu okna za Twoim głosem podąża poświata |
| [Voxtype](https://voxtype.io/) | Działa na Twoim komputerze. Wczytuje podstawowy model języka angielskiego, który zajmuje 150MB | Zmień model za pomocą `voxtype setup model`, a inne ustawienia w `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Działa na Twoim komputerze. Pobiera swój model mowy podczas konfiguracji i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony zasobnika na górnym pasku albo uruchom `hex`, aby zmienić model i inne ustawienia |

Uruchom `omarchy default dictation`, aby zobaczyć, który z nich jest wybrany.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` uruchamia dyktowanie także wtedy, gdy jest użyty razem z innym modyfikatorem, więc do skrótów klawiszowych wymagających Alt używaj `Left Alt`.
- W układach klawiatury, w których `Right Alt` jest AltGr, w tym gdy taki układ jest jednym z tych, na które się przełączasz, przytrzymaj go przez chwilę samego, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje swój znak.
- Wybranie Superwhisper wyłącza jego własny skrót przytrzymywania i ustawia jego własny przełącznik na `Ctrl + Alt + Space`, oddzielając go tym samym od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu nagrywania, a jego skrót anulowania pozostaje dostępny. W `~/.config/hypr/` nie jest potrzebna żadna konfiguracja Superwhisper.
- Jeśli skonfigurowałeś dyktowanie, zanim `Alt + Space` stało się domyślne, nadal możesz mieć `F9` do push-to-talk albo `Super + Ctrl + X` do przełączania dyktowania. Panel agentów również używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszelkie starsze przypisania dyktowania w _Setup > Keyboard > Keybindings_.

Dla własnych skrótów klawiszowych i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Wybrany backend obsługuje nagrywanie i transkrypcję.

### Dodawanie kolejnego backendu

Dodatkowe backendy mogą integrować się bez zmieniania Omarchy:

- Udostępnij plik wykonywalny o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle` oraz szybko zwraca wynik, ze statusem niezerowym w przypadku niepowodzenia. `stop` musi zakończyć się powodzeniem, gdy dostawca jest bezczynny lub niedostępny.
- Udostępnij `omarchy-install-dictation-<backend>` do konfiguracji; uruchamia go `omarchy default dictation <backend>`. Konfiguruje on dostawcę i po pomyślnej konfiguracji wywołuje `omarchy-dictation-use <backend>`, co zatrzymuje poprzedni backend i zapisuje wybór.
- Nazwy backendów używają małych liter, cyfr i myślników.
- Dodaj wpis w menu Defaults poprzez rozszerzenie menu Omarchy, aby wywoływać ten selektor.
- Opcjonalna integracja z pulpitem może znajdować się w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
