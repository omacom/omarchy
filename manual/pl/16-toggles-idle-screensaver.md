# Przełączniki, bezczynność i wygaszacz ekranu

Wiele z tego, co zmieniasz na co dzień, tak naprawdę nie jest ustawieniem. To tryb, który włączasz na godzinę, a potem z powrotem wyłączasz: światło nocne, gdy pracujesz do późna, tryb nie przeszkadzać, gdy prowadzisz prezentację, brak uśpienia, gdy coś oglądasz. Omarchy nazywa je przełącznikami i wszystkie działają tak samo: skrót klawiszowy, pozycja w menu i polecenie trafiają w ten sam przełącznik.

Ten rozdział opisuje też, co dzieje się, gdy odchodzisz od komputera: wygaszacz ekranu, blokadę przy bezczynności i ekran blokady.

### Menu przełączników

`Super + Ctrl + O` otwiera bezpośrednio _Wyzwalacz > Przełącznik_, a możesz też dojść tam z menu Omarchy (`Super + Space`). Przełączniki wyglądu pulpitu znajdują się obok, w sekcji _Wygląd_.

Z terminala te same przełączniki to `omarchy toggle <thing>`. Uruchom samo `omarchy toggle`, żeby zobaczyć całą grupę.

| Przełącznik | Skrót klawiszowy | Polecenie |
| ------ | ------ | ------- |
| Światło nocne | — | `omarchy toggle nightlight` |
| Wyciszenie powiadomień | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Brak uśpienia (bez blokady przy bezczynności) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Przechwytywanie awarii | — | `omarchy toggle crash-capture` |
| Wygaszacz ekranu | — | `omarchy toggle screensaver` |
| Synchronizacja motywu [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Górny pasek | `Super + Shift + Space` | `omarchy toggle bar` |
| Pulpit na pełnym ekranie (bez paska, bez odstępów) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacje, rozmycie i cienie | — | `omarchy toggle animations` |
| Panel dotykowy | klawisz `Touchpad Toggle` | `omarchy device touchpad` |
| Ekran dotykowy | — | `omarchy device touchscreen` |
| Uśpienie | — | `omarchy toggle suspend` |
| Hybrydowe GPU | — | `omarchy device gpu hybrid` |

Przełączniki panelu dotykowego, ekranu dotykowego i hybrydowego GPU znajdują się w _Wyzwalacz > Sprzęt_ (`Super + Ctrl + H`), a nie w sekcji Przełącznik, ponieważ pojawiają się tylko wtedy, gdy faktycznie masz taki sprzęt. Panel dotykowy lub ekran dotykowy, który wyłączysz, pozostaje wyłączony po ponownym uruchomieniu.

_Wygląd_ zawiera górny pasek (w _Pasek menu_) oraz animacje, a także kilka rzeczy, które nie są poleceniami `omarchy toggle`, ale zachowują się tak samo: procent baterii na górnym pasku, domyślny układ obszaru roboczego oraz, w sekcji _Okna_, odstępy między oknami (`Super + Shift + Backspace`) i kwadratowe proporcje przy 1 oknie (`Super + Ctrl + Backspace`).

Gdy pulpit nie ma GPU do rysowania i musi rysować na CPU, jak na komputerach Mac, których GPU nie jest jeszcze obsługiwane, w większości maszyn typu VM lub gdy sterownik graficzny nie zdoła się załadować, Omarchy wyłącza animacje, rozmycie i cienie na tę sesję i informuje cię o tym raz powiadomieniem. _Wygląd > Animacje włączone_ przywraca je z powrotem, a Omarchy zapamiętuje to także na późniejsze sesje.

Żeby sprawdzić przełącznik ze skryptu, użyj `omarchy toggle enabled`, które odpowiada kodem wyjścia:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Większość przełączników to plik flagi w `~/.local/state/omarchy/toggles/`. Flagi nazwane są od stanu wyłączenia (`screensaver-off`, `suspend-off`, `bar-off`), więc ich obecność oznacza, że funkcja jest wyłączona.

### Wskaźniki na górnym pasku

Gdy tryb jest włączony, na środku górnego paska obok zegara pojawia się mały glif. Kliknij go, żeby wyłączyć tryb z powrotem. Zobacz [wskaźniki](09-the-top-bar.md#indicators), żeby dowiedzieć się, co oznacza każdy z nich i jak sprawić, by były zawsze widoczne.

### Światło nocne

Światło nocne ociepla ekran do 4000K, a ponowne przełączenie przywraca 6500K. Przełączysz je z menu przełączników (`Super + Ctrl + O`) lub poleceniem `omarchy toggle nightlight`. Napędza je program o nazwie hyprsunset, który przełącznik uruchamia za ciebie, jeśli jeszcze nie działa.

Domyślnie ekran pozostaje nietknięty, dopóki nie poprosisz o ciepło. Jeśli wolisz, żeby przełączał się według zegara, otwórz _Ustawienia > Konfiguracja > Hyprsunset_ i zastąp profil profilem czasowym:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Następnie uruchamiaj hyprsunset przy logowaniu, dodając `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Para 4000K/6500K używana przez przełącznik jest ustalona na stałe, więc _Ustawienia > Konfiguracja > Hyprsunset_ to także miejsce, do którego idziesz, gdy chcesz inną temperaturę.

### Nie przeszkadzać

`Super + Ctrl + Alt + ,` wycisza powiadomienia, a wskaźnik przekreślonego dzwonka znajduje się na górnym pasku, dopóki tryb jest włączony. Nic nie ginie: wyciszone powiadomienia są wstrzymywane, a `Super + Shift + Alt + ,` przywraca kilka ostatnich na ekran. Zobacz [wyciszanie powiadomień](12-notices.md#silencing-notifications), żeby dowiedzieć się, co nadal się przedostaje.

### Bezczynność

Gdy przestajesz używać komputera, wygaszacz ekranu uruchamia się po dwóch i pół minuty, a ekran blokuje się po pięciu. Czasy te to blok `idle` na najwyższym poziomie w `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obie liczby to sekundy liczone od momentu przejścia w stan bezczynności, a nie od siebie nawzajem. Przy ustawieniach domyślnych ekran blokady przejmuje kontrolę po pięciu minutach, niezależnie od tego, czy wygaszacz ekranu się uruchomił. Zapisz plik, a powłoka od razu przejmie nowe czasy.

Jeśli odrzucisz wygaszacz ekranu przed upływem terminu blokady, liczy się to jako aktywność, a oczekująca blokada zostaje anulowana. Nie zostaniesz zablokowany za to, że tylko zerknąłeś na swój komputer.

Żeby całkowicie wyłączyć blokowanie przy bezczynności, `Super + Ctrl + I` (lub `omarchy toggle idle`) włącza brak uśpienia, a na górnym pasku pojawia się wskaźnik filiżanki kawy. To ten przełącznik, który warto nacisnąć przed długą prezentacją albo buildem, który chcesz obserwować. Naciśnij go ponownie, żeby wrócić do normalnego działania. `omarchy toggle idle status` wypisuje bieżący stan jako JSON, jeśli potrzebujesz go ze skryptu.

Chodzi tu o blokowanie i wygaszacz ekranu, a nie o zasilanie. Uśpienie i hibernacja mają własną konfigurację w [uśpieniu systemu](37-system-sleep.md).

### Wygaszacz ekranu

Wygaszacz ekranu Omarchy to grafika ASCII przepuszczana przez losowe efekty tekstowe, jedna instancja na każdy monitor. Zamyka go dowolny klawisz, kliknięcie, przewinięcie lub ruch myszy.

Możesz uruchomić go na żądanie z _System > Wygaszacz ekranu_ (`Super + Esc` otwiera menu System), co wymusza jego wyświetlenie nawet wtedy, gdy wyłączyłeś wygaszacz przy bezczynności. Domyślnie nie ma własnego skrótu klawiszowego.

`omarchy toggle screensaver` to polecenie, które wyłącza ten przy bezczynności, jeśli wolisz przechodzić od razu z pracy do zablokowanego ekranu.

Logo, które rysuje, możesz zmienić w _Wygląd > Identyfikacja wizualna > Wygaszacz ekranu_. Wgraj png lub svg, a Omarchy przekonwertuje je na ASCII. Zobacz [identyfikacja wizualna](42-branding.md).

Ten nazywa się Terminal Effects i jest domyślny, ale nie jest jedyny. Wybierz _Medusa_ w _Wygląd > Wygaszacz ekranu_, żeby zobaczyć półprzezroczyste meduzy płynące w stronę światła, w kolorach twojego motywu. Wybranie jednego od razu go pokazuje.

_Zainstaluj_ pod listą dodaje wygaszacz z repozytorium git (`omarchy screensaver install <url>`), a _Aktualizuj_ i _Usuń_ pojawiają się, gdy masz już jakieś własne. Albo zleć swojemu agentowi zrobienie jednego od zera: poproś o latające tostery, pole gwiazd albo cokolwiek, co mile wspominasz, a skill omarchy-make-screensaver zajmie się resztą. Wygaszacz ekranu zrobiony przez kogoś innego to kod działający na twoim komputerze, jak [wtyczka](46-shell-plugins.md), więc instaluj tylko od osób, którym ufasz. Na komputerze bez GPU do rysowania, jak większość maszyn wirtualnych, Omarchy pokazuje Terminal Effects niezależnie od tego, co wybrałeś.

### Ekran blokady

`Super + Ctrl + L` blokuje komputer. Uruchamia to ekran blokady z powłoki Omarchy, wygasza wyświetlacz, resetuje układ klawiatury do pierwszego, żebyś nie wpisywał hasła w złym alfabecie, a jeśli masz uruchomione 1Password, blokuje je przy okazji.

Ekran blokady przyjmuje hasło, a przyjmie też odcisk palca, gdy już go skonfigurujesz. To oraz inne sposoby uwierzytelniania opisuje [uwierzytelnianie sprzętowe](38-hardware-authentication.md).
