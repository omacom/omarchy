# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik kolorów, `colors.toml`, który Omarchy zamienia w dopasowane konfiguracje dla każdej aplikacji, której nadaje motyw. Dopóki twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Istnieją trzy sposoby, aby go stworzyć:

- **Z agentem.** Wybierz _Vibe Studios > Theme_ w panelu agentów, otwórz Theme Studio z launchera aplikacji albo uruchom `omarchy studio theme` i opisz wygląd, nastrój lub miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć menu i panele, a potem jeszcze raz, aby zobaczyć tylko tapetę, zmień samodzielnie dowolny kolor lub tapetę i naciśnij _Apply theme_, gdy ci się spodoba. Zaznacz _A full theme_, aby otrzymać motyw ze wszystkim, co motyw może zawierać: jasnym i ciemnym, rogami okien, odstępami i obramowaniami, animacjami, przezroczystymi terminalami, menu, kursorami i logo. _In this theme_ pokazuje, co motyw ma, i dodaje to, czego mu brakuje, więc prosty motyw może później urosnąć.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dostosuj go do woli.
- **Z Aether.** Dołączona aplikacja Aether pozwala ci utworzyć nowy motyw za pomocą przyjemnego GUI, aby bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Co obejmuje `colors.toml`

Główny plik, który musisz dostosować, to `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

- Całego shella Omarchy (górnego paska, menu, powiadomień, OSD i ekranu blokady) oraz Hyprland
- Terminala (Foot/Alacritty/Ghostty/Kitty) oraz btop
- Chrome i innych przeglądarek Chromium
- Neovim, Helix, VSCode i Obsidian
- Aplikacji Qt, ikon aplikacji, metody wprowadzania i selektora udostępniania ekranu
- Podświetlenia klawiatury
- Kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw w trybie jasnym, ustaw `mode = "light"` na górze swojego `colors.toml`. Wtedy zostanie on automatycznie sparowany z trybem jasnym dla wszystkich aplikacji. (Działa też upuszczenie pustego pliku o nazwie `light.mode` w katalogu głównym twojego motywu.)

### Ekrany rozruchu i logowania

Ekran, który prosi o hasło dysku przy rozruchu, oraz ekran logowania rysują logo Omarchy w kolorze `accent` twojego motywu na jego `background`, z polem hasła w jego `foreground` i `red` dla błędnego hasła. Nie trzeba dla nich dostarczać nic dodatkowego, ale motyw może: plik `splash/unlock.png` zajmuje miejsce logo, a `splash/shutdown.png` ikony ekranu wyłączania. Małe obrazy do 320 na 200 pikseli są traktowane jako pixel art i powiększane w całkowitych krokach; większe obrazy renderują się płynnie w pełnej rozdzielczości (do 1920 na 1200 dla odblokowania i 960 na 540 dla wyłączania). Aby sprawić, by jeden się poruszał, dodaj jego kolejne klatki obok niego jako `unlock-2.png`, `unlock-3.png` itd. (albo `shutdown-2.png`), do 16 o tym samym rozmiarze: obraz odblokowania odtwarza się, podczas gdy dysk się odblokowuje, a obraz wyłączania do momentu wyłączenia maszyny. Plik `unlock.png` albo `preview-unlock.png` obok `colors.toml` nie jest używany. Na Macach z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Dźwięk startowy

Motyw może powitać cię dźwiękiem, gdy się logujesz. Dodaj `startup.mp3`, `startup.ogg` albo `startup.wav` o długości około dwóch sekund do katalogu głównego swojego motywu; wszystko po dwóch i pół sekundy jest ucinane. Dźwięki startowe są wyłączone, dopóki ich nie włączysz w _Appearance > Sounds > Startup_, gdzie odtwarza się też dźwięk bieżącego motywu, abyś mógł go usłyszeć. Aby usłyszeć go ponownie, uruchom `omarchy theme startup sound play`.

### Ikony, kursory, wygaszacz ekranu i czcionki

Motyw może wykraczać poza kolory i przynosić własne każde z nich. Pokazują się, gdy twój motyw jest włączony, a to, co ludzie wybrali sami, wraca wraz z następnym:

- `icons/` przechowuje ikony aplikacji, ułożone jak [zestaw ikon](39-themes.md). Aby użyć zestawu, który Omarchy już ma, nazwij go zamiast tego w `theme.toml`: `name = "Cutout"` pod `[icons]`.
- `cursors/` przechowuje kursory myszy, ułożone jak zestaw kursorów.
- `screensaver/` przechowuje `screensaver.mp4`, który się zapętla, albo shader `screensaver.frag`, który ma rysować karta graficzna.
- `fonts/` przechowuje czcionki dla paska, menu i powiadomień. `family`, nazwa czcionki, oraz `file`, jej plik w folderze, wybierają jedną: pod `[font]` w `shell.toml` dla motywu z `colors.toml`, albo pod `[shell.font]` dla motywu z `theme.toml`, który przechowuje cały motyw i zajmuje miejsce `colors.toml`. Terminal zachowuje czcionkę, którą ludzie wybrali, chyba że `theme.toml` ma `font` pod `[terminal]`.

### Nadawanie motywu aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz sam nauczyć Omarchy, jak nadawać jej motyw za pomocą szablonu. Upuść plik w `~/.config/omarchy/themed/` nazwany od konfiguracji, którą generuje, plus rozszerzenie `.tpl`, i napisz konfigurację z `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz resztą palety jako placeholderami. Za każdym razem, gdy przełączasz motywy, plik jest regenerowany kolorami tego motywu.

W tym folderze znajduje się w pełni okomentowany `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz użyć, plus modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez `#` albo jako dziesiętne RGB. Twoje szablony mają pierwszeństwo przed własnymi Omarchy, więc możesz też użyć tego, aby nadpisać sposób, w jaki wbudowana aplikacja otrzymuje motyw.

### Dystrybucja twojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie mogą go zainstalować za pomocą _Appearance > Theme > Install_ w menu Omarchy (`Super + Space`) przy użyciu tego URL.

Nazwij repo `omarchy-[themename]-theme`, a motyw po instalacji pokazuje się poprawnie jako samo `[themename]` w menu wyboru motywu. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się literą, cyfrą albo podkreśleniem.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są dla ciebie zamieniane na małe.
- Wszystko inne, jak spacja, cudzysłów albo znak spoza języka angielskiego, jest odrzucane w czasie instalacji.

Więc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` wszystkie instalują się bez problemu.

Możesz sprawić, by twój motyw został dodany do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repo omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmienić wygląd twojego pulpitu, nigdy to, co uruchamia. Więc Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz sam** w `~/.config/omarchy/themes` może zawierać, co tylko chcesz. To twoja maszyna i twój plik, a Omarchy stosuje to wszystko.
- **Motyw zainstalowany z czyjegoś repo** za pomocą `omarchy theme install` zachowuje wszystko, co jest kolorem, i traci garstkę plików, które uruchamiałyby kod na twojej maszynie.

Co jest usuwane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest usuwany |
| --- | --- |
| Dowolny plik `.lua` | Plik `hyprland.lua` motywu to Lua, którą twój kompozytor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala nazywa program, który twój terminal uruchamia |
| `vscode.json` | Nazywa rozszerzenie VSCode do zainstalowania |

O ile motyw nie ma `theme.toml`, wszystko inne nadal działa dokładnie tak, jak napisał autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła, podglądy oraz wszelkie ikony, kursory, wygaszacz ekranu i czcionki są zachowane. Tylko to, co zostało usunięte, jest regenerowane z `colors.toml` na twojej maszynie. Więc jeśli dystrybuujesz motyw, nie buduj go wokół tych plików. Umieść te same wyglądy zamiast tego w `theme.toml`, a będą działać dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje po tym, czy motyw ma wewnątrz własne repo git, co zostawia po sobie `omarchy theme install`, gdy klonuje.

## Jeden plik dla całego motywu

Plik `theme.toml` może zawierać wszystko: kolory, to, jak przezroczyste są terminale, układ okien, odstępy, rogi, cienie, animacje, paski tytułu i ramki obrazów, pasek, menu i panele, kursory myszy oraz logo w About. Może też ułożyć pasek, dock i ikony na pulpicie, a twoje wracają, gdy przełączysz na inny motyw. Wtedy tylko obrazy siedzą obok niego, a starsze pliki są ignorowane. Może też zawierać jasną i ciemną wersję motywu:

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

Przełączaj między nimi za pomocą `omarchy theme mode light` i `omarchy theme mode dark`. [Każde ustawienie jest wymienione tutaj](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
