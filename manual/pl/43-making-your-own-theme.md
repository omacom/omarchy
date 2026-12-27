# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik kolorów, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, którą motywuje. Dopóki twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Istnieją trzy sposoby, aby taki utworzyć:

- **Z agentem.** Wybierz _Vibe Studios > Theme_ w panelu agentów, otwórz Theme Studio z menu uruchamiania aplikacji albo uruchom `omarchy studio theme` i opisz wygląd, nastrój albo miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć menu i panele, i jeszcze raz, aby zobaczyć tylko tapetę, zmień samodzielnie dowolny kolor lub tapetę i naciśnij _Apply theme_, gdy efekt ci się spodoba. Zaznacz _A full theme_, aby otrzymać motyw ze wszystkim, co motyw może zawierać: jasny i ciemny, rogi okien, odstępy i obramowania, animacje, półprzezroczyste terminale, menu, kursory i logo. _In this theme_ pokazuje, co motyw ma, i dodaje to, czego mu brakuje, więc prosty motyw może później urosnąć.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dostosuj go do woli.
- **Za pomocą Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą przyjemnego GUI, w którym możesz bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Co motywuje colors.toml

Głównym plikiem, który musisz dostosować, jest `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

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

Ekran, który prosi o hasło dysku podczas rozruchu, oraz ekran logowania rysują logo Omarchy w kolorze `accent` twojego motywu na jego `background`, z polem hasła w kolorze `foreground` i kolorem `red` dla błędnego hasła. Nie trzeba dla nich dostarczać nic dodatkowego, ale motyw może: plik `splash/unlock.png` zajmuje miejsce logo, a `splash/shutdown.png` ikonę ekranu zamykania. Narysuj je jako pixel art o rozmiarze do 320 na 200 pikseli i 16 kolorów. Większe zostaną zmniejszone do tego rozmiaru. Plik `unlock.png` lub `preview-unlock.png` obok `colors.toml` nie jest używany. Na komputerach Mac z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Dźwięk startowy

Motyw może przywitać cię dźwiękiem, gdy się zalogujesz. Dodaj plik `startup.mp3`, `startup.ogg` lub `startup.wav` o długości około dwóch sekund do katalogu głównego motywu; wszystko powyżej dwóch i pół sekundy zostanie ucięte. Dźwięki startowe są wyłączone, dopóki nie włączysz ich w _Appearance > Sounds > Startup_, gdzie odtwarzany jest też dźwięk bieżącego motywu, abyś mógł go usłyszeć. Aby usłyszeć go ponownie, uruchom `omarchy theme startup sound play`.

### Ikony, kursory, wygaszacz ekranu i czcionki

Motyw może wykraczać poza kolory i przynosić własne elementy każdego rodzaju. Pokazują się, gdy twój motyw jest włączony, a to, co ludzie sami wybrali, wraca wraz z następnym motywem:

- W `icons/` znajdują się ikony aplikacji, ułożone jak [zestaw ikon](39-themes.md).
- W `cursors/` znajdują się kursory myszy, ułożone jak zestaw kursorów.
- W `screensaver/` znajduje się zapętlony plik `screensaver.mp4` albo shader `screensaver.frag`, który ma rysować karta graficzna.
- W `fonts/` znajdują się czcionki dla paska, menu i powiadomień. `family`, nazwa czcionki, oraz `file`, jej plik w folderze, wybierają jedną: pod `[font]` w `shell.toml` dla motywu z `colors.toml` albo pod `[shell.font]` dla motywu z `theme.toml`, który zawiera cały motyw i zajmuje miejsce `colors.toml`. Terminal zachowuje czcionkę, którą ludzie wybrali.

### Motywowanie aplikacji, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz samodzielnie nauczyć Omarchy, jak ją motywować, za pomocą szablonu. Umieść plik w `~/.config/omarchy/themed/` o nazwie pochodzącej od konfiguracji, którą generuje, plus rozszerzenie `.tpl`, i zapisz konfigurację, używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz reszty palety jako symboli zastępczych. Za każdym razem, gdy przełączysz motyw, plik jest generowany ponownie z kolorami tego motywu.

W tym folderze znajduje się w pełni okomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz użyć, a także modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez `#` albo jako dziesiętne RGB. Twoje szablony mają pierwszeństwo przed własnymi szablonami Omarchy, więc możesz też w ten sposób nadpisać sposób motywowania wbudowanej aplikacji.

### Dystrybucja twojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie będą mogli zainstalować go za pomocą _Appearance > Theme > Install_ w menu Omarchy (`Super + Space`), podając ten URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po instalacji będzie poprawnie pokazywany w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry albo znaku podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są zamieniane na małe za ciebie.
- Wszystko inne, na przykład spacja, cudzysłów albo znak spoza angielskiego alfabetu, jest odrzucane podczas instalacji.

Więc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` wszystkie instalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Instalowanie czyjegoś motywu powinno zmieniać wygląd twojego pulpitu, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes`, może zawierać, co tylko chcesz. To twój komputer i twój plik, a Omarchy stosuje wszystko.
- **Motyw zainstalowany z repozytorium innej osoby** za pomocą `omarchy theme install` zachowuje wszystko, co dotyczy kolorów, i traci kilka plików, które uruchamiałyby kod na twoim komputerze.

Co jest usuwane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest usuwany |
| --- | --- |
| Dowolny plik `.lua` | Plik `hyprland.lua` motywu to Lua, którą twój kompozytor uruchamia podczas logowania |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala nazywa program, który terminal uruchamia |
| `vscode.json` | Nazywa rozszerzenie VSCode do zainstalowania |

Jeśli motyw nie ma `theme.toml`, wszystko inne nadal działa dokładnie tak, jak napisał autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła, podglądy oraz wszelkie ikony, kursory, wygaszacz ekranu i czcionki są zachowywane. Tylko to, co zostało usunięte, jest regenerowane z `colors.toml` na twoim komputerze. Jeśli więc dystrybuujesz motyw, nie buduj go wokół tych plików. Umieść ten sam wygląd w `theme.toml`, a będzie działał dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje na podstawie tego, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` zostawia po klonowaniu.

## Jeden plik dla całego motywu

Plik `theme.toml` może zawierać wszystko: kolory, stopień przezroczystości terminali, układ okien, odstępy, rogi, cienie i animacje, pasek, menu i panele, kursory myszy oraz logo w About. Wtedy obok niego znajdują się tylko obrazy, a starsze pliki są ignorowane. Może też zawierać jasną i ciemną wersję motywu:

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

Przełączaj się między nimi za pomocą `omarchy theme mode light` i `omarchy theme mode dark`. [Każde ustawienie jest wymienione tutaj](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
