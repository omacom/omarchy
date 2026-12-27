# Tworzenie własnego motywu

Motyw to folder w `~/.config/omarchy/themes`. Jego sercem jest jeden plik kolorów, `colors.toml`, który Omarchy zamienia w pasujące konfiguracje dla każdej aplikacji, której nadaje motyw. Dopóki Twój motyw znajduje się w tym folderze, jest uwzględniony w menu wyboru motywu.

Możesz go utworzyć na trzy sposoby:

- **Z agentem.** Wybierz _Vibe Studios > Theme_ w panelu agentów, otwórz Theme Studio z menu uruchamiania aplikacji albo uruchom `omarchy studio theme` i opisz wygląd, nastrój lub miejsce. Theme Studio rysuje motyw jako pulpit, podczas gdy Twój agent nad nim pracuje. Kliknij pulpit, aby zobaczyć menu i panele, i jeszcze raz, aby zobaczyć tylko tapetę, zmień samodzielnie dowolny kolor lub tapetę i naciśnij _Apply theme_, gdy będzie Ci się podobać. Zaznacz _A full theme_, aby otrzymać motyw ze wszystkim, co motyw może zawierać: jasnym i ciemnym wariantem, rogami okien, odstępami i obramowaniami, animacjami, przezroczystymi terminalami, menu, kursorami i logo. _In this theme_ pokazuje, co motyw zawiera, i dodaje to, czego mu brakuje, więc prosty motyw może się później rozrosnąć.
- **Ręcznie.** Skopiuj jeden z istniejących motywów jako bazę (zajrzyj do `/usr/share/omarchy/themes`), a potem dopracuj go wedle upodobania.
- **Za pomocą Aether.** Dołączona aplikacja Aether pozwala utworzyć nowy motyw w uroczym GUI, w którym możesz bawić się kolorami i szukać teł. Uruchomisz ją z siatki aplikacji za pomocą `Super + Alt + Space`.

### Na co wpływa colors.toml

Główny plik, który musisz dostosować, to `colors.toml`. Definiuje on zestaw kolorów używany do generowania konfiguracji dla:

- całej powłoki Omarchy (górnego paska, menu, powiadomień, OSD i ekranu blokady) oraz Hyprland
- terminala (Foot/Alacritty/Ghostty/Kitty) i btop
- Chrome i innych przeglądarek Chromium
- Neovim, Helix, VSCode i Obsidian
- aplikacji Qt, ikon aplikacji, metody wprowadzania i selektora udostępniania ekranu
- podświetlenia klawiatury
- kilku narzędzi AI (Claude, Pi, Hermes, T3 Code, Herdr)

### Tryb jasny

Jeśli tworzysz motyw w trybie jasnym, ustaw `mode = "light"` na górze swojego `colors.toml`. Wtedy zostanie on automatycznie połączony z trybem jasnym dla wszystkich aplikacji. (Działa też umieszczenie pustego pliku o nazwie `light.mode` w katalogu głównym motywu.)

### Ekrany rozruchu i logowania

Ekran, który przy rozruchu prosi o hasło do dysku, oraz ekran logowania rysują logo Omarchy w kolorze `accent` Twojego motywu na jego `background`, z polem hasła w kolorze `foreground` i kolorem `red` dla błędnego hasła. Nie musisz dostarczać niczego dodatkowego na ich potrzeby, a pliki `unlock.png` ani `preview-unlock.png` motywu nie są używane. Na komputerach Mac z Apple Silicon ekran hasła do dysku zachowuje domyślny wygląd Omarchy niezależnie od motywu.

### Dźwięk startowy

Motyw może powitać Cię dźwiękiem przy logowaniu. Dodaj `startup.mp3`, `startup.ogg` lub `startup.wav` o długości około dwóch sekund do katalogu głównego motywu; wszystko po dwóch i pół sekundy zostaje ucięte. Dźwięki startowe są wyłączone, dopóki nie włączysz ich w _Appearance > Sounds > Startup_, gdzie odtworzysz też dźwięk bieżącego motywu, abyś mógł go usłyszeć. Aby usłyszeć go ponownie, uruchom `omarchy theme startup sound play`.

### Ikony, kursory, wygaszacz ekranu i czcionki

Motyw może wykraczać poza kolory i przynosić własne elementy każdego rodzaju. Pokazują się one, gdy Twój motyw jest włączony, a to, co ludzie wybrali sami, wraca wraz z następnym motywem:

- `icons/` zawiera ikony aplikacji, ułożone jak [zestaw ikon](39-themes.md).
- `cursors/` zawiera kursory myszy, ułożone jak zestaw kursorów.
- `screensaver/` zawiera zapętlony plik `screensaver.mp4` albo shader `screensaver.frag`, który ma narysować karta graficzna.
- `fonts/` zawiera czcionki dla paska, menu i powiadomień. `family`, nazwa czcionki, oraz `file`, jej plik w folderze, wybierają jedną z nich: w sekcji `[font]` w `shell.toml` dla motywu z `colors.toml` albo w sekcji `[shell.font]` dla motywu z `theme.toml`, który zawiera cały motyw i zastępuje `colors.toml`. Terminal zachowuje czcionkę wybraną przez użytkownika.

### Nadawanie motywu aplikacjom, których Omarchy nie obejmuje

Jeśli używasz aplikacji, której nie ma na powyższej liście, możesz sam nauczyć Omarchy nadawania jej motywu za pomocą szablonu. Umieść plik w `~/.config/omarchy/themed/` nazwany tak jak konfiguracja, którą generuje, plus rozszerzenie `.tpl`, i zapisz konfigurację, używając `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` do `{{ color15 }}` oraz reszty palety jako symboli zastępczych. Za każdym razem, gdy przełączysz motywy, plik zostanie wygenerowany ponownie z kolorami tego motywu.

W tym folderze znajduje się w pełni skomentowany plik `alacritty.toml.tpl.sample`, z którego możesz kopiować. Wymienia on każdą zmienną, której możesz użyć, oraz modyfikatory `_strip` i `_rgb` dla aplikacji, które chcą swoich kolorów bez `#` albo jako dziesiętnych wartości RGB. Twoje szablony mają pierwszeństwo przed szablonami Omarchy, więc możesz tego użyć także do nadpisania sposobu, w jaki wbudowana aplikacja otrzymuje motyw.

### Udostępnianie swojego motywu

Aby udostępnić swój motyw, umieść go na publicznym serwerze git, takim jak GitHub. Wtedy ludzie będą mogli zainstalować go za pomocą _Appearance > Theme > Install_ w menu Omarchy (`Super + Space`), podając ten URL.

Nazwij repozytorium `omarchy-[themename]-theme`, a motyw po instalacji będzie prawidłowo pokazywany w menu wyboru motywu jako samo `[themename]`. To `[themename]` staje się nazwą katalogu motywu, więc obowiązują dla niego zasady:

- Musi zaczynać się od litery, cyfry lub podkreślenia.
- Reszta może zawierać litery, cyfry, `.`, `_`, `+` i `-`.
- Wielkie litery są dla Ciebie zamieniane na małe.
- Wszystko inne, na przykład spacja, cudzysłów lub znak spoza języka angielskiego, jest odrzucane podczas instalacji.

Tak więc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` i `omarchy-c++-theme` instalują się bez problemu.

Możesz dodać swój motyw do [strony z dodatkowymi motywami](https://omarchy.org/themes/), wysyłając pull request do [repozytorium omarchy-site](https://github.com/omacom-io/omarchy-site).

### Co może zawierać zainstalowany motyw

Zainstalowanie czyjegoś motywu powinno zmienić wygląd Twojego pulpitu, a nigdy to, co on uruchamia. Dlatego Omarchy traktuje te dwa rodzaje motywów inaczej:

- **Motyw, który piszesz samodzielnie** w `~/.config/omarchy/themes`, może zawierać, co tylko chcesz. To Twoja maszyna i Twój plik, a Omarchy stosuje to wszystko.
- **Motyw zainstalowany z czyjegoś repozytorium** za pomocą `omarchy theme install` zachowuje wszystko, co dotyczy kolorów, i traci garść plików, które uruchamiałyby kod na Twojej maszynie.

Co jest odrzucane z zainstalowanego motywu i dlaczego:

| Plik | Dlaczego jest odrzucany |
| --- | --- |
| Dowolny plik `.lua` | `hyprland.lua` motywu to Lua, którą Twój kompozytor uruchamia przy logowaniu |
| Konfiguracje terminala (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Konfiguracja terminala wskazuje program, który Twój terminal uruchamia |
| `vscode.json` | Wskazuje rozszerzenie VSCode do zainstalowania |

O ile motyw nie ma pliku `theme.toml`, wszystko inne nadal działa dokładnie tak, jak zapisał to autor motywu: `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, tła, podglądy oraz wszelkie ikony, kursory, wygaszacz ekranu i czcionki są zachowywane. Tylko to, co zostało odrzucone, jest generowane ponownie z `colors.toml` na Twojej maszynie. Więc jeśli udostępniasz motyw, nie buduj go wokół tych plików. Umieść te same wyglądy w `theme.toml`, a będą działać dla każdego, kto go zainstaluje.

Omarchy rozróżnia te dwa rodzaje na podstawie tego, czy motyw ma wewnątrz własne repozytorium git, czyli to, co `omarchy theme install` pozostawia po sklonowaniu.

## Jeden plik dla całego motywu

Plik `theme.toml` może zawierać wszystko: kolory, stopień przezroczystości terminali, układ okien, odstępy, rogi, cienie i animacje, pasek, menu i panele, kursory myszy oraz logo w sekcji About. Wtedy obok niego znajdują się tylko obrazki, a starsze pliki są ignorowane. Może też zawierać jasną i ciemną wersję motywu:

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
