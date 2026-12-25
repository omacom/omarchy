# Pliki konfiguracyjne (Dotfiles)

Prawie wszystko w Omarchy jest ustawione w zwykłych plikach tekstowych, a zmiana konfiguracji oznacza edycję jednego z nich. W Linuksie nazywa się je dotfiles, bo znajdują się w ukrytych folderach, których nazwy zaczynają się od kropki. Warto znać dwa miejsca:

- `~/.config` przechowuje twoje pliki, przeznaczone do twoich zmian. Aktualizacje zostawiają je w spokoju, poza rzadkimi przypadkami, gdy aktualizacja musi przywrócić konfigurację do pierwotnej wersji — wtedy twoja wersja jest zachowywana obok niej jako plik `.bak.<timestamp>`.
- `/usr/share/omarchy` przechowuje domyślne ustawienia samego Omarchy. Nie edytuj tych plików: należą do pakietu Omarchy, więc twoje zmiany zostaną po prostu nadpisane przy następnej aktualizacji. Aby zmienić wartość domyślną, nadpisz ją zamiast tego w `~/.config`.

Najłatwiej dostać się do nich przez menu Omarchy (`Super + Space`): _Ustawienia > Klawiatura > Skróty klawiszowe_, _Ustawienia > Sprzęt > Urządzenia wejściowe_ oraz _Ustawienia > Konfiguracja > [plik]_ otwierają najważniejsze pliki konfiguracyjne w twoim edytorze (Plain w nowych instalacjach, Neovim na maszynach zainstalowanych przed wersją 4.6; możesz to zmienić w _Ustawienia > Ustawienia domyślne > Edytor_). Gdy edytujesz plik w ten sposób, wszystko, co wymaga ponownego uruchomienia, zostanie za ciebie uruchomione ponownie po zamknięciu edytora.

### Najważniejsze pliki

| Plik | Zastosowanie |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | Główna konfiguracja Hyprland. Wczytuje domyślne ustawienia Omarchy oraz twoje pliki nadpisujące wymienione poniżej. [Dowiedz się więcej o konfiguracjach Hyprland](https://wiki.hypr.land/Configuring/). |
| `~/.config/hypr/bindings.lua` | Twoje własne skróty klawiszowe i nadpisania ustawień domyślnych. |
| `~/.config/hypr/monitors.lua` | Ustawienia monitorów, których nie obejmuje panel monitorów, takie jak obrót, dodatkowe tryby lub pozostawianie monitora wyłączonego. |
| `~/.config/hypr/input.lua` | Steruje układem klawiatury oraz ustawieniami myszy i touchpada. |
| `~/.config/hypr/looknfeel.lua` | Steruje odstępami, obramowaniami, animacjami i resztą wyglądu. |
| `~/.config/hypr/autostart.lua` | Steruje dodatkowymi procesami uruchamianymi wraz z sesją. |
| `~/.config/omarchy/shell.json` | Steruje powłoką Omarchy: położeniem paska, układem i widżetami, a także czasami wygaszacza ekranu, blokady i bezczynności. |
| `~/.config/foot/foot.ini` | Steruje twoim terminalem (domyślnie jest to foot). |
| `~/.XCompose` | Definiuje twoje emoji szybkiego dostępu oraz autouzupełnianie imienia i adresu e-mail. Po wprowadzeniu zmian koniecznie uruchom `omarchy restart xcompose`. |

Jeśli w końcu wprowadzisz wiele zmian, aby dostosować własną konfigurację, dobrym pomysłem jest utworzenie kopii zapasowej wszystkich tych dotfiles. [Stow świetnie się do tego nadaje](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Przywracanie ustawień domyślnych

Jeśli narobisz bałaganu w konfiguracji, dostępne są trzy poziomy cofania zmian, od najłagodniejszego do najbardziej drastycznego:

| Co | Jak | Co to robi |
| --- | --- | --- |
| Jedna konfiguracja | _Aktualizacja > Konfiguracja_ w menu Omarchy | Przywraca wybraną konfigurację do wartości domyślnej Omarchy |
| Wszystkie konfiguracje | `omarchy reinstall configs` | Przywraca każdą konfigurację do wartości domyślnej |
| Konfiguracje i pakiety | `omarchy reinstall` | Ponownie instaluje wszystkie domyślne pakiety Omarchy, przełącza cię na kanał stable (edge na Apple Silicon), obniża wersję wszystkich pakietów, które są zbyt nowe, i przywraca wszystkie pliki konfiguracyjne |

Wszystkie trzy opcje nadpisują twoje własne zmiany w resetowanych konfiguracjach, więc najpierw skopiuj wszystko, co chcesz zachować.

Jeśli problem wynikał z aktualizacji, a nie z twoich własnych edycji, zamiast tego [cofnij system do migawki](48-system-snapshots.md).

### Zmiana skrótu klawiszowego

Z poziomu `~/.config` możesz zmienić niemal każde ustawienie domyślne, na przykład domyślne skróty klawiszowe. Wyedytuj `~/.config/hypr/bindings.lua`, aby, powiedzmy, zastąpić [Obsidian](https://obsidian.md/) aplikacją [Joplin](https://joplinapp.org/) (zainstaluj ją poleceniem `omarchy pkg add joplin-bin`):

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` usuwa istniejące przypisanie, zanim doda jego zamiennik. Przyjmuje te same argumenty co `o.bind`, w tym funkcje pomocnicze do uruchamiania i opcje przypisań. Użyj `o.bind`, aby dodać przypisanie, albo `hl.unbind`, aby usunąć je bez zastępowania.

### Uruchamianie własnych aplikacji wraz z sesją

Jeśli chcesz, aby coś uruchamiało się przy każdym logowaniu, na przykład demon synchronizacji, aplikacja do czatu lub twój własny skrypt, umieść to w `~/.config/hypr/autostart.lua`:

```lua
o.launch_on_start("my-service")
```

Spowoduje to uruchomienie polecenia jako części sesji, dzięki czemu zostanie ono prawidłowo posprzątane, gdy wylogujesz się ponownie.

### Dodawanie własnych eksportów powłoki, funkcji i aliasów

Omarchy jest dostarczane z mnóstwem ergonomicznych aliasów i przydatnych funkcji, ale bardzo często chcesz dodać własne. Aliasy, funkcje i eksporty dodawaj w `~/.bashrc`. Ten plik nie zostanie nadpisany podczas aktualizacji. Jeśli chcesz zmienić którekolwiek z domyślnych ustawień Omarchy, możesz też bezpiecznie zrobić to tutaj.

### Ustawianie zmiennych środowiskowych dla pulpitu

Zmienne, które powinien widzieć cały pulpit, w tym aplikacje graficzne, należą do plików w `~/.config/uwsm/env.d/`. Pomocnik sesji Omarchy odczytuje te pliki Bash przed uruchomieniem Hyprland. Podczas ich edycji trzymaj otwarty działający terminal. Aby wyłączyć nadpisanie, przenieś je poza `env.d`. Zobacz [odzyskiwanie logowania](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen), jeśli zmiana uniemożliwia zalogowanie.

### Dodawanie własnych pozycji menu

Menu Omarchy (`Super + Space`) można rozszerzyć o własne wiersze, edytując `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Pozycje są identyfikowane za pomocą identyfikatora z kropkami, a to właśnie identyfikator umieszcza je w drzewie, więc `personal` pojawia się w menu głównym, a `personal.notes` pojawia się wewnątrz niego:

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Użyj ponownie istniejącego identyfikatora, a nadpiszesz ten wiersz zamiast dodawać nowy. Plik jest dostarczany ze wszystkimi dostępnymi polami udokumentowanymi w komentarzach.

### Uruchamianie skryptów przy zdarzeniach systemowych

Omarchy wywołuje hooki w kilku momentach, a ty możesz podpiąć do nich własne skrypty. Znajdują się one w `~/.config/omarchy/hooks/<event>.d/`, po jednym katalogu na każde zdarzenie, a każdy plik, którego nazwa nie kończy się na `.sample`, jest uruchamiany za pomocą bash, jako twój użytkownik, gdy wystąpi dane zdarzenie:

| Zdarzenie | Kiedy jest uruchamiane |
| ----- | ------------ |
| `post-boot` | Zaraz po uruchomieniu pulpitu |
| `post-update` | Pod koniec `omarchy update`, po pakietach, migracjach i ponownych uruchomieniach usług, zanim zostaną zaktualizowane narzędzia mise |
| `pre-refresh-pacman` | Po tym, jak `omarchy refresh pacman` ponownie zsynchronizuje konfigurację pakietów, a zanim zaktualizuje pakiety; zmiana kanału uruchamia go podczas tego samego kroku odświeżania |
| `theme-set` | Po zmianie motywu (nazwa motywu w `$1`) |
| `font-set` | Po zmianie czcionki (nazwa czcionki w `$1`) |
| `battery-low` | Gdy poziom baterii jest niski (wartość procentowa w `$1`) |

Każdy z tych katalogów zawiera już plik `.sample` pokazujący kształt hooka. Usuń `.sample` z nazwy, aby zacząć go używać. Aby zainstalować skrypt napisany gdzie indziej, użyj `omarchy hook install post-boot ~/my-hook`, co skopiuje go na miejsce i nada mu uprawnienia do wykonywania.

Dwie uwagi dotyczące hooków pakietów:

- `pre-refresh-pacman` to miejsce, do którego należą niestandardowe repozytoria lub linie `IgnorePkg`, ponieważ jest uruchamiany przed transakcją pakietów.
- Hook używający `sudo` nie poprosi cię ponownie o hasło: `post-update` jest uruchamiany, gdy autoryzacja sudo dla `omarchy update` jest jeszcze świeża, a `pre-refresh-pacman` jest uruchamiany zaraz po tym, jak `omarchy refresh pacman` samo użyło sudo.

### Majstrowanie przy samym Omarchy

Słuchaj, to twój komputer. Możesz z nim robić, co tylko chcesz. Ale jeśli upierasz się przy zmienianiu wewnętrznych plików Omarchy, nie edytuj `/usr/share/omarchy`. Zamiast tego przełącz się na kanał dev przez _Aktualizacja > Kanał > Dev_. Spowoduje to powiązanie Omarchy z kopią roboczą git kodu źródłowego w `~/omarchy`, którą możesz zmieniać do woli. Nikt tu nie będzie ci mówić, co masz robić!
