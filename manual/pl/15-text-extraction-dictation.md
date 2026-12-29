# Wyodrębnianie tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez pisania go: wydobycie go z dowolnego miejsca na ekranie albo podyktowanie.

### Wyodrębnianie tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć region na ekranie do wyodrębnienia tekstu. Tesseract, silnik OCR (rozpoznawania tekstu) o otwartym kodzie źródłowym, szybko zamieni to zaznaczenie w tekst i umieści go w schowku. Potem wystarczy nacisnąć `Super + V`, aby wkleić. Znajdziesz to także w menu Omarchy pod _Trigger > Capture_, razem z pozostałymi [narzędziami do przechwytywania](14-screenshots-recording.md).

To bardzo pomaga przy wyciąganiu adresów ze stopek obrazów albo numerów telefonów osadzonych w nagłówkach stron internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a podyktowany tekst pojawi się w aktywnym polu tekstowym, gdy puścisz klawisz. Albo naciśnij `Alt + Space`, aby zacząć dyktować, i ponownie, aby zakończyć.

Obsługiwane są cztery backendy dyktowania (programy, które wykonują transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jeden w menu Omarchy pod _Setup > Defaults > Dictation_. Wybranie backendu instaluje go, jeśli trzeba, i ustawia go jako domyślny do dyktowania.

| Backend | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślny na świeżych instalacjach w każdym innym języku, korzysta z przetwarzania w chmurze bez pobierania modeli do trybu offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze albo lokalne. Jest aktualizowany poleceniem `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Domyślny na świeżych instalacjach w językach: arabskim, chińskim, niderlandzkim, angielskim, francuskim, niemieckim, greckim, włoskim, japońskim, koreańskim, polskim, portugalskim, hiszpańskim i wietnamskim, i sam rozpoznaje, którym z nich mówisz. Działa w całości na Twojej maszynie, bez konta ani usługi w tle. Pobieranie 430MB, plus około 440MB na Intel Panther Lake, gdzie działa na NPU. Usuwa też „yyy” i falstarty wypowiedzi | Nie trzeba nic konfigurować. Gdy słucha, muzyka i filmy wstrzymują się, na górnym pasku pojawia się ikona mikrofonu, a u dołu okna za Twoim głosem podąża poświata |
| [Voxtype](https://voxtype.io/) | Działa na Twojej maszynie. Ładuje podstawowy model angielski, który zajmuje 150MB | Zmień model poleceniem `voxtype setup model`, a inne ustawienia w `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Działa na Twojej maszynie. Pobiera swój model mowy podczas konfiguracji i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony w zasobniku na górnym pasku albo uruchom `hex`, aby zmienić model i inne ustawienia |

Uruchom `omarchy default dictation`, aby zobaczyć, który z nich jest wybrany.

Kilka rzeczy, które warto wiedzieć o tych klawiszach:

- `Right Alt` także uruchamia dyktowanie, gdy jest używany razem z innym modyfikatorem, więc do skrótów wymagających Alt używaj `Left Alt`.
- W układach klawiatury, w których `Right Alt` to AltGr, także wtedy, gdy taki układ jest jednym z układów, na które się przełączasz, przytrzymaj go przez chwilę samego, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje swój znak.
- Wybranie Superwhisper wyłącza jego własny skrót przytrzymywania i ustawia jego własne przełączanie na `Ctrl + Alt + Space`, utrzymując je oddzielnie od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu nagrywania, a jego skrót anulowania pozostaje dostępny. Żadna konfiguracja Superwhisper nie jest potrzebna w `~/.config/hypr/`.
- Jeśli dyktowanie zostało skonfigurowane, zanim `Alt + Space` stało się domyślne, możesz nadal mieć `F9` do push-to-talk albo `Super + Ctrl + X` do przełączania dyktowania. Panel agentów także używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszystkie starsze przypisania dyktowania pod _Setup > Keyboard > Keybindings_.

Do własnych skrótów i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` oraz `omarchy dictation toggle`. Wybrany backend obsługuje nagrywanie i transkrypcję.

### Dodawanie kolejnego backendu

Dodatkowe backendy mogą się integrować bez zmieniania Omarchy:

- Zapewnij plik wykonywalny o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle` i zwraca szybko, ze statusem niezerowym w przypadku niepowodzenia. `stop` musi kończyć się powodzeniem, gdy dostawca jest bezczynny albo niedostępny.
- Zapewnij `omarchy-install-dictation-<backend>` do konfiguracji; polecenie `omarchy default dictation <backend>` go uruchamia. Konfiguruje on dostawcę i po udanej konfiguracji wywołuje `omarchy-dictation-use <backend>`, co zatrzymuje poprzedni backend i zapisuje wybór.
- Nazwy backendów używają małych liter, cyfr i myślników.
- Dodaj wpis w menu Defaults przez rozszerzenie menu Omarchy, aby wywoływać ten selektor.
- Opcjonalna integracja z pulpitem może mieszkać w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
