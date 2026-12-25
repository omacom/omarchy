# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik z kolorami, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, do której stosuje motyw. Dopóki twój motyw znajduje się w tym folderze, jest uwzględniany w menu wyboru motywu.

Są trzy sposoby, aby jeden utworzyć:

- **Z agentem.** Wybierz _Zrób coś fajnego > Motyw_ w panelu agentów, otwórz Theme Studio z programu uruchamiającego aplikacje albo uruchom `omarchy studio theme` i opisz wygląd, nastrój lub miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć tapetę bez okien, zmień samodzielnie dowolny kolor lub tapetę i naciśnij _Zastosuj motyw_, gdy ci się spodoba.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dostosuj go ku własnej uciesze.
- **Z Aether.** Dołączona aplikacja Aether pozwala ci utworzyć nowy motyw za pomocą przyjemnego GUI, w którym możesz bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Na co colors.toml stosuje motyw

Główny plik, który musisz dostosować, to `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

- Całej powłoki Omarchy (górny pasek, menu, powiadomienia, OSD i ekran blokady) oraz Hyprland
- Terminala (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome oraz innych przeglądarek Chromium
- Neovim, Helix, VSCode i Obsidian
- Aplikacji Qt, ikon aplikacji, metody wprowadzania oraz narzędzia do wyboru udostępniania ekranu
- Podświetlenia klawiatury
- Kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw w trybie jasnym, ustaw `mode = "light"` na górze swojego `colors.toml`. Wtedy zostanie on automatycznie połączony z trybem jasnym dla wszystkich aplikacji. (Umieszczenie pustego pliku o nazwie `light.mode` w katalogu głównym twojego motywu też działa.)

### Ekrany rozruchu i logowania

Ekran, który przy rozruchu prosi o hasło do dysku, oraz ekran logowania rysują logo Omarchy w kolorze `accent` twojego motywu na jego `background`, z polem hasła w jego `foreground` i `red` dla błędnego hasła. Nie trzeba dla nich dostarczać nic dodatkowego, a `unlock.png` ani `preview-unlock.png` motywu nie są używane. Na komputerach Mac z Apple Silicon ekran hasła do dysku zachowuje domyślny wygląd Omarchy, niezależnie od motywu.

### Stosowanie motywów do aplikacji, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz samodzielnie nauczyć Omarchy, jak stosować do niej motyw, za pomocą szablonu. Umieść plik w `~/.config/omarchy/themed/` nazwany tak jak konfiguracja, którą generuje, plus rozszerzenie `.tpl`, i zapisz konfigurację przy użyciu symboli zastępczych `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz reszty palety. Za każdym razem, gdy zmieniasz motywy, plik jest regenerowany przy użyciu kolorów tego motywu.

W tym folderze znajduje się w pełni opisany komentarzami plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz użyć, a także modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez `#` lub jako dziesiętnych wartości RGB. Twoje szablony mają pierwszeństwo przed własnymi szablonami Omarchy, więc możesz też użyć tego, aby zastąpić sposób, w jaki motyw jest stosowany do wbudowanej aplikacji.

### Udostępnianie swojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie będą mogli zainstalować go przy użyciu _Wygląd > Motyw > Zainstaluj_ w menu Omarchy (`Super + Space`) wraz z tym adresem URL.

Nazwij repo `omarchy-[themename]-theme`, a motyw po instalacji poprawnie pokaże się jako samo `[themename]` w menu wyboru motywu. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry lub znaku podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są zamieniane na małe za ciebie.
- Wszystko inne, jak spacja, cudzysłów lub znak spoza języka angielskiego, jest odrzucane podczas instalacji.

Zatem `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` wszystkie instalują się bez problemu.

Możesz sprawić, że twój motyw zostanie dodany do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmienić wygląd twojego pulpitu, a nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes` może zawierać, cokolwiek chcesz. To twój komputer i twój plik, a Omarchy stosuje wszystko z niego.
- **Motyw zainstalowany z czyjegoś repozytorium** przy użyciu `omarchy theme install` zachowuje wszystko, co dotyczy kolorów, i traci garść plików, które uruchamiałyby kod na twoim komputerze.

Co jest odrzucane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest odrzucany |
| --- | --- |
| Dowolny plik `.lua` | `hyprland.lua` motywu to Lua, którą twój kompozytor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala nazywa program, który uruchamia twój terminal |
| `vscode.json` | Nazywa rozszerzenie VSCode do zainstalowania |

Wszystko inne nadal działa dokładnie tak, jak napisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła i podglądy są wszystkie zachowywane. Tylko to, co zostało odrzucone, jest regenerowane z `colors.toml` na twoim komputerze. Zatem jeśli udostępniasz motyw, nie buduj go wokół tych plików.

Omarchy rozróżnia te dwa rodzaje na podstawie tego, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` zostawia po sobie, gdy klonuje.
