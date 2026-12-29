# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik kolorów, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, której nadaje motyw. Dopóki Twój motyw znajduje się w tym folderze, jest uwzględniany w menu wyboru motywu.

Można go utworzyć na trzy sposoby:

- **Z agentem.** Wybierz _Vibe Studios > Theme_ w panelu agentów, otwórz Theme Studio z launchera aplikacji albo uruchom `omarchy studio theme` i opisz wygląd, nastrój lub miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy Twój agent nad nim pracuje. Kliknij pulpit, żeby zobaczyć menu i panele, a ponownie, żeby zobaczyć tylko tapetę, zmień samodzielnie dowolny kolor lub tapetę i naciśnij _Apply theme_, gdy Ci się spodoba. Zaznacz _A full theme_, żeby otrzymać motyw ze wszystkim, co motyw może zawierać: jasny i ciemny, rogi okien, odstępy i obramowania, animacje, przezroczyste terminale, menu, kursory i logo. _In this theme_ pokazuje, co motyw ma, i dodaje to, czego mu brakuje, więc prosty motyw może później urosnąć.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dostosuj go do woli.
- **Z Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą przyjemnego GUI, w którym możesz bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Co zmienia colors.toml

Głównym plikiem, który musisz dostosować, jest `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

- Całej powłoki Omarchy (górny pasek, menu, powiadomienia, OSD i ekran blokady) oraz Hyprland
- Terminala (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i innych przeglądarek Chromium
- Neovim, Helix, VSCode i Obsidian
- Aplikacji Qt, ikon aplikacji, metody wprowadzania i selektora udostępniania ekranu
- Podświetlenia klawiatury
- Kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw w trybie jasnym, ustaw `mode = "light"` na górze pliku `colors.toml`. Wtedy zostanie on automatycznie sparowany z trybem jasnym dla wszystkich aplikacji. (Upuszczenie pustego pliku o nazwie `light.mode` w katalogu głównym motywu też działa.)

### Ekrany rozruchu i logowania

Ekran, który przy rozruchu prosi o hasło do dysku, oraz ekran logowania rysują logo Omarchy w kolorze `accent` Twojego motywu na jego `background`, z polem hasła w kolorze `foreground` i kolorem `red` dla błędnego hasła. Nie trzeba do nich dostarczać nic dodatkowego, ale motyw może: plik `splash/unlock.png` zajmuje miejsce logo, a `splash/shutdown.png` miejsce ikony ekranu zamykania. Małe obrazy o rozmiarze do 320 na 200 pikseli są traktowane jako pixel art i powiększane w całkowitych krokach; większe obrazy renderują się płynnie w pełnej rozdzielczości (do 1920 na 1200 dla odblokowania i 960 na 540 dla zamykania). Plik `unlock.png` lub `preview-unlock.png` obok `colors.toml` nie jest używany. Na komputerach Mac z Apple Silicon ekran hasła do dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Dźwięk startowy

Motyw może powitać Cię dźwiękiem, gdy się logujesz. Dodaj `startup.mp3`, `startup.ogg` lub `startup.wav` trwający około dwóch sekund do katalogu głównego motywu; wszystko po dwóch i pół sekundy jest ucinane. Dźwięki startowe są wyłączone, dopóki ich nie włączysz w _Appearance > Sounds > Startup_, gdzie odtwarzany jest też dźwięk bieżącego motywu, żebyś mógł go usłyszeć. Aby usłyszeć go ponownie, uruchom `omarchy theme startup sound play`.

### Ikony, kursory, wygaszacz ekranu i czcionki

Motyw może wykraczać poza kolory i przynosić własne w każdej z tych kategorii. Pokazują się, gdy Twój motyw jest włączony, a to, co ludzie wybrali sami, wraca wraz z następnym motywem:

- `icons/` zawiera ikony aplikacji, rozmieszczone jak [zestaw ikon](39-themes.md).
- `cursors/` zawiera kursory myszy, rozmieszczone jak zestaw kursorów.
- `screensaver/` zawiera zapętlony plik `screensaver.mp4` albo shader `screensaver.frag`, który ma rysować karta graficzna.
- `fonts/` zawiera czcionki dla paska, menu i powiadomień. Jedną z nich wybierają `family`, nazwa czcionki, oraz `file`, jej plik w folderze: w sekcji `[font]` w `shell.toml` dla motywu z `colors.toml` albo w sekcji `[shell.font]` dla motywu z `theme.toml`, który zawiera cały motyw i zastępuje `colors.toml`. Terminal zachowuje czcionkę wybraną przez użytkownika, chyba że `theme.toml` ma `font` w sekcji `[terminal]`.

### Nadawanie motywu aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz sam nauczyć Omarchy nadawać jej motyw za pomocą szablonu. Wrzuć plik do `~/.config/omarchy/themed/` nazwany tak jak konfiguracja, którą generuje, plus rozszerzenie `.tpl`, i napisz konfigurację, używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz reszty palety jako symboli zastępczych. Za każdym razem, gdy przełączasz motywy, plik jest generowany ponownie z kolorami danego motywu.

W tym folderze znajduje się w pełni okomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz użyć, a także modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez `#` albo w postaci dziesiętnych wartości RGB. Twoje szablony mają pierwszeństwo przed własnymi szablonami Omarchy, więc możesz też w ten sposób zastąpić sposób nadawania motywu wbudowanej aplikacji.

### Udostępnianie swojego motywu

Aby udostępnić motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie mogą zainstalować go za pomocą _Appearance > Theme > Install_ w menu Omarchy (`Super + Space`), podając ten URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po instalacji będzie poprawnie pokazywany w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry lub znaku podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są zamieniane na małe za Ciebie.
- Wszystko inne, jak spacja, cudzysłów czy znak spoza języka angielskiego, jest odrzucane podczas instalacji.

Więc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` wszystkie instalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Instalowanie czyjegoś motywu powinno zmieniać wygląd Twojego pulpitu, a nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes`, może zawierać, co tylko chcesz. To Twoja maszyna i Twój plik, a Omarchy zastosuje to wszystko.
- **Motyw zainstalowany z czyjegoś repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co dotyczy kolorów, a traci garść plików, które uruchamiałyby kod na Twojej maszynie.

Co jest usuwane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest usuwany |
| --- | --- |
| Dowolny plik `.lua` | `hyprland.lua` motywu to Lua, który Twój kompozytor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala nazywa program, który Twój terminal uruchamia |
| `vscode.json` | Nazywa rozszerzenie VSCode do zainstalowania |

O ile motyw nie ma `theme.toml`, wszystko inne nadal działa dokładnie tak, jak napisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła, podglądy oraz wszelkie ikony, kursory, wygaszacz ekranu i czcionki są zachowywane. Tylko to, co zostało usunięte, jest generowane ponownie z `colors.toml` na Twojej maszynie. Więc jeśli udostępniasz motyw, nie buduj go wokół tych plików. Umieść ten sam wygląd w `theme.toml`, a będzie działał dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje po tym, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` zostawia po klonowaniu.

## Jeden plik dla całego motywu

`theme.toml` może zawierać wszystko: kolory, stopień przezroczystości terminali, układ okien, odstępy, rogi, cienie, animacje, paski tytułowe i ramki obrazów, pasek, menu i panele, kursory myszy oraz logo w sekcji About. Może też rozmieszczać pasek, dock i ikony na pulpicie, a Twoje ustawienia wracają, gdy przełączysz na inny motyw. Wtedy obok niego znajdują się tylko obrazy, a starsze pliki są ignorowane. Może też zawierać jasną i ciemną wersję motywu:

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
