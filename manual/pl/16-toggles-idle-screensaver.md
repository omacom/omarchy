# Przełączniki, bezczynność i wygaszacz ekranu

Duża część tego, co zmieniasz na co dzień, nie jest tak naprawdę ustawieniem. To tryb, który włączasz na godzinę i znów wyłączasz: światło nocne, gdy pracujesz do późna, tryb nie przeszkadzać, gdy prowadzisz prezentację, pozostawanie aktywnym, gdy coś oglądasz. Omarchy nazywa je przełącznikami i wszystkie działają tak samo: skrót klawiszowy, pozycja w menu i polecenie, wszystkie trafiające w ten sam przełącznik.

Ten rozdział omawia też to, co dzieje się, gdy odchodzisz od komputera: wygaszacz ekranu, blokadę po bezczynności i ekran blokady.

### Menu przełączników

`Super + Ctrl + O` otwiera bezpośrednio _Trigger > Toggle_, albo możesz dojść tam z menu Omarchy (`Super + Space`). Przełączniki dotyczące wyglądu pulpitu znajdują się tuż obok, w sekcji _Appearance_.

Z terminala te same przełączniki to `omarchy toggle <thing>`. Uruchom samo `omarchy toggle`, aby zobaczyć całą grupę.

| Przełącznik | Skrót klawiszowy | Polecenie |
| ------ | ------ | ------- |
| Światło nocne | — | `omarchy toggle nightlight` |
| Wyciszenie powiadomień | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Pozostawanie aktywnym (bez blokady po bezczynności) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Przechwytywanie awarii | — | `omarchy toggle crash-capture` |
| Wygaszacz ekranu | — | `omarchy toggle screensaver` |
| [Herdr](https://herdr.dev) synchronizacja motywu | — | `omarchy toggle theme sync` |
| Pasek górny | `Super + Shift + Space` | `omarchy toggle bar` |
| Pulpit na pełnym ekranie (bez paska, bez odstępów) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacje, rozmycie i cienie | — | `omarchy toggle animations` |
| Touchpad | klawisz `Touchpad Toggle` | `omarchy device touchpad` |
| Ekran dotykowy | — | `omarchy device touchscreen` |
| Uśpienie | — | `omarchy toggle suspend` |
| Hybrydowy GPU | — | `omarchy device gpu hybrid` |

Przełączniki touchpada, ekranu dotykowego i hybrydowego GPU znajdują się w sekcji _Trigger > Hardware_ (`Super + Ctrl + H`), a nie w sekcji Toggle, ponieważ pojawiają się tylko wtedy, gdy faktycznie masz taki sprzęt. Touchpad lub ekran dotykowy, który wyłączysz, pozostaje wyłączony po ponownym uruchomieniu.

_Appearance_ zawiera pasek górny (w sekcji _Menu Bar_) i animacje, a także kilka rzeczy, które nie są poleceniami `omarchy toggle`, ale zachowują się tak samo: procent naładowania baterii na pasku górnym, domyślny układ obszarów roboczych oraz, w sekcji _Windows_, odstępy między oknami (`Super + Shift + Backspace`) i kwadratowe proporcje przy 1 oknie (`Super + Ctrl + Backspace`).

Gdy pulpit nie ma GPU, na którym mógłby rysować, i musi zamiast tego rysować na CPU, jak na komputerach Mac, których GPU nie jest jeszcze obsługiwane, w większości maszyn wirtualnych albo gdy sterownik graficzny nie zdoła się załadować, Omarchy wyłącza animacje, rozmycie i cienie na tę sesję i informuje Cię o tym jeden raz powiadomieniem. _Appearance > Animations On_ przywraca je z powrotem, a Omarchy zapamiętuje to także na późniejsze sesje.

Aby sprawdzić przełącznik ze skryptu, użyj `omarchy toggle enabled`, które odpowiada kodem wyjścia:

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

Większość przełączników to plik flagi w katalogu `~/.local/state/omarchy/toggles/`. Flagi mają nazwy oznaczające stan wyłączenia (`screensaver-off`, `suspend-off`, `bar-off`), więc ich obecność oznacza, że funkcja jest wyłączona.

### Wskaźniki na pasku górnym

Gdy tryb jest włączony, na środku paska górnego obok zegara pojawia się mały glif. Kliknij go, aby z powrotem wyłączyć ten tryb. Zobacz [wskaźniki](09-the-top-bar.md#indicators), aby dowiedzieć się, co oznacza każdy z nich i jak sprawić, aby były zawsze widoczne.

### Światło nocne

Światło nocne ociepla ekran do 4000K, a ponowne jego przełączenie przywraca 6500K. Przełączaj je z menu przełączników (`Super + Ctrl + O`) albo poleceniem `omarchy toggle nightlight`. Steruje nim program o nazwie hyprsunset, który przełącznik uruchomi za Ciebie, jeśli nie jest jeszcze uruchomiony.

Domyślnie ekran pozostaje nietknięty, dopóki nie poprosisz o ciepło. Jeśli wolisz, aby przełączał się według zegara, otwórz _Setup > Config > Hyprsunset_ i zastąp profil profilem czasowym:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Następnie uruchamiaj hyprsunset przy logowaniu, dodając `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Para 4000K/6500K używana przez przełącznik jest ustalona na stałe, więc _Setup > Config > Hyprsunset_ to także miejsce, do którego należy się udać, jeśli chcesz inną temperaturę.

### Nie przeszkadzać

`Super + Ctrl + Alt + ,` wycisza powiadomienia, a wskaźnik przekreślonego dzwonka znajduje się na pasku górnym, gdy tryb jest włączony. Nic nie przepada: wyciszone powiadomienia są wstrzymywane, a `Super + Shift + Alt + ,` przywraca kilka ostatnich z powrotem na ekran. Zobacz [wyciszanie powiadomień](12-notices.md#silencing-notifications), aby dowiedzieć się, co mimo to się przedostaje.

### Bezczynność

Gdy przestajesz używać komputera, wygaszacz ekranu uruchamia się po dwóch i pół minuty, a ekran blokuje się po pięciu. Te czasy określa blok `idle` najwyższego poziomu w pliku `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obie liczby to sekundy liczone od momentu przejścia w bezczynność, a nie jedna od drugiej. Przy ustawieniach domyślnych ekran blokady przejmuje więc kontrolę po pięciu minutach, niezależnie od tego, czy wygaszacz ekranu się uruchomił. Zapisz plik, a powłoka od razu zastosuje nowe czasy.

Jeśli odrzucisz wygaszacz ekranu przed upływem terminu blokady, liczy się to jako aktywność, a oczekująca blokada zostaje anulowana. Nie zostaniesz zablokowany tylko za zerkanie na swój komputer.

Aby całkowicie wyłączyć blokowanie po bezczynności, `Super + Ctrl + I` (albo `omarchy toggle idle`) włącza pozostawanie aktywnym, a na pasku górnym pojawia się wskaźnik filiżanki kawy. To właśnie ten przełącznik należy wcisnąć przed długą prezentacją albo kompilacją, którą chcesz obserwować. Wciśnij go ponownie, aby wrócić do normalnego działania. `omarchy toggle idle status` wypisuje bieżący stan jako JSON, jeśli potrzebujesz go ze skryptu.

Chodzi tu o blokowanie i wygaszacz ekranu, a nie o zasilanie. Uśpienie i hibernacja mają własną konfigurację w rozdziale [uśpienie systemu](37-system-sleep.md).

### Wygaszacz ekranu

Wygaszacz ekranu Omarchy to grafika ASCII przechodząca przez losowe efekty tekstowe, po jednej instancji na monitor. Zamknie go dowolny klawisz, kliknięcie, przewinięcie lub ruch myszy.

Możesz uruchomić go na żądanie z menu _System > Screensaver_ (`Super + Esc` otwiera menu System), co wymusza jego pokazanie, nawet jeśli wyłączyłeś wygaszacz po bezczynności. Domyślnie nie ma on własnego skrótu klawiszowego.

`omarchy toggle screensaver` to polecenie wyłączające ten uruchamiany po bezczynności, jeśli wolisz przechodzić prosto od pracy do blokady.

Logo, które rysuje, możesz zmienić w sekcji _Appearance > Branding > Screensaver_. Prześlij png lub svg, a Omarchy przekształci je w ASCII. Zobacz [branding](42-branding.md).

### Ekran blokady

`Super + Ctrl + L` blokuje komputer. Uruchamia to ekran blokady z powłoki Omarchy, wygasza wyświetlacz, resetuje układ klawiatury do pierwszego, abyś nie wpisywał hasła w złym alfabecie, oraz, jeśli masz go uruchomionego, blokuje po drodze 1Password.

Ekran blokady przyjmuje hasło, a przyjmie też odcisk palca, gdy już go skonfigurujesz. To oraz inne sposoby uwierzytelniania omówiono w rozdziale [uwierzytelnianie sprzętowe](38-hardware-authentication.md).
