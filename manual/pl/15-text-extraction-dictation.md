# Wyodrębnianie tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez wpisywania go: wyciągnij go z czegokolwiek na ekranie albo go podyktuj.

### Wyodrębnianie tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć region na ekranie do wyodrębnienia tekstu. Tesseract, silnik OCR (rozpoznawania tekstu) o otwartym kodzie źródłowym, szybko przekształci to zaznaczenie w tekst i umieści go w schowku. Potem wystarczy nacisnąć `Super + V`, aby wkleić. Znajdziesz to także w menu Omarchy, w _Wyzwalacz > Przechwytywanie_, razem z pozostałymi [narzędziami przechwytywania](14-screenshots-recording.md).

To bardzo przydatne do wyciągania adresów ze stopek obrazów lub numerów telefonów osadzonych w nagłówkach stron internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a dyktowany tekst pojawi się w aktywnym polu wprowadzania. Albo naciśnij `Alt + Space`, aby rozpocząć dyktowanie, i ponownie, aby je zatrzymać.

Obsługiwane są cztery zaplecza dyktowania (programy, które wykonują transkrypcję), a te same skróty klawiszowe działają z każdym z nich. Wybierz jedno w menu Omarchy, w _Konfiguracja > Dyktowanie > Silnik_. Wybranie zaplecza instaluje je w razie potrzeby i ustawia je jako domyślne dla dyktowania.

| Zaplecze | Jak to działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślne przy świeżych instalacjach we wszystkich pozostałych językach, gdzie pierwsze naciśnięcie `Alt + Space` instaluje je (pobieranie 65MB). Korzysta z przetwarzania w chmurze bez pobierania modeli offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze lub lokalne. Jest aktualizowane przez `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Domyślne przy świeżych instalacjach w językach: arabskim, chińskim, niderlandzkim, angielskim, francuskim, niemieckim, greckim, włoskim, japońskim, koreańskim, polskim, portugalskim, hiszpańskim i wietnamskim, i samo rozpoznaje, którym z nich mówisz. Działa w całości na Twojej maszynie, bez konta ani usługi działającej w tle. Pobieranie 430MB, plus około 440MB na Intel Panther Lake, gdzie działa na NPU. Usuwa też „um” i fałszywe początki wypowiedzi | Nie ma nic do skonfigurowania. Wpisuje wszystko naraz, gdy skończysz, albo na bieżąco podczas mówienia przy włączonej opcji _Konfiguracja > Dyktowanie > Na żywo_. Nazwy w oknie, do którego dyktujesz, wychodzą poprawnie, bo odczytuje ono okno podczas mówienia, niczego nie przechowując ani nie wysyłając. Wpisz inne nazwy i terminy, które rozpoznaje błędnie, w _Konfiguracja > Dyktowanie > Słowa_, po jednej w wierszu. Gdy nasłuchuje, muzyka i filmy wstrzymują się, w górnym pasku pojawia się ikona mikrofonu, a poświata podąża za Twoim głosem wzdłuż dolnej krawędzi okna |
| [Voxtype](https://voxtype.io/) | Działa na Twojej maszynie. Ładuje podstawowy model języka angielskiego, który zajmuje 150MB | Zmień model poleceniem `voxtype setup model`, a inne ustawienia w `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Działa na Twojej maszynie. Pobiera swój model mowy podczas konfiguracji i działa jako usługa użytkownika `hex.service` | Otwórz jego okno z ikony w zasobniku w górnym pasku lub uruchamiając `hex`, aby zmienić model i inne ustawienia |

Uruchom `omarchy default dictation`, aby zobaczyć, które jest wybrane.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` uruchamia też dyktowanie, gdy jest używany razem z innym modyfikatorem, więc do skrótów klawiszowych wymagających Alt używaj `Left Alt`.
- W układach klawiatury, w których `Right Alt` jest AltGr, w tym gdy taki układ jest jednym z tych, na które się przełączasz, przytrzymaj go przez chwilę samego, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje swój znak.
- Wybranie Superwhisper wyłącza jego własny skrót przytrzymania i ustawia jego własny przełącznik na `Ctrl + Alt + Space`, dzięki czemu pozostaje on odrębny od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu nagrywania, a jego skrót anulowania pozostaje dostępny. W `~/.config/hypr/` nie jest potrzebna żadna konfiguracja Superwhisper.
- Jeśli skonfigurowałeś dyktowanie, zanim `Alt + Space` stało się domyślne, nadal możesz mieć `F9` do funkcji push-to-talk lub `Super + Ctrl + X` do przełączania dyktowania. Panel agentów również używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszystkie starsze przypisania dyktowania w _Konfiguracja > Klawiatura > Przypisania klawiszy_.

Do własnych skrótów klawiszowych i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Wybrane zaplecze obsługuje nagrywanie i transkrypcję.

### Dodawanie kolejnego zaplecza

Dodatkowe zaplecza mogą integrować się bez modyfikowania Omarchy:

- Dostarcz plik wykonywalny o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle` i szybko zwraca wynik, a w przypadku niepowodzenia zwraca niezerowy status. `stop` musi zakończyć się powodzeniem, gdy dostawca jest bezczynny lub niedostępny.
- Dostarcz `omarchy-install-dictation-<backend>` do konfiguracji; `omarchy default dictation <backend>` uruchamia go. Konfiguruje on dostawcę i po pomyślnej konfiguracji wywołuje `omarchy-dictation-use <backend>`, co zatrzymuje poprzednie zaplecze i zapisuje wybór.
- Nazwy zapleczy używają małych liter, cyfr i myślników.
- Dodaj pozycję menu w `setup.dictation.engine` za pomocą rozszerzenia menu Omarchy, aby wywoływać ten selektor.
- Opcjonalna integracja z pulpitem może mieszkać w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
