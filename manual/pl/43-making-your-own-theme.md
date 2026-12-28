# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik kolorów, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, której nadaje motyw. Dopóki Twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Są trzy sposoby, aby go utworzyć:

- **Z agentem.** Wybierz _Vibe Studios > Theme_ w panelu agentów, otwórz Theme Studio z programu uruchamiającego aplikacje albo uruchom `omarchy studio theme` i opisz wygląd, nastrój lub miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy Twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć menu i panele, i kliknij ponownie, aby zobaczyć tylko tapetę, zmień samodzielnie dowolny kolor lub tapetę i naciśnij _Zastosuj motyw_, gdy Ci się spodoba. Zaznacz _Pełny motyw_, aby otrzymać motyw ze wszystkim, co motyw może zawierać: jasny i ciemny, rogi okien, odstępy i obramowania, animacje, przezroczyste terminale, menu, kursory i logo. _W tym motywie_ pokazuje, co motyw ma, i dodaje to, czego mu brakuje, więc prosty motyw może się później rozrosnąć.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dostosuj go do woli.
- **Za pomocą Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw za pomocą przyjemnego GUI, aby bawić się kolorami i wyszukiwać tła. Uruchom ją z siatki aplikacji za pomocą `Super + Alt + Space`.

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

Jeśli tworzysz motyw z trybem jasnym, ustaw `mode = "light"` na górze swojego `colors.toml`. Wtedy będzie automatycznie powiązany z trybem jasnym dla wszystkich aplikacji. (Umieszczenie pustego pliku o nazwie `light.mode` w katalogu głównym motywu też działa.)

### Ekrany rozruchu i logowania

Ekran, który przy rozruchu prosi o hasło dysku, oraz ekran logowania rysują logo Omarchy w kolorze `accent` Twojego motywu na jego tle `background`, przy czym pole hasła jest w kolorze `foreground`, a `red` oznacza błędne hasło. Nie musisz dla nich dostarczać niczego dodatkowego, ale motyw może: plik `splash/unlock.png` zastępuje logo, a plik `splash/shutdown.png` zastępuje ikonę ekranu zamykania. Narysuj je jako pixel art o rozmiarze do 320 na 200 pikseli i 16 kolorów. Większe zostaną pomniejszone do tego rozmiaru. Plik `unlock.png` lub `preview-unlock.png` obok `colors.toml` nie jest używany. Na komputerach Mac z Apple Silicon ekran hasła dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Dźwięk startowy

Motyw może powitać Cię dźwiękiem, gdy się logujesz. Dodaj `startup.mp3`, `startup.ogg` lub `startup.wav` trwający około dwóch sekund do katalogu głównego swojego motywu; wszystko po dwóch i pół sekundach zostanie ucięte. Dźwięki startowe są wyłączone, dopóki nie włączysz ich w _Wygląd > Dźwięki > Uruchamianie_, gdzie odtwarzany jest także dźwięk bieżącego motywu, abyś mógł go usłyszeć. Aby usłyszeć go ponownie, uruchom `omarchy theme startup sound play`.

### Ikony, kursory, wygaszacz ekranu i czcionki

Motyw może wyjść poza kolory i przynieść własne elementy każdego rodzaju. Pokazują się one, gdy Twój motyw jest włączony, a to, co ludzie sami wybrali, wraca wraz z następnym motywem:

- `icons/` zawiera ikony aplikacji, ułożone jak [zestaw ikon](39-themes.md).
- `cursors/` zawiera kursory myszy, ułożone jak zestaw kursorów.
- `screensaver/` zawiera zapętlający się plik `screensaver.mp4` albo shader `screensaver.frag`, który ma narysować karta graficzna.
- `fonts/` zawiera czcionki dla paska, menu i powiadomień. `family`, nazwa czcionki, oraz `file`, jej plik w folderze, wybierają jedną: w `[font]` w `shell.toml` dla motywu z `colors.toml` albo w `[shell.font]` dla motywu z `theme.toml`, który zawiera cały motyw i zastępuje `colors.toml`. Terminal zachowuje czcionkę wybraną przez ludzi, chyba że `theme.toml` ma `font` w `[terminal]`.

### Nadawanie motywu aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na liście powyżej, możesz samodzielnie nauczyć Omarchy, jak nadawać jej motyw, za pomocą szablonu. Umieść plik w `~/.config/omarchy/themed/` o nazwie odpowiadającej konfiguracji, którą generuje, plus rozszerzenie `.tpl`, i zapisz konfigurację, używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz reszty palety jako symboli zastępczych. Za każdym razem, gdy przełączasz motywy, plik jest generowany ponownie z kolorami tego motywu.

W tym folderze znajduje się w pełni opatrzony komentarzami plik `alacritty.toml.tpl.sample`, który możesz skopiować. Wymienia on każdą zmienną, której możesz użyć, oraz modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez `#` albo jako dziesiętnych wartości RGB. Twoje szablony mają pierwszeństwo przed własnymi szablonami Omarchy, więc możesz tego także użyć, aby zastąpić sposób nadawania motywu wbudowanej aplikacji.

### Udostępnianie swojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie mogą zainstalować go za pomocą _Wygląd > Motyw > Zainstaluj_ w menu Omarchy (`Super + Space`), podając ten URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po instalacji będzie prawidłowo wyświetlany jako tylko `[themename]` w menu wyboru motywu. Ten `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry lub znaku podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są dla Ciebie zamieniane na małe.
- Wszystko inne, na przykład spacja, cudzysłów lub znak spoza języka angielskiego, jest odrzucane w czasie instalacji.

Dlatego `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` instalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmienić wygląd Twojego pulpitu, nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który sam piszesz** w `~/.config/omarchy/themes`, może zawierać wszystko, co chcesz. To Twoja maszyna i Twój plik, a Omarchy stosuje to wszystko.
- **Motyw zainstalowany z czyjegoś repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co dotyczy kolorów, i traci garść plików, które uruchamiałyby kod na Twojej maszynie.

Co jest usuwane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest usuwany |
| --- | --- |
| Dowolny plik `.lua` | Plik `hyprland.lua` motywu to Lua, który Twój kompozytor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala wskazuje program, który Twój terminal uruchamia |
| `vscode.json` | Wskazuje rozszerzenie VSCode do zainstalowania |

O ile motyw nie ma pliku `theme.toml`, wszystko inne nadal działa dokładnie tak, jak napisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła, podglądy oraz wszelkie ikony, kursory, wygaszacz ekranu i czcionki są zachowywane. Tylko to, co zostało usunięte, jest generowane ponownie z `colors.toml` na Twojej maszynie. Dlatego jeśli udostępniasz motyw, nie buduj go wokół tych plików. Umieść te same wyglądy w `theme.toml`, a będą działać dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje po tym, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` zostawia po klonowaniu.

## Jeden plik dla całego motywu

Plik `theme.toml` może zawierać wszystko: kolory, stopień przezroczystości terminali, układ okien, odstępy, rogi, cienie, animacje, paski tytułu i ramki obrazów, pasek, menu i panele, kursory myszy oraz logo w oknie Informacje. Może także ułożyć pasek, dock i ikony na pulpicie, a Twoje ustawienia wracają, gdy przełączysz się na inny motyw. Wtedy obok niego znajdują się tylko obrazy, a starsze pliki są ignorowane. Może zawierać także jasną i ciemną wersję motywu:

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
