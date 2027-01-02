# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik z kolorami, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, którą obejmuje motywami. Dopóki twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Są trzy sposoby, aby go utworzyć:

- **Z agentem.** Wybierz _Vibe Studios > Motyw_ w panelu agentów, otwórz Theme Studio z launchera aplikacji albo uruchom `omarchy studio theme` i opisz wygląd, nastrój lub miejsce. Theme Studio rysuje motyw jako pulpit, gdy twój agent nad nim pracuje. Przełączaj go między oknami, menu i panelami oraz samą tapetą, zmieniaj samodzielnie dowolny kolor lub tapetę i naciśnij _Zastosuj motyw_, gdy ci się spodoba. Wybierz _Pełny motyw_, aby otrzymać jeden ze wszystkim, co motyw może zawierać: jasny i ciemny, rogi okien, odstępy i obramowania, animacje, przezroczyste terminale, menu, kursory i logo. _Dodaj do tego motywu_ dodaje to, czego motywowi brakuje, więc prosty motyw może później urosnąć.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dostosuj go do woli.
- **Z Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą przyjemnego GUI, aby bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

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

Jeśli tworzysz motyw w trybie jasnym, ustaw `mode = "light"` na górze swojego `colors.toml`. Wtedy zostanie on automatycznie sparowany z trybem jasnym dla wszystkich aplikacji. (Umieszczenie pustego pliku o nazwie `light.mode` w katalogu głównym twojego motywu też działa.)

### Ekrany rozruchu i logowania

Ekran, który przy rozruchu prosi o hasło dysku, oraz ekran logowania rysują logo Omarchy w kolorze `accent` twojego motywu na jego `background`, z polem hasła w kolorze `foreground` i `red` dla błędnego hasła. Nie musisz dostarczać dla nich nic dodatkowego, ale motyw może: `splash/unlock.png` zajmuje miejsce logo, a `splash/shutdown.png` ikonę ekranu zamykania. Małe obrazy do 320 na 200 pikseli są traktowane jako pixel art i powiększane w całych krokach; większe obrazy renderują się płynnie w pełnej rozdzielczości (do 1920 na 1200 dla odblokowania i 960 na 540 dla zamykania). Aby jeden z nich się poruszał, dodaj jego kolejne klatki obok niego jako `unlock-2.png`, `unlock-3.png` i tak dalej (lub `shutdown-2.png`), do 16 sztuk o tym samym rozmiarze: obraz odblokowania odtwarza się, gdy dysk się odblokowuje, a obraz zamykania, dopóki komputer się nie wyłączy. Plik `unlock.png` lub `preview-unlock.png` obok `colors.toml` nie jest używany. Na komputerach Mac z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Dźwięk startowy

Motyw może powitać cię dźwiękiem, gdy się zalogujesz. Dodaj `startup.mp3`, `startup.ogg` lub `startup.wav` o długości około dwóch sekund do katalogu głównego swojego motywu; wszystko powyżej dwóch i pół sekundy zostanie ucięte. Dźwięki startowe są wyłączone, dopóki ich nie włączysz w _Wygląd > Dźwięki > Startowy_, gdzie odtwarza się też dźwięk bieżącego motywu, żebyś mógł go usłyszeć. Aby usłyszeć go ponownie, uruchom `omarchy theme startup sound play`.

### Ikony, kursory, wygaszacz ekranu i czcionki

Motyw może wykraczać poza kolory i przynosić własne egzemplarze każdego z nich. Pokazują się, gdy twój motyw jest włączony, a to, co ludzie wybrali sami, wraca wraz z następnym motywem:

- `icons/` przechowuje ikony aplikacji, ułożone jak [zestaw ikon](39-themes.md). Aby zamiast tego użyć zestawu, który Omarchy już ma, nazwij go w `theme.toml`: `name = "Cutout"` pod `[icons]`. Gdy są oba, twoje ikony nakładają się na ten zestaw.
- `cursors/` przechowuje kursory myszy, ułożone jak zestaw kursorów.
- `screensaver/` przechowuje zapętlony `screensaver.mp4` lub shader `screensaver.frag`, który ma narysować karta graficzna.
- `fonts/` przechowuje czcionki dla paska, menu i powiadomień. `family`, nazwa czcionki, oraz `file`, jej plik w folderze, wybierają jedną: pod `[font]` w `shell.toml` dla motywu z `colors.toml` albo pod `[shell.font]` dla motywu z `theme.toml`, który przechowuje cały motyw i zajmuje miejsce `colors.toml`. Terminal zachowuje czcionkę, którą ludzie wybrali, chyba że `theme.toml` ma `font` pod `[terminal]`.

### Nadawanie motywów aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz sam nauczyć Omarchy nadawać jej motyw za pomocą szablonu. Umieść plik w `~/.config/omarchy/themed/` o nazwie będącej nazwą generowanej przez niego konfiguracji plus rozszerzenie `.tpl` i zapisz konfigurację, używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz reszty palety jako symboli zastępczych. Za każdym razem, gdy przełączasz motywy, plik jest regenerowany z kolorami tego motywu.

W tym folderze znajduje się w pełni okomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz użyć, oraz modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez `#` albo jako dziesiętnego RGB. Twoje szablony mają pierwszeństwo przed własnymi szablonami Omarchy, więc możesz tego użyć także do nadpisania sposobu, w jaki wbudowana aplikacja otrzymuje motyw.

### Udostępnianie swojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie będą mogli zainstalować go za pomocą _Wygląd > Motyw > Instaluj_ w menu Omarchy (`Super + Space`), podając ten URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po instalacji będzie poprawnie pokazywany w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry lub podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są dla ciebie zamieniane na małe.
- Wszystko inne, na przykład spacja, cudzysłów lub znak spoza języka angielskiego, jest odrzucane w czasie instalacji.

Dlatego `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` instalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Instalowanie czyjegoś motywu powinno zmieniać wygląd twojego pulpitu, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz sam** w `~/.config/omarchy/themes` może zawierać, co tylko chcesz. To twój komputer i twój plik, a Omarchy stosuje to wszystko.
- **Motyw zainstalowany z czyjegoś repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co jest kolorem, i traci garść plików, które uruchamiałyby kod na twoim komputerze.

Co jest usuwane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest usuwany |
| --- | --- |
| Każdy plik `.lua` | `hyprland.lua` motywu to Lua, którą twój kompozytor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala nazywa program, który twój terminal uruchamia |
| `vscode.json` | Nazywa rozszerzenie VSCode do zainstalowania |

Chyba że motyw ma `theme.toml`, wszystko inne nadal działa dokładnie tak, jak napisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła, podglądy oraz wszelkie ikony, kursory, wygaszacz ekranu i czcionki są zachowywane. Tylko to, co zostało usunięte, jest regenerowane z `colors.toml` na twoim komputerze. Jeśli więc udostępniasz motyw, nie buduj go wokół tych plików. Umieść ten sam wygląd w `theme.toml`, a będzie działał dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje po tym, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` zostawia po klonowaniu.

## Jeden plik dla całego motywu

Plik `theme.toml` może zawierać wszystko: kolory, stopień przezroczystości terminali, układ okien, odstępy, rogi, cienie, animacje, paski tytułu i ramki obrazów, pasek, menu i panele, kursory myszy oraz logo w sekcji O programie. Może też układać pasek, dock i ikony na pulpicie, a twoje wracają, gdy przełączysz na inny motyw. Wtedy obok niego znajdują się tylko obrazy, a starsze pliki są ignorowane. Może też zawierać jasną i ciemną wersję motywu:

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
