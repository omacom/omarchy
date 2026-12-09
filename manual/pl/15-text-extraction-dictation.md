# Wyodrębnianie tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez wpisywania go: wydobądź go z czegokolwiek na ekranie albo go podyktuj.

### Wyodrębnianie tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć obszar na ekranie do wyodrębnienia tekstu. Tesseract, otwartoźródłowy silnik OCR (rozpoznawania tekstu), szybko zamieni to zaznaczenie na tekst i umieści je w schowku. Potem po prostu naciśnij `Super + V`, aby wkleić. Znajduje się to również w _Trigger > Capture_ w menu Omarchy, razem z pozostałymi [narzędziami do przechwytywania](14-screenshots-recording.md).

Jest to bardzo pomocne przy wyciąganiu adresów ze stopek obrazów lub numerów telefonów osadzonych w nagłówkach stron internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a podyktowany tekst pojawi się w aktywnym polu wprowadzania, gdy puścisz klawisz. Albo naciśnij `Alt + Space`, aby zacząć dyktować, i ponownie, aby przestać.

Obsługiwane są trzy backendy dyktowania (programy wykonujące transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jeden w _Setup > Defaults > Dictation_ w menu Omarchy. Wybranie backendu instaluje go w razie potrzeby i ustawia jako domyślny dla dyktowania.

| Backend | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślny przy świeżych instalacjach, korzysta z przetwarzania w chmurze bez pobierania modeli offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze lub lokalne. Jest aktualizowany przez `omarchy update` |
| [Voxtype](https://voxtype.io/) | Działa na Twojej maszynie. Wczytuje podstawowy model języka angielskiego zajmujący 150MB | Zmień model poleceniem `voxtype setup model`, a inne ustawienia w `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Działa na Twojej maszynie. Pobiera swój model mowy podczas konfiguracji i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony zasobnika na górnym pasku lub uruchamiając `hex`, aby zmienić model i inne ustawienia |

Uruchom `omarchy default dictation`, aby zobaczyć, który jest wybrany.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` również uruchamia dyktowanie, gdy jest używany razem z innym modyfikatorem, więc do skrótów klawiszowych wymagających Alt używaj `Left Alt`.
- W układach klawiatury, w których `Right Alt` to AltGr, również gdy taki układ jest jednym z tych, na które się przełączasz, przytrzymaj go samodzielnie przez chwilę, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje jego znak.
- Wybranie Superwhisper wyłącza jego własny skrót przytrzymywania i ustawia jego własne przełączanie na `Ctrl + Alt + Space`, oddzielając je od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu nagrywania, a jego skrót anulowania pozostaje dostępny. Żadna konfiguracja Superwhisper nie jest potrzebna w `~/.config/hypr/`.
- Jeśli skonfigurowałeś dyktowanie, zanim `Alt + Space` stało się ustawieniem domyślnym, możesz nadal mieć `F9` do funkcji push-to-talk albo `Super + Ctrl + X` do przełączania dyktowania. Panel agentów również używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszystkie starsze przypisania dyktowania w _Setup > Keyboard > Keybindings_.

Do własnych skrótów klawiszowych i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Wybrany backend zajmuje się nagrywaniem i transkrypcją.

### Dodawanie kolejnego backendu

Dodatkowe backendy mogą się integrować bez zmieniania Omarchy:

- Dostarcz plik wykonywalny o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle` i szybko zwraca wynik, ze statusem niezerowym w przypadku niepowodzenia. `stop` musi zakończyć się powodzeniem, gdy dostawca jest bezczynny lub niedostępny.
- Dostarcz `omarchy-install-dictation-<backend>` do konfiguracji; `omarchy default dictation <backend>` go uruchamia. Konfiguruje on dostawcę i po pomyślnej konfiguracji wywołuje `omarchy-dictation-use <backend>`, co zatrzymuje poprzedni backend i zapisuje wybór.
- Nazwy backendów używają małych liter, cyfr i myślników.
- Dodaj wpis w menu Defaults za pośrednictwem rozszerzenia menu Omarchy, aby wywoływał ten selektor.
- Opcjonalna integracja z pulpitem może znajdować się w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
