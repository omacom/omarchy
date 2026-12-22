# Aktualizacje

Jedna pozycja w menu utrzymuje wszystko na bieżąco: _Aktualizacja > Omarchy_ w menu Omarchy (`Super + Space`) albo `omarchy update` w terminalu. Aktualizuje samo Omarchy i każdy pakiet w systemie, a najpierw tworzy [migawkę](48-system-snapshots.md), więc zła aktualizacja nigdy nie jest dalej niż jeden restart od cofnięcia.

Gdy pojawi się nowe wydanie, po prawej stronie zegara pojawia się ikona strzałki w kółku. Kliknij ją, a proces aktualizacji się rozpocznie.

![Ikona aktualizacji obok zegara na górnym pasku](images/update-available.webp)

### Co robi aktualizacja

Samo Omarchy jest instalowane jako zwykłe pakiety pacman (pacman to menedżer pakietów Archa) z [Repozytorium pakietów Omarchy](https://github.com/omacom-io/omarchy-pkgs). Aktualizacja:

1. Tworzy migawkę systemu w jego obecnym stanie.
2. Instaluje [najnowsze wydanie Omarchy](https://github.com/omacom/omarchy/releases) i aktualizuje wszystkie pakiety systemowe z [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror).
3. Uruchamia wszelkie oczekujące migracje, czyli małe skrypty, które dostosowują Twoją istniejącą konfigurację do nowego wydania.
4. Aktualizuje pakiety z [AUR](https://aur.archlinux.org/), jeśli jakieś zainstalowałeś.

### Nie aktualizuj bezpośrednio przy użyciu pacman ani yay

Jeśli znasz już Archa, możesz mieć pokusę, by po prostu samemu uruchomić `pacman -Syu` albo `yay -Syu`. Ale wtedy ominie Cię migawka, migracje i aktualizacje konfiguracji, które Omarchy uruchamia wraz z nowymi pakietami. Dlatego Omarchy zatrzymuje bezpośrednią aktualizację systemu i zamiast tego kieruje Cię do `omarchy update`. (Jeśli naprawdę wiesz, co robisz, zabezpieczenie powie Ci, jak je ominąć dla jednej transakcji.)

### Cofanie złych aktualizacji

Jeśli po aktualizacji pojawi się problem, wycofaj system do migawki utworzonej tuż przed nią. Wybierz _System > Migawki_ w menu Omarchy albo przytrzymaj `Space`, gdy maszyna się uruchamia, i wybierz migawkę sprzed aktualizacji. Na starszych instalacjach, które uruchamiają się przy użyciu Limine, naciśnij dowolny klawisz podczas uruchamiania Limine i wybierz tam migawkę. Zobacz [migawki systemu](48-system-snapshots.md), aby poznać pełną procedurę, w tym co zrobić, gdy maszyna w ogóle się nie uruchamia.

Jeśli to Twoje pliki konfiguracyjne są zepsute, a nie aktualizacja, zobacz [przywracanie ustawień domyślnych](44-dotfiles.md#resetting-to-the-defaults).

### Aktualizacje oprogramowania układowego

Twoje pakiety to nie jedyna rzecz, która się starzeje. Wiele laptopów i urządzeń peryferyjnych dostarcza oprogramowanie układowe BIOS, SSD i stacji dokujących przez Linux Vendor Firmware Service, a _Aktualizacja > Firmware_ w menu Omarchy pobierze i zainstaluje wszystko, co czeka na Twój sprzęt. Przy pierwszym uruchomieniu instaluje `fwupd`. Wiele oprogramowania układowego można zapisać tylko podczas ponownego uruchomienia, więc nie zdziw się, gdy zostaniesz o nie poproszony.

Gdy musisz zmienić ustawienie w samym BIOS, przytrzymaj `Alt` w menu systemowym (`Super + Escape`), a _Uruchom ponownie_ zmieni się w _Uruchom ponownie do BIOS_, co uruchamia ponownie bezpośrednio do konfiguracji oprogramowania układowego, bez konieczności trafienia we właściwy klawisz przy starcie. Z terminala jest to `omarchy system firmware`.

### Cztery kanały

Kanał decyduje, jak świeże są Twoje aktualizacje. Większość osób powinna pozostać na stable.

| Kanał | Co otrzymujesz | Dla kogo |
| --- | --- | --- |
| stable | [Oficjalne wydania](https://github.com/omacom/omarchy/releases/) oraz [stabilny Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror), który jest miesiąc za najnowszymi pakietami Archa, dzięki czemu nowe niezgodności zostają wykryte, zanim sprawią Ci problemy | Dla każdego. Nowe instalacje zaczynają tutaj (edge na Apple Silicon, gdzie możesz wybrać stable w _Aktualizacja > Kanał_). |
| RC | Kandydat do wydania następnej dużej wersji, do ostatecznej walidacji | Dla każdego, kto chce pomóc w ostatnich szlifach. Wpadnij na #omarchy-release-candidates na Discord. |
| edge | Najnowsze deweloperskie wersje Omarchy oraz najnowsze pakiety Archa, gdy tylko staną się dostępne | Dla osób doświadczonych w Linux, które wiedzą, jak odzyskać system mający problemy, i chcą pomóc wcześnie wykrywać usterki. |
| dev | Omarchy połączone bezpośrednio z kopią git kodu źródłowego w `~/omarchy`, w połączeniu z pakietami edge | Dla doświadczonych użytkowników Linux pracujących bezpośrednio nad Omarchy i gotowych tolerować awarie. |

Przełączaj się między kanałami przy użyciu _Aktualizacja > Kanał_ z menu Omarchy albo `omarchy channel set <stable|rc|edge|dev>` w terminalu, a `omarchy channel current` pokaże, gdzie jesteś.

### Przełączanie jąder

Jądro to rdzeń Linux, część, która komunikuje się ze sprzętem. Omarchy uruchamia własne jądro `linux-omarchy`, ale możesz mieć obok niego zainstalowane inne, na przykład standardowe jądro Archa `linux` albo eksperymentalną kompilację, którą testujesz.

Gdy jest ich więcej niż jedno, _Aktualizacja > Jądro_ w menu Omarchy wyświetla je z zaznaczeniem obok tego, które uruchamia się domyślnie. Wybierz inne, wprowadź hasło raz, a uruchomi się po następnym restarcie. Pozostałe jądra pozostają w menu rozruchowym, więc nadal możesz wybrać jedno ręcznie, jeśli nowe domyślne sprawi Ci kłopoty.

W terminalu:

- `omarchy kernel` pokazuje bieżące domyślne.
- `omarchy kernel list` pokazuje, co jest zainstalowane.
- `omarchy kernel set <kernel>` przełącza.
