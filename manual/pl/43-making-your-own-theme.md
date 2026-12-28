# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik z kolorami, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, której nadaje motyw. Dopóki Twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Możesz utworzyć go na trzy sposoby:

- **Z agentem.** Wybierz _Vibe Studios > Theme_ w panelu agentów, otwórz Theme Studio z programu uruchamiającego aplikacje albo uruchom `omarchy studio theme` i opisz wygląd, nastrój albo miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy Twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć menu i panele, i kliknij ponownie, aby zobaczyć tylko tapetę, zmień samodzielnie dowolny kolor lub tapetę i naciśnij _Zastosuj motyw_, gdy Ci się spodoba. Zaznacz _Pełny motyw_, aby otrzymać motyw ze wszystkim, co motyw może zawierać: jasną i ciemną wersją, narożnikami okien, odstępami i obramowaniami, animacjami, przezroczystymi terminalami, menu, kursorami i logo. _W tym motywie_ pokazuje, co motyw zawiera, i dodaje to, czego mu brakuje, więc prosty motyw może później urosnąć.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dopracuj go według własnego gustu.
- **Za pomocą Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą przyjemnego GUI, w którym możesz bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Co zmienia colors.toml

Głównym plikiem, który musisz dostosować, jest `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

- Całej powłoki Omarchy (górnego paska, menu, powiadomień, OSD i ekranu blokady) oraz Hyprland
- Terminala (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i innych przeglądarek Chromium
- Neovim, Helix, VSCode i Obsidian
- Aplikacji Qt, ikon aplikacji, metody wprowadzania i selektora udostępniania ekranu
- Podświetlenia klawiatury
- Kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw z trybem jasnym, ustaw `mode = "light"` na górze pliku `colors.toml`. Wtedy zostanie on automatycznie połączony z trybem jasnym dla wszystkich aplikacji. (Zadziała też umieszczenie pustego pliku o nazwie `light.mode` w katalogu głównym motywu.)

### Ekrany uruchamiania i logowania

Ekran, który prosi o hasło dysku podczas uruchamiania, oraz ekran logowania rysują logo Omarchy w kolorze `accent` Twojego motywu na jego `background`, z polem hasła w kolorze `foreground` i kolorem `red` dla błędnego hasła. Nie musisz dostarczać dla nich nic dodatkowego, ale motyw może: plik `splash/unlock.png` zajmuje miejsce logo, a `splash/shutdown.png` zajmuje miejsce ikony ekranu zamykania. Narysuj je jako pixel art o rozmiarze do 320 na 200 pikseli i 16 kolorów. Większe zostaną zmniejszone do tego rozmiaru. Plik `unlock.png` lub `preview-unlock.png` obok `colors.toml` nie jest używany. Na komputerach Mac z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Dźwięk startowy

Motyw może przywitać Cię dźwiękiem, gdy się zalogujesz. Dodaj plik `startup.mp3`, `startup.ogg` lub `startup.wav` o długości około dwóch sekund do katalogu głównego motywu; wszystko po dwóch i pół sekundy zostanie ucięte. Dźwięki startowe są wyłączone, dopóki nie włączysz ich w _Wygląd > Dźwięki > Uruchamianie_, gdzie odtwarzany jest też dźwięk bieżącego motywu, abyś mógł go usłyszeć. Aby usłyszeć go ponownie, uruchom `omarchy theme startup sound play`.

### Ikony, kursory, wygaszacz ekranu i czcionki

Motyw może wykraczać poza kolory i przynosić własne elementy każdego rodzaju. Pokazują się one, gdy Twój motyw jest włączony, a to, co użytkownicy wybrali sami, wraca wraz z następnym motywem:

- `icons/` zawiera ikony aplikacji, ułożone jak [zestaw ikon](39-themes.md).
- `cursors/` zawiera kursory myszy, ułożone jak zestaw kursorów.
- `screensaver/` zawiera zapętlony plik `screensaver.mp4` albo shader `screensaver.frag`, który ma narysować karta graficzna.
- `fonts/` zawiera czcionki dla paska, menu i powiadomień. `family`, nazwa czcionki, oraz `file`, jej plik w folderze, wybierają czcionkę: w sekcji `[font]` w pliku `shell.toml` dla motywu z plikiem `colors.toml` albo w sekcji `[shell.font]` dla motywu z plikiem `theme.toml`, który zawiera cały motyw i zastępuje `colors.toml`. Terminal zachowuje czcionkę wybraną przez użytkownika, chyba że plik `theme.toml` zawiera `font` w sekcji `[terminal]`.

### Nadawanie motywów aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz samodzielnie nauczyć Omarchy nadawania jej motywu za pomocą szablonu. Umieść w `~/.config/omarchy/themed/` plik nazwany tak jak konfiguracja, którą generuje, z dodanym rozszerzeniem `.tpl`, i zapisz konfigurację, używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz pozostałej części palety jako symboli zastępczych. Za każdym razem, gdy zmieniasz motyw, plik jest generowany ponownie z kolorami tego motywu.

W tym folderze znajduje się w pełni okomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz użyć, oraz modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą otrzymywać kolory bez `#` albo jako dziesiętne wartości RGB. Twoje szablony mają pierwszeństwo przed szablonami Omarchy, więc możesz też w ten sposób zastąpić sposób, w jaki wbudowana aplikacja otrzymuje motyw.

### Udostępnianie motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy użytkownicy będą mogli zainstalować go za pomocą _Wygląd > Motyw > Instaluj_ w menu Omarchy (`Super + Space`), podając ten URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po instalacji będzie poprawnie wyświetlany w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry lub znaku podkreślenia.
- Pozostała część może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są zamieniane na małe za Ciebie.
- Wszystko inne, na przykład spacja, cudzysłów lub znak spoza języka angielskiego, jest odrzucane podczas instalacji.

Dlatego `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` instalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmieniać wygląd pulpitu, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes`, może zawierać, co tylko chcesz. To Twoja maszyna i Twój plik, a Omarchy stosuje wszystko.
- **Motyw zainstalowany z cudzego repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co jest kolorem, i traci garść plików, które uruchamiałyby kod na Twojej maszynie.

Co jest pomijane w zainstalowanym motywie i dlaczego:

| Plik | Dlaczego jest pomijany |
| --- | --- |
| Dowolny plik `.lua` | Plik `hyprland.lua` motywu to Lua, który Twój compositor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala nazywa program, który Twój terminal uruchamia |
| `vscode.json` | Nazywa rozszerzenie VSCode do zainstalowania |

O ile motyw nie ma pliku `theme.toml`, cała reszta nadal działa dokładnie tak, jak napisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła, podglądy oraz wszelkie ikony, kursory, wygaszacz ekranu i czcionki są zachowywane. Tylko to, co zostało pominięte, jest generowane ponownie z `colors.toml` na Twojej maszynie. Więc jeśli udostępniasz motyw, nie opieraj go na tych plikach. Zamiast tego umieść ten sam wygląd w pliku `theme.toml`, a będzie działał dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje po tym, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` pozostawia po klonowaniu.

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

Przełączaj się między nimi za pomocą `omarchy theme mode light` i `omarchy theme mode dark`. [Każde ustawienie jest wymienione tutaj](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
