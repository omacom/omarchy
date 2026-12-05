# Tworzenie własnego motywu

Możesz dodawać własne motywy do `~/.config/omarchy/themes`. Po prostu skopiuj jeden z istniejących jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dostosuj go do woli. Dopóki twój motyw znajduje się w tym folderze, będzie uwzględniony w menu wyboru motywu.

Głównym plikiem, który musisz dostosować, jest `colors.toml`. Definiuje on zestaw kolorów, który następnie służy do generowania konfiguracji dla terminala (Foot/Alacritty/Ghostty/Kitty), btop, Chrome i innych przeglądarek Chromium, Hyprland, Neovim, Helix, VSCode, Obsidian, aplikacji Qt, podświetlenia klawiatury, metody wprowadzania, wyboru udostępnianego ekranu, ikon aplikacji, kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr) oraz całej powłoki Omarchy (górny pasek, menu, powiadomienia, OSD i ekran blokady).

Możesz też użyć dołączonej aplikacji Aether, aby utworzyć nowy motyw za pomocą przyjemnego interfejsu GUI, który pozwala bawić się kolorami i wyszukiwać tła. Po prostu uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Co może zawierać zainstalowany motyw

Motyw, który napiszesz samodzielnie w `~/.config/omarchy/themes`, może zawierać, co tylko chcesz — to twój komputer i twój plik, a Omarchy zastosuje wszystko.

Motyw, który zainstalujesz z czyjegoś repozytorium za pomocą `omarchy theme install`, zachowuje wszystko, co jest kolorem, i traci te nieliczne pliki, które uruchamiałyby kod na twoim komputerze: dowolny plik `.lua`, konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) oraz `vscode.json`. Plik `hyprland.lua` motywu to Lua, którą twój kompozytor uruchamia przy logowaniu, konfiguracja terminala nazywa program, który terminal uruchamia, a `vscode.json` nazywa rozszerzenie VSCode do zainstalowania. Instalowanie czyjegoś motywu powinno zmieniać wygląd twojego pulpitu, a nigdy to, co się na nim uruchamia.

Wszystko inne nadal działa dokładnie tak, jak napisał to autor motywu — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła i podglądy są zachowywane. Tylko to, co zostało odrzucone, jest regenerowane z `colors.toml` na twoim komputerze.

Omarchy rozróżnia te dwa przypadki na podstawie tego, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` pozostawia po klonowaniu. Motyw, który napisałeś, pozostaje więc twój, a motyw pobrany z internetu pozostaje kolorami.

### Tryb jasny

Jeśli tworzysz motyw z trybem jasnym, ustaw `mode = "light"` na górze swojego `colors.toml`. Wtedy zostanie on automatycznie sparowany z trybem jasnym dla wszystkich aplikacji. (Stary sposób polegający na umieszczeniu pustego pliku o nazwie `light.mode` w katalogu głównym motywu nadal działa.)

### Ekrany rozruchu i logowania

Ekran, który prosi o hasło do dysku podczas rozruchu, oraz ekran logowania rysują logo Omarchy w kolorze `accent` twojego motywu na jego `background`, z polem hasła w kolorze `foreground` i `red` dla nieprawidłowego hasła. Nie trzeba dostarczać dla nich niczego dodatkowego: Omarchy nie używa już plików `unlock.png` ani `preview-unlock.png` motywu. Na komputerach Mac z Apple Silicon ekran hasła do dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Motywy dla aplikacji, których Omarchy nie obsługuje

Jeśli używasz aplikacji, której nie ma na tej liście, możesz samodzielnie nauczyć Omarchy, jak stosować do niej motyw, za pomocą szablonu. Umieść w `~/.config/omarchy/themed/` plik nazwany tak jak konfiguracja, którą generuje, plus rozszerzenie `.tpl`, i napisz konfigurację z symbolami zastępczymi `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz resztą palety. Za każdym razem, gdy przełączasz motywy, plik jest regenerowany z kolorami tego motywu.

W tym folderze znajduje się w pełni okomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować — wymienia on każdą zmienną, której możesz użyć, oraz modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez `#` lub jako dziesiętne RGB. Twoje szablony mają pierwszeństwo przed szablonami Omarchy, więc możesz też użyć tego do nadpisania sposobu stosowania motywu do wbudowanej aplikacji.

### Dystrybucja twojego motywu

Jeśli chcesz dystrybuować swój motyw, aby inni mogli go używać, musisz umieścić go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie będą mogli zainstalować go za pomocą _Install > Style > Theme_ w menu Omarchy, używając tego URL. Zaleca się przestrzeganie konwencji nazewnictwa `omarchy-[themename]-theme`, ponieważ po instalacji motyw będzie poprawnie wyświetlany w menu wyboru motywu jako `[themename]`.

Ta pozostała część `[themename]` staje się nazwą katalogu motywu, więc musi być czymś, co Omarchy może bezpiecznie przekazywać dalej: musi zaczynać się od litery, cyfry lub podkreślenia, a reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`. Wielkie litery są zamieniane na małe za ciebie, ale wszystko inne — spacja, cudzysłów, znak spoza języka angielskiego — jest odrzucane podczas instalacji, zamiast zostać zamienione w nazwę katalogu. Więc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` instalują się bez problemu.

Pamiętaj, że po zainstalowaniu z repozytorium wszelkie pliki `.lua`, konfiguracje terminala lub `vscode.json`, które zawiera, są odrzucane, więc nie buduj motywu wokół nich.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).
