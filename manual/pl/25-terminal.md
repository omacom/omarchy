# Terminal

Terminal to miejsce, w którym wpisujesz polecenia, a w Omarchy będziesz z niego często korzystać. Nowy terminal otwierasz za pomocą `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) to domyślny terminal w Omarchy. Jest szybki, lekki i zgodny nawet ze starymi komputerami. Nie obsługuje jednak natywnie kart ani podziałów.

Jeśli używasz [Tmux](#tmux), może Ci to nie przeszkadzać, ale jeśli nie, Omarchy w pełni obsługuje jako opcje także _Alacritty_, _Ghostty_ i _Kitty_. Wybierz preferowany w menu Omarchy w _Install > Terminal_. `Super + Return` automatycznie wskaże terminal zainstalowany w ten sposób, a między zainstalowanymi terminalami możesz przełączać się w _Setup > Defaults > Terminal_.

## Tmux

Tmux dzieli jeden terminal na panele i okna (czyli karty) i utrzymuje je uruchomione w sesji po zamknięciu terminala. Działa tak samo niezależnie od terminala, a nawet na zdalnych hostach, więc gdy łączysz się z serwerem przez SSH, możesz zastosować to samo podejście.

`Super + Alt + Return` otwiera Tmux w nowym terminalu. Za pierwszym razem uruchamia sesję o nazwie Work. Zamknięcie tego terminala nie kończy sesji, a ten sam skrót klawiszowy od razu Cię do niej przywraca.

Większość skrótów Tmux zaczyna się od klawisza prefiksu: naciśnij `Ctrl + Space`, puść, a potem naciśnij następny klawisz. Czyli `Ctrl + Space`, a potem `s` pokazuje wszystkie aktywne sesje.

Omarchy zawiera ergonomicznie zoptymalizowaną konfigurację Tmux, która ma wiele skrótów do nauczenia się, więc miej [ściągawkę pod ręką](10-hotkeys.md#tmux) (`Super + Alt + K` pokazuje ją na ekranie).

## Funkcje układów Tmux

Ponieważ Tmux jest programowalny, jedno polecenie może zbudować cały układ. Omarchy zawiera cztery funkcje do popularnych układów programistycznych. Uruchamiaj je wewnątrz sesji Tmux. Krótka lista znajduje się w [funkcjach powłoki](28-shell-functions.md#dev-layouts).

`tdl [agent]` uruchamia trójdzielny, przypominający IDE interfejs z edytorem po lewej stronie, wybranym [agentem AI](32-ai.md) po prawej (na przykład `c` dla opencode albo `cx` dla Claude, albo `codex` dla OpenAI) i terminalem na dole.

Edytor to ten, na który wskazuje `$EDITOR`, więc najpierw wybierz Neovim (lub inny edytor terminalowy) w _Setup > Defaults > Editor_. Plain, domyślny w nowych instalacjach, otwiera się we własnym oknie zamiast w panelu.

Czyli `tdl c` uruchomi to (albo po prostu `ic`):

![Układ tdl: edytor po lewej, agent po prawej i terminal wzdłuż dołu](images/tmux-tdl.webp)

Możesz również uruchomić drugiego agenta za pomocą `tdl c cx` (opencode + claude) (albo po prostu `icx`):

![Układ tdl z dwoma agentami ułożonymi jeden nad drugim po prawej stronie](images/tmux-tdl2.webp)

Jest też `tds`, które uruchamia czterodzielny układ kwadratowy z Neovim u góry po lewej, podglądem diff na żywo u góry po prawej, terminalem u dołu po lewej i opencode u dołu po prawej. Wymaga Hunk z _Install > CLI_ oraz OpenCode z _Install > AI > CLI_.

Ten układ możesz również uruchomić dla każdego podkatalogu bieżącego katalogu za pomocą `tdlm [agent]`, a potem nawigować przy użyciu `Alt + 1/2/3/4/5/...`:

![Układ tdlm z jednym oknem tmux na każdy folder projektu](images/tmux-tdlm.webp)

Na koniec możesz uruchomić rój agentów za pomocą `tsl [panes] [command]`. Czyli `tsl 4 c` da Ci czterodzielną siatkę agentów opencode:

![Układ tsl z czterema agentami w siatce](images/tmux-tsl.webp)
