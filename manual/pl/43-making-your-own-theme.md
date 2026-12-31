# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik z kolorami, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, której nadaje motyw. Dopóki twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Są trzy sposoby, aby go stworzyć:

- **Z agentem.** Wybierz _Vibe Studios > Theme_ w panelu agentów, otwórz Theme Studio z launchera aplikacji albo uruchom `omarchy studio theme` i opisz wygląd, nastrój albo miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć menu i panele, a potem ponownie, aby zobaczyć tylko tapetę, zmień dowolny kolor lub tapetę samodzielnie i naciśnij _Apply theme_, gdy ci się spodoba. Zaznacz _A full theme_, aby otrzymać motyw ze wszystkim, co motyw może zawierać: jasny i ciemny, rogi okien, odstępy i obramowania, animacje, przezroczyste terminale, menu, kursory i logo. _In this theme_ pokazuje, co motyw ma, i dodaje to, czego mu brakuje, więc prosty motyw może później urosnąć.
- **Samodzielnie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dopracuj go według własnego gustu.
- **Za pomocą Aether.** Dołączona aplikacja Aether pozwala ci stworzyć nowy motyw za pomocą przyjemnego GUI, w którym możesz bawić się kolorami i szukać teł. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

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

Ekran, który pyta o hasło dysku podczas rozruchu, oraz ekran logowania rysują logo Omarchy w kolorze `accent` twojego motywu na jego tle `background`, z polem hasła w kolorze `foreground` i kolorem `red` dla błędnego hasła. Nie trzeba dla nich dostarczać niczego dodatkowego, ale motyw może: plik `splash/unlock.png` zajmuje miejsce logo, a `splash/shutdown.png` ikonę ekranu zamykania. Małe obrazy do 320 na 200 pikseli są traktowane jako pixel art i powiększane w całkowitych krokach; większe obrazy renderują się płynnie w pełnej rozdzielczości (do 1920 na 1200 dla odblokowania i 960 na 540 dla zamykania). Aby jeden z nich się poruszał, dodaj obok niego kolejne klatki jako `unlock-2.png`, `unlock-3.png` itd. (albo `shutdown-2.png`), do 16 o tym samym rozmiarze: obraz odblokowania odtwarza się, gdy dysk się odblokowuje, a obraz zamykania do momentu wyłączenia maszyny. Plik `unlock.png` albo `preview-unlock.png` obok `colors.toml` nie jest używany. Na komputerach Mac z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Dźwięk startowy

Motyw może powitać cię dźwiękiem, gdy się zalogujesz. Dodaj plik `startup.mp3`, `startup.ogg` albo `startup.wav` o długości około dwóch sekund do katalogu głównego motywu; wszystko po dwóch i pół sekundy jest odcinane. Dźwięki startowe są wyłączone, dopóki ich nie włączysz w _Wygląd > Dźwięki > Startowy_, które odtwarza też dźwięk bieżącego motywu, abyś mógł go usłyszeć. Aby usłyszeć go ponownie, uruchom `omarchy theme startup sound play`.

### Ikony, kursory, wygaszacz ekranu i czcionki

Motyw może wyjść poza kolory i dostarczyć własne elementy każdego rodzaju. Pokazują się one, gdy twój motyw jest włączony, a to, co ludzie wybrali sami, wraca wraz z następnym motywem:

- `icons/` przechowuje ikony aplikacji, ułożone jak [zestaw ikon](39-themes.md). Aby użyć zestawu, który Omarchy już ma, nazwij go zamiast tego w `theme.toml`: `name = "Cutout"` w sekcji `[icons]`. Gdy są oba, twoje ikony nakładają się na ten zestaw.
- `cursors/` przechowuje kursory myszy, ułożone jak zestaw kursorów.
- `screensaver/` przechowuje plik `screensaver.mp4`, który zapętla się, albo shader `screensaver.frag`, który ma narysować karta graficzna.
- `fonts/` przechowuje czcionki dla paska, menu i powiadomień. `family`, nazwa czcionki, oraz `file`, jej plik w folderze, wybierają jedną: w sekcji `[font]` w `shell.toml` dla motywu z plikiem `colors.toml`, albo w sekcji `[shell.font]` dla motywu z plikiem `theme.toml`, który zawiera cały motyw i zajmuje miejsce `colors.toml`. Terminal zachowuje czcionkę wybraną przez użytkowników, chyba że `theme.toml` ma `font` w sekcji `[terminal]`.

### Nadawanie motywu aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz samodzielnie nauczyć Omarchy, jak nadawać jej motyw za pomocą szablonu. Umieść plik w `~/.config/omarchy/themed/` nazwany tak jak konfiguracja, którą generuje, plus rozszerzenie `.tpl`, i napisz konfigurację, używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz reszty palety jako symboli zastępczych. Za każdym razem, gdy przełączasz motywy, plik jest regenerowany z kolorami tego motywu.

W tym folderze znajduje się w pełni opatrzony komentarzami plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Zawiera on listę wszystkich zmiennych, których możesz użyć, plus modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez znaku `#` albo jako dziesiętnych wartości RGB. Twoje szablony mają pierwszeństwo przed własnymi szablonami Omarchy, więc możesz też użyć tego, aby zmienić sposób nadawania motywu wbudowanej aplikacji.

### Udostępnianie swojego motywu

Aby udostępnić motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie mogą zainstalować go za pomocą _Wygląd > Motyw > Instaluj_ w menu Omarchy (`Super + Space`) przy użyciu tego adresu URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po instalacji będzie poprawnie wyświetlał się jako sam `[themename]` w menu wyboru motywu. Ten `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się literą, cyfrą albo znakiem podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są dla ciebie zamieniane na małe.
- Wszystko inne, jak spacja, cudzysłów albo znak spoza języka angielskiego, jest odrzucane w czasie instalacji.

Więc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` wszystkie instalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmieniać wygląd twojego pulpitu, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes` może zawierać, co tylko chcesz. To twoja maszyna i twój plik, a Omarchy stosuje wszystko.
- **Motyw zainstalowany z czyjegoś repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co jest kolorem, i traci garść plików, które uruchamiałyby kod na twojej maszynie.

Co jest usuwane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest usuwany |
| --- | --- |
| Dowolny plik `.lua` | Plik `hyprland.lua` motywu to Lua, którą twój kompozytor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala nazywa program, który twój terminal uruchamia |
| `vscode.json` | Nazywa rozszerzenie VSCode do zainstalowania |

Jeśli motyw nie ma pliku `theme.toml`, wszystko inne nadal działa dokładnie tak, jak napisał autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła, podglądy oraz wszelkie ikony, kursory, wygaszacz ekranu i czcionki są zachowywane. Tylko to, co zostało usunięte, jest regenerowane z `colors.toml` na twojej maszynie. Więc jeśli udostępniasz motyw, nie buduj go wokół tych plików. Umieść te same wyglądy zamiast tego w pliku `theme.toml`, a będą działać dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje po tym, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` zostawia po klonowaniu.

## Jeden plik dla całego motywu

Plik `theme.toml` może zawierać wszystko: kolory, stopień przezroczystości terminali, układ okien, odstępy, rogi, cienie, animacje, paski tytułowe i ramki obrazów, pasek, menu i panele, kursory myszy oraz logo w About. Może też uporządkować pasek, dock i ikony na pulpicie, a twoje wracają, gdy przełączysz się na inny motyw. Wtedy obok niego znajdują się tylko obrazy, a starsze pliki są ignorowane. Może zawierać też jasną i ciemną wersję motywu:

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
