# Przełączniki, bezczynność i wygaszacz ekranu

Wiele z tego, co zmieniasz na co dzień, tak naprawdę nie jest ustawieniem. To tryb, który włączasz na godzinę i potem znowu wyłączasz: światło nocne, gdy pracujesz do późna, tryb nie przeszkadzać, gdy prowadzisz prezentację, brak uśpienia, gdy coś oglądasz. Omarchy nazywa je przełącznikami i wszystkie działają tak samo: skrót klawiszowy, pozycja w menu i polecenie trafiają w ten sam przełącznik.

Ten rozdział obejmuje też to, co dzieje się, gdy odchodzisz od komputera: wygaszacz ekranu, blokadę przy bezczynności i ekran blokady.

### Menu przełączników

`Super + Ctrl + O` otwiera bezpośrednio _Trigger > Toggle_, możesz też dojść tam z menu Omarchy (`Super + Space`). Przełączniki dotyczące wyglądu pulpitu znajdują się tuż obok, w _Appearance_.

Z terminala te same przełączniki to `omarchy toggle <thing>`. Uruchom samo `omarchy toggle`, aby zobaczyć całą grupę.

| Przełącznik | Skrót klawiszowy | Polecenie |
| ------ | ------ | ------- |
| Światło nocne | — | `omarchy toggle nightlight` |
| Wyciszenie powiadomień | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Brak uśpienia (bez blokady przy bezczynności) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Przechwytywanie awarii | — | `omarchy toggle crash-capture` |
| Wygaszacz ekranu | — | `omarchy toggle screensaver` |
| Synchronizacja motywu [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Górny pasek | `Super + Shift + Space` | `omarchy toggle bar` |
| Pulpit na pełny ekran (bez paska, bez odstępów) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacje, rozmycie i cienie | — | `omarchy toggle animations` |
| Touchpad | klawisz `Touchpad Toggle` | `omarchy device touchpad` |
| Ekran dotykowy | — | `omarchy device touchscreen` |
| Uśpienie | — | `omarchy toggle suspend` |
| Hybrydowe GPU | — | `omarchy device gpu hybrid` |

Przełączniki touchpada, ekranu dotykowego i hybrydowego GPU znajdują się w _Trigger > Hardware_ (`Super + Ctrl + H`), a nie w Toggle, ponieważ pojawiają się tylko wtedy, gdy faktycznie masz taki sprzęt. Touchpad lub ekran dotykowy, który wyłączysz, pozostanie wyłączony po ponownym uruchomieniu.

_Appearance_ zawiera górny pasek (w _Menu Bar_) i animacje, a także kilka rzeczy, które nie są poleceniami `omarchy toggle`, ale zachowują się tak samo: procent baterii na górnym pasku, domyślny układ obszaru roboczego oraz, w _Windows_, odstępy między oknami (`Super + Shift + Backspace`) i kwadratowe proporcje przy 1 oknie (`Super + Ctrl + Backspace`).

Gdy pulpit nie ma GPU do rysowania i musi rysować na CPU, tak jak na komputerach Mac, których GPU nie jest jeszcze obsługiwane, w większości maszyn wirtualnych VM lub gdy sterownik graficzny nie załaduje się, Omarchy wyłącza animacje, rozmycie i cienie na tę sesję i informuje cię o tym raz powiadomieniem. _Appearance > Animations On_ włącza je z powrotem, a Omarchy zapamiętuje to także na późniejsze sesje.

Aby sprawdzić przełącznik ze skryptu, użyj `omarchy toggle enabled`, które odpowiada kodem wyjścia:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Większość przełączników to plik flagi w `~/.local/state/omarchy/toggles/`. Flagi są nazwane od stanu wyłączenia (`screensaver-off`, `suspend-off`, `bar-off`), więc ich obecność oznacza, że funkcja jest wyłączona.

### Wskaźniki na górnym pasku

Gdy tryb jest włączony, na środku górnego paska obok zegara pojawia się mały glif. Kliknij go, aby wyłączyć tryb z powrotem. Zobacz [wskaźniki](09-the-top-bar.md#indicators), aby dowiedzieć się, co oznacza każdy z nich i jak sprawić, by były zawsze widoczne.

### Światło nocne

Światło nocne ociepla ekran do 4000K, a ponowne przełączenie przywraca go do 6500K. Przełącz je z menu przełączników (`Super + Ctrl + O`) lub za pomocą `omarchy toggle nightlight`. Steruje nim program o nazwie hyprsunset, który przełącznik uruchomi za ciebie, jeśli nie jest już uruchomiony.

Domyślnie ekran pozostaje nietknięty, dopóki nie poprosisz o ocieplenie. Jeśli wolisz, aby przełączał się według zegara, otwórz _Setup > Config > Hyprsunset_ i zastąp profil profilem czasowym:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Następnie uruchamiaj hyprsunset przy logowaniu, dodając `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Para 4000K/6500K używana przez przełącznik jest stała, więc _Setup > Config > Hyprsunset_ to także miejsce, do którego idziesz, jeśli chcesz inną temperaturę.

### Nie przeszkadzać

`Super + Ctrl + Alt + ,` wycisza powiadomienia, a wskaźnik przekreślonego dzwonka znajduje się na górnym pasku, gdy tryb jest włączony. Nic nie ginie: wyciszone powiadomienia są wstrzymywane, a `Super + Shift + Alt + ,` przywraca kilka ostatnich na ekran. Zobacz [wyciszanie powiadomień](12-notices.md#silencing-notifications), aby dowiedzieć się, co nadal przechodzi.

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

Obie liczby to sekundy liczone od momentu, gdy stałeś się bezczynny, a nie od siebie nawzajem. Przy ustawieniach domyślnych ekran blokady przejmuje więc kontrolę po pięciu minutach, niezależnie od tego, czy wygaszacz ekranu się uruchomił. Zapisz plik, a powłoka od razu zastosuje nowe czasy.

Jeśli odrzucisz wygaszacz ekranu przed terminem blokady, liczy się to jako aktywność, a oczekująca blokada zostaje anulowana. Nie zostaniesz zablokowany za rzucenie okiem na komputer.

Aby całkowicie wyłączyć blokowanie przy bezczynności, `Super + Ctrl + I` (lub `omarchy toggle idle`) włącza brak uśpienia, a na górnym pasku pojawia się wskaźnik filiżanki kawy. To ten, który należy nacisnąć przed długą prezentacją lub kompilacją, którą chcesz obserwować. Naciśnij go ponownie, aby wrócić do normalnego trybu. `omarchy toggle idle status` wypisuje bieżący stan jako JSON, jeśli potrzebujesz go ze skryptu.

Chodzi tu o blokowanie i wygaszacz ekranu, a nie o zasilanie. Uśpienie i hibernacja mają własną konfigurację w [uśpienie systemu](37-system-sleep.md).

### Wygaszacz ekranu

Wygaszacz ekranu Omarchy to grafika ASCII przepuszczana przez losowe efekty tekstowe, jedna instancja na monitor. Dowolny klawisz, kliknięcie, przewinięcie lub ruch myszy zamyka go.

Możesz uruchomić go na żądanie z _System > Screensaver_ (`Super + Esc` otwiera menu System), co wymusza jego wyświetlenie, nawet jeśli wyłączyłeś wygaszacz przy bezczynności. Domyślnie nie ma własnego skrótu klawiszowego.

`omarchy toggle screensaver` to polecenie, które wyłącza ten przy bezczynności, jeśli wolisz przechodzić od razu z pracy do blokady.

Logo, które rysuje, możesz zmienić w _Appearance > Branding > Screensaver_. Prześlij png lub svg, a Omarchy przekonwertuje je na ASCII. Zobacz [identyfikacja wizualna](42-branding.md).

Ten nazywa się Terminal Effects i jest domyślny, ale nie jest jedyny. Wybierz _Medusa_ w _Appearance > Screensaver_, aby zobaczyć półprzezroczyste meduzy płynące w stronę światła, w kolorach twojego motywu. Wybranie jednego od razu go pokazuje.

_Install_ pod listą dodaje jeden z repozytorium git (`omarchy screensaver install <url>`), a _Update_ i _Remove_ pojawiają się, gdy masz już jakieś własne. Możesz też poprosić swojego agenta, aby zrobił jeden od zera: poproś o latające tostery, pole gwiazd lub cokolwiek, co miło wspominasz, a skill omarchy-make-screensaver zajmie się resztą. Wygaszacz ekranu zrobiony przez kogoś innego to kod działający na twoim komputerze, tak jak [wtyczka](46-shell-plugins.md), więc instaluj tylko od osób, którym ufasz. Na komputerze bez GPU do rysowania, jak większość maszyn wirtualnych VM, Omarchy pokazuje Terminal Effects niezależnie od tego, co wybrałeś.

### Ekran blokady

`Super + Ctrl + L` blokuje komputer. Uruchamia to ekran blokady z powłoki Omarchy, wygasza wyświetlacz, resetuje układ klawiatury do pierwszego, abyś nie wpisywał hasła w złym alfabecie, i, jeśli masz go uruchomionego, blokuje po drodze 1Password.

Ekran blokady przyjmuje hasło, a przyjmie też odcisk palca, gdy już go skonfigurujesz. To oraz inne sposoby uwierzytelniania opisano w [uwierzytelnianie sprzętowe](38-hardware-authentication.md).

`omarchy lock screen layout` wybiera, jak wygląda: `field` dla samego pola hasła, `clock` dla dużego zegara nad nim, `corner` dla małego zegara w rogu lub `splash` dla tego samego ekranu, który odblokowuje twój dysk. `omarchy lock screen blur off` pozostawia tapetę ostrą, a `omarchy-shell lock preview` pokazuje rezultat bez blokowania. Niektóre motywy przynoszą własny ekran blokady, a twój wraca, gdy przełączysz się na następny motyw.
