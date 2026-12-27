# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik z kolorami, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, której nadaje motyw. Dopóki Twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Są trzy sposoby na jego utworzenie:

- **Z agentem.** Wybierz _Vibe Studios > Theme_ w panelu agentów, otwórz Theme Studio z programu uruchamiającego aplikacje lub uruchom `omarchy studio theme` i opisz wygląd, nastrój albo miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy Twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć tapetę bez okien, samodzielnie zmień dowolny kolor lub tapetę i naciśnij _Apply theme_, gdy będzie Ci się podobać.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dostosuj go do woli.
- **Za pomocą Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą przyjemnego GUI, w którym możesz bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Co obejmuje colors.toml

Główny plik, który musisz dostosować, to `colors.toml`. Określa on zestaw kolorów używany do generowania konfiguracji dla:

- Całej powłoki Omarchy (górnego paska, menu, powiadomień, OSD i ekranu blokady) oraz Hyprland
- Terminala (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i innych przeglądarek Chromium
- Neovim, Helix, VSCode i Obsidian
- Aplikacji Qt, ikon aplikacji, metody wprowadzania i selektora udostępniania ekranu
- Podświetlenia klawiatury
- Kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw z trybem jasnym, ustaw `mode = "light"` na górze pliku `colors.toml`. Wtedy zostanie on automatycznie sparowany z trybem jasnym we wszystkich aplikacjach. (Umieszczenie pustego pliku o nazwie `light.mode` w katalogu głównym motywu też działa.)

### Ekrany rozruchu i logowania

Ekran, który prosi o hasło do dysku podczas rozruchu, oraz ekran logowania rysują logo Omarchy w kolorze `accent` Twojego motywu na jego tle `background`, z polem hasła w kolorze `foreground` i kolorem `red` dla błędnego hasła. Nie trzeba do nich dostarczać nic dodatkowego, a pliki `unlock.png` ani `preview-unlock.png` motywu nie są używane. Na komputerach Mac z Apple Silicon ekran hasła do dysku zachowuje domyślny wygląd Omarchy, niezależnie od motywu.

### Nadawanie motywu aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz samodzielnie nauczyć Omarchy nadawania jej motywu za pomocą szablonu. Umieść plik w `~/.config/omarchy/themed/` nazwany tak jak konfiguracja, którą generuje, plus rozszerzenie `.tpl`, i zapisz konfigurację używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` aż do `{{ color15 }}` oraz pozostałej palety jako symboli zastępczych. Za każdym razem, gdy zmienisz motyw, plik zostanie wygenerowany ponownie z kolorami tego motywu.

W tym folderze znajduje się w pełni okomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz użyć, a także modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez znaku `#` lub jako dziesiętnych wartości RGB. Twoje szablony mają pierwszeństwo przed szablonami Omarchy, więc możesz w ten sposób zastąpić również sposób nadawania motywu wbudowanej aplikacji.

### Udostępnianie Twojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy inni będą mogli zainstalować go za pomocą _Appearance > Theme > Install_ w menu Omarchy (`Super + Space`), podając ten URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po zainstalowaniu będzie poprawnie wyświetlany w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry lub znaku podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery zostaną dla Ciebie zamienione na małe.
- Wszystko inne, jak spacja, cudzysłów lub znak spoza języka angielskiego, zostanie odrzucone podczas instalacji.

Zatem `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` zainstalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie cudzego motywu powinno zmienić wygląd Twojego pulpitu, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes` może zawierać, co tylko chcesz. To Twoja maszyna i Twój plik, a Omarchy zastosuje to wszystko.
- **Motyw zainstalowany z cudzego repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co dotyczy kolorów, i traci garść plików, które uruchamiałyby kod na Twojej maszynie.

Co jest usuwane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest usuwany |
| --- | --- |
| Dowolny plik `.lua` | Plik `hyprland.lua` motywu to kod Lua, który Twój kompozytor uruchamia podczas logowania |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala wskazuje program, który Twój terminal uruchamia |
| `vscode.json` | Wskazuje rozszerzenie VSCode do zainstalowania |

O ile motyw nie ma pliku `theme.toml`, cała reszta nadal działa dokładnie tak, jak napisał to autor motywu: pliki `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła i podglądy zostają zachowane. Tylko to, co zostało usunięte, zostanie wygenerowane ponownie z pliku `colors.toml` na Twojej maszynie. Więc jeśli udostępniasz motyw, nie buduj go wokół tych plików. Umieść ten sam wygląd w pliku `theme.toml`, a będzie działał dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje na podstawie tego, czy motyw ma wewnątrz własne repozytorium git, czyli to, co zostawia po sobie `omarchy theme install` po sklonowaniu.

## Jeden plik dla całego motywu

Plik `theme.toml` może zawierać wszystko: kolory, stopień przezroczystości terminali, układ okien, odstępy, zaokrąglenia, cienie i animacje, pasek, menu i panele, kursory myszy oraz logo w sekcji About. Wtedy obok niego znajdują się już tylko obrazki, a starsze pliki są ignorowane. Może też zawierać jasną i ciemną wersję motywu:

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
