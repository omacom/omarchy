# Wyodrębnianie tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez wpisywania go: wyciągnij go z czegokolwiek na ekranie albo podyktuj.

### Wyodrębnianie tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć obszar na ekranie do wyodrębnienia tekstu. Tesseract, otwartoźródłowy silnik OCR (rozpoznawania tekstu), szybko zamieni potem to zaznaczenie na tekst i umieści je w schowku. Potem wystarczy nacisnąć `Super + V`, aby wkleić. Znajdziesz to też w menu Omarchy pod _Trigger > Capture_, razem z resztą [narzędzi do przechwytywania](14-screenshots-recording.md).

Bardzo się to przydaje do wyciągania adresów ze stopek obrazów albo numerów telefonów osadzonych w nagłówkach witryn.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a podyktowany tekst pojawi się w aktywnym polu tekstowym. Albo naciśnij `Alt + Space`, aby zacząć dyktować, i ponownie, aby przestać.

Obsługiwane są cztery backendy dyktowania (programy, które wykonują transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jeden w menu Omarchy pod _Setup > Defaults > Dictation_. Wybranie backendu instaluje go w razie potrzeby i ustawia jako domyślny dla dyktowania.

| Backend | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślny przy nowych instalacjach w każdym innym języku, korzysta z przetwarzania w chmurze bez pobierania modeli do trybu offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze lub lokalne. Aktualizuje go `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Domyślny przy nowych instalacjach w językach arabskim, chińskim, niderlandzkim, angielskim, francuskim, niemieckim, greckim, włoskim, japońskim, koreańskim, polskim, portugalskim, hiszpańskim i wietnamskim, a sam słyszy, którym z nich mówisz. Działa całkowicie na twojej maszynie, bez konta ani usługi w tle. Pobieranie o rozmiarze 430MB, plus około 440MB na Intel Panther Lake, gdzie działa na NPU. Usuwa też „yyy” i fałszywe starty | Nie ma nic do skonfigurowania. Wpisuje wszystko naraz, gdy przestaniesz, albo na bieżąco, gdy mówisz, przy użyciu `omarchy dictation live on`. Gdy nasłuchuje, muzyka i filmy się pauzują, na górnym pasku pokazuje się ikona mikrofonu, a poświata podąża za twoim głosem wzdłuż dolnej krawędzi okna |
| [Voxtype](https://voxtype.io/) | Działa na twojej maszynie. Ładuje podstawowy model angielski, który zajmuje 150MB | Zmień model poleceniem `voxtype setup model`, a inne ustawienia w `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Działa na twojej maszynie. Podczas konfiguracji pobiera swój model mowy i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony w zasobniku na górnym pasku albo uruchamiając `hex`, aby zmienić model i inne ustawienia |

Uruchom `omarchy default dictation`, aby zobaczyć, który jest wybrany.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` uruchamia dyktowanie także wtedy, gdy jest używany razem z innym modyfikatorem, więc do skrótów klawiszowych wymagających Alt używaj `Left Alt`.
- W układach klawiatury, w których `Right Alt` działa jako AltGr, w tym także wtedy, gdy taki układ jest jednym z układów, na które się przełączasz, przytrzymaj go samodzielnie przez chwilę, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje swój znak.
- Wybranie Superwhisper wyłącza jego własny skrót klawiszowy przytrzymania i ustawia jego własne przełączanie na `Ctrl + Alt + Space`, dzięki czemu pozostaje oddzielone od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu klawiszowego nagrywania, a jego skrót klawiszowy anulowania pozostaje dostępny. Żadna konfiguracja Superwhisper nie jest potrzebna w `~/.config/hypr/`.
- Jeśli skonfigurowałeś dyktowanie, zanim `Alt + Space` stało się ustawieniem domyślnym, możesz nadal mieć `F9` do funkcji push-to-talk albo `Super + Ctrl + X` do przełączania dyktowania. Panel agentów również używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszelkie starsze powiązania dyktowania pod _Setup > Keyboard > Keybindings_.

Do własnych skrótów klawiszowych i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Wybrany backend obsługuje nagrywanie i transkrypcję.

### Dodawanie kolejnego backendu

Dodatkowe backendy mogą zintegrować się bez zmieniania Omarchy:

- Udostępnij plik wykonywalny o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle`, zwraca wynik bezzwłocznie, a w przypadku niepowodzenia zwraca status niezerowy. `stop` musi zakończyć się powodzeniem, gdy dostawca jest bezczynny lub niedostępny.
- Udostępnij `omarchy-install-dictation-<backend>` do konfiguracji; uruchamia go `omarchy default dictation <backend>`. Konfiguruje on dostawcę i po udanej konfiguracji wywołuje `omarchy-dictation-use <backend>`, co zatrzymuje poprzedni backend i zapisuje wybór.
- Nazwy backendów używają małych liter, cyfr i myślników.
- Dodaj pozycję menu Defaults za pośrednictwem rozszerzenia menu Omarchy, aby wywoływać ten selektor.
- Opcjonalna integracja z pulpitem może znajdować się w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
