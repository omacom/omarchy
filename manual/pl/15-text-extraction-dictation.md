# Wyodrębnianie tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez wpisywania go: wyciągnij go z czegokolwiek na ekranie albo go podyktuj.

### Wyodrębnianie tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć obszar ekranu do wyodrębnienia tekstu. Tesseract, silnik OCR (rozpoznawania tekstu) o otwartym kodzie źródłowym, szybko przekształci to zaznaczenie w tekst i umieści go w schowku. Potem wystarczy nacisnąć `Super + V`, aby wkleić. Znajduje się to również w _Trigger > Capture_ w menu Omarchy, razem z resztą [narzędzi do przechwytywania](14-screenshots-recording.md).

Bardzo przydaje się to do wyciągania adresów ze stopek obrazów albo numerów telefonów osadzonych w nagłówkach stron internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a podyktowany tekst pojawi się w aktywnym polu wprowadzania, gdy puścisz klawisz. Albo naciśnij `Alt + Space`, aby zacząć dyktować, i ponownie, aby zakończyć.

Obsługiwane są cztery backendy dyktowania (programy, które wykonują transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jeden w _Setup > Defaults > Dictation_ w menu Omarchy. Wybranie backendu instaluje go, jeśli to konieczne, i ustawia go jako domyślny dla dyktowania.

| Backend | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślny przy świeżych instalacjach, wykorzystuje przetwarzanie w chmurze bez pobierania modeli do trybu offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze lub lokalne. Jest aktualizowany przez `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Działa całkowicie na Twoim komputerze, bez konta ani usługi działającej w tle. Plik do pobrania ma 420MB. Usuwa też „um” i fałstarty, tylko w języku angielskim | Nic do konfigurowania. Podczas słuchania na górnym pasku pojawia się ikona mikrofonu |
| [Voxtype](https://voxtype.io/) | Działa na Twoim komputerze. Wczytuje podstawowy model języka angielskiego, który zajmuje 150MB | Zmień model poleceniem `voxtype setup model`, a inne ustawienia w `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Działa na Twoim komputerze. Pobiera swój model mowy podczas konfiguracji i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony w zasobniku na górnym pasku lub przez uruchomienie `hex`, aby zmienić model i inne ustawienia |

Uruchom `omarchy default dictation`, aby sprawdzić, który jest wybrany.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` uruchamia też dyktowanie, gdy jest używany razem z innym modyfikatorem, więc do skrótów klawiszowych, które wymagają Alt, używaj `Left Alt`.
- W układach klawiatury, w których `Right Alt` to AltGr, w tym gdy taki układ jest jednym z tych, na które się przełączasz, przytrzymaj go samodzielnie przez chwilę, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje swój znak.
- Wybranie Superwhisper wyłącza jego własny skrót przytrzymania i ustawia jego własne przełączanie na `Ctrl + Alt + Space`, dzięki czemu pozostaje ono oddzielone od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu nagrywania, a jego skrót anulowania pozostaje dostępny. W `~/.config/hypr/` nie jest potrzebna żadna konfiguracja Superwhisper.
- Jeśli skonfigurowałeś dyktowanie, zanim `Alt + Space` stało się ustawieniem domyślnym, nadal możesz mieć `F9` do push-to-talk albo `Super + Ctrl + X` do przełączania dyktowania. Panel agentów również używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszystkie starsze powiązania dyktowania w _Setup > Keyboard > Keybindings_.

Do własnych skrótów klawiszowych i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Wybrany backend obsługuje nagrywanie i transkrypcję.

### Dodawanie kolejnego backendu

Dodatkowe backendy mogą integrować się bez zmieniania Omarchy:

- Udostępnij plik wykonywalny o nazwie `omarchy-dictation-<backend>` na `PATH`, który przyjmuje `start`, `stop` i `toggle` i szybko zwraca wynik, ze statusem niezerowym w przypadku niepowodzenia. `stop` musi zakończyć się powodzeniem, gdy dostawca jest bezczynny lub niedostępny.
- Udostępnij `omarchy-install-dictation-<backend>` do konfiguracji; `omarchy default dictation <backend>` go uruchamia. Konfiguruje on dostawcę i po pomyślnej konfiguracji wywołuje `omarchy-dictation-use <backend>`, co zatrzymuje poprzedni backend i zapisuje wybór.
- Nazwy backendów używają małych liter, cyfr i myślników.
- Dodaj wpis menu Defaults poprzez rozszerzenie menu Omarchy, aby wywoływać ten selektor.
- Opcjonalna integracja z pulpitem może znajdować się w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
