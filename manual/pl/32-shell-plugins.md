# Wtyczki powłoki

Pulpit Omarchy działa jako jeden długotrwały proces Quickshell o nazwie `omarchy-shell`, a prawie wszystko, co widzisz na ekranie, jest wtyczką wewnątrz niego. Pasek jest wtyczką. Podobnie panele, które wysuwają się z niego w dół, nakładki pełnoekranowe, takie jak selektor emoji i menedżer schowka, samo menu Omarchy, ekran blokady, okno dialogowe polkit oraz usługi bez interfejsu, które pilnują baterii i ocieplają ekran nocą.

To nie jest tylko szczegół implementacyjny. Oznacza to, że możesz wyłączać fragmenty pulpitu, wymieniać je na inne albo pisać własne, nie dotykając ani jednej linijki kodu źródłowego Omarchy.

Wtyczki oficjalne są dostarczane wraz z Omarchy i znajdują się w `$OMARCHY_PATH/shell/plugins/`. Wszystko, co dodasz samodzielnie — własne eksperymenty albo coś znalezionego na GitHubie — znajduje się w `~/.config/omarchy/plugins/`. Obie grupy są wykrywane w ten sam sposób podczas uruchamiania, ale wtyczki wbudowane otrzymują zaufane interfejsy powłoki, natomiast wtyczki zewnętrzne otrzymują ograniczony interfejs, zakresem obejmujący tylko ich własną usługę i cykl życia. Klony wtyczek wbudowanych zachowują jedynie konfigurację specyficzną dla źródła oraz wywołania interfejsu użytkownika potrzebne do pierwotnego zachowania.

## Sprawdzanie, co masz

```
omarchy plugin list
```

To polecenie wypisuje każdą wykrytą wtyczkę wraz z jej identyfikatorem, informacją, czy jest włączona, czy jest oficjalna, czy zewnętrzna, jej rodzajami oraz nazwą wyświetlaną. Dodaj `--json`, jeśli przekazujesz wynik do czegoś innego.

Identyfikatory wtyczek mają przestrzenie nazw. Wszystkie wtyczki wbudowane zaczynają się od `omarchy.` — `omarchy.clock`, `omarchy.network`, `omarchy.notifications` — a ta przestrzeń nazw jest zarezerwowana, więc wtyczka zewnętrzna nigdy nie może jej sobie przywłaszczyć.

## Włączanie i wyłączanie

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Możesz też użyć menu: _Setup > Plugins_ ma opcje Enable, Disable, Add, Clone i Remove, a każda z nich ma selektor oferujący tylko te wtyczki, które mają sens dla danej akcji.

Stan włączenia jest przechowywany w `~/.config/omarchy/shell.json`, a zasada różni się nieco dla obu rodzajów wtyczek. Wtyczka zewnętrzna jest włączona dokładnie wtedy, gdy jej identyfikator pojawia się gdzieś w tym pliku — jako element układu paska, jako element w `plugins[]` albo jako `bar.id`. Oficjalne wtyczki, które nie są widżetami paska, działają odwrotnie: są domyślnie włączone i wyłączają się wyłącznie przez umieszczenie ich na liście `disabledPlugins[]`.

Pełna wtyczka paska w ogóle nie ma stanu wyłączenia. Zawsze istnieje dokładnie jeden pasek, więc zastępujesz go, włączając inny. Umiejscowienie widżetów paska jest opisane w [górnym pasku](05-the-top-bar.md).

## Dodawanie wtyczki z gita

Wtyczka zewnętrzna to po prostu repozytorium git z plikiem `manifest.json` w katalogu głównym.

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Zanim cokolwiek zrobi, wprost informuje, że wtyczki działają jako dowolny kod bez piaskownicy wewnątrz długotrwałego procesu powłoki, pokazuje adres URL i prosi o potwierdzenie. Potraktuj to poważnie. Interfejs wtyczek zewnętrznych nie udostępnia bezpośrednio usług uwierzytelniania, a zastępczy pasek otrzymuje jedynie ograniczone możliwości w zakresie skonfigurowanego interfejsu użytkownika niezwiązanego z uwierzytelnianiem. Wtyczki wizualne nadal współdzielą scenę QML powłoki i mogą przechodzić przez zwykłe obiekty nadrzędne, a cały kod wtyczek działa ze wszystkimi uprawnieniami, do których ma dostęp Twoje konto użytkownika. Stan uwierzytelnienia jest chroniony oddzielnie poprzez utrzymywanie tych usług poza osiągalnym grafem obiektów hosta. Dodawaj tylko repozytoria, które jesteś gotów uruchomić, i przeczytaj je, zanim je włączysz.

Zastępczy pasek może renderować zainstalowane widżety, ale widżety zewnętrzne oparte na usługach mogą mieć tam ograniczoną funkcjonalność, ponieważ pasek nie może żądać obiektu aktywnej usługi innej wtyczki. Wróć do wbudowanego `omarchy.bar`, jeśli taki widżet potrzebuje towarzyszącej mu usługi.

Następnie klonuje repozytorium do katalogu tymczasowego, sprawdza poprawność manifestu, odrzuca instalację, jeśli inna wtyczka używa już tego identyfikatora, i przenosi je do `~/.config/omarchy/plugins/<id>/`. Bez opcji `--enable` pyta, czy chcesz włączyć wtyczkę od razu; możesz odmówić i najpierw przeczytać kod. Aby określić, gdzie ma się znaleźć widżet paska, podaj jego umiejscowienie — `--section tray`, `--index 2` albo `--before`/`--after` względem innego widżetu — co włączy go dokładnie tam bez zadawania pytań. Nigdy nie uruchamia niczego z wtyczki, nigdy nie wykonuje hooka instalacyjnego i nigdy nie prosi o sudo — klonuje pliki, sprawdza manifest i przełącza bit przez IPC.

Aktualizacja to pull typu fast-forward tego samego egzemplarza roboczego:

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez identyfikatora aktualizuje każdą posiadaną wtyczkę zarządzaną przez git. Pokazuje różnicę przed jej zastosowaniem, odrzuca aktualizację, jeśli masz lokalne zmiany, których nie da się ominąć przez fast-forward, i wycofuje zmiany, jeśli nowa wersja nie przejdzie walidacji.

```
omarchy plugin remove acme.weather
```

Usuwanie najpierw wyłącza wtyczkę, a następnie usuwa ją, jeśli jest egzemplarzem roboczym git (repozytorium nadal istnieje w upstream), albo usuwa dowiązanie, jeśli jest symlinkiem. Ręcznie utworzony folder wtyczki bez repozytorium git zamiast outright usunięcia jest przenoszony do kopii zapasowej z sygnaturą czasową wewnątrz katalogu wtyczek.

## Klonowanie wbudowanej wtyczki, aby ją zmodyfikować

To moja ulubiona część. Jeśli chcesz zmienić zachowanie wbudowanego widżetu, nie edytuj plików w `$OMARCHY_PATH` — należą one do pakietu, a następna aktualizacja je nadpisze. Zamiast tego go sklonuj:

```
omarchy plugin clone omarchy.clock
```

To kopiuje całą wtyczkę do `~/.config/omarchy/plugins/dhh.clock` (Twoja nazwa użytkownika, nie moja), zmienia jej nazwę na "My Clock", włącza ją i przełącza powłokę z wersji wbudowanej na Twoją kopię — zachowując pozycję i ustawienia istniejącego widżetu paska. Dodaj `--edit`, aby od razu otworzyć nowy katalog w swoim `$EDITOR`, co menu _Setup > Plugins > Clone Plugin_ robi za Ciebie.

Prefiks z nazwą użytkownika sprawia, że identyfikator klonu pozostaje Twój, więc udostępnienie go nie będzie kolidować z cudzym. Wywołania kierowane do oryginalnego identyfikatora wbudowanego są przekierowywane do Twojego klonu, więc niczego, co odwoływało się do `omarchy.clock`, nie trzeba aktualizować. A jeśli narobisz bałaganu, `omarchy plugin remove dhh.clock` przywróci wersję wbudowaną.

Zapisanie pliku w dowolnym miejscu w `~/.config/omarchy/plugins/` automatycznie przeładowuje kod wtyczki, więc możesz zostawić edytor otwarty i obserwować, jak zmiany zaczynają obowiązywać.

## Tworzenie własnej wtyczki

Wtyczka to katalog z plikiem `manifest.json` i pewną ilością kodu QML. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden lub więcej `kinds` oraz obiekt `entryPoints` wskazujący plik QML dla każdego rodzaju:

| Kind | What it is |
|------|------------|
| `bar-widget` | Komponent, który aktywny pasek może umieścić w sekcji |
| `panel` | Trwałe lub przywoływane okno pływające |
| `overlay` | Nakładka pełnoekranowa |
| `menu` | Przywoływana powierzchnia menu |
| `service` | Singleton bez interfejsu, bez UI |
| `bar` | Pełny pasek zastępujący wbudowany |

Wtyczka może deklarować kilka rodzajów jednocześnie — wtyczka multimedialna jest zarówno `service`, jak i `bar-widget`. Widżety paska otrzymują dodatkowy blok `barWidget` z nazwą wyświetlaną, kategorią, opcjonalnym `defaultSection` oraz `allowMultiple`, które określa, czy umieszczenie więcej niż jednego egzemplarza na pasku ma sens. Większość widżetów ustawia je na `false`; elementy dystansowe i wskaźniki ustawiają je na `true`.

Zanim cokolwiek opublikujesz, sprawdź to:

```
omarchy plugin validate ./my-plugin
```

To uruchamia te same kontrole, które powłoka wykonuje podczas ładowania: wersję schematu, wymagane pola, identyfikator, który nie jest zarezerwowany, punkty wejścia będące bezpiecznymi ścieżkami względnymi i rzeczywiście istniejące, punkt wejścia dla każdego zadeklarowanego rodzaju oraz brak symlinków wewnątrz folderu.

Informacje na temat tworzenia wtyczek znajdziesz w [dokumentacji powłoki](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) oraz [katalogu oficjalnych wtyczek](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

## Udostępnianie swojej wtyczki światu

Gdy stworzysz coś, co Ci się podoba, umieść to w publicznym repozytorium git. To cały mechanizm dystrybucji — każdy może wtedy uruchomić `omarchy plugin add` dla Twojego adresu URL i mieć to działające w kilka sekund.

Aby pomóc ludziom rzeczywiście to znaleźć, umieść to na [plugins.omarchy.org](https://plugins.omarchy.org). To marketplace wtyczek powłoki Omarchy i pierwsze miejsce, w którym warto sprawdzić, czy ktoś nie zbudował już widżetu, który zamierzasz napisać. Przejrzyj je, zanim zaczniesz!
