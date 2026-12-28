# Wyodrębnianie tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez jego wpisywania: wyciągnij go z czegokolwiek na ekranie albo go podyktuj.

### Wyodrębnianie tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć obszar na ekranie do wyodrębnienia tekstu. Tesseract, silnik OCR (rozpoznawania tekstu) o otwartym kodzie źródłowym, szybko przekształci to zaznaczenie w tekst i umieści go w schowku. Potem po prostu naciśnij `Super + V`, aby wkleić. Znajdziesz to również w _Trigger > Capture_ w menu Omarchy, razem z pozostałymi [narzędziami do przechwytywania](14-screenshots-recording.md).

To bardzo przydatne do wyłapywania adresów ze stopek obrazów albo numerów telefonów osadzonych w nagłówkach stron internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a podyktowany tekst pojawi się w aktywnym polu wprowadzania, gdy puścisz klawisz. Albo naciśnij `Alt + Space`, aby rozpocząć dyktowanie, i ponownie, aby je zakończyć.

Obsługiwane są cztery backendy dyktowania (programy, które wykonują transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jeden w _Setup > Defaults > Dictation_ w menu Omarchy. Wybranie backendu instaluje go, jeśli to potrzebne, i ustawia go jako domyślny dla dyktowania.

| Backend | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślny przy świeżych instalacjach, korzysta z przetwarzania w chmurze bez pobierania modeli offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze lub lokalne. Jest aktualizowany przez `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Działa w całości na Twojej maszynie, bez konta ani usługi w tle. Pobieranie 430MB, plus około 440MB na Intel Panther Lake, gdzie działa na NPU. Usuwa też „yyy” i fałszywe początki wypowiedzi | Nic do konfigurowania. Gdy nasłuchuje, muzyka i filmy zostają wstrzymane, na górnym pasku pojawia się ikona mikrofonu, a wzdłuż dolnej krawędzi okna podąża za Twoim głosem poświata |
| [Voxtype](https://voxtype.io/) | Działa na Twojej maszynie. Ładuje podstawowy model języka angielskiego, który zajmuje 150MB | Zmień model poleceniem `voxtype setup model`, a inne ustawienia w `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Działa na Twojej maszynie. Pobiera swój model mowy podczas konfiguracji i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony w zasobniku na górnym pasku albo uruchamiając `hex`, aby zmienić model i inne ustawienia |

Uruchom `omarchy default dictation`, aby zobaczyć, który został wybrany.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` również uruchamia dyktowanie, gdy jest używany razem z innym modyfikatorem, więc do skrótów klawiszowych wymagających Alt używaj `Left Alt`.
- W układach klawiatury, w których `Right Alt` to AltGr, w tym gdy taki układ jest jednym z tych, na które się przełączasz, przytrzymaj go samodzielnie przez chwilę, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje przypisany mu znak.
- Wybranie Superwhisper wyłącza jego własny skrót przytrzymywania i ustawia jego własne przełączanie na `Ctrl + Alt + Space`, oddzielając je od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu nagrywania, a jego skrót anulowania pozostaje dostępny. W `~/.config/hypr/` nie jest potrzebna żadna konfiguracja Superwhisper.
- Jeśli skonfigurowałeś dyktowanie, zanim `Alt + Space` stało się domyślne, możesz nadal mieć `F9` do push-to-talk albo `Super + Ctrl + X` do przełączania dyktowania. Panel agentów również używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszystkie starsze przypisania dyktowania w _Setup > Keyboard > Keybindings_.

Do własnych skrótów klawiszowych i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` oraz `omarchy dictation toggle`. Wybrany backend zajmuje się nagrywaniem i transkrypcją.

### Dodawanie kolejnego backendu

Dodatkowe backendy mogą integrować się bez zmieniania Omarchy:

- Dostarcz plik wykonywalny o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle` oraz szybko kończy działanie, ze statusem niezerowym w przypadku błędu. `stop` musi kończyć się powodzeniem, gdy dostawca jest bezczynny lub niedostępny.
- Dostarcz `omarchy-install-dictation-<backend>` do konfiguracji; polecenie `omarchy default dictation <backend>` go uruchamia. Konfiguruje on dostawcę i po pomyślnej konfiguracji wywołuje `omarchy-dictation-use <backend>`, które zatrzymuje poprzedni backend i zapisuje wybór.
- Nazwy backendów używają małych liter, cyfr i myślników.
- Dodaj wpis w menu Defaults za pośrednictwem rozszerzenia menu Omarchy, aby wywoływać ten selektor.
- Opcjonalna integracja z pulpitem może znajdować się w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
