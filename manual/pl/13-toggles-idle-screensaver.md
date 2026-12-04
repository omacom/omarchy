# Przełączniki, bezczynność i wygaszacz ekranu

Duża część tego, co zmieniasz na co dzień, tak naprawdę nie jest ustawieniem. To tryb, który włączasz na godzinę i potem wyłączasz: światło nocne, gdy pracujesz do późna, tryb nie przeszkadzać, gdy prowadzisz prezentację, czuwanie, gdy coś oglądasz. Omarchy nazywa je przełącznikami i wszystkie działają tak samo — skrót klawiszowy, pozycja w menu i polecenie trafiają w ten sam przełącznik.

### Menu przełączników

`Super + Ctrl + O` otwiera bezpośrednio _Trigger > Toggle_ albo możesz dojść tam z menu Omarchy (`Super + Space`). Wszystko na tej liście to przełącznik, który możesz przełączyć, nie myśląc o tym, gdzie mieszka stan. Przełączniki dotyczące wyglądu pulpitu siedzą obok, w _Appearance_.

Z terminala te same przełączniki to `omarchy toggle <thing>`. Uruchom samo `omarchy toggle`, żeby zobaczyć całą grupę.

| Przełącznik | Skrót klawiszowy | Polecenie |
| ------ | ------ | ------- |
| Światło nocne | — | `omarchy toggle nightlight` |
| Wyciszenie powiadomień | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Czuwanie (bez blokady przy bezczynności) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Przechwytywanie awarii | — | `omarchy toggle crash-capture` |
| Wygaszacz ekranu | — | `omarchy toggle screensaver` |
| Synchronizacja motywu [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Pasek menu | `Super + Shift + Space` | `omarchy toggle bar` |
| Pulpit na pełny ekran (bez paska, bez odstępów) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animacje, rozmycie i cienie | — | `omarchy toggle animations` |
| Touchpad | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Ekran dotykowy | — | `omarchy device touchscreen` |
| Uśpienie | — | `omarchy toggle suspend` |
| Hybrydowe GPU | — | `omarchy device gpu hybrid` |

Przełączniki touchpada, ekranu dotykowego i hybrydowego GPU mieszkają w _Trigger > Hardware_ (`Super + Ctrl + H`), a nie w Toggle, bo pokazują się tylko wtedy, gdy faktycznie masz taki sprzęt. Przełączniki touchpada i ekranu dotykowego przetrwają przeładowanie Hyprland — nazwa wyłączonego urządzenia jest zapisywana do małego pliku stanu, który Hyprland czyta przy starcie, żeby wyłączyć je ponownie.

_Appearance_ trzyma pasek menu i animacje, a do tego kilka rzeczy, które nie są poleceniami `omarchy toggle`, ale zachowują się tak samo: procent baterii na pasku, domyślny układ obszarów roboczych oraz — w _Windows_ — odstępy okien (`Super + Shift + Backspace`) i kwadratowe proporcje dla 1 okna (`Super + Ctrl + Backspace`).

Gdy Hyprland nie ma GPU do rysowania i renderuje programowo na procesorze (llvmpipe), jak na Macach, których GPU nie jest jeszcze obsługiwane, w większości maszyn wirtualnych albo gdy sterownik grafiki nie wczyta się, Omarchy wyłącza animacje, rozmycie i cienie na tę sesję i informuje cię o tym raz powiadomieniem. _Appearance > Animations On_ przywraca je, a Omarchy zapamiętuje to także na późniejsze sesje.

Większość z nich to po prostu plik flagi w `~/.local/state/omarchy/toggles/`. Jeśli chcesz rozgałęziać się na którejś z nich w skrypcie, `omarchy-toggle-enabled` daje ci kod wyjścia, zamiast kazać ci ich szukać:

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Flagi są nazwane od stanu wyłączonego — `screensaver-off`, `suspend-off`, `bar-off` — więc ich obecność oznacza, że funkcja jest wyłączona.

### Wskaźniki na pasku

Gdy tryb jest włączony, dostajesz mały glif na środku górnego paska obok zegara. To widget wskaźników i nosi nagrywanie ekranu, oczekujące przypomnienia, światło nocne, tryb nie przeszkadzać i czuwanie, plus ostrzeżenia, gdy włączone jest sudo bez hasła albo logowanie bez hasła, albo ktoś jest połączony ze zdalną sesją.

Nieaktywne wskaźniki są ukryte. Najedź tuż obok aktywnych, tam, gdzie siedziałyby ukryte, a pojawią się przygaszone, więc możesz kliknąć jeden, żeby go włączyć, nie znając jego skrótu klawiszowego. Kliknięcie aktywnego wyłącza go z powrotem. Jeśli wolisz widzieć je wszystkie przez cały czas, ustaw `alwaysShow` na `true` przy wpisie `omarchy.indicators` w `~/.config/omarchy/shell.json` — zobacz [górny pasek](05-the-top-bar.md), żeby dowiedzieć się, jak konfiguruje się widgety paska.

### Światło nocne

Światło nocne ociepla ekran do 4000K, a ponowne przełączenie przywraca 6500K. Przełączysz je z menu przełączników (`Super + Ctrl + O`) albo poleceniem `omarchy toggle nightlight`. Napędza je hyprsunset, który przełącznik uruchomi za ciebie, jeśli jeszcze nie działa.

Domyślnie hyprsunset w ogóle nic nie robi z twoim ekranem. Plik `~/.config/hypr/hyprsunset.conf` jest dostarczany z profilem tożsamościowym właśnie po to, żeby wyświetlacz zostawał nietknięty, dopóki nie poprosisz o ciepło. Jeśli wolisz, żeby przełączał się według zegara, zamień go na profil czasowy:

```
profile {
    time = 20:00
    temperature = 4000
}
```

Następnie uruchamiaj hyprsunset przy logowaniu, dodając `o.launch_on_start("hyprsunset")` do `~/.config/hypr/autostart.lua`. Para 4000K/6500K używana przez przełącznik jest ustalona na sztywno, więc plik konfiguracyjny jest miejscem, do którego idziesz, jeśli chcesz inną temperaturę.

### Nie przeszkadzać

`Super + Ctrl + Alt + ,` wycisza powiadomienia. Gdy jest włączony, nie wyskakują żadne toasty, a wskaźnik przekreślonego dzwonka siedzi na pasku, żeby przypominać ci, dlaczego pulpit ucichł.

Nic jednak nie przepada. Wyciszone powiadomienia są wstrzymywane: przywołaj kilka ostatnich z powrotem na ekran za pomocą `Super + Shift + Alt + ,`. Resztę zobacz w [powiadomieniach](10-notices.md).

Trzy rodzaje wiadomości nadal się przedostają: własne toasty potwierdzające Omarchy dotyczące czegoś, co właśnie zrobiłeś („Motyw zmieniony”, „Zrzut ekranu zapisany”), krytyczne alerty wysłane z wiersza poleceń oraz kody weryfikacyjne. Aplikacje czatu, które oznaczają wszystko jako krytyczne, żeby wymusić sobie drogę przed twoje oczy, nie kwalifikują się.

### Bezczynność

Powłoka Omarchy jest właścicielem zachowania przy bezczynności, a czasy to blok `idle` na najwyższym poziomie w `~/.config/omarchy/shell.json`:

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Obie liczby to sekundy liczone od momentu przejścia w bezczynność — nie od siebie nawzajem. Czyli przy ustawieniach domyślnych wygaszacz ekranu pojawia się po dwóch i pół minuty, a ekran blokady przejmuje kontrolę po pięciu minutach, niezależnie od tego, czy wygaszacz się uruchomił. Zapisz plik, a powłoka od razu podchwyci nowe czasy.

Jeśli odrzucisz wygaszacz ekranu przed upływem terminu blokady, liczy się to jako aktywność i oczekująca blokada zostanie anulowana. Nie zostaniesz zablokowany za to, że zerknąłeś na swoją maszynę.

Żeby całkowicie przestać blokować przy bezczynności, `Super + Ctrl + I` — albo `omarchy toggle idle` — włącza czuwanie, a na pasku pojawia się wskaźnik filiżanki kawy. To ten, który wciskasz przed długą prezentacją albo buildem, który chcesz oglądać. Wciśnij go ponownie, żeby wrócić do normalności. `omarchy toggle idle status` wypisuje bieżący stan jako JSON, jeśli potrzebujesz go ze skryptu.

Tu chodzi o blokowanie i wygaszacz ekranu, nie o zasilanie. Uśpienie i hibernacja mają własną konfigurację w [uśpieniu systemu](36-system-sleep.md).

### Wygaszacz ekranu

Wygaszacz ekranu Omarchy to grafika ASCII przepuszczana przez losowe efekty tekstowe, po jednej instancji na monitor. Dowolny klawisz lub ruch myszy go wyłącza.

Możesz uruchomić go na żądanie z _System > Screensaver_ (`Super + Esc`), co wymusza jego pojawienie się, nawet jeśli wyłączyłeś wygaszacz przy bezczynności. Domyślnie nie ma przypisanego do niego skrótu klawiszowego.

`omarchy toggle screensaver` to polecenie, które wyłącza ten przy bezczynności, jeśli wolisz przejść prosto od pracy do blokady. Dowolny klawisz, kliknięcie, przewinięcie lub ruch myszy go zamyka.

Logo, które rysuje, możesz zmienić w _Appearance > Branding > Screensaver_. Wgraj plik png lub svg, a Omarchy przekonwertuje go na ASCII. Zobacz [identyfikację wizualną](41-branding.md).

### Ekran blokady

`Super + Ctrl + L` blokuje maszynę. To uruchamia ekran blokady z powłoki Omarchy, wygasza wyświetlacz, resetuje układ klawiatury do pierwszego, żebyś nie wpisywał hasła w złym alfabecie, i — jeśli masz go uruchomionego — po drodze blokuje 1Password.

Ekran blokady przyjmuje hasło, a przyjmie też odcisk palca, gdy już go skonfigurujesz. To oraz pozostałe sposoby uwierzytelniania są opisane w [uwierzytelnianiu sprzętowym](37-hardware-authentication.md).
