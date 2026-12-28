# Wtyczki powłoki

Prawie wszystko, co widzisz na pulpicie Omarchy, jest wtyczką: górny pasek i każdy widget na nim, panele, które wysuwają się spod niego, pełnoekranowe nakładki, takie jak selektor emoji i menedżer schowka, samo menu Omarchy, ekran blokady oraz usługi działające w tle, które pilnują Twojej baterii i ocieplają ekran nocą. Wszystkie działają wewnątrz jednego długo działającego programu o nazwie `omarchy-shell`, zbudowanego na Quickshell.

Ma to dla Ciebie znaczenie, ponieważ oznacza, że możesz wyłączać części pulpitu, wymieniać je, dodawać te stworzone przez innych ludzi lub pisać własne, bez dotykania ani jednej linii kodu źródłowego Omarchy.

Są dwa rodzaje:

- **Wbudowane wtyczki** są dostarczane z Omarchy i mieszkają w `$OMARCHY_PATH/shell/plugins/`. Ich identyfikatory zaczynają się od `omarchy.`, jak `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Ten prefiks jest zarezerwowany, więc żadna cudza wtyczka nie może go sobie przywłaszczyć.
- **Wtyczki zewnętrzne** to wszystko, co dodasz samodzielnie — własne eksperymenty lub coś, co znalazłeś w sieci. Mieszkają w `~/.config/omarchy/plugins/` i mają bardziej ograniczony widok powłoki niż wbudowane.

## Sprawdzanie, co masz

```
omarchy plugin list
```

To wypisuje każdą wtyczkę wraz z jej id, informacją, czy jest włączona, czy jest wbudowana, czy zewnętrzna, jej rodzajami oraz nazwą wyświetlaną. Dodaj `--json`, jeśli przekazujesz to do czegoś innego.

## Włączanie i wyłączanie

Użyj _Setup > Plugins_ w menu Omarchy (`Super + Space`), które zawiera Enable, Disable, Add, Clone i Remove, a każda z tych opcji ma selektor oferujący tylko te wtyczki, które mają sens dla danej akcji. Albo z terminala:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sam pasek jest wtyczką bez stanu wyłączenia. Zawsze istnieje dokładnie jeden pasek, więc wymieniasz go, włączając inny. To, gdzie widgety znajdują się na pasku, opisano w [górnym pasku](09-the-top-bar.md).

Monity autoryzacji pulpitu Omarchy (Polkit) potrzebują ekranu blokady, aby potwierdzić, że jesteś odblokowany. Jeśli wyłączysz `omarchy.lock` bez działającego zamiennika, pulpit odrzuca żądania bez pokazywania monitu, nawet gdy korzystasz z pulpitu. Uruchom `omarchy plugin enable omarchy.lock` i ponów akcję. Nie zmienia to działania `sudo` w terminalu.

## Dodawanie wtyczki stworzonej przez kogoś innego

Zacznij od [plugins.omarchy.org](https://plugins.omarchy.org), rynku wtyczek powłoki Omarchy. Wtyczka zewnętrzna to po prostu repozytorium git z plikiem `manifest.json` w katalogu głównym, więc dodajesz ją za pomocą jej adresu URL, z _Setup > Plugins > Add_ lub z terminala:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Zanim cokolwiek zrobi, pokazuje Ci adres URL i prosi o potwierdzenie. Potraktuj to poważnie: wtyczka to niesandboxowany kod działający wewnątrz Twojego pulpitu, ze wszystkim, do czego ma dostęp Twoje konto użytkownika. Omarchy trzyma swoje usługi uwierzytelniania poza zasięgiem wtyczki zewnętrznej, ale to jedyna ściana. Dodawaj tylko repozytoria, które jesteś gotów uruchomić, i przeczytaj je, zanim je włączysz.

Dodanie wtyczki tylko kopiuje pliki. Pobiera repozytorium, sprawdza, czy jest to prawidłowa wtyczka, odmawia, jeśli inna wtyczka już zgłasza to samo id, i przenosi ją do `~/.config/omarchy/plugins/<id>/`. Nigdy nie uruchamia niczego z wtyczki, nigdy nie wykonuje hooka instalacyjnego i nigdy nie prosi o sudo. Bez `--enable` pyta, czy chcesz włączyć ją teraz, a możesz powiedzieć nie i najpierw przeczytać kod.

Aby określić, gdzie ma trafić widget paska, podaj mu umiejscowienie: `--section tray`, `--index 2` lub `--before`/`--after` innego widgetu. To włącza go od razu w tym miejscu, bez pytania.

### Aktualizowanie

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id aktualizuje każdą wtyczkę, którą dodałeś z git. Pokazuje Ci diff przed zastosowaniem go, odmawia aktualizacji, jeśli masz lokalne zmiany, których nie może pominąć przez fast-forward, i wycofuje zmiany, jeśli nowa wersja nie przejdzie walidacji.

### Usuwanie

```
omarchy plugin remove acme.weather
```

Usunięcie najpierw wyłącza wtyczkę, a następnie usuwa ją, jeśli pochodziła z git (repozytorium nadal jest online), lub odłącza ją, jeśli jest symlinkiem. Ręcznie utworzony folder wtyczki bez repozytorium git jest przenoszony do kopii zapasowej z sygnaturą czasową wewnątrz katalogu wtyczek, zamiast być usuwany od razu.

## Klonowanie wbudowanej wtyczki, aby ją zmodyfikować

To moja ulubiona część. Jeśli chcesz zmienić zachowanie wbudowanego widgetu, nie edytuj plików w `$OMARCHY_PATH`. Należą one do pakietu, a następna aktualizacja je nadpisze. Zamiast tego sklonuj go:

```
omarchy plugin clone omarchy.clock
```

To kopiuje całą wtyczkę do `~/.config/omarchy/plugins/dhh.clock` (Twoja nazwa użytkownika, nie moja), zmienia jej nazwę na "My Clock", włącza ją i przełącza powłokę z wbudowanej na Twoją kopię, zachowując pozycję i ustawienia istniejącego widgetu paska. Dodaj `--edit`, aby od razu otworzyć nowy katalog w swoim `$EDITOR`, co właśnie robi za Ciebie menu _Setup > Plugins > Clone_.

Prefiks nazwy użytkownika sprawia, że id Twojego klona pozostaje Twoje, więc udostępnianie go nie powoduje kolizji z niczyim innym. Wszystko, co odwoływało się do `omarchy.clock`, jest kierowane do Twojego klona, więc nic innego nie wymaga aktualizacji. A jeśli narobisz w nim bałaganu, `omarchy plugin remove dhh.clock` przywraca wbudowaną wersję.

Zapisanie pliku w dowolnym miejscu w `~/.config/omarchy/plugins/` automatycznie przeładowuje wtyczkę, więc możesz zostawić edytor otwarty i obserwować, jak Twoje zmiany lądują.

## Pisanie własnej wtyczki

Wtyczka to katalog z plikiem `manifest.json` i pewną ilością QML, języka, w którym pisane są interfejsy Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden lub więcej `kinds` oraz obiekt `entryPoints` wskazujący plik QML dla każdego rodzaju:

| Kind | What it is |
|------|------------|
| `bar-widget` | Komponent, który aktywny pasek może umieścić w sekcji |
| `panel` | Trwałe lub przywoływane pływające okno |
| `overlay` | Pełnoekranowa nakładka |
| `menu` | Przywoływana powierzchnia menu |
| `service` | Działający w tle singleton bez interfejsu użytkownika |
| `bar` | Pełny pasek, który zastępuje wbudowany |

Wtyczka może deklarować kilka rodzajów naraz: wtyczka mediów jest jednocześnie `service` i `bar-widget`. Widgety paska otrzymują dodatkowy blok `barWidget` z nazwą wyświetlaną, kategorią, opcjonalnym `defaultSection` oraz `allowMultiple`, które mówi, czy ma sens mieć więcej niż jeden taki widget na pasku. Większość widgetów ustawia to na `false`; odstępy i wskaźniki ustawiają to na `true`.

Zanim cokolwiek opublikujesz, sprawdź to:

```
omarchy plugin validate ./my-plugin
```

To uruchamia te same kontrole, które powłoka wykonuje podczas ładowania: wersję schematu, wymagane pola, id, które nie jest zarezerwowane, punkty wejścia będące bezpiecznymi ścieżkami względnymi i rzeczywiście istniejące, punkt wejścia dla każdego zadeklarowanego rodzaju oraz brak symlinków gdziekolwiek wewnątrz folderu.

W kwestii tworzenia wtyczek zobacz [dokumentację powłoki](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) oraz [katalog wtyczek oficjalnych](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Co wtyczki zewnętrzne mogą, a czego nie mogą robić

- Wtyczka zewnętrzna otrzymuje interfejs ograniczony do jej własnej usługi i cyklu życia, bez bezpośredniego dostępu do usług uwierzytelniania. Wtyczki wizualne nadal współdzielą scenę QML powłoki, a cały kod wtyczki działa ze wszystkim, do czego ma dostęp Twoje konto użytkownika.
- Klon wbudowanej wtyczki zachowuje tylko wywołania konfiguracji i interfejsu użytkownika, których potrzebował jego oryginał.
- Zamienny pasek może pokazywać zainstalowane widgety, ale widget zewnętrzny zależny od własnej usługi działającej w tle może mieć tam ograniczoną funkcjonalność, ponieważ pasek nie może żądać działającej usługi innej wtyczki. Wróć do wbudowanego `omarchy.bar`, jeśli taki widget potrzebuje swojej towarzyszącej usługi.

### Jak przechowywany jest stan włączenia

Stan włączenia znajduje się w `~/.config/omarchy/shell.json`. Wtyczka zewnętrzna jest włączona dokładnie wtedy, gdy jej id występuje gdzieś w tym pliku: jako wpis układu paska, jako wpis w `plugins[]` lub jako `bar.id`. Wbudowane wtyczki, które nie są widgetami paska, działają odwrotnie: są włączone domyślnie i wyłączają się tylko przez umieszczenie ich na liście `disabledPlugins[]`.

## Udostępnianie swojej wtyczki światu

Gdy stworzysz coś, co Ci się podoba, umieść to w publicznym repozytorium git. To cały mechanizm dystrybucji: każdy może wtedy uruchomić `omarchy plugin add` na Twoim adresie URL i mieć to działające w kilka sekund.

Aby pomóc ludziom faktycznie to znaleźć, wystaw to na [plugins.omarchy.org](https://plugins.omarchy.org). To także pierwsze miejsce, w którym warto sprawdzić, czy ktoś już nie zbudował widgetu, który zamierzasz napisać. Przejrzyj je, zanim zaczniesz!
