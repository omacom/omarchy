# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik z kolorami, `colors.toml`, który Omarchy zamienia w dopasowane konfiguracje dla każdej aplikacji, której wygląd zmienia. Dopóki Twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Możesz go zrobić na trzy sposoby:

- **Z agentem.** Wybierz _Stwórz coś fajnego > Motyw_ w panelu agentów, otwórz Theme Studio z programu uruchamiającego aplikacje albo uruchom `omarchy studio theme` i opisz wygląd, nastrój lub miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy Twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć tapetę bez okien, zmień samodzielnie dowolny kolor lub tapetę i naciśnij _Zastosuj motyw_, gdy Ci się spodoba.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dostosuj go do woli.
- **Z Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą przyjemnego GUI, w którym możesz bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Co motywuje colors.toml

Główny plik, który musisz dostosować, to `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

- Całej powłoki Omarchy (górnego paska, menu, powiadomień, OSD i ekranu blokady) oraz Hyprland
- Terminala (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i innych przeglądarek Chromium
- Neovim, Helix, VSCode i Obsidian
- Aplikacji Qt, ikon aplikacji, metody wprowadzania i wyboru udostępniania ekranu
- Podświetlenia klawiatury
- Kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw w trybie jasnym, ustaw `mode = "light"` na górze pliku `colors.toml`. Wtedy zostanie on automatycznie połączony z trybem jasnym dla wszystkich aplikacji. (Umieszczenie pustego pliku o nazwie `light.mode` w katalogu głównym motywu też działa.)

### Ekrany rozruchu i logowania

Ekran, który prosi o hasło dysku podczas rozruchu, oraz ekran logowania rysują logo Omarchy w kolorze `accent` Twojego motywu na jego `background`, z polem hasła w kolorze `foreground` i kolorem `red` dla błędnego hasła. Nie musisz dostarczać dla nich nic dodatkowego, a pliki `unlock.png` ani `preview-unlock.png` motywu nie są używane. Na komputerach Mac z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Motywowanie aplikacji, których Omarchy nie obsługuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz samodzielnie nauczyć Omarchy, jak zmieniać jej wygląd za pomocą szablonu. Umieść w `~/.config/omarchy/themed/` plik nazwany tak jak konfiguracja, którą generuje, z dodanym rozszerzeniem `.tpl`, i zapisz konfigurację z symbolami zastępczymi `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz resztą palety. Za każdym razem, gdy przełączysz motywy, plik zostanie wygenerowany ponownie z kolorami tego motywu.

W tym folderze znajduje się w pełni okomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Zawiera on listę wszystkich zmiennych, których możesz użyć, a także modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą kolorów bez znaku `#` albo w postaci dziesiętnych wartości RGB. Twoje szablony mają pierwszeństwo przed szablonami Omarchy, więc możesz też użyć tego, aby zmienić sposób motywowania wbudowanej aplikacji.

### Udostępnianie motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy inni będą mogli zainstalować go za pomocą _Instalacja > Styl > Motyw_ w menu Omarchy (`Super + Space`), podając ten URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po instalacji będzie poprawnie wyświetlany w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry lub znaku podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są dla Ciebie zamieniane na małe.
- Wszystko inne, na przykład spacja, cudzysłów lub znak nieangielski, jest odrzucane podczas instalacji.

Tak więc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` instalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmieniać wygląd pulpitu, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który napiszesz samodzielnie** w `~/.config/omarchy/themes`, może zawierać, co tylko chcesz. To Twój komputer i Twój plik, a Omarchy zastosuje to wszystko.
- **Motyw zainstalowany z czyjegoś repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co dotyczy kolorów, i traci garść plików, które uruchamiałyby kod na Twoim komputerze.

Co jest usuwane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest usuwany |
| --- | --- |
| Dowolny plik `.lua` | `hyprland.lua` motywu to Lua, którą Twój kompozytor uruchamia podczas logowania |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala nazywa program, który terminal uruchamia |
| `vscode.json` | Nazywa rozszerzenie VSCode do zainstalowania |

Wszystko inne nadal działa dokładnie tak, jak napisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła i podglądy są zachowywane. Tylko to, co zostało usunięte, jest generowane ponownie na Twoim komputerze z `colors.toml`. Jeśli więc udostępniasz motyw, nie opieraj go na tych plikach.

Omarchy rozróżnia te dwa rodzaje po tym, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` pozostawia po klonowaniu.
