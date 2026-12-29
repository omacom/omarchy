# Funkcje powłoki

Omarchy zawiera zestaw funkcji powłoki, które upraszczają typowe zadania i ukrywają zawiłe wywołania z parametrami.

## Kompresja

- `compress [file/dir]`: Tworzy archiwum tar.gz z pliku/katalogu.
- `decompress [file.tar.gz]`: Rozpakowuje plik tar.gz.

## Dyski

- `iso2sd [image.iso]`: Tworzy bootowalny dysk na karcie SD z podanego pliku iso, z interaktywnym wyborem dysku.
- `format-drive [device] [name]`: Formatuje cały dysk z jedną partycją exFAT (która działa też w Windows i macOS). Uruchom to bez argumentów, aby zobaczyć dostępne dyski. Uważaj!

## Układy deweloperskie

Natychmiastowe, wielopanelowe układy deweloperskie dla tmux:

- `tdl [ai]`: Tworzy Tmux Dev Layout z twoim edytorem, agentem AI i terminalem. Używaj aliasów agentów, np. `tdl c` dla opencode lub `tdl cx` dla Claude Code, albo podaj drugiego agenta, aby uruchomić obu, np. `tdl c cx`. Ustaw edytor terminalowy, taki jak Neovim, w _Setup > Defaults > Editor_, aby mieć go w lewym panelu; Plain otwiera się we własnym oknie.
- `tds`: Tworzy Tmux Dev Square z Neovim, obserwowaniem diffów (przez `hunk diff --watch`), terminalem i opencode. Najpierw zainstaluj Hunk z _Install > CLI_ oraz OpenCode z _Install > AI > CLI_.
- `tdlm [ai]`: Tworzy okno `tdl` dla każdego podkatalogu w bieżącym katalogu.
- `tsl [count] [command]`: Tworzy rój paneli ułożonych w siatkę, z których wszystkie uruchamiają to samo polecenie (świetne dla agentów AI).

Te same układy są dostępne dla Herdr jako `hdl`, `hds`, `hdlm` i `hsl`.

## Drzewa robocze Git

- `ga [branch]`: Tworzy nowe drzewo robocze i gałąź obok bieżącego repozytorium i przeskakuje do niego.
- `gd`: Usuwa bieżące drzewo robocze i jego gałąź (najpierw prosi o potwierdzenie).

## Watchery Rsync

- `rsw [source] [destination]`: Uruchamia w tle watchera, który rsyncuje źródło do miejsca docelowego przy każdej zmianie. Miejscem docelowym może być zdalny host, np. `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Wyświetla listę wszystkich aktywnych watcherów.
- `dsw`: Zatrzymuje wszystkie aktywne watchery.

## Przekierowanie portów SSH

Idealne do tworzenia aplikacji webowych z uprawnieniami secure context dla localhost w połączeniu ze zdalną maszyną.

- `fip`: Przekierowuje jeden lub więcej portów ze zdalnego hosta na localhost przez SSH.
- `dip`: Odłącza jeden lub więcej przekierowanych portów.
- `lip`: Wyświetla listę wszystkich aktywnych przekierowań portów SSH.

Załóżmy, że uruchamiasz serwer deweloperski na porcie `3000` na maszynie dostępnej jako `nyc-dev`; wtedy możesz uruchomić `fip nyc-dev 3000`, aby przekierować ten port, dzięki czemu `localhost:3000` faktycznie dociera do `nyc-dev:3000`, ale bez potrzeby certyfikatów SSL do ustanowienia bezpiecznego kontekstu wymaganego do testowania web socketów i tym podobnych.

## Ponowne łączenie SSH

Sam `ssh` jest opakowany w funkcję, która czyści terminal, jeśli połączenie umrze, gdy przejął go zdalny tmux, Herdr lub edytor, a następnie automatycznie łączy się ponownie, gdy sesja interaktywna zostanie zerwana (Ctrl-C zatrzymuje pętlę ponownych prób).
