# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik z kolorami, `colors.toml`, który Omarchy przekształca w dopasowane konfiguracje dla każdej aplikacji, której wygląd zmienia. Dopóki twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Możesz utworzyć go na dwa sposoby:

- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dostosuj go do woli.
- **Za pomocą Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą przyjemnego GUI, w którym możesz bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Do jakich elementów colors.toml stosuje motyw

Głównym plikiem, który musisz dostosować, jest `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

- Całej powłoki Omarchy (górny pasek, menu, powiadomienia, OSD i ekran blokady) oraz Hyprland
- Terminala (Foot/Alacritty/Ghostty/Kitty) oraz btop
- Chrome i innych przeglądarek Chromium
- Neovim, Helix, VSCode i Obsidian
- Aplikacji Qt, ikon aplikacji, metody wprowadzania i selektora udostępniania ekranu
- Podświetlenia klawiatury
- Kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw w trybie jasnym, ustaw `mode = "light"` na górze pliku `colors.toml`. Wtedy zostanie on automatycznie połączony z trybem jasnym dla wszystkich aplikacji. (Zadziała też umieszczenie pustego pliku o nazwie `light.mode` w katalogu głównym motywu.)

### Ekrany rozruchu i logowania

Ekran, który podczas rozruchu prosi o hasło do dysku, oraz ekran logowania rysują logo Omarchy w kolorze `accent` twojego motywu na jego `background`, z polem hasła w kolorze `foreground` i kolorem `red` dla błędnego hasła. Nie musisz dostarczać dla nich nic dodatkowego, a pliki `unlock.png` ani `preview-unlock.png` motywu nie są używane. Na komputerach Mac z Apple Silicon ekran hasła do dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Nadawanie motywu aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz samodzielnie nauczyć Omarchy nadawania jej motywu za pomocą szablonu. Umieść w `~/.config/omarchy/themed/` plik o nazwie odpowiadającej konfiguracji, którą generuje, z dodanym rozszerzeniem `.tpl`, i zapisz konfigurację, używając jako symboli zastępczych `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz pozostałej części palety. Za każdym razem, gdy przełączysz motywy, plik zostanie wygenerowany ponownie z kolorami tego motywu.

W tym folderze znajduje się w pełni skomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Zawiera on listę wszystkich zmiennych, których możesz użyć, a także modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą otrzymywać kolory bez znaku `#` lub w postaci dziesiętnych wartości RGB. Twoje szablony mają pierwszeństwo przed szablonami Omarchy, więc możesz w ten sposób również nadpisać sposób nadawania motywu wbudowanej aplikacji.

### Udostępnianie swojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy inni będą mogli zainstalować go za pomocą opcji _Install > Style > Theme_ w menu Omarchy (`Super + Space`), podając ten URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po zainstalowaniu będzie poprawnie wyświetlał się w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry lub podkreślenia.
- Pozostała część może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery zostaną za ciebie zamienione na małe.
- Wszystko inne, na przykład spacja, cudzysłów lub znak spoza języka angielskiego, zostanie odrzucone podczas instalacji.

Zatem `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` wszystkie zainstalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmieniać wygląd twojego pulpitu, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes`, może zawierać, co tylko chcesz. To twój komputer i twój plik, a Omarchy zastosuje wszystko.
- **Motyw zainstalowany z czyjegoś repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co dotyczy kolorów, i traci garść plików, które uruchamiałyby kod na twoim komputerze.

Co jest pomijane w zainstalowanym motywie i dlaczego:

| Plik | Dlaczego jest pomijany |
| --- | --- |
| Dowolny plik `.lua` | Plik `hyprland.lua` motywu to kod Lua, który twój kompozytor uruchamia podczas logowania |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala wskazuje program, który terminal uruchamia |
| `vscode.json` | Wskazuje rozszerzenie VSCode do zainstalowania |

Wszystko inne nadal działa dokładnie tak, jak napisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła i podglądy są zachowywane. Tylko to, co zostało pominięte, jest regenerowane z `colors.toml` na twoim komputerze. Jeśli więc udostępniasz motyw, nie opieraj go na tych plikach.

Omarchy rozróżnia te dwa rodzaje na podstawie tego, czy motyw zawiera własne repozytorium git, czyli to, co zostawia po sobie `omarchy theme install`, gdy klonuje repozytorium.
