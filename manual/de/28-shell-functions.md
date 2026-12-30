# Shell-Funktionen

Omarchy bringt eine Reihe von Shell-Funktionen mit: kurze Befehle, die du im Terminal eingibst, um häufige Aufgaben zu vereinfachen und umständliche Parameteraufrufe einzupacken.

## Komprimierung

- `compress [file/dir]`: Erstelle ein tar.gz-Archiv aus der Datei/dem Verzeichnis.
- `decompress [file.tar.gz]`: Entpacke eine tar.gz-Datei.

## Laufwerke

- `iso2sd [image.iso]`: Erstelle ein bootfähiges Laufwerk auf einer SD-Karte mit der angegebenen iso-Datei und wähle das Laufwerk interaktiv aus.
- `format-drive [device] [name]`: Formatiere eine gesamte Festplatte mit einer einzigen exFAT-Partition (die auch unter Windows und macOS funktioniert). Führe den Befehl ohne Argumente aus, um die verfügbaren Laufwerke zu sehen. Sei vorsichtig!

## Dev-Layouts

Sofortige Entwicklungs-Layouts mit mehreren Panes für Tmux. Siehe [Tmux-Layout-Funktionen](25-terminal.md#tmux-layout-functions), um zu sehen, wie jedes einzelne aussieht.

- `tdl [ai]`: Erstelle ein Tmux Dev Layout mit deinem Editor, einem AI Agent und einem Terminal. Verwende die Agent-Aliase, wie `tdl c` für opencode oder `tdl cx` für Claude Code, oder übergib einen zweiten Agent, um beide auszuführen, wie `tdl c cx`. Lege unter _Setup > Defaults > Editor_ einen Terminal-Editor wie Neovim fest, um ihn im linken Pane zu erhalten; Plain öffnet sich in einem eigenen Fenster.
- `tds`: Erstelle ein Tmux Dev Square mit Neovim, Diff-Beobachtung (über `hunk diff --watch`), Terminal und opencode. Installiere zuerst Hunk über _Install > CLI_ und OpenCode über _Install > AI > CLI_.
- `tdlm [ai]`: Erstelle ein `tdl`-Fenster für jedes Unterverzeichnis im aktuellen Verzeichnis.
- `tsl [count] [command]`: Erstelle einen Schwarm von Panes, die in einem Raster gekachelt sind und alle denselben Befehl ausführen (ideal für AI Agents).

Dieselben Layouts sind für [Herdr](29-tuis.md#herdr) als `hdl`, `hds`, `hdlm` und `hsl` verfügbar.

## Git-Worktrees

Ein Worktree ist ein zweiter Checkout desselben Repositorys in einem eigenen Verzeichnis, sodass du an zwei Branches gleichzeitig arbeiten kannst.

- `ga [branch]`: Erstelle einen neuen Worktree und Branch neben dem aktuellen Repository und springe direkt hinein.
- `gd`: Entferne den aktuellen Worktree und seinen Branch (fragt zuerst nach einer Bestätigung).

## Rsync-Watcher

- `rsw [source] [destination]`: Starte einen Watcher im Hintergrund, der die Quelle bei jeder Änderung per rsync zum Ziel synchronisiert. Das Ziel kann ein entfernter Host sein, wie `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Liste alle aktiven Watcher auf.
- `dsw`: Stoppe alle aktiven Watcher.

## SSH-Portweiterleitung

Ideal, um Webentwicklung mit Secure-Context-Rechten für localhost gegenüber einer entfernten Box zu betreiben.

- `fip`: Leite einen oder mehrere Ports von einem entfernten Host über SSH an localhost weiter.
- `dip`: Trenne einen oder mehrere weitergeleitete Ports.
- `lip`: Liste alle aktiven SSH-Portweiterleitungen auf.

Angenommen, du startest einen Dev-Server auf Port `3000` auf einer Maschine, die als `nyc-dev` erreichbar ist, dann kannst du `fip nyc-dev 3000` ausführen, um diesen Port weiterzuleiten, sodass `localhost:3000` tatsächlich `nyc-dev:3000` erreicht, aber ohne dass SSL-Zertifikate nötig wären, um den sicheren Kontext herzustellen, der zum Testen von WebSockets oder Ähnlichem gebraucht wird.

## SSH-Wiederverbindung

`ssh` selbst ist in eine Funktion verpackt, die das Terminal bereinigt, wenn eine Verbindung stirbt, während ein entferntes Tmux, Herdr oder ein Editor es beansprucht hat, und die dann automatisch wieder verbindet, wenn eine interaktive Sitzung abbricht (`Ctrl + C` stoppt die Wiederholungsschleife).
