# Wtyczki powłoki

Prawie wszystko, co widzisz na pulpicie Omarchy, jest wtyczką: górny pasek i każdy widget na nim, panele, które wysuwają się spod niego, pełnoekranowe nakładki, takie jak selektor emoji i menedżer schowka, samo menu Omarchy, ekran blokady oraz usługi działające w tle, które obserwują twoją baterię i ocieplają ekran nocą. Wszystkie działają wewnątrz jednego długotrwałego programu o nazwie `omarchy-shell`, zbudowanego na Quickshell.

Ma to dla ciebie znaczenie, ponieważ dzięki temu możesz wyłączać fragmenty pulpitu, zamieniać je na inne, dodawać wtyczki stworzone przez innych ludzi albo pisać własne, bez dotykania ani jednej linijki kodu źródłowego Omarchy.

Są dwa rodzaje:

- **Wbudowane wtyczki** są dostarczane z Omarchy i znajdują się w `$OMARCHY_PATH/shell/plugins/`. Wszystkie ich identyfikatory zaczynają się od `omarchy.`, na przykład `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Ten prefiks jest zarezerwowany, więc żadna cudza wtyczka nie może go używać.
- **Wtyczki zewnętrzne** to wszystko, co dodasz samodzielnie: własne eksperymenty albo coś, co znalazłeś w internecie. Znajdują się w `~/.config/omarchy/plugins/` i mają bardziej ograniczony wgląd w powłokę niż wtyczki wbudowane.

## Sprawdzanie, co masz

```
omarchy plugin list
```

To polecenie wypisuje każdą wtyczkę wraz z jej identyfikatorem, informacją, czy jest włączona, czy jest wbudowana, czy zewnętrzna, jej rodzajami oraz nazwą wyświetlaną. Dodaj `--json`, jeśli przekazujesz te dane do czegoś innego.

## Włączanie i wyłączanie wtyczek

Użyj _Setup > Plugins_ w menu Omarchy (`Super + Space`), które zawiera opcje Enable, Disable, Add, Clone i Remove, każdą z selektorem oferującym tylko te wtyczki, które mają sens dla danej czynności. Możesz też użyć terminala:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sam pasek jest wtyczką bez stanu wyłączonego. Zawsze istnieje dokładnie jeden pasek, więc zastępujesz go przez włączenie innego. To, gdzie widgety znajdują się na pasku, opisano w rozdziale [górny pasek](09-the-top-bar.md).

Prompty autoryzacji pulpitu Omarchy (Polkit) potrzebują ekranu blokady, aby potwierdzić, że masz odblokowany pulpit. Jeśli wyłączysz `omarchy.lock` bez działającego zamiennika, pulpit będzie odrzucał żądania bez pokazywania promptu, nawet gdy aktywnie używasz pulpitu. Uruchom `omarchy plugin enable omarchy.lock` i ponów czynność. Nie zmienia to sposobu działania `sudo` w terminalu.

## Dodawanie wtyczki stworzonej przez kogoś innego

Zacznij na [plugins.omarchy.org](https://plugins.omarchy.org), rynku wtyczek powłoki Omarchy. Wtyczka zewnętrzna to po prostu repozytorium git z plikiem `manifest.json` w katalogu głównym, więc dodajesz ją za pomocą jej adresu URL, z _Setup > Plugins > Add_ albo z terminala:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Zanim cokolwiek zrobi, pokazuje ci adres URL i prosi o potwierdzenie. Potraktuj to poważnie: wtyczka to kod bez piaskownicy, działający wewnątrz twojego pulpitu, ze wszystkim, do czego ma dostęp twoje konto użytkownika. Omarchy trzyma swoje usługi uwierzytelniania poza zasięgiem wtyczek zewnętrznych, ale to jedyna ściana. Dodawaj tylko repozytoria, które jesteś gotów uruchomić, i przeczytaj je, zanim je włączysz.

Dodanie wtyczki tylko kopiuje pliki. Pobiera repozytorium, sprawdza, czy jest to prawidłowa wtyczka, odmawia, jeśli inna wtyczka używa już tego samego identyfikatora, i przenosi ją do `~/.config/omarchy/plugins/<id>/`. Nigdy nie uruchamia niczego z wtyczki, nigdy nie wykonuje hooka instalacyjnego i nigdy nie prosi o sudo. Bez `--enable` pyta, czy chcesz włączyć ją teraz, a możesz odmówić i najpierw pójść przeczytać kod.

Aby określić, gdzie ma trafić widget paska, podaj jego umiejscowienie: `--section tray`, `--index 2` albo `--before`/`--after` innego widgetu. To włącza go od razu w tym miejscu, bez pytania.

### Aktualizowanie

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez identyfikatora aktualizuje każdą wtyczkę, którą dodałeś z gita. Pokazuje ci diff przed zastosowaniem aktualizacji i odrzuca aktualizacje, które nadpisałyby lokalne zmiany albo ignorowane pliki. Przed zmianą zainstalowanej kopii sprawdza aktualizację razem z wszelkimi zachowanymi lokalnymi zmianami. Jeśli sprawdzenie się nie powiedzie, zainstalowana wersja i lokalne zmiany pozostają takie, jakie były.

### Usuwanie

```
omarchy plugin remove acme.weather
```

Usunięcie najpierw wyłącza wtyczkę, a następnie ją usuwa, jeśli pochodziła z gita (repozytorium nadal jest dostępne online), albo usuwa dowiązanie, jeśli jest symlinkiem. Ręcznie utworzony folder wtyczki bez repozytorium git jest zamiast tego przenoszony do kopii zapasowej z sygnaturą czasową wewnątrz katalogu wtyczek.

## Klonowanie wbudowanej wtyczki, aby ją zmodyfikować

To moja ulubiona część. Jeśli chcesz zmienić sposób działania wbudowanego widgetu, nie edytuj plików w `$OMARCHY_PATH`. Należą one do pakietu, a następna aktualizacja je nadpisze. Zamiast tego sklonuj wtyczkę:

```
omarchy plugin clone omarchy.clock
```

To kopiuje całą wtyczkę do `~/.config/omarchy/plugins/dhh.clock` (twoja nazwa użytkownika, nie moja), zmienia jej nazwę na „My Clock”, włącza ją i przełącza powłokę z wersji wbudowanej na twoją kopię, zachowując pozycję i ustawienia istniejącego widgetu paska. Dodaj `--edit`, aby od razu otworzyć nowy katalog w swoim `$EDITOR`, co właśnie robi dla ciebie _Setup > Plugins > Clone_ w menu.

Prefiks z nazwą użytkownika sprawia, że identyfikator twojego klona pozostaje twój, więc udostępnienie go nie koliduje z klonami innych osób. Wszystko, co odwoływało się do `omarchy.clock`, jest przekierowywane do twojego klona, więc nic innego nie wymaga aktualizacji. A jeśli coś w nim namieszasz, `omarchy plugin remove dhh.clock` przywraca wersję wbudowaną.

Zapisanie pliku w dowolnym miejscu w `~/.config/omarchy/plugins/` automatycznie przeładowuje wtyczkę, więc możesz zostawić edytor otwarty i obserwować, jak twoje zmiany wchodzą w życie.

## Pisanie własnej wtyczki

Wtyczka to katalog z plikiem `manifest.json` i odrobiną QML, języka, w którym pisze się interfejsy Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden lub więcej `kinds` oraz obiekt `entryPoints`, wskazujący plik QML dla każdego rodzaju:

| Kind | What it is |
|------|------------|
| `bar-widget` | Komponent, który aktywny pasek może umieścić w sekcji |
| `panel` | Trwałe albo przywoływane pływające okno |
| `overlay` | Pełnoekranowa nakładka |
| `menu` | Przywoływana powierzchnia menu |
| `service` | Bezinterfejsowy singleton bez UI |
| `bar` | Pełny pasek, który zastępuje pasek wbudowany |

Wtyczka może deklarować kilka rodzajów naraz: wtyczka mediów jest jednocześnie `service` i `bar-widget`. Widgety paska otrzymują dodatkowy blok `barWidget` z nazwą wyświetlaną, kategorią, opcjonalnym `defaultSection` oraz `allowMultiple`, które określa, czy ma sens posiadanie więcej niż jednego takiego widgetu na pasku. Większość widgetów ustawia to na `false`; odstępy i wskaźniki ustawiają to na `true`.

Zanim cokolwiek opublikujesz, sprawdź to:

```
omarchy plugin validate ./my-plugin
```

To uruchamia te same sprawdzenia, które powłoka wykonuje podczas ładowania: wersję schematu, wymagane pola, identyfikator, który nie jest zarezerwowany, punkty wejścia będące bezpiecznymi ścieżkami względnymi i faktycznie istniejące, punkt wejścia dla każdego deklarowanego rodzaju oraz brak symlinków gdziekolwiek wewnątrz folderu.

Informacje o tworzeniu wtyczek znajdziesz w [dokumentacji powłoki](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) oraz [katalogu oficjalnych wtyczek](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Co wtyczki zewnętrzne mogą, a czego nie mogą robić

- Wtyczka zewnętrzna otrzymuje interfejs ograniczony do jej własnej usługi i cyklu życia, bez bezpośredniego dostępu do usług uwierzytelniania. Wtyczki wizualne nadal współdzielą scenę QML powłoki, a cały kod wtyczek działa ze wszystkim, do czego ma dostęp twoje konto użytkownika.
- Klon wbudowanej wtyczki zachowuje tylko wywołania konfiguracji i UI, których potrzebował jego oryginał.
- Zamienny pasek może pokazywać zainstalowane widgety, ale widget zewnętrzny zależny od własnej usługi działającej w tle może mieć tam ograniczoną funkcjonalność, ponieważ pasek nie może żądać działającej usługi innej wtyczki. Wróć do wbudowanego `omarchy.bar`, jeśli taki widget potrzebuje swojej towarzyszącej usługi.

### Jak przechowywany jest stan włączenia

Stan włączenia znajduje się w `~/.config/omarchy/shell.json`. Wtyczka zewnętrzna jest włączona dokładnie wtedy, gdy jej identyfikator występuje gdzieś w tym pliku: jako wpis układu paska, jako wpis w `plugins[]` albo jako `bar.id`. Z wbudowanymi wtyczkami, które nie są widgetami paska, jest odwrotnie: są domyślnie włączone i wyłączają się tylko przez umieszczenie ich na liście `disabledPlugins[]`.

## Dzielenie się swoją wtyczką ze światem

Gdy stworzysz coś, co ci się podoba, umieść to w publicznym repozytorium git. To cały mechanizm dystrybucji: każdy może potem uruchomić `omarchy plugin add` dla twojego adresu URL i mieć to działające w ciągu kilku sekund.

Aby pomóc ludziom faktycznie to znaleźć, umieść to na [plugins.omarchy.org](https://plugins.omarchy.org). To także pierwsze miejsce, w którym warto sprawdzić, czy ktoś nie zbudował już widgetu, który zamierzasz napisać. Przejrzyj je, zanim zaczniesz!
