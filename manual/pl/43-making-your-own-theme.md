# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik z kolorami, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, której nadaje motyw. Dopóki twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Są trzy sposoby, aby taki utworzyć:

- **Z agentem.** Wybierz _Vibe Studios > Motyw_ w panelu agentów, otwórz Theme Studio z programu uruchamiającego aplikacje albo uruchom `omarchy studio theme` i opisz wygląd, nastrój lub miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć menu i panele, i jeszcze raz, aby zobaczyć tylko tapetę, zmień samodzielnie dowolny kolor lub tapetę i naciśnij _Zastosuj motyw_, gdy ci się spodoba. Zaznacz _Pełny motyw_, aby otrzymać motyw ze wszystkim, co motyw może zawierać: jasnym i ciemnym wariantem, narożnikami okien, odstępami i obramowaniami, animacjami, przezroczystymi terminalami, menu, kursorami i logo. _W tym motywie_ pokazuje, co motyw zawiera, i dodaje to, czego mu brakuje, więc prosty motyw może później urosnąć.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dostosuj go do woli.
- **Z Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą przyjemnego GUI, w którym możesz bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Co obejmuje colors.toml

Główny plik, który musisz dostosować, to `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

- Całej powłoki Omarchy (górny pasek, menu, powiadomienia, OSD i ekran blokady) oraz Hyprland
- Terminala (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i innych przeglądarek Chromium
- Neovim, Helix, VSCode i Obsidian
- Aplikacji Qt, ikon aplikacji, metody wprowadzania i wyboru udostępniania ekranu
- Podświetlenia klawiatury
- Kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw z trybem jasnym, ustaw `mode = "light"` na górze pliku `colors.toml`. Wtedy zostanie on automatycznie połączony z trybem jasnym dla wszystkich aplikacji. (Umieszczenie pustego pliku o nazwie `light.mode` w katalogu głównym motywu też działa.)

### Ekrany rozruchu i logowania

Ekran, który prosi o hasło do dysku podczas rozruchu, oraz ekran logowania rysują logo Omarchy w kolorze `accent` twojego motywu na jego tle `background`, z polem hasła w kolorze `foreground` i kolorem `red` dla błędnego hasła. Nie trzeba dla nich dostarczać nic dodatkowego, ale motyw może: plik `splash/unlock.png` zajmuje miejsce logo, a `splash/shutdown.png` ikonę ekranu zamykania. Narysuj je jako pixel art o rozmiarze do 320 na 200 pikseli i 16 kolorów. Większe zostaną zmniejszone do tego rozmiaru. Plik `unlock.png` lub `preview-unlock.png` obok `colors.toml` nie jest używany. Na komputerach Mac z Apple Silicon ekran hasła do dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Dźwięk startowy

Motyw może powitać cię dźwiękiem, gdy się zalogujesz. Dodaj plik `startup.mp3`, `startup.ogg` lub `startup.wav` o długości około dwóch sekund do katalogu głównego motywu; wszystko po dwóch i pół sekundy zostanie ucięte. Dźwięki startowe są wyłączone, dopóki nie włączysz ich w _Wygląd > Dźwięki > Uruchamianie_, gdzie odtwarzany jest też dźwięk bieżącego motywu, abyś mógł go usłyszeć. Aby usłyszeć go ponownie, uruchom `omarchy theme startup sound play`.

### Ikony, kursory, wygaszacz ekranu i czcionki

Motyw może wykraczać poza kolory i przynosić własne elementy każdego rodzaju. Pokazują się one, gdy twój motyw jest włączony, a to, co ludzie sami wybrali, wraca wraz z następnym motywem:

- `icons/` zawiera ikony aplikacji, ułożone jak [zestaw ikon](39-themes.md).
- `cursors/` zawiera kursory myszy, ułożone jak zestaw kursorów.
- `screensaver/` zawiera zapętlony plik `screensaver.mp4` albo shader `screensaver.frag`, który ma rysować karta graficzna.
- `fonts/` zawiera czcionki dla paska, menu i powiadomień. `family`, nazwa czcionki, oraz `file`, jej plik w folderze, wybierają jedną: w sekcji `[font]` w `shell.toml` dla motywu z plikiem `colors.toml` albo w sekcji `[shell.font]` dla motywu z plikiem `theme.toml`, który zawiera cały motyw i zastępuje `colors.toml`. Terminal zachowuje czcionkę, którą wybrali ludzie.

### Nadawanie motywu aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz samodzielnie nauczyć Omarchy, jak nadawać jej motyw za pomocą szablonu. Umieść plik w `~/.config/omarchy/themed/` nazwany tak jak konfiguracja, którą generuje, plus rozszerzenie `.tpl`, i napisz konfigurację, używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz reszty palety jako symboli zastępczych. Za każdym razem, gdy przełączysz motywy, plik jest generowany ponownie z kolorami tego motywu.

W tym folderze znajduje się w pełni okomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz użyć, a także modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez znaku `#` lub jako dziesiętnych wartości RGB. Twoje szablony mają pierwszeństwo przed własnymi szablonami Omarchy, więc możesz też użyć tego, aby nadpisać sposób nadawania motywu wbudowanej aplikacji.

### Udostępnianie swojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie mogą zainstalować go za pomocą _Wygląd > Motyw > Instaluj_ w menu Omarchy (`Super + Space`) przy użyciu tego adresu URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po instalacji będzie poprawnie pokazywany w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry lub podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są zamieniane na małe za ciebie.
- Wszystko inne, takie jak spacja, cudzysłów lub znak spoza języka angielskiego, jest odrzucane podczas instalacji.

Więc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` wszystkie instalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmienić wygląd twojego pulpitu, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes`, może zawierać, co tylko chcesz. To twój komputer i twój plik, a Omarchy zastosuje to wszystko.
- **Motyw zainstalowany z czyjegoś repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co jest kolorem, i traci garść plików, które uruchamiałyby kod na twoim komputerze.

Co jest odrzucane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest odrzucany |
| --- | --- |
| Dowolny plik `.lua` | Plik `hyprland.lua` motywu to kod Lua, który twój kompozytor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala nazywa program, który twój terminal uruchamia |
| `vscode.json` | Nazywa rozszerzenie VSCode do zainstalowania |

O ile motyw nie ma pliku `theme.toml`, wszystko inne nadal działa dokładnie tak, jak napisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła, podglądy oraz wszelkie ikony, kursory, wygaszacz ekranu i czcionki są zachowywane. Tylko to, co zostało odrzucone, jest generowane ponownie z `colors.toml` na twoim komputerze. Jeśli więc udostępniasz motyw, nie buduj go wokół tych plików. Zamiast tego umieść ten sam wygląd w pliku `theme.toml`, a będzie działał dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje na podstawie tego, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` pozostawia po klonowaniu.

## Jeden plik dla całego motywu

Plik `theme.toml` może zawierać wszystko: kolory, stopień przezroczystości terminali, układ okien, odstępy, narożniki, cienie, animacje, paski tytułowe i ramki obrazów, pasek, menu i panele, kursory myszy oraz logo w sekcji Informacje. Wtedy obok niego znajdują się tylko obrazy, a starsze pliki są ignorowane. Może też zawierać jasną i ciemną wersję motywu:

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Przełączaj się między nimi za pomocą `omarchy theme mode light` i `omarchy theme mode dark`. [Wszystkie ustawienia są wymienione tutaj](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
