# Przełączniki, bezczynność i wygaszacz ekranu

Wiele z tego, co zmieniasz na co dzień, tak naprawdę nie jest ustawieniem. To tryb, który włączasz na godzinę i potem znów wyłączasz: światło nocne, gdy pracujesz do późna, tryb nie przeszkadzać, gdy prowadzisz prezentację, czuwanie, gdy coś oglądasz. Omarchy nazywa je przełącznikami i wszystkie działają tak samo: skrót klawiszowy, pozycja w menu i polecenie trafiają w ten sam przełącznik.

Ten rozdział opisuje też, co dzieje się, gdy odchodzisz od komputera: wygaszacz ekranu, blokadę przy bezczynności i ekran blokady.

### Menu przełączników

`Super + Ctrl + O` otwiera bezpośrednio _Wyzwalanie > Przełączniki_, a możesz też dojść tam z menu Omarchy (`Super + Space`). Przełączniki wyglądu pulpitu znajdują się tuż obok, w sekcji _Wygląd_.

Z terminala te same przełączniki obsługujesz poleceniem `omarchy toggle <thing>`. Uruchom samo `omarchy toggle`, żeby zobaczyć całą grupę.

| Przełącznik | Skrót klawiszowy | Polecenie |
| ------ | ------ | ------- |
| Światło nocne | — | `omarchy toggle nightlight` |
| Wyciszenie powiadomień | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Czuwanie (bez blokady przy bezczynności) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Przechwytywanie awarii | — | `omarchy toggle crash-capture` |
| Wygaszacz ekranu | — | `omarchy toggle screensaver` |
| Synchronizacja motywu [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Górny pasek | `Super + Shift + Space` | `omarchy toggle bar` |
| Pulpit na pełnym ekranie (bez paska, bez przerw) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacje, rozmycie i cienie | — | `omarchy toggle animations` |
| Touchpad | klawisz `Touchpad Toggle` | `omarchy device touchpad` |
| Ekran dotykowy | — | `omarchy device touchscreen` |
| Uśpienie | — | `omarchy toggle suspend` |
| Hybrydowe GPU | — | `omarchy device gpu hybrid` |

Przełączniki touchpada, ekranu dotykowego i hybrydowego GPU znajdują się w sekcji _Wyzwalanie > Sprzęt_ (`Super + Ctrl + H`), a nie w sekcji Przełączniki, bo pokazują się tylko wtedy, gdy faktycznie masz taki sprzęt. Touchpad lub ekran dotykowy, który wyłączysz, pozostanie wyłączony po ponownym uruchomieniu.

W sekcji _Wygląd_ znajdziesz górny pasek (w podsekcji _Pasek menu_) i animacje, a także kilka rzeczy, które nie są poleceniami `omarchy toggle`, ale zachowują się tak samo: procent naładowania baterii na górnym pasku, domyślny układ obszarów roboczych oraz, w sekcji _Okna_, odstępy między oknami (`Super + Shift + Backspace`) i kwadratowe proporcje dla jednego okna (`Super + Ctrl + Backspace`).

Gdy pulpit nie ma GPU, którym mógłby rysować, i musi rysować procesorem, jak na komputerach Mac, których GPU nie jest jeszcze obsługiwane, w większości maszyn wirtualnych albo gdy sterownik graficzny nie wczyta się, Omarchy wyłącza animacje, rozmycie i cienie na tę sesję i informuje cię o tym raz powiadomieniem. Opcja _Wygląd > Włącz animacje_ przywraca je z powrotem, a Omarchy zapamiętuje to także na kolejne sesje.

Żeby sprawdzić przełącznik ze skryptu, użyj polecenia `omarchy toggle enabled`, które odpowiada kodem wyjścia:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Większość przełączników to plik flagi w katalogu `~/.local/state/omarchy/toggles/`. Flagi mają nazwy od stanu wyłączonego (`screensaver-off`, `suspend-off`, `bar-off`), więc ich obecność oznacza, że funkcja jest wyłączona.

### Wskaźniki na górnym pasku

Gdy tryb jest włączony, na środku górnego paska, obok zegara, pojawia się mała ikona. Kliknij ją, żeby wyłączyć tryb z powrotem. Zobacz [wskaźniki](09-the-top-bar.md#indicators), żeby dowiedzieć się, co oznacza każdy z nich i jak sprawić, by były zawsze widoczne.

### Światło nocne

Światło nocne ociepla ekran do 4000K, a ponowne przełączenie przywraca 6500K. Przełączysz je z menu przełączników (`Super + Ctrl + O`) albo poleceniem `omarchy toggle nightlight`. Obsługuje je program o nazwie hyprsunset, który przełącznik uruchomi za ciebie, jeśli jeszcze nie działa.

Domyślnie ekran pozostaje bez zmian, dopóki nie poprosisz o cieplejsze barwy. Jeśli wolisz, żeby przełączał się według zegara, otwórz _Ustawienia > Konfiguracja > Hyprsunset_ i zastąp profil profilem czasowym:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Następnie uruchamiaj hyprsunset przy logowaniu, dodając `o.launch_on_start("hyprsunset")` do pliku `~/.config/hypr/autostart.lua`. Para 4000K/6500K używana przez przełącznik jest ustalona na stałe, więc _Ustawienia > Konfiguracja > Hyprsunset_ to także miejsce, do którego idziesz, gdy chcesz inną temperaturę.

### Nie przeszkadzać

`Super + Ctrl + Alt + ,` wycisza powiadomienia, a wskaźnik przekreślonego dzwonka siedzi na górnym pasku, dopóki tryb jest włączony. Nic nie ginie: wyciszone powiadomienia są wstrzymywane, a `Super + Shift + Alt + ,` przywraca kilka ostatnich na ekran. Zobacz [wyciszanie powiadomień](12-notices.md#silencing-notifications), żeby dowiedzieć się, co mimo to się przedostaje.

### Bezczynność

Gdy przestajesz używać komputera, wygaszacz ekranu uruchamia się po dwóch i pół minuty, a ekran blokuje się po pięciu. Czasy te określa blok `idle` na najwyższym poziomie w pliku `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obie liczby to sekundy liczone od momentu przejścia w stan bezczynności, a nie jedna od drugiej. Przy ustawieniach domyślnych ekran blokady przejmuje więc kontrolę po pięciu minutach, niezależnie od tego, czy wygaszacz ekranu się uruchomił. Zapisz plik, a powłoka od razu zastosuje nowe czasy.

Jeśli odrzucisz wygaszacz ekranu przed upływem czasu do blokady, liczy się to jako aktywność i oczekująca blokada zostaje anulowana. Nie zostaniesz zablokowany tylko za to, że zerknąłeś na komputer.

Żeby całkowicie wyłączyć blokowanie przy bezczynności, `Super + Ctrl + I` (albo `omarchy toggle idle`) włącza tryb czuwania, a na górnym pasku pojawia się wskaźnik filiżanki kawy. To właśnie ten przełącznik wciśnij przed długą prezentacją albo kompilacją, którą chcesz obserwować. Wciśnij go ponownie, żeby wrócić do normalnego trybu. Polecenie `omarchy toggle idle status` wypisuje bieżący stan jako JSON, jeśli potrzebujesz go w skrypcie.

Chodzi tu o blokowanie i wygaszacz ekranu, a nie o zasilanie. Uśpienie i hibernacja mają własną konfigurację w rozdziale [uśpienie systemu](37-system-sleep.md).

### Wygaszacz ekranu

Wygaszacz ekranu w Omarchy to grafika ASCII przepuszczana przez losowe efekty tekstowe, po jednej instancji na monitor. Dowolny klawisz, kliknięcie, przewinięcie lub ruch myszy zamyka go.

Możesz uruchomić go na żądanie z menu _System > Wygaszacz ekranu_ (`Super + Esc` otwiera menu System), co wymusza jego pokazanie nawet wtedy, gdy wyłączyłeś wygaszacz przy bezczynności. Domyślnie nie ma własnego skrótu klawiszowego.

To `omarchy toggle screensaver` wyłącza wygaszacz przy bezczynności, jeśli wolisz przechodzić od razu od pracy do zablokowanego ekranu.

Logo, które rysuje, możesz zmienić w sekcji _Wygląd > Identyfikacja wizualna > Wygaszacz ekranu_. Prześlij plik png lub svg, a Omarchy przekonwertuje go na ASCII. Zobacz [identyfikacja wizualna](42-branding.md).

Ten nosi nazwę Terminal Effects i jest domyślny, ale nie jest jedyny. Wybierz _Medusa_ w sekcji _Wygląd > Wygaszacz ekranu_, żeby zobaczyć półprzezroczyste meduzy płynące w stronę światła, w kolorach twojego motywu. Wybranie wygaszacza od razu go pokazuje.

Opcja _Zainstaluj_ pod listą dodaje wygaszacz z repozytorium git (`omarchy screensaver install <url>`), a opcje _Aktualizuj_ i _Usuń_ pojawiają się, gdy masz już własne wygaszacze. Możesz też zlecić swojemu agentowi zrobienie wygaszacza od zera: poproś o latające tostery, pole gwiazd albo cokolwiek, co miło wspominasz, a umiejętność omarchy-make-screensaver zajmie się resztą. Wygaszacz zrobiony przez kogoś innego to kod działający na twoim komputerze, podobnie jak [wtyczka](46-shell-plugins.md), więc instaluj tylko od osób, którym ufasz. Na komputerze bez GPU, którym mógłby rysować, jak w większości maszyn wirtualnych, Omarchy pokazuje Terminal Effects niezależnie od tego, co wybrałeś.

### Ekran blokady

`Super + Ctrl + L` blokuje komputer. Uruchamia to ekran blokady z powłoki Omarchy, wygasza wyświetlacz, resetuje układ klawiatury do pierwszego, żebyś nie wpisywał hasła w złym alfabecie, a jeśli masz uruchomiony program 1Password, blokuje go przy okazji.

Ekran blokady przyjmuje hasło, a gdy skonfigurujesz odcisk palca, przyjmie też odcisk palca. Ten temat oraz inne sposoby uwierzytelniania opisuje rozdział [uwierzytelnianie sprzętowe](38-hardware-authentication.md).

Polecenie `omarchy lock screen layout` wybiera jego wygląd: `field`, czyli samo pole hasła, `clock`, czyli duży zegar nad nim, `corner`, czyli mały zegar w rogu, albo `splash`, czyli ten sam ekran, który odblokowuje dysk. Polecenie `omarchy lock screen blur off` pozostawia tapetę ostrą, a `omarchy-shell lock preview` pokazuje efekt bez blokowania. Niektóre motywy przynoszą własny ekran blokady, a twój wraca, gdy przełączysz się na następny motyw. Jeśli nałożysz na niego inny wygląd, polecenie `omarchy lock screen layout theme` przywróci wygląd z motywu.
