# Aktualizacje

Omarchy i Twoje pakiety są na bieżąco aktualizowane za pomocą _Update > Omarchy_ w menu Omarchy (`Super + Space`).

Sam Omarchy jest instalowany jako zwykłe pakiety pacman z [repozytorium pakietów Omarchy](https://github.com/omacom-io/omarchy-pkgs), więc aktualizacja instaluje [najnowsze wydanie Omarchy](https://github.com/omacom/omarchy/releases), uruchamia wszystkie oczekujące migracje, aby zsynchronizować Twój system z najnowszą wersją, i aktualizuje wszystkie pakiety systemowe z [Omarchy Arch Mirror](https://github.com/omacom-io/omarchy-mirror) oraz [AUR](https://aur.archlinux.org/) (jeśli masz zainstalowane jakiekolwiek pakiety z AUR).

Gdy pojawią się nowe wydania, po prawej stronie zegara pojawi się ikona strzałki w okręgu. Kliknij ją, a proces aktualizacji się rozpocznie.

![update-available](images/update-available.webp)

### Cztery kanały

Omarchy jest aktualizowany w czterech kanałach: stable, RC, edge i dev. Nowe instalacje zaczynają na kanale stable (edge na Apple Silicon, gdzie możesz wybrać stable w _Update > Channel_), który podąża za [oficjalnymi wydaniami](https://github.com/omacom/omarchy/releases/), a także za [stabilnym mirror'em Omarchy Arch](https://github.com/omacom-io/omarchy-mirror), który jest o miesiąc opóźniony względem najnowszych wersji, dzięki czemu możemy wyłapać wszelkie nowe niezgodności wymagające zmian w konfiguracji, zanim spowodują problemy u użytkowników.

Ale jeśli chcesz pomóc w wyłapywaniu tych potencjalnych problemów, możesz korzystać z kanału edge. Dzięki temu Twoje pakiety Omarchy będą podążać za najnowszymi kompilacjami deweloperskimi, a Ty będziesz mógł aktualizować się do najnowszych pakietów Arch, gdy tylko staną się dostępne. Powinieneś robić to tylko wtedy, gdy masz doświadczenie z Linuxem i wiesz, jak przywrócić system, który ma problemy.

Przed każdym nowym głównym wydaniem będziemy przeprowadzać końcową walidację przy użyciu kanału RC. Jeśli chcesz pomóc w ostatnich szlifach, wpadnij na #omarchy-release-candidates na Discordzie.

Na koniec jest kanał dev, który łączy Omarchy bezpośrednio z kopią kodu źródłowego pobraną przez git do `~/omarchy`, w połączeniu z pakietami edge. Powinieneś używać tego kanału tylko wtedy, gdy jesteś doświadczonym użytkownikiem Linuxa, pracujesz bezpośrednio nad Omarchy i jesteś gotów tolerować awarie.

Możesz przełączać się między kanałami za pomocą _Update > Channel_ w menu Omarchy (lub `omarchy channel set <stable|rc|edge|dev>` w terminalu, przy czym `omarchy channel current` pokaże, gdzie jesteś).

### Przełączanie jąder

Omarchy uruchamia własne jądro `linux-omarchy`, ale możesz mieć obok niego zainstalowane inne, takie jak standardowe jądro Arch `linux` lub eksperymentalną kompilację, którą testujesz. Gdy jest ich więcej niż jedno, _Update > Kernel_ w menu Omarchy wyświetla je z zaznaczeniem przy tym, które uruchamia się domyślnie. Wybierz inne, raz wpisz hasło, a uruchomi się po następnym restarcie. Pozostałe jądra pozostają w menu rozruchowym, więc nadal możesz wybrać jedno ręcznie, jeśli nowe domyślne sprawi Ci problemy. W terminalu `omarchy kernel` pokazuje bieżące domyślne, `omarchy kernel list` pokazuje, co jest zainstalowane, a `omarchy kernel set <kernel>` służy do przełączenia.

### Aktualizacje firmware

Nie tylko Twoje pakiety się starzeją. Wiele laptopów i urządzeń peryferyjnych dostarcza firmware dla BIOS-u, SSD i stacji dokujących za pośrednictwem Linux Vendor Firmware Service, a _Update > Firmware_ w menu Omarchy pobierze i zainstaluje wszystko, co czeka na Twój sprzęt. Przy pierwszym uruchomieniu instaluje `fwupd`. Wiele firmware'ów można zapisać tylko podczas ponownego uruchomienia, więc nie zdziw się, jeśli zostaniesz o nie poproszony.

Gdy potrzebujesz zmienić ustawienie w samym BIOS-ie, przytrzymaj `Alt` w menu systemowym (`Super + Escape`), a _Reboot_ zamieni się w _Reboot to BIOS_, co uruchomi komputer ponownie bezpośrednio do konfiguracji firmware'u, bez konieczności trafiania we właściwy klawisz podczas rozruchu. W terminalu służy do tego `omarchy system firmware`.

### Ostrzeżenie przed bezpośrednimi aktualizacjami przez pacman/yay

Jeśli znasz już Archa, może Cię kusić, żeby po prostu samemu uruchomić `pacman -Syu` lub `yay -Syu`, ale jeśli to zrobisz, ominą Cię snapshot, migracje i aktualizacje konfiguracji, które Omarchy uruchamia wraz z nowymi pakietami. Dlatego Omarchy faktycznie zatrzyma bezpośrednią aktualizację systemu i zamiast tego wskaże Ci `omarchy update`. (Jeśli naprawdę wiesz, co robisz, zabezpieczenie powie Ci, jak je ominąć dla jednej transakcji).

### Wycofywanie nieudanych aktualizacji

Jeśli kiedykolwiek będziesz mieć problem po wykonaniu aktualizacji, możesz przywrócić system do snapshotu wykonanego przed aktualizacją. W nowych instalacjach wybierz _System > Snapshots_ w menu Omarchy lub przytrzymaj `Space` podczas uruchamiania komputera i wybierz snapshot sprzed aktualizacji. W starszych instalacjach, które uruchamiają się za pomocą Limine, naciśnij dowolny klawisz, gdy Limine się uruchamia, i tam wybierz snapshot. Zobacz [migawki systemowe](47-system-snapshots.md), aby dowiedzieć się, jak ponownie uczynić snapshot swoim systemem.

![bootloader](images/bootloader.webp)

Jeśli w jakiś sposób Twoje pliki konfiguracyjne uległy uszkodzeniu, możesz również wykonać ponowną instalację Omarchy za pomocą `omarchy reinstall` w terminalu. Spowoduje to ponowne zainstalowanie wszystkich domyślnych pakietów Omarchy, przeniesienie Cię na kanał stable (edge na Apple Silicon) i obniżenie wersji wszystkich pakietów, które są zbyt nowe, oraz zresetowanie wszystkich plików konfiguracyjnych. Pamiętaj, że wszystkie Twoje zmiany w domyślnej konfiguracji Omarchy zostaną przy tym nadpisane!
