# Pliki konfiguracyjne (Dotfiles)

Prawie wszystko w Omarchy jest ustawione w zwykłych plikach tekstowych, a zmiana Twojej konfiguracji oznacza edycję jednego z nich. W systemie Linux nazywa się je dotfiles, ponieważ znajdują się w ukrytych folderach, których nazwy zaczynają się od kropki. Musisz znać dwa miejsca:

- `~/.config` zawiera Twoje pliki, przeznaczone do Twoich zmian. Aktualizacje zostawiają je w spokoju, z wyjątkiem rzadkich sytuacji, gdy aktualizacja musi przywrócić konfigurację do oryginału, a wtedy Twoja wersja jest zachowywana obok niej jako plik `.bak.<timestamp>`.
- `/usr/share/omarchy` zawiera własne ustawienia domyślne Omarchy. Nie edytuj ich: należą do pakietu Omarchy, więc Twoje zmiany zostaną po prostu nadpisane przy następnej aktualizacji. Aby zmienić ustawienie domyślne, zamiast tego nadpisz jego wartość w `~/.config`.

Najłatwiej dostać się do nich przez menu Omarchy (`Super + Space`): _Setup > Keyboard > Keybindings_, _Setup > Input_ oraz _Setup > Config > [file]_ otwierają kluczowe konfiguracje w Twoim edytorze (Plain w nowych instalacjach, Neovim na maszynach zainstalowanych przed wersją 4.6; zmień to w _Setup > Defaults > Editor_). Gdy edytujesz plik w ten sposób, wszystko, co wymaga ponownego uruchomienia, zostanie za Ciebie uruchomione ponownie po zamknięciu edytora.

### Kluczowe pliki

| Plik                  | Przeznaczenie              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Główny plik konfiguracyjny Hyprland. Ładuje domyślne ustawienia Omarchy oraz Twoje pliki nadpisujące wymienione poniżej. [Dowiedz się więcej o konfiguracjach Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Twoje własne skróty klawiszowe i nadpisania ustawień domyślnych. |
| `~/.config/hypr/monitors.lua` | Ustawienia monitorów, których nie obejmuje panel monitorów, takie jak obrót, dodatkowe tryby lub pozostawienie monitora wyłączonego. |
| `~/.config/hypr/input.lua` | Steruje układem klawiatury, ustawieniami myszy i gładzika. |
| `~/.config/hypr/looknfeel.lua` | Steruje odstępami, ramkami, animacjami i resztą wyglądu. |
| `~/.config/hypr/autostart.lua` | Steruje dodatkowymi procesami uruchamianymi wraz z sesją. |
| `~/.config/omarchy/shell.json` | Steruje powłoką Omarchy: pozycją paska, układem i widżetami oraz czasami wygaszacza ekranu, blokady i bezczynności. |
| `~/.config/foot/foot.ini` | Steruje Twoim terminalem (foot jest domyślny). |
| `~/.XCompose` | Definiuje Twoje emoji szybkiego dostępu oraz autouzupełnianie imienia i nazwiska oraz adresu e-mail. Pamiętaj, aby po wprowadzeniu zmian uruchomić `omarchy restart xcompose`. |

Jeśli w końcu wprowadzisz wiele zmian, aby dostosować własną konfigurację, dobrym pomysłem jest utworzenie kopii zapasowej wszystkich tych dotfiles. [Stow świetnie się do tego nadaje](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Przywracanie ustawień domyślnych

Jeśli narobisz bałaganu w swojej konfiguracji, istnieją trzy poziomy cofania zmian, od łagodnego do drastycznego:

| Co | Jak | Co to robi |
| --- | --- | --- |
| Jedna konfiguracja | _Update > Config_ w menu Omarchy | Przywraca wybraną konfigurację do domyślnej konfiguracji Omarchy |
| Wszystkie konfiguracje | `omarchy reinstall configs` | Przywraca każdą konfigurację do ustawień domyślnych |
| Konfiguracje i pakiety | `omarchy reinstall` | Ponownie instaluje wszystkie domyślne pakiety Omarchy, przełącza Cię na kanał stable (edge na Apple Silicon), instaluje starsze wersje pakietów, które są zbyt nowe, i przywraca wszystkie pliki konfiguracyjne |

Wszystkie trzy nadpiszą Twoje własne zmiany w konfiguracjach, które przywracają, więc najpierw skopiuj wszystko, co chcesz zachować.

Jeśli problem wynika z aktualizacji, a nie z Twoich własnych edycji, zamiast tego [cofnij system do migawki](48-system-snapshots.md).

### Zmiana skrótu klawiszowego

Z poziomu `~/.config` możesz zmienić prawie każde ustawienie domyślne, na przykład domyślne skróty klawiszowe. Edytuj `~/.config/hypr/bindings.lua`, aby, powiedzmy, zastąpić [Obsidian](https://obsidian.md/) aplikacją [Joplin](https://joplinapp.org/) (zainstaluj ją poleceniem `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` usuwa istniejące przypisanie, zanim doda jego zamiennik. Przyjmuje te same argumenty co `o.bind`, w tym funkcje pomocnicze do uruchamiania i opcje przypisań. Użyj `o.bind`, aby dodać przypisanie, lub `hl.unbind`, aby usunąć je bez zastępowania.

### Uruchamianie własnych aplikacji wraz z sesją

Jeśli chcesz, aby coś uruchamiało się za każdym razem, gdy się logujesz, na przykład demon synchronizacji, aplikacja do czatu lub Twój własny skrypt, umieść to w `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Uruchamia to polecenie jako część sesji, więc zostanie ono prawidłowo wyczyszczone, gdy ponownie się wylogujesz.

### Dodawanie własnych eksportów powłoki, funkcji i aliasów

Omarchy jest dostarczane z mnóstwem ergonomicznych aliasów i przydatnych funkcji, ale bardzo często chcesz dodać własne. Dodawaj aliasy, funkcje i eksporty w `~/.bashrc`. Ten plik nie zostanie nadpisany podczas aktualizacji. Jeśli chcesz zmienić którekolwiek z domyślnych ustawień Omarchy, możesz to również bezpiecznie zrobić tutaj.

### Ustawianie zmiennych środowiskowych dla pulpitu

Zmienne, które powinien widzieć cały pulpit, w tym aplikacje graficzne, należą do plików w `~/.config/uwsm/env.d/`. Pomocnik sesji Omarchy odczytuje te pliki Bash przed uruchomieniem Hyprland. Podczas ich edycji miej otwarty działający terminal. Aby wyłączyć nadpisanie, przenieś je poza `env.d`. Zobacz [odzyskiwanie logowania](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), jeśli zmiana uniemożliwia logowanie.

### Dodawanie własnych pozycji menu

Menu Omarchy (`Super + Space`) można rozszerzyć o własne wiersze, edytując `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Pozycje są identyfikowane za pomocą identyfikatora z kropkami, a to właśnie identyfikator umieszcza je w drzewie, więc `personal` pojawia się w menu głównym, a `personal.notes` pojawia się wewnątrz niego:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Użyj ponownie istniejącego identyfikatora, a nadpiszesz ten wiersz, zamiast dodawać nowy. Plik jest dostarczany ze wszystkimi dostępnymi polami udokumentowanymi w formie komentarzy.

### Uruchamianie skryptów przy zdarzeniach systemowych

Omarchy uruchamia hooki w kilku momentach, a Ty możesz podpiąć do nich własne skrypty. Znajdują się one w `~/.config/omarchy/hooks/<event>.d/`, po jednym katalogu na zdarzenie, a każdy plik, który nie kończy się na `.sample`, jest uruchamiany za pomocą bash, jako Twój użytkownik, gdy wystąpi dane zdarzenie:

| Zdarzenie | Kiedy jest uruchamiane |
| ----- | ------------ |
| `post-boot` | Zaraz po uruchomieniu pulpitu |
| `post-update` | Pod koniec `omarchy update`, po pakietach, migracjach i ponownym uruchomieniu usług, zanim zostaną zaktualizowane narzędzia mise |
| `pre-refresh-pacman` | Po tym, jak `omarchy refresh pacman` ponownie zsynchronizuje konfigurację pakietów, a zanim zaktualizuje pakiety; przełączenie kanału uruchamia je podczas tego samego kroku odświeżania |
| `theme-set` | Po zmianie motywu (nazwa motywu w `$1`) |
| `font-set` | Po zmianie czcionki (nazwa czcionki w `$1`) |
| `battery-low` | Gdy poziom baterii jest niski (wartość procentowa w `$1`) |

Każdy z tych katalogów zawiera już plik `.sample` pokazujący kształt hooka. Usuń `.sample` z nazwy, aby zacząć z niego korzystać. Aby zainstalować skrypt napisany gdzie indziej, użyj `omarchy hook install post-boot ~/my-hook`, co skopiuje go i uczyni wykonywalnym.

Dwie uwagi dotyczące hooków pakietów:

- `pre-refresh-pacman` to miejsce, do którego należą niestandardowe repozytoria lub linie `IgnorePkg`, ponieważ jest uruchamiane przed transakcją pakietów.
- Hook używający `sudo` nie poprosi Cię ponownie o hasło: `post-update` uruchamia się, gdy autoryzacja sudo z `omarchy update` jest jeszcze świeża, a `pre-refresh-pacman` uruchamia się zaraz po tym, jak `omarchy refresh pacman` samo użyło sudo.

### Majstrowanie przy samym Omarchy

Słuchaj, to jest Twój komputer. Możesz z nim robić, co tylko chcesz. Ale jeśli upierasz się, żeby zmieniać wewnętrzne pliki Omarchy, nie edytuj `/usr/share/omarchy`. Zamiast tego przełącz się na kanał dev przez _Update > Channel > Dev_. To łączy Omarchy z kopią kodu źródłowego z git w `~/omarchy`, którą możesz zmieniać do woli. Nikt tutaj nie będzie Ci mówić, co masz robić!
