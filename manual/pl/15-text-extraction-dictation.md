# Wyodrębnianie tekstu i dyktowanie

Dwa sposoby na zdobycie tekstu bez pisania: wyciągnij go z czegokolwiek na ekranie albo go podyktuj.

### Wyodrębnianie tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć obszar ekranu do wyodrębnienia tekstu. Tesseract, silnik OCR (rozpoznawania tekstu) o otwartym kodzie źródłowym, szybko zamieni to zaznaczenie na tekst i umieści je w schowku. Potem po prostu naciśnij `Super + V`, aby wkleić. Znajdziesz to także w menu Omarchy pod _Trigger > Capture_, wraz z resztą [narzędzi do przechwytywania](14-screenshots-recording.md).

To bardzo pomaga w wyciąganiu adresów ze stopek obrazów albo numerów telefonów osadzonych w nagłówkach stron internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia skopiowano do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a dyktowany tekst pojawi się w aktywnym polu tekstowym. Albo naciśnij `Alt + Space`, aby zacząć dyktować, i ponownie, aby przestać.

Obsługiwane są cztery backendy dyktowania (programy, które wykonują transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jeden w menu Omarchy pod _Setup > Defaults > Dictation_. Wybranie backendu instaluje go w razie potrzeby i ustawia jako domyślny do dyktowania.

| Backend | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślny przy świeżych instalacjach we wszystkich pozostałych językach, korzysta z przetwarzania w chmurze bez pobierania modeli offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze lub lokalne. Aktualizuje go `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Domyślny przy świeżych instalacjach w języku arabskim, chińskim, niderlandzkim, angielskim, francuskim, niemieckim, greckim, włoskim, japońskim, koreańskim, polskim, portugalskim, hiszpańskim i wietnamskim, a sam rozpoznaje po brzmieniu, w którym z nich mówisz. Działa w całości na Twojej maszynie, bez konta i usługi w tle. Pobieranie o rozmiarze 430MB, plus około 440MB na Intel Panther Lake, gdzie działa na NPU. Usuwa też „yyy” i urwane początki wypowiedzi | Nie ma nic do ustawiania. Pisze na bieżąco, gdy mówisz, albo wszystko naraz, gdy skończysz za pomocą `omarchy dictation live off`. Gdy nasłuchuje, muzyka i filmy pauzują, na górnym pasku pokazuje się ikona mikrofonu, a poświata podąża za Twoim głosem wzdłuż dolnej krawędzi okna |
| [Voxtype](https://voxtype.io/) | Działa na Twojej maszynie. Ładuje podstawowy model języka angielskiego, który zajmuje 150MB | Zmień model za pomocą `voxtype setup model`, a pozostałe ustawienia w `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Działa na Twojej maszynie. Podczas konfiguracji pobiera swój model mowy i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony w zasobniku na górnym pasku albo uruchamiając `hex`, aby zmienić model i pozostałe ustawienia |

Uruchom `omarchy default dictation`, aby zobaczyć, który jest wybrany.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` uruchamia dyktowanie także wtedy, gdy jest używany razem z innym modyfikatorem, więc do skrótów klawiszowych wymagających Alt używaj `Left Alt`.
- W układach klawiatury, w których `Right Alt` to AltGr, także wtedy, gdy taki układ jest jednym z tych, na które się przełączasz, przytrzymaj go przez chwilę samego, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje swój znak.
- Wybranie Superwhisper wyłącza jego własny skrót przytrzymywania i ustawia jego własny przełącznik na `Ctrl + Alt + Space`, dzięki czemu pozostaje odrębny od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu nagrywania, a jego skrót anulowania pozostaje dostępny. W `~/.config/hypr/` nie jest potrzebna żadna konfiguracja Superwhisper.
- Jeśli dyktowanie zostało skonfigurowane, zanim `Alt + Space` stało się ustawieniem domyślnym, możesz nadal mieć `F9` do dyktowania w trybie push-to-talk albo `Super + Ctrl + X` do przełączania dyktowania. Panel agentów też używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszystkie starsze przypisania dyktowania pod _Setup > Keyboard > Keybindings_.

Do własnych skrótów klawiszowych i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` oraz `omarchy dictation toggle`. Wybrany backend obsługuje nagrywanie i transkrypcję.

### Dodawanie kolejnego backendu

Dodatkowe backendy mogą się integrować bez zmieniania Omarchy:

- Udostępnij plik wykonywalny o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle` oraz szybko kończy działanie, a w razie niepowodzenia zwraca status inny niż zero. `stop` musi kończyć się powodzeniem, gdy dostawca jest bezczynny lub niedostępny.
- Udostępnij `omarchy-install-dictation-<backend>` do konfiguracji; uruchamia go `omarchy default dictation <backend>`. Konfiguruje on dostawcę i po udanej konfiguracji wywołuje `omarchy-dictation-use <backend>`, co zatrzymuje poprzedni backend i zapisuje wybór.
- Nazwy backendów używają małych liter, cyfr i myślników.
- Dodaj wpis w menu Defaults za pomocą rozszerzenia menu Omarchy, aby wywoływał ten selektor.
- Opcjonalna integracja z pulpitem może znajdować się w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
