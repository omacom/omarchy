# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik z kolorami, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, której nadaje motyw. Dopóki twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Istnieją trzy sposoby, aby go utworzyć:

- **Z agentem.** Wybierz _Vibe Studios > Theme_ w panelu agentów, otwórz Theme Studio z launchera aplikacji albo uruchom `omarchy studio theme` i opisz wygląd, nastrój albo miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć tapetę bez okien, zmień samodzielnie dowolny kolor lub tapetę i naciśnij _Apply theme_, gdy ci się spodoba.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dopracuj go według własnych upodobań.
- **Za pomocą Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą przyjemnego GUI, w którym możesz bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Co obejmuje colors.toml

Głównym plikiem, który musisz dostosować, jest `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

- Całej powłoki Omarchy (górny pasek, menu, powiadomienia, OSD i ekran blokady) oraz Hyprland
- Terminala (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i innych przeglądarek Chromium
- Neovim, Helix, VSCode i Obsidian
- Aplikacji Qt, ikon aplikacji, metody wprowadzania i wyboru ekranu do udostępniania
- Podświetlenia klawiatury
- Kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw w trybie jasnym, ustaw `mode = "light"` na górze swojego pliku `colors.toml`. Wtedy zostanie on automatycznie połączony z trybem jasnym dla wszystkich aplikacji. (Umieszczenie pustego pliku o nazwie `light.mode` w katalogu głównym motywu też działa.)

### Ekrany rozruchu i logowania

Ekran, który prosi o hasło dysku podczas rozruchu, oraz ekran logowania rysują logo Omarchy w kolorze `accent` twojego motywu na jego `background`, z polem hasła w kolorze `foreground` i `red` w przypadku błędnego hasła. Nie musisz niczego dodatkowego do nich dołączać, a pliki `unlock.png` ani `preview-unlock.png` motywu nie są używane. Na komputerach Mac z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Nadawanie motywu aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz samodzielnie nauczyć Omarchy, jak nadawać jej motyw, za pomocą szablonu. Umieść plik w `~/.config/omarchy/themed/` o nazwie odpowiadającej generowanej przez niego konfiguracji plus rozszerzenie `.tpl` i napisz konfigurację, używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz reszty palety jako symboli zastępczych. Za każdym razem, gdy zmieniasz motyw, plik jest generowany ponownie z kolorami tego motywu.

W tym folderze jest w pełni okomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz użyć, plus modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez `#` albo jako dziesiętnych wartości RGB. Twoje szablony mają pierwszeństwo przed szablonami Omarchy, więc możesz też w ten sposób nadpisać sposób nadawania motywu wbudowanej aplikacji.

### Udostępnianie swojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie będą mogli go zainstalować za pomocą _Appearance > Theme > Install_ w menu Omarchy (`Super + Space`), podając ten URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po instalacji będzie poprawnie wyświetlany w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry albo znaku podkreślenia.
- Pozostała część może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są zamieniane na małe za ciebie.
- Wszystko inne, na przykład spacja, cudzysłów albo znak spoza języka angielskiego, jest odrzucane w czasie instalacji.

Więc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` wszystkie instalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmieniać wygląd twojego pulpitu, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes`, może zawierać, co tylko chcesz. To twój komputer i twój plik, a Omarchy zastosuje to wszystko.
- **Motyw zainstalowany z czyjegoś repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co jest kolorem, a traci garść plików, które uruchamiałyby kod na twoim komputerze.

Co jest usuwane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest usuwany |
| --- | --- |
| Dowolny plik `.lua` | Plik `hyprland.lua` motywu to Lua, którą twój compositor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala wskazuje program, który twój terminal uruchamia |
| `vscode.json` | Wskazuje rozszerzenie VSCode do zainstalowania |

Wszystko inne dalej działa dokładnie tak, jak napisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła i podglądy są zachowywane. Tylko to, co zostało usunięte, jest generowane ponownie z `colors.toml` na twoim komputerze. Więc jeśli udostępniasz motyw, nie opieraj go na tych plikach.

Omarchy rozróżnia te dwa rodzaje na podstawie tego, czy motyw ma wewnątrz własne repozytorium git, a właśnie to zostawia po sobie `omarchy theme install`, gdy klonuje repozytorium.
