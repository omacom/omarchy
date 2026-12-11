# Pliki konfiguracyjne (Dotfiles)

Prawie wszystko w Omarchy jest ustawione w zwykłych plikach tekstowych, a zmiana konfiguracji oznacza edycję jednego z nich. W systemie Linux nazywa się je dotfiles, ponieważ znajdują się w ukrytych folderach, których nazwy zaczynają się od kropki. Warto znać dwa miejsca:

- `~/.config` zawiera twoje pliki, przeznaczone do twoich zmian. Aktualizacje zostawiają je w spokoju, z wyjątkiem rzadkich sytuacji, gdy aktualizacja musi przywrócić konfigurację do oryginału — wtedy twoja wersja jest zachowywana obok niej jako plik `.bak.<timestamp>`.
- `/usr/share/omarchy` zawiera własne ustawienia domyślne Omarchy. Nie edytuj ich: należą do pakietu Omarchy, więc twoje zmiany zostaną po prostu nadpisane przy następnej aktualizacji. Aby zmienić ustawienie domyślne, nadpisz jego wartość w `~/.config`.

Najłatwiejszy sposób, aby się tam dostać, to menu Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ oraz _Setup > Config > [file]_ otwierają najważniejsze konfiguracje w twoim edytorze (Plain w nowych instalacjach, Neovim na komputerach zainstalowanych przed wersją 4.6; możesz to zmienić w _Setup > Defaults > Editor_). Gdy edytujesz plik w ten sposób, wszystko, co wymaga ponownego uruchomienia, zostanie za ciebie uruchomione ponownie po zamknięciu edytora.

### Najważniejsze pliki

| File                  | Purpose              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Główna konfiguracja Hyprland. Wczytuje ustawienia domyślne Omarchy oraz twoje pliki nadpisujące wymienione poniżej. [Dowiedz się więcej o konfiguracjach Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Twoje własne skróty klawiszowe i nadpisania ustawień domyślnych. |
| `~/.config/hypr/monitors.lua` | Ustawienia monitorów, których nie obejmuje panel monitorów, takie jak obrót, dodatkowe tryby lub pozostawienie monitora wyłączonego. |
| `~/.config/hypr/input.lua` | Kontroluje układ klawiatury oraz ustawienia myszy i touchpada. |
| `~/.config/hypr/looknfeel.lua` | Kontroluje odstępy, obramowania, animacje i resztę wyglądu. |
| `~/.config/hypr/autostart.lua` | Kontroluje dodatkowe procesy uruchamiane wraz z sesją. |
| `~/.config/omarchy/shell.json` | Kontroluje powłokę Omarchy: pozycję paska, układ i widżety, a także czasy wygaszacza ekranu, blokady i bezczynności. |
| `~/.config/foot/foot.ini` | Kontroluje twój terminal (foot jest domyślny). |
| `~/.XCompose` | Definiuje twoje emoji szybkiego dostępu oraz autouzupełnianie nazw i adresów e-mail. Po wprowadzeniu zmian koniecznie uruchom `omarchy restart xcompose`. |

Jeśli w celu dopasowania własnej konfiguracji wprowadzisz wiele zmian, dobrym pomysłem jest utworzenie kopii zapasowej wszystkich tych dotfiles. [Stow to świetny sposób, aby to zrobić](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Przywracanie ustawień domyślnych

Jeśli narobisz bałaganu w swojej konfiguracji, istnieją trzy poziomy cofania zmian, od łagodnego po drastyczny:

| What | How | What it does |
| --- | --- | --- |
| Jedna konfiguracja | _Update > Config_ w menu Omarchy | Przywraca wybraną konfigurację do ustawień domyślnych Omarchy |
| Wszystkie konfiguracje | `omarchy reinstall configs` | Przywraca każdą konfigurację do ustawień domyślnych |
| Konfiguracje i pakiety | `omarchy reinstall` | Ponownie instaluje wszystkie domyślne pakiety Omarchy, ustawia stabilny kanał (edge na Apple Silicon), obniża wersje pakietów, które są zbyt nowe, i przywraca wszystkie pliki konfiguracyjne |

Wszystkie trzy opcje nadpisują twoje własne zmiany w konfiguracjach, które przywracają, więc najpierw skopiuj wszystko, co chcesz zachować.

Jeśli problem wynikał z aktualizacji, a nie z twoich własnych edycji, zamiast tego [cofnij system do migawki](48-system-snapshots.md).

### Zmiana skrótu klawiszowego

Możesz zmienić niemal każde ustawienie domyślne z poziomu `~/.config`, na przykład domyślne skróty klawiszowe. Edytuj `~/.config/hypr/bindings.lua`, aby, powiedzmy, zastąpić [Obsidian](https://obsidian.md/) aplikacją [Joplin](https://joplinapp.org/) (zainstaluj ją poleceniem `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` usuwa istniejące przypisanie przed dodaniem jego zamiennika. Przyjmuje te same argumenty co `o.bind`, w tym pomocnicze funkcje uruchamiania i opcje przypisań. Użyj `o.bind`, aby dodać przypisanie, lub `hl.unbind`, aby usunąć je bez zastępowania.

### Uruchamianie własnych aplikacji wraz z sesją

Jeśli chcesz, aby coś uruchamiało się przy każdym logowaniu, na przykład demon synchronizacji, aplikacja do czatu albo twój własny skrypt, umieść to w `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Dzięki temu polecenie uruchamia się jako część sesji, więc po wylogowaniu zostanie poprawnie zamknięte.

### Dodawanie własnych eksportów powłoki, funkcji i aliasów

Omarchy jest dostarczane z wieloma ergonomicznymi aliasami i pomocnymi funkcjami, ale bardzo często chce się dodać własne. Dodawaj aliasy, funkcje i eksporty w `~/.bashrc`. Ten plik nie będzie nadpisywany podczas aktualizacji. Jeśli chcesz zmienić którekolwiek z ustawień domyślnych Omarchy, możesz bezpiecznie zrobić to również tutaj.

### Ustawianie zmiennych środowiskowych dla pulpitu

Zmienne, które powinien widzieć cały pulpit, a nie tylko twój terminal, należą do plików w katalogu `~/.config/uwsm/env.d/` (UWSM to menedżer sesji, który uruchamia pulpit). Pliki te działają przed uruchomieniem pulpitu, więc błąd powłoki w jednym z nich może odesłać cię z powrotem do ekranu logowania. Podczas ich edycji miej otwarty działający terminal. Aby wyłączyć nadpisanie, przenieś je poza `env.d`. Zobacz [odzyskiwanie logowania](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), jeśli zmiana uniemożliwia zalogowanie się.

### Dodawanie własnych wpisów menu

Menu Omarchy (`Super + Space`) można rozszerzyć o własne wiersze, edytując `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Wpisy są identyfikowane za pomocą identyfikatora z kropkami, a identyfikator określa ich miejsce w drzewie, więc `personal` pokazuje się w menu głównym, a `personal.notes` pokazuje się wewnątrz niego:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Jeśli ponownie użyjesz istniejącego identyfikatora, nadpiszesz ten wiersz zamiast dodać nowy. Plik jest dostarczany ze wszystkimi dostępnymi polami udokumentowanymi w komentarzach.

### Uruchamianie skryptów przy zdarzeniach systemowych

Omarchy uruchamia hooki w kilku momentach, a ty możesz podpiąć do nich własne skrypty. Znajdują się one w `~/.config/omarchy/hooks/<event>.d/`, po jednym katalogu na zdarzenie, a każdy plik, który tam się znajduje i nie kończy się na `.sample`, jest uruchamiany za pomocą bash, jako twój użytkownik, gdy nastąpi dane zdarzenie:

| Event | When it runs |
| ----- | ------------ |
| `post-boot` | Zaraz po uruchomieniu pulpitu |
| `post-update` | Pod koniec `omarchy update`, po pakietach, migracjach i ponownych uruchomieniach usług, przed aktualizacją narzędzi mise |
| `pre-refresh-pacman` | Po tym, jak `omarchy refresh pacman` ponownie zsynchronizuje konfigurację pakietów, a przed aktualizacją pakietów; przełączenie kanału uruchamia go podczas tego samego etapu odświeżania |
| `theme-set` | Po zmianie motywu (nazwa motywu w `$1`) |
| `font-set` | Po zmianie czcionki (nazwa czcionki w `$1`) |
| `battery-low` | Gdy poziom baterii jest niski (wartość procentowa w `$1`) |

Każdy z tych katalogów zawiera już plik `.sample` pokazujący kształt hooka. Usuń `.sample` z nazwy, aby zaczął działać. Aby zainstalować skrypt, który napisałeś gdzie indziej, użyj `omarchy hook install post-boot ~/my-hook`, które kopiuje go do katalogu i nadaje mu uprawnienia do wykonywania.

Dwie uwagi dotyczące hooków pakietów:

- `pre-refresh-pacman` to miejsce, do którego należą niestandardowe repozytoria lub linie `IgnorePkg`, ponieważ działa przed transakcją pakietów.
- Hook używający `sudo` nie poprosi cię ponownie o hasło: `post-update` działa, gdy autoryzacja sudo z `omarchy update` jest jeszcze świeża, a `pre-refresh-pacman` działa zaraz po tym, jak `omarchy refresh pacman` samo użyło sudo.

### Hakowanie samego Omarchy

Słuchaj, to twój komputer. Możesz z nim robić, co tylko chcesz. Ale jeśli upierasz się przy zmianie wewnętrznych plików Omarchy, nie edytuj `/usr/share/omarchy`. Zamiast tego przełącz się na kanał dev w _Update > Channel > Dev_. Spowoduje to powiązanie Omarchy z kopią kodu źródłowego pobraną przez git w `~/omarchy`, którą możesz zmieniać do woli. Nikt tu nie będzie ci mówił, co masz robić!
