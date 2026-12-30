# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik z kolorami, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, której wygląd zmienia. Dopóki twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Są trzy sposoby, by go zrobić:

- **Z agentem.** Wybierz _Vibe Studios > Theme_ w panelu agentów, otwórz Theme Studio z programu uruchamiającego aplikacje albo uruchom `omarchy studio theme` i opisz wygląd, nastrój lub miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy twój agent nad nim pracuje. Kliknij pulpit, żeby zobaczyć menu i panele, i jeszcze raz, żeby zobaczyć tylko tapetę, samodzielnie zmień dowolny kolor lub tapetę i naciśnij _Apply theme_, gdy będzie ci się podobać. Zaznacz _A full theme_, żeby dostać motyw ze wszystkim, co motyw może zawierać: jasną i ciemną wersję, rogi okien, odstępy i ramki, animacje, przezroczyste terminale, menu, kursory i loga. _In this theme_ pokazuje, co motyw ma, i dodaje to, czego mu brakuje, więc prosty motyw może później urosnąć.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dopracuj go według własnego upodobania.
- **Za pomocą Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą ładnego GUI, w którym możesz bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Do czego colors.toml nadaje motyw

Główny plik, który musisz dostosować, to `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

- Całej powłoki Omarchy (górny pasek, menu, powiadomienia, OSD i ekran blokady) oraz Hyprland
- Terminala (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i innych przeglądarek Chromium
- Neovim, Helix, VSCode i Obsidian
- Aplikacji Qt, ikon aplikacji, metody wprowadzania i wyboru udostępniania ekranu
- Podświetlenia klawiatury
- Kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw z trybem jasnym, ustaw `mode = "light"` na górze pliku `colors.toml`. Wtedy zostanie on automatycznie połączony z trybem jasnym dla wszystkich aplikacji. (Zadziała też upuszczenie pustego pliku o nazwie `light.mode` w katalogu głównym motywu.)

### Ekrany rozruchu i logowania

Ekran, który przy rozruchu prosi o hasło dysku, oraz ekran logowania rysują logo Omarchy w kolorze `accent` twojego motywu na jego `background`, z polem hasła w kolorze `foreground` i `red` dla nieprawidłowego hasła. Nie musisz dostarczać dla nich nic dodatkowego, ale motyw może: `splash/unlock.png` zajmuje miejsce logo, a `splash/shutdown.png` miejsce ikony ekranu wyłączania. Małe obrazy do 320 na 200 pikseli są traktowane jako pixel art i powiększane w całych krokach; większe obrazy renderują się płynnie w pełnej rozdzielczości (do 1920 na 1200 dla odblokowania i 960 na 540 dla wyłączania). Aby sprawić, by jeden z nich się poruszał, dodaj obok niego kolejne klatki jako `unlock-2.png`, `unlock-3.png` i tak dalej (albo `shutdown-2.png`), do 16 o tym samym rozmiarze: obraz odblokowania odtwarza się, podczas gdy dysk się odblokowuje, a obraz wyłączania do momentu wyłączenia komputera. Plik `unlock.png` lub `preview-unlock.png` obok `colors.toml` nie jest używany. Na komputerach Mac z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Dźwięk startowy

Motyw może przywitać cię dźwiękiem, gdy się logujesz. Dodaj `startup.mp3`, `startup.ogg` lub `startup.wav` o długości około dwóch sekund do katalogu głównego motywu; wszystko po dwóch i pół sekundy jest odcinane. Dźwięki startowe są wyłączone, dopóki nie włączysz ich w _Appearance > Sounds > Startup_, gdzie odtwarza się też dźwięk bieżącego motywu, żebyś mógł go usłyszeć. Aby usłyszeć go ponownie, uruchom `omarchy theme startup sound play`.

### Ikony, kursory, wygaszacz ekranu i czcionki

Motyw może wykraczać poza kolory i przynosić własny zestaw każdego z nich. Pokazują się, gdy twój motyw jest włączony, a to, co ludzie wybrali sami, wraca wraz z następnym motywem:

- W `icons/` znajdują się ikony aplikacji, ułożone jak [zestaw ikon](39-themes.md).
- W `cursors/` znajdują się kursory myszy, ułożone jak zestaw kursorów.
- W `screensaver/` znajduje się zapętlający się plik `screensaver.mp4` albo shader `screensaver.frag`, który ma narysować karta graficzna.
- W `fonts/` znajdują się czcionki dla paska, menu i powiadomień. `family`, nazwa czcionki, oraz `file`, jej plik w folderze, wybierają jedną: pod `[font]` w `shell.toml` dla motywu z `colors.toml` albo pod `[shell.font]` dla motywu z `theme.toml`, który zawiera cały motyw i zajmuje miejsce `colors.toml`. Terminal zachowuje czcionkę wybraną przez użytkownika, chyba że `theme.toml` ma `font` pod `[terminal]`.

### Nadawanie motywu aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz samodzielnie nauczyć Omarchy, jak nadawać jej motyw za pomocą szablonu. Umieść plik w `~/.config/omarchy/themed/` nazwany tak jak konfiguracja, którą generuje, plus rozszerzenie `.tpl`, i napisz konfigurację, używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz reszty palety jako symboli zastępczych. Za każdym razem, gdy zmieniasz motyw, plik jest generowany ponownie z kolorami tego motywu.

W tym folderze znajduje się w pełni okomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz użyć, a także modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez `#` albo jako dziesiętnych RGB. Twoje szablony mają pierwszeństwo przed własnymi szablonami Omarchy, więc możesz też w ten sposób zastąpić sposób nadawania motywu wbudowanej aplikacji.

### Dystrybucja twojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie będą mogli go zainstalować, używając _Appearance > Theme > Install_ w menu Omarchy (`Super + Space`) z tym adresem URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po zainstalowaniu będzie poprawnie wyświetlany w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry albo znaku podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są zamieniane na małe za ciebie.
- Wszystko inne, jak spacja, cudzysłów albo znak spoza języka angielskiego, jest odrzucane podczas instalacji.

Więc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` wszystkie instalują się bez problemów.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmieniać wygląd twojego pulpitu, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes`, może zawierać, co tylko chcesz. To twój komputer i twój plik, a Omarchy stosuje wszystko.
- **Motyw zainstalowany z czyjegoś repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co dotyczy koloru, i traci garść plików, które uruchamiałyby kod na twoim komputerze.

Co jest odrzucane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest odrzucany |
| --- | --- |
| Dowolny plik `.lua` | Plik `hyprland.lua` motywu to Lua, którą twój kompozytor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala nazywa program, który twój terminal uruchamia |
| `vscode.json` | Nazywa rozszerzenie VSCode do zainstalowania |

Chyba że motyw ma `theme.toml`, wszystko inne nadal działa dokładnie tak, jak napisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła, podglądy oraz wszelkie ikony, kursory, wygaszacz ekranu i czcionki są zachowywane. Tylko to, co zostało odrzucone, jest ponownie generowane z `colors.toml` na twoim komputerze. Więc jeśli dystrybuujesz motyw, nie buduj go wokół tych plików. Umieść ten sam wygląd w `theme.toml`, a będzie działał dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje po tym, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` zostawia po klonowaniu.

## Jeden plik dla całego motywu

Plik `theme.toml` może zawierać wszystko: kolory, stopień przezroczystości terminali, układ okien, odstępy, rogi, cienie, animacje, paski tytułowe i ramki obrazów, pasek, menu i panele, kursory myszy oraz logo w sekcji About. Może też układać pasek, dock i ikony na pulpicie, a twoje ustawienia wracają, gdy przełączysz się na inny motyw. Wtedy obok niego znajdują się tylko obrazy, a starsze pliki są ignorowane. Może też zawierać jasną i ciemną wersję motywu:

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
