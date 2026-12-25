# Wtyczki powłoki

Prawie wszystko, co widzisz na pulpicie Omarchy, jest wtyczką: górny pasek i każdy widżet na nim, panele, które się z niego wysuwają, nakładki pełnoekranowe, takie jak selektor emoji i menedżer schowka, samo menu Omarchy, ekran blokady oraz usługi działające w tle, które pilnują Twojej baterii i ocieplają ekran nocą. Wszystkie działają wewnątrz jednego długotrwałego programu o nazwie `omarchy-shell`, zbudowanego na Quickshell.

Ma to dla Ciebie znaczenie, ponieważ oznacza, że możesz wyłączać fragmenty pulpitu, wymieniać je, dodawać te stworzone przez innych ludzi albo pisać własne, bez dotykania ani jednej linii kodu źródłowego Omarchy.

Istnieją dwa rodzaje:

- **Wbudowane wtyczki** są dostarczane z Omarchy i znajdują się w `$OMARCHY_PATH/shell/plugins/`. Ich id zawsze zaczynają się od `omarchy.`, na przykład `omarchy.clock`, `omarchy.network` i `omarchy.notifications`. Ten prefiks jest zarezerwowany, więc niczyja inna wtyczka nie może go używać.
- **Wtyczki zewnętrzne** to wszystko, co dodajesz samodzielnie, własne eksperymenty albo coś, co znalazłeś w internecie. Znajdują się one w `~/.config/omarchy/plugins/` i mają bardziej ograniczony wgląd w powłokę niż wtyczki wbudowane.

## Sprawdzanie, co masz

```
omarchy plugin list
```

Wyświetla to każdą wtyczkę wraz z jej id, informacją, czy jest włączona, czy jest wbudowana czy zewnętrzna, jej rodzajami oraz nazwą wyświetlaną. Dodaj `--json`, jeśli przekazujesz te dane do czegoś innego.

## Włączanie i wyłączanie

Skorzystaj z _Setup > Plugins_ w menu Omarchy (`Super + Space`), gdzie znajdziesz opcje Enable, Disable, Add, Clone i Remove, a każda z nich ma selektor oferujący tylko te wtyczki, które mają sens dla danej akcji. Albo z terminala:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Sam pasek jest wtyczką bez stanu wyłączenia. Zawsze istnieje dokładnie jeden pasek, więc wymieniasz go, włączając inny. To, gdzie widżety znajdują się na pasku, omówiono w [górnym pasku](09-the-top-bar.md).

## Dodawanie wtyczki stworzonej przez kogoś innego

Zacznij od [plugins.omarchy.org](https://plugins.omarchy.org), rynku wtyczek powłoki Omarchy. Wtyczka zewnętrzna to po prostu repozytorium git z plikiem `manifest.json` w katalogu głównym, więc dodajesz ją za pomocą jej adresu URL, z poziomu _Setup > Plugins > Add_ albo z terminala:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Zanim cokolwiek zrobi, pokazuje Ci adres URL i prosi o potwierdzenie. Potraktuj to poważnie: wtyczka to kod działający bez piaskownicy wewnątrz Twojego pulpitu, z dostępem do wszystkiego, do czego może sięgnąć Twoje konto użytkownika. Omarchy trzyma swoje usługi uwierzytelniania poza zasięgiem wtyczek zewnętrznych, ale to jedyna ściana. Dodawaj tylko repozytoria, które jesteś gotów uruchomić, i przeczytaj je, zanim je włączysz.

Dodanie wtyczki jedynie kopiuje pliki. Pobiera repozytorium, sprawdza, czy jest to prawidłowa wtyczka, odmawia, jeśli inna wtyczka używa już tego samego id, i przenosi ją do `~/.config/omarchy/plugins/<id>/`. Nigdy nie uruchamia niczego z wtyczki, nigdy nie wykonuje hooka instalacyjnego i nigdy nie prosi o sudo. Bez `--enable` pyta, czy chcesz włączyć ją teraz, a Ty możesz odmówić i najpierw pójść przeczytać kod.

Aby określić, gdzie ma trafić widżet paska, podaj jego umiejscowienie: `--section tray`, `--index 2` albo `--before`/`--after` względem innego widżetu. To włącza go od razu w tym miejscu, bez pytania.

### Aktualizowanie

```
omarchy plugin update acme.weather
omarchy plugin update
```

Bez id aktualizuje każdą wtyczkę, którą dodałeś z gita. Pokazuje Ci diff przed zastosowaniem, odmawia aktualizacji, jeśli masz lokalne zmiany, których nie da się ominąć przez fast-forward, i wycofuje zmiany, jeśli nowa wersja nie przejdzie walidacji.

### Usuwanie

```
omarchy plugin remove acme.weather
```

Usunięcie najpierw wyłącza wtyczkę, a potem ją usuwa, jeśli pochodziła z gita (repozytorium nadal jest online), albo usuwa jej dowiązanie, jeśli jest symlinkiem. Ręcznie utworzony folder wtyczki bez repozytorium git jest przenoszony do kopii zapasowej ze znacznikiem czasu wewnątrz katalogu wtyczek, zamiast być od razu usuwany.

## Klonowanie wbudowanej wtyczki, aby ją zmodyfikować

To moja ulubiona część. Jeśli chcesz zmienić sposób działania wbudowanego widżetu, nie edytuj plików w `$OMARCHY_PATH`. Należą one do pakietu i kolejna aktualizacja je nadpisze. Zamiast tego sklonuj go:

```
omarchy plugin clone omarchy.clock
```

Kopiuje to całą wtyczkę do `~/.config/omarchy/plugins/dhh.clock` (Twoja nazwa użytkownika, nie moja), zmienia jej nazwę na "My Clock", włącza ją i przełącza powłokę z wersji wbudowanej na Twoją kopię, zachowując pozycję i ustawienia istniejącego widżetu paska. Dodaj `--edit`, aby od razu otworzyć nowy katalog w swoim `$EDITOR`, co właśnie robi za Ciebie opcja _Setup > Plugins > Clone_ w menu.

Prefiks z nazwą użytkownika sprawia, że id Twojego klona pozostaje Twoje, więc udostępnienie go nie koliduje z niczyim innym. Wszystko, co odwoływało się do `omarchy.clock`, jest kierowane do Twojego klona, więc nic innego nie wymaga aktualizacji. A jeśli narobisz w nim bałaganu, `omarchy plugin remove dhh.clock` przywraca wersję wbudowaną.

Zapisanie pliku w dowolnym miejscu w `~/.config/omarchy/plugins/` automatycznie przeładowuje wtyczkę, więc możesz zostawić edytor otwarty i obserwować, jak Twoje zmiany wchodzą w życie.

## Pisanie własnej wtyczki

Wtyczka to katalog z plikiem `manifest.json` i pewną ilością kodu QML, języka, w którym pisze się interfejsy Quickshell. Manifest deklaruje `schemaVersion: 1`, `id`, `name`, `version`, jeden lub więcej `kinds` oraz obiekt `entryPoints` wskazujący plik QML dla każdego rodzaju:

| Rodzaj | Czym jest |
|------|------------|
| `bar-widget` | Komponent, który aktywny pasek może umieścić w sekcji |
| `panel` | Trwałe lub przywoływane pływające okno |
| `overlay` | Nakładka pełnoekranowa |
| `menu` | Przywoływana powierzchnia menu |
| `service` | Bezinterfejsowy singleton bez interfejsu użytkownika |
| `bar` | Pełny pasek, który zastępuje wbudowany |

Wtyczka może deklarować kilka rodzajów naraz: wtyczka multimediów jest zarówno `service`, jak i `bar-widget`. Widżety paska otrzymują dodatkowy blok `barWidget` z nazwą wyświetlaną, kategorią, opcjonalnym `defaultSection` oraz `allowMultiple`, które określa, czy ma sens mieć ich więcej niż jeden na pasku. Większość widżetów ustawia to na `false`; separatory i wskaźniki ustawiają to na `true`.

Zanim cokolwiek opublikujesz, sprawdź to:

```
omarchy plugin validate ./my-plugin
```

Uruchamia to te same kontrole, które powłoka wykonuje podczas ładowania: wersję schematu, wymagane pola, id, które nie jest zarezerwowane, punkty wejścia będące bezpiecznymi ścieżkami względnymi i rzeczywiście istniejące, punkt wejścia dla każdego zadeklarowanego rodzaju oraz brak symlinków gdziekolwiek wewnątrz folderu.

Informacje na temat tworzenia wtyczek znajdziesz w [dokumentacji powłoki](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) i [katalogu oficjalnych wtyczek](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Co wtyczki zewnętrzne mogą, a czego nie mogą

- Wtyczka zewnętrzna otrzymuje interfejs ograniczony do własnej usługi i cyklu życia, bez bezpośredniego dostępu do usług uwierzytelniania. Wtyczki wizualne nadal współdzielą scenę QML powłoki, a cały kod wtyczek działa z dostępem do wszystkiego, do czego może sięgnąć Twoje konto użytkownika.
- Klon wbudowanej wtyczki zachowuje tylko te wywołania konfiguracji i interfejsu użytkownika, których potrzebował jego oryginał.
- Zamienny pasek może pokazywać zainstalowane widżety, ale widżet zewnętrzny zależny od własnej usługi działającej w tle może mieć tam ograniczoną funkcjonalność, ponieważ pasek nie może żądać aktywnej usługi innej wtyczki. Wróć do wbudowanego `omarchy.bar`, jeśli taki widżet potrzebuje swojej towarzyszącej usługi.

### Jak przechowywany jest stan włączenia

Stan włączenia znajduje się w `~/.config/omarchy/shell.json`. Wtyczka zewnętrzna jest włączona dokładnie wtedy, gdy jej id pojawia się gdzieś w tym pliku: jako wpis układu paska, jako wpis w `plugins[]` albo jako `bar.id`. W przypadku wbudowanych wtyczek, które nie są widżetami paska, jest odwrotnie: są domyślnie włączone i wyłączają się tylko poprzez umieszczenie ich na liście `disabledPlugins[]`.

## Udostępnianie swojej wtyczki światu

Gdy już zrobisz coś, co Ci się podoba, umieść to w publicznym repozytorium git. To cały mechanizm dystrybucji: każdy może wtedy uruchomić `omarchy plugin add` względem Twojego adresu URL i mieć to działające w ciągu kilku sekund.

Aby pomóc ludziom faktycznie to znaleźć, dodaj to do listy na [plugins.omarchy.org](https://plugins.omarchy.org). To także pierwsze miejsce, do którego warto zajrzeć, gdy zastanawiasz się, czy ktoś nie zbudował już widżetu, który zamierzasz napisać. Przejrzyj je, zanim zaczniesz!
