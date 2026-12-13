# Wtyczki powłoki

Prawie wszystko, co widzisz na pulpicie Omarchy, jest wtyczką: górny pasek i każdy widżet na nim, panele, które wysuwają się spod niego, pełnoekranowe nakładki, takie jak selektor emoji i menedżer schowka, samo menu Omarchy, ekran blokady oraz usługi działające w tle, które pilnują baterii i ocieplają ekran nocą. Wszystkie działają wewnątrz jednego długotrwałego programu o nazwie `omarchy-shell`, zbudowanego na Quickshell.

Ma to dla Ciebie znaczenie, bo oznacza, że możesz wyłączać elementy pulpitu, zamieniać je na inne, dodawać te, które zrobili inni, albo pisać własne, bez dotykania ani jednej linii kodu źródłowego Omarchy.

Są dwa rodzaje:

- **Wbudowane wtyczki** są dostarczane z Omarchy i znajdują się w `$OMARCHY_PATH/shell/plugins/`. Wszystkie ich identyfikatory zaczynają się od `omarchy.`, jak `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Ten prefiks jest zarezerwowany, więc żadna cudza wtyczka nie może go używać.
- **Wtyczki zewnętrzne** to wszystko, co dodajesz samodzielnie: własne eksperymenty albo coś, co znalazłeś w internecie. Znajdują się w `~/.config/omarchy/plugins/` i mają bardziej ograniczony dostęp do powłoki niż wtyczki wbudowane.

## Sprawdzanie, co masz

```
omarchy plugin list
```

Wyświetla każdą wtyczkę wraz z jej identyfikatorem, informacją, czy jest włączona, czy jest wbudowana, czy zewnętrzna, jej rodzajami oraz nazwą wyświetlaną. Dodaj `--json`, jeśli przekazujesz te dane do czegoś innego.

## Włączanie i wyłączanie

Użyj _Setup > Plugins_ w menu Omarchy (`Super + Space`), gdzie znajdziesz Enable, Disable, Add, Clone i Remove, a każde z nich ma selektor oferujący tylko te wtyczki, które mają sens dla danej akcji. Albo z terminala:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sam pasek jest wtyczką bez stanu wyłączenia. Zawsze istnieje dokładnie jeden pasek, więc zastępujesz go, włączając inny. To, gdzie widżety znajdują się na pasku, opisano w [górnym pasku](09-the-top-bar.md).

## Dodawanie wtyczki, którą zrobił ktoś inny

Zacznij od [plugins.omarchy.org](https://plugins.omarchy.org), sklepu z wtyczkami powłoki Omarchy. Wtyczka zewnętrzna to po prostu repozytorium git z plikiem `manifest.json` w katalogu głównym, więc dodajesz ją za pomocą jej adresu URL, z _Setup > Plugins > Add Plugin_ albo z terminala:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Zanim cokolwiek zrobi, pokazuje Ci adres URL i prosi o potwierdzenie. Potraktuj to poważnie: wtyczka to kod działający bez piaskownicy wewnątrz Twojego pulpitu, mający dostęp do wszystkiego, do czego ma dostęp Twoje konto użytkownika. Omarchy trzyma swoje usługi uwierzytelniania poza zasięgiem wtyczki zewnętrznej, ale to jedyna bariera. Dodawaj tylko repozytoria, które jesteś gotów uruchomić, i przeczytaj je, zanim je włączysz.

Dodanie wtyczki jedynie kopiuje pliki. Pobiera repozytorium, sprawdza, czy jest to prawidłowa wtyczka, odmawia, jeśli inna wtyczka już używa tego samego identyfikatora, i przenosi ją do `~/.config/omarchy/plugins/<id>/`. Nigdy nie uruchamia niczego z wtyczki, nigdy nie wykonuje hooka instalacyjnego i nigdy nie prosi o sudo. Bez `--enable` pyta, czy chcesz włączyć ją teraz, a możesz odmówić i najpierw przeczytać kod.

Aby określić, gdzie ma trafić widżet paska, podaj jego umiejscowienie: `--section tray`, `--index 2` albo `--before`/`--after` innego widżetu. To włącza go od razu w tym miejscu, bez pytania.

### Aktualizowanie

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez identyfikatora aktualizuje każdą wtyczkę, którą dodałeś z git. Pokazuje Ci diff przed zastosowaniem, odmawia aktualizacji, jeśli masz lokalne zmiany, których nie da się ominąć przez fast-forward, i wycofuje zmiany, jeśli nowa wersja nie przejdzie walidacji.

### Usuwanie

```
omarchy plugin remove acme.weather
```

Usuwanie najpierw wyłącza wtyczkę, a następnie usuwa ją, jeśli pochodzi z git (repozytorium nadal jest online), albo usuwa dowiązanie, jeśli jest symlinkiem. Folder wtyczki zrobionej ręcznie bez repozytorium git jest przenoszony do kopii zapasowej ze znacznikiem czasu wewnątrz katalogu wtyczek, zamiast być od razu usuwany.

## Klonowanie wbudowanej wtyczki, żeby ją zmodyfikować

To moja ulubiona część. Jeśli chcesz zmienić, jak zachowuje się wbudowany widżet, nie edytuj plików w `$OMARCHY_PATH`. Należą one do pakietu, a następna aktualizacja je nadpisze. Zamiast tego sklonuj go:

```
omarchy plugin clone omarchy.clock
```

Kopiuje to całą wtyczkę do `~/.config/omarchy/plugins/dhh.clock` (Twoja nazwa użytkownika, nie moja), zmienia jej nazwę na "My Clock", włącza ją i przełącza powłokę z wbudowanej wersji na Twoją kopię, zachowując pozycję i ustawienia istniejącego widżetu paska. Dodaj `--edit`, aby od razu otworzyć nowy katalog w swoim `$EDITOR`, co właśnie robi za Ciebie _Setup > Plugins > Clone Plugin_ w menu.

Prefiks z nazwą użytkownika sprawia, że identyfikator Twojego klona pozostaje Twój, więc udostępnienie go nie będzie kolidować z niczyim innym. Wszystko, co odwoływało się do `omarchy.clock`, jest kierowane do Twojego klona, więc nic innego nie wymaga aktualizacji. A jeśli coś w nim namieszasz, `omarchy plugin remove dhh.clock` przywróci wbudowaną wersję.

Zapisanie pliku w dowolnym miejscu w `~/.config/omarchy/plugins/` automatycznie przeładowuje wtyczkę, więc możesz zostawić edytor otwarty i obserwować, jak Twoje zmiany wchodzą w życie.

## Pisanie własnej wtyczki

Wtyczka to katalog z plikiem `manifest.json` i pewną ilością QML, języka, w którym pisane są interfejsy Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden lub więcej `kinds` oraz obiekt `entryPoints` wskazujący plik QML dla każdego rodzaju:

| Rodzaj | Czym jest |
|------|------------|
| `bar-widget` | Komponent, który aktywny pasek może umieścić w sekcji |
| `panel` | Trwałe lub przywoływane pływające okno |
| `overlay` | Pełnoekranowa nakładka |
| `menu` | Przywoływana powierzchnia menu |
| `service` | Działający w tle singleton bez interfejsu użytkownika |
| `bar` | Pełny pasek zastępujący wbudowany |

Wtyczka może zadeklarować kilka rodzajów naraz: wtyczka multimediów jest jednocześnie `service` i `bar-widget`. Widżety paska otrzymują dodatkowy blok `barWidget` z nazwą wyświetlaną, kategorią, opcjonalnym `defaultSection` oraz `allowMultiple`, które określa, czy ma sens mieć więcej niż jeden taki widżet na pasku. Większość widżetów ustawia to na `false`; elementy dystansowe i wskaźniki ustawiają to na `true`.

Zanim cokolwiek opublikujesz, sprawdź to:

```
omarchy plugin validate ./my-plugin
```

Uruchamia to te same sprawdzenia, które powłoka wykonuje podczas ładowania: wersję schematu, wymagane pola, identyfikator, który nie jest zarezerwowany, punkty wejścia będące bezpiecznymi ścieżkami względnymi i rzeczywiście istniejące, punkt wejścia dla każdego zadeklarowanego rodzaju oraz brak symlinków gdziekolwiek wewnątrz folderu.

Informacje na temat tworzenia wtyczek znajdziesz w [dokumentacji powłoki](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) oraz [katalogu oficjalnych wtyczek](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Co wtyczki zewnętrzne mogą, a czego nie mogą

- Wtyczka zewnętrzna otrzymuje interfejs ograniczony do własnej usługi i cyklu życia, bez bezpośredniego dostępu do usług uwierzytelniania. Wtyczki wizualne nadal współdzielą scenę QML powłoki, a cały kod wtyczek działa z dostępem do wszystkiego, do czego ma dostęp Twoje konto użytkownika.
- Klon wbudowanej wtyczki zachowuje tylko te wywołania konfiguracji i interfejsu użytkownika, których potrzebował jego oryginał.
- Pasek zastępczy może pokazywać zainstalowane widżety, ale widżet zewnętrzny zależny od własnej usługi działającej w tle może mieć tam ograniczoną funkcjonalność, ponieważ pasek nie może żądać działającej usługi innej wtyczki. Przełącz z powrotem na wbudowany `omarchy.bar`, jeśli taki widżet potrzebuje swojej towarzyszącej usługi.

### Jak zapisywany jest stan włączenia

Stan włączenia znajduje się w `~/.config/omarchy/shell.json`. Wtyczka zewnętrzna jest włączona dokładnie wtedy, gdy jej identyfikator pojawia się gdzieś w tym pliku: jako wpis układu paska, jako wpis w `plugins[]` albo jako `bar.id`. Z wbudowanymi wtyczkami, które nie są widżetami paska, jest odwrotnie: są domyślnie włączone i wyłączają się tylko przez umieszczenie ich na liście `disabledPlugins[]`.

## Udostępnianie swojej wtyczki światu

Gdy zrobisz coś, co Ci się podoba, umieść to w publicznym repozytorium git. To cały mechanizm dystrybucji: każdy może wtedy uruchomić `omarchy plugin add` na Twoim adresie URL i mieć to działające w ciągu kilku sekund.

Aby pomóc ludziom faktycznie to znaleźć, umieść to na liście w [plugins.omarchy.org](https://plugins.omarchy.org). To także pierwsze miejsce, w które warto zajrzeć, gdy zastanawiasz się, czy ktoś już zbudował widżet, który zamierzasz napisać. Przejrzyj je, zanim zaczniesz!
