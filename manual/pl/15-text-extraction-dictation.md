# Ekstrakcja tekstu i dyktowanie

Dwa sposoby na uzyskanie tekstu bez pisania: wydobądź go z czegokolwiek na ekranie albo go podyktuj.

### Ekstrakcja tekstu

Naciśnij `Super + Ctrl + Print Screen`, aby zaznaczyć region na ekranie do ekstrakcji tekstu. Tesseract, silnik OCR (rozpoznawania tekstu) o otwartym kodzie źródłowym, szybko przekształci to zaznaczenie w tekst i umieści je w schowku. Potem po prostu naciśnij `Super + V`, aby wkleić. Znajdziesz to także w menu Omarchy pod _Wyzwalanie > Przechwytywanie_, razem z resztą [narzędzi do przechwytywania](14-screenshots-recording.md).

To bardzo przydatne do wyciągania adresów ze stopek obrazów albo numerów telefonów osadzonych w nagłówkach stron internetowych.

![Powiadomienie potwierdzające, że tekst z zaznaczenia został skopiowany do schowka](images/text-extraction.webp)

### Dyktowanie

Przytrzymaj `Right Alt` i mów, a podyktowany tekst pojawi się w aktywnym polu tekstowym. Albo naciśnij `Alt + Space`, aby zacząć dyktować, i ponownie, aby zakończyć.

Obsługiwane są dwa backendy dyktowania (programy wykonujące transkrypcję), a te same skróty działają z oboma. Wybierz jeden w menu Omarchy pod _Ustawienia > Dyktowanie > Silnik_. Wybranie backendu instaluje go w razie potrzeby i ustawia jako domyślny dla dyktowania.

| Backend | Jak działa | Ustawienia |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Domyślny przy świeżych instalacjach we wszystkich innych językach, w których pierwsze naciśnięcie `Alt + Space` instaluje go (pobieranie 65MB). Korzysta z przetwarzania w chmurze bez pobierania modeli do pracy offline | Własne okno ustawień, w którym wybierasz przetwarzanie w chmurze lub lokalne. Jest aktualizowany przez `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Domyślny przy świeżych instalacjach w językach: arabskim, chińskim, holenderskim, angielskim, francuskim, niemieckim, greckim, włoskim, japońskim, koreańskim, polskim, portugalskim, hiszpańskim i wietnamskim, i sam rozpoznaje, którym z nich mówisz. Działa w całości na Twojej maszynie, bez konta ani usługi w tle. Pobieranie 430MB, a na Intel Panther Lake dodatkowe około 440MB, gdzie działa na NPU. Usuwa też „um” i falstarty | Nic do skonfigurowania. Wpisuje wszystko naraz, gdy przestaniesz mówić, albo na bieżąco, gdy mówisz, po włączeniu _Ustawienia > Dyktowanie > Na żywo_. Nazwy w oknie, do którego dyktujesz, wychodzą poprawnie, bo program czyta okno podczas mówienia, niczego nie przechowując ani nie wysyłając. Inne nazwy i terminy, które przekręca, wypisz w _Ustawienia > Dyktowanie > Słowa_, po jednej w wierszu. Gdy nasłuchuje, muzyka i filmy pauzują, ikona mikrofonu pokazuje się na górnym pasku, a wzdłuż dołu okna za Twoim głosem podąża poświata |

Uruchom `omarchy default dictation`, aby zobaczyć, który jest wybrany.

Kilka rzeczy, które warto wiedzieć o klawiszach:

- `Right Alt` uruchamia też dyktowanie, gdy jest używany razem z innym modyfikatorem, więc do skrótów wymagających Alt używaj `Left Alt`.
- W układach klawiatury, w których `Right Alt` jest AltGr, także gdy taki układ jest jednym z tych, na które się przełączasz, przytrzymaj go przez chwilę samego, aby dyktować. AltGr naciśnięty razem z innym klawiszem nadal wpisuje swój znak.
- Wybranie Superwhisper wyłącza jego własny skrót przytrzymywania i ustawia jego własne przełączanie na `Ctrl + Alt + Space`, oddzielając je od klawiszy nagrywania Omarchy. Superwhisper wymaga co najmniej jednego własnego skrótu nagrywania, a jego skrót anulowania pozostaje dostępny. Żadna konfiguracja Superwhisper nie jest potrzebna w `~/.config/hypr/`.
- Jeśli skonfigurowałeś dyktowanie, zanim `Alt + Space` stało się domyślne, nadal możesz mieć `F9` do push-to-talk albo `Super + Ctrl + X` do przełączania dyktowania. Panel agentów również używa `Super + Ctrl + X`. Aby zwolnić te klawisze dla aplikacji i panelu, usuń wszystkie starsze powiązania dyktowania w _Ustawienia > Klawiatura > Skróty klawiszowe_.

Do własnych skrótów i skryptów używaj `omarchy dictation start`, `omarchy dictation stop` i `omarchy dictation toggle`. Wybrany backend obsługuje nagrywanie i transkrypcję.

### Dodawanie kolejnego backendu

Dodatkowe backendy mogą integrować się bez zmieniania Omarchy:

- Udostępnij plik wykonywalny o nazwie `omarchy-dictation-<backend>` w `PATH`, który przyjmuje `start`, `stop` i `toggle` i od razu wraca, zwracając niezerowy status w przypadku niepowodzenia. `stop` musi kończyć się powodzeniem, gdy dostawca jest bezczynny lub niedostępny.
- Udostępnij `omarchy-install-dictation-<backend>` do konfiguracji; `omarchy default dictation <backend>` uruchamia go. Konfiguruje on dostawcę i po udanej konfiguracji wywołuje `omarchy-dictation-use <backend>`, co zatrzymuje poprzedni backend i zapisuje wybór.
- Nazwy backendów używają małych liter, cyfr i myślników.
- Dodaj wpis menu pod `setup.dictation.engine` za pomocą rozszerzenia menu Omarchy, aby wywoływać ten selektor.
- Opcjonalna integracja z pulpitem może znajdować się w `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
