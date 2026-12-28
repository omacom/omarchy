# Wyodrębnianie tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez wpisywania go: wyciągnij go z czegokolwiek na ekranie albo go wypowiedz.

### Wyodrębnianie tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć obszar na ekranie do wyodrębnienia tekstu. Tesseract, otwartoźródłowy silnik OCR (rozpoznawania tekstu), szybko zamieni to zaznaczenie w tekst i umieści go w schowku. Potem wystarczy nacisnąć `Super + V`, aby wkleić. Znajdziesz to także w menu Omarchy w _Trigger > Capture_, razem z resztą [narzędzi do przechwytywania](14-screenshots-recording.md).

Bardzo się to przydaje do wyciągania adresów ze stopek obrazów albo numerów telefonów osadzonych w nagłówkach stron internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a podyktowany tekst pojawi się w aktywnym polu wprowadzania, gdy puścisz klawisz. Albo naciśnij `Alt + Space`, aby zacząć dyktować, i ponownie, aby zatrzymać.

Obsługiwane są cztery backendy dyktowania (programy, które wykonują transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jeden w menu Omarchy w _Setup > Defaults > Dictation_. Wybranie backendu instaluje go w razie potrzeby i ustawia go jako domyślny dla dyktowania.

| Backend | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślny przy świeżych instalacjach, korzysta z przetwarzania w chmurze bez pobierania modeli offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze lub lokalne. Jest aktualizowany przez `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Działa w całości na Twojej maszynie, bez konta ani usługi w tle. Do pobrania 420MB. Usuwa też „um” i fałszywe starty, tylko w języku angielskim | Nic do skonfigurowania. Gdy nasłuchuje, na górnym pasku pojawia się ikona mikrofonu, a u dołu okna za Twoim głosem podąża poświata |
| [Voxtype](https://voxtype.io/) | Działa na Twojej maszynie. Ładuje podstawowy model języka angielskiego, który zajmuje 150MB | Zmień model za pomocą `voxtype setup model`, a inne ustawienia w `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Działa na Twojej maszynie. Podczas konfiguracji pobiera swój model mowy i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony w zasobniku na górnym pasku lub uruchamiając `hex`, aby zmienić model i inne ustawienia |

Uruchom `omarchy default dictation`, aby zobaczyć, który jest wybrany.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` również uruchamia dyktowanie, gdy jest używany razem z innym modyfikatorem, więc do skrótów klawiszowych wymagających Alt używaj `Left Alt`.
- W układach klawiatury, w których `Right Alt` to AltGr, w tym gdy taki układ jest jednym z tych, na które się przełączasz, przytrzymaj go samodzielnie przez chwilę, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje swój znak.
- Wybranie Superwhisper wyłącza jego własny skrót przytrzymania i ustawia jego własne przełączanie na `Ctrl + Alt + Space`, utrzymując je oddzielnie od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu nagrywania, a jego skrót anulowania pozostaje dostępny. Żadna konfiguracja Superwhisper nie jest potrzebna w `~/.config/hypr/`.
- Jeśli skonfigurowałeś dyktowanie, zanim `Alt + Space` stało się ustawieniem domyślnym, możesz nadal mieć `F9` do push-to-talk lub `Super + Ctrl + X` do przełączania dyktowania. Panel agentów również używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszystkie starsze przypisania dyktowania w _Setup > Keyboard > Keybindings_.

Do własnych skrótów klawiszowych i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Wybrany backend obsługuje nagrywanie i transkrypcję.

### Dodawanie kolejnego backendu

Dodatkowe backendy mogą integrować się bez zmieniania Omarchy:

- Udostępnij plik wykonywalny o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle` i szybko kończy działanie, ze statusem niezerowym w przypadku niepowodzenia. `stop` musi kończyć się powodzeniem, gdy dostawca jest bezczynny lub niedostępny.
- Udostępnij `omarchy-install-dictation-<backend>` do konfiguracji; `omarchy default dictation <backend>` go uruchamia. Konfiguruje on dostawcę i po pomyślnej konfiguracji wywołuje `omarchy-dictation-use <backend>`, co zatrzymuje poprzedni backend i zapisuje wybór.
- Nazwy backendów używają małych liter, cyfr i myślników.
- Dodaj wpis menu Defaults poprzez rozszerzenie menu Omarchy, aby wywoływał ten selektor.
- Opcjonalna integracja z pulpitem może znajdować się w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
