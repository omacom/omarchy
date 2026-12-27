# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik z kolorami, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, której nadaje motyw. Dopóki twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Są trzy sposoby na jego utworzenie:

- **Z agentem.** Wybierz _Vibe Studios > Motyw_ w panelu agentów, otwórz Theme Studio z programu uruchamiającego aplikacje lub uruchom `omarchy studio theme` i opisz wygląd, nastrój lub miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć menu i panele, i jeszcze raz, aby zobaczyć tylko tapetę, samodzielnie zmień dowolny kolor lub tapetę i naciśnij _Zastosuj motyw_, gdy ci się spodoba. Zaznacz _Pełny motyw_, aby otrzymać jeden ze wszystkim, co motyw może zawierać: wersją jasną i ciemną, narożnikami okien, odstępami i obramowaniami, animacjami, przezroczystymi terminalami, menu, kursorami i logo. _W tym motywie_ pokazuje, co motyw ma, i dodaje to, czego mu brakuje, więc prosty motyw może później urosnąć.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dopracuj go, jak tylko chcesz.
- **Za pomocą Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą ślicznego GUI, w którym możesz bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Co obejmuje colors.toml

Główny plik, który musisz dostosować, to `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

- Całej powłoki Omarchy (górny pasek, menu, powiadomienia, OSD i ekran blokady) oraz Hyprland
- Terminala (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i innych przeglądarek opartych na Chromium
- Neovim, Helix, VSCode i Obsidian
- Aplikacji Qt, ikon aplikacji, metody wprowadzania i selektora udostępniania ekranu
- Podświetlenia klawiatury
- Kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw z trybem jasnym, ustaw `mode = "light"` na górze swojego `colors.toml`. Wtedy zostanie on automatycznie połączony z trybem jasnym dla wszystkich aplikacji. (Wstawienie pustego pliku o nazwie `light.mode` w katalogu głównym motywu też działa.)

### Ekrany rozruchu i logowania

Ekran, który prosi o hasło dysku podczas rozruchu, oraz ekran logowania rysują logo Omarchy w kolorze `accent` twojego motywu na jego `background`, z polem hasła w kolorze `foreground` i `red` przy błędnym haśle. Nie trzeba do nich dodawać nic ekstra, a pliki `unlock.png` ani `preview-unlock.png` motywu nie są używane. Na komputerach Mac z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Dźwięk startowy

Motyw może przywitać cię dźwiękiem, gdy się logujesz. Dodaj `startup.mp3`, `startup.ogg` lub `startup.wav` o długości około dwóch sekund do katalogu głównego motywu; wszystko powyżej dwóch i pół sekundy zostanie ucięte. Dźwięki startowe są wyłączone, dopóki nie włączysz ich w _Wygląd > Dźwięki > Uruchamianie_, gdzie odtwarzany jest też dźwięk bieżącego motywu, żeby można było go usłyszeć. Aby usłyszeć go ponownie, uruchom `omarchy theme startup sound play`.

### Nadawanie motywu aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz samodzielnie nauczyć Omarchy, jak nadawać jej motyw, za pomocą szablonu. Wrzuć plik do `~/.config/omarchy/themed/` nazwany tak jak konfiguracja, którą generuje, plus rozszerzenie `.tpl`, i zapisz konfigurację, używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` aż do `{{ color15 }}` oraz reszty palety jako symboli zastępczych. Za każdym razem, gdy przełączysz motywy, plik jest generowany ponownie z kolorami tego motywu.

W tym folderze znajduje się w pełni opisany komentarzami `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz używać, plus modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez `#` lub jako dziesiętnych RGB. Twoje szablony mają pierwszeństwo przed własnymi szablonami Omarchy, więc możesz też w ten sposób nadpisać, jak wbudowana aplikacja otrzymuje motyw.

### Udostępnianie swojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie będą mogli go zainstalować, używając _Wygląd > Motyw > Instaluj_ w menu Omarchy (`Super + Space`) i podając ten URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po instalacji pokaże się poprawnie w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry lub znaku podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są dla ciebie zamieniane na małe.
- Wszystko inne, jak spacja, cudzysłów lub znak spoza języka angielskiego, jest odrzucane podczas instalacji.

Więc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` instalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmieniać to, jak wygląda twój pulpit, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes` może zawierać, co tylko chcesz. To twój komputer i twój plik, a Omarchy zastosuje to wszystko.
- **Motyw zainstalowany z czyjegoś repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co jest kolorem, i traci tę garstkę plików, które uruchamiałyby kod na twoim komputerze.

Co jest odrzucane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest odrzucany |
| --- | --- |
| Dowolny plik `.lua` | Plik `hyprland.lua` motywu to Lua, który twój kompozytor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala nazywa program, który twój terminal uruchamia |
| `vscode.json` | Nazywa rozszerzenie VSCode do zainstalowania |

O ile motyw nie ma pliku `theme.toml`, wszystko inne nadal działa dokładnie tak, jak napisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła i podglądy są zachowywane w całości. Tylko to, co zostało odrzucone, jest ponownie generowane z `colors.toml` na twoim komputerze. Jeśli więc udostępniasz motyw, nie buduj go wokół tych plików. Umieść ten sam wygląd w pliku `theme.toml`, a będzie działał dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje na podstawie tego, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` pozostawia po klonowaniu.

## Jeden plik dla całego motywu

Plik `theme.toml` może zawierać wszystko: kolory, stopień przezroczystości terminali, układ okien, odstępy, narożniki, cienie i animacje, pasek, menu i panele, kursory myszy oraz logo w About. Wtedy obok niego znajdują się tylko obrazki, a starsze pliki są ignorowane. Może też zawierać jasną i ciemną wersję motywu:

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
