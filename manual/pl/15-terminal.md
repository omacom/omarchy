# Terminal

[Foot](https://codeberg.org/dnkl/foot) to domyślny terminal dla Omarchy. Jest szybki, lekki i zgodny nawet ze starymi komputerami. Nie obsługuje jednak natywnych kart ani podziałów.

Jeśli używasz Tmux, może ci to nie przeszkadzać, ale jeśli nie, w pełni obsługujemy również _Alacritty_, _Ghostty_ i _Kitty_ jako opcje. Wybierz swoją preferencję w _Install > Terminal_ w menu Omarchy.

Nowy terminal uruchamiasz za pomocą `Super + Return`. (To przypisanie będzie automatycznie wskazywać na dowolny Terminal, który zainstalowałeś przez _Install > Terminal_, a między zainstalowanymi terminalami możesz przełączać się w _Setup > Defaults > Terminal_.)

## Tmux

Tmux zapewnia spójny, programowalny interfejs dla paneli, okien (czyli kart) i wznawialnych sesji, niezależnie od twojego terminala. Działa nawet na zdalnych hostach, więc gdy łączysz się przez SSH z serwerem, możesz używać tego samego podejścia.

`Super + Alt + Return` otwiera Tmux w świeżym terminalu. Za pierwszym razem uruchamia sesję o nazwie Work; ponieważ Tmux jest procesem trwałym, zamknięcie tego terminala jej nie kończy, a ten sam skrót klawiszowy wraca cię prosto do niej. Naciśnij `Ctrl + Space` (nazywany klawiszem prefiksu), a następnie `s`, aby zobaczyć wszystkie swoje aktywne sesje.

Omarchy jest dostarczany z ergonomicznie zoptymalizowaną konfiguracją Tmux, która ma wiele przypisań klawiszy do nauczenia, więc miej [ściągawkę pod ręką](07-hotkeys.md#tmux).

## Funkcje układu Tmux

Ponieważ Tmux jest programowalny, możemy używać funkcji do tworzenia układów. Omarchy jest dostarczany z czterema różnymi funkcjami dla typowych układów deweloperskich.

`tdl [agent]` uruchamia trójdzielny interfejs przypominający IDE z edytorem po lewej, wybranym agentem AI po prawej (jak `c` dla opencode lub `cx` dla Claude lub `codex` dla OpenAI) oraz terminalem na dole. Edytorem jest to, na co wskazuje `$EDITOR`, więc najpierw wybierz Neovim (lub inny edytor terminalowy) w _Setup > Defaults > Editor_; Plain, domyślny na nowych instalacjach, otwiera się we własnym oknie zamiast w panelu.

Więc `tdl c` uruchomiłoby to (lub po prostu `ic`):

 ![tmux-tdl](images/tmux-tdl.webp)

Możesz też uruchomić drugiego agenta za pomocą `tdl c cx` (opencode + claude) (lub po prostu `icx`):

 ![tmux-tdl2](images/tmux-tdl2.webp)

Jest też `tds`, który uruchamia czterodzielny kwadrat z Neovim na górze po lewej, narzędziem obserwującym diff na żywo na górze po prawej, terminalem na dole po lewej i opencode na dole po prawej. Wymaga Hunk z _Install > CLI_ i OpenCode z _Install > AI > CLI_.

Możesz też uruchomić tę konfigurację układu dla każdego podkatalogu w bieżącym katalogu za pomocą `tdlm [agent]`, a następnie nawigować za pomocą `alt + 1/2/3/4/5/...`:

 ![tmux-tdlm](images/tmux-tdlm.webp)

Na koniec możesz uruchomić rój agentów za pomocą `tsl [panes] [command]`. Więc `tsl 4 c` da ci czterodzielną siatkę agentów opencode:

 ![tmux-tsl](images/tmux-tsl.webp)
