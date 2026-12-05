# Shell-Funktionen

Omarchy bringt eine Reihe von Shell-Funktionen mit, um häufige Aufgaben zu vereinfachen und umständliche Parameteraufrufe zu kapseln.

## Komprimierung

- `compress [file/dir]`: Erstelle ein tar.gz-Archiv aus der Datei/dem Verzeichnis.
- `decompress [file.tar.gz]`: Entpacke eine tar.gz-Datei.

## Laufwerke

- `iso2sd [image.iso]`: Erstelle ein bootfähiges Laufwerk auf einer SD-Karte unter Verwendung der angegebenen iso-Datei und interaktiver Auswahl des Laufwerks.
- `format-drive [device] [name]`: Formatiere eine gesamte Festplatte mit einer einzigen exFAT-Partition (die auch unter Windows und macOS funktioniert). Führe den Befehl ohne Argumente aus, um die verfügbaren Laufwerke zu sehen. Vorsicht!

## Dev-Layouts

Sofort einsetzbare Multi-Pane-Layouts für die Entwicklung in tmux:

- `tdl [ai]`: Erstelle ein Tmux Dev Layout mit deinem Editor, einem KI-Agenten und einem Terminal. Verwende die Agent-Aliase, wie `tdl c` für opencode oder `tdl cx` für Claude Code, oder übergib einen zweiten Agenten, um beide auszuführen, wie `tdl c cx`. Lege einen Terminal-Editor wie Neovim unter _Setup > Defaults > Editor_ fest, um ihn im linken Pane zu erhalten; Plain öffnet sich in einem eigenen Fenster.
- `tds`: Erstelle ein Tmux Dev Square mit Neovim, Diff-Überwachung (über `hunk diff --watch`), Terminal und opencode. Installiere zuerst Hunk über _Install > CLI_ und OpenCode über _Install > AI > CLI_.
- `tdlm [ai]`: Erstelle ein `tdl`-Fenster für jedes Unterverzeichnis im aktuellen Verzeichnis.
- `tsl [count] [command]`: Erstelle einen Schwarm von Panes, die in einem Raster angeordnet sind und alle denselben Befehl ausführen (ideal für KI-Agenten).

Dieselben Layouts sind für Herdr als `hdl`, `hds`, `hdlm` und `hsl` verfügbar.

## Git-Worktrees

- `ga [branch]`: Erstelle einen neuen Worktree und Branch neben dem aktuellen Repository und wechsle direkt hinein.
- `gd`: Entferne den aktuellen Worktree und seinen Branch (fragt zuerst nach einer Bestätigung).

## Rsync-Watcher

- `rsw [source] [destination]`: Starte einen Watcher im Hintergrund, der die Quelle bei jeder Änderung per rsync zum Ziel synchronisiert. Das Ziel kann ein Remote-Host sein, wie `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw`: Liste alle aktiven Watcher auf.
- `dsw`: Stoppe alle aktiven Watcher.

## SSH-Portforwarding

Ideal für Webentwicklung mit localhost-Secure-Context-Rechten gegen eine Remote-Maschine.

- `fip`: Leite einen oder mehrere Ports von einem Remote-Host per SSH an localhost weiter.
- `dip`: Trenne einen oder mehrere weitergeleitete Ports.
- `lip`: Liste alle aktiven SSH-Portweiterleitungen auf.

Angenommen, du startest einen Dev-Server auf Port `3000` auf einer Maschine, die als `nyc-dev` erreichbar ist, dann kannst du `fip nyc-dev 3000` ausführen, um diesen Port weiterzuleiten, sodass `localhost:3000` tatsächlich `nyc-dev:3000` erreicht, aber ohne dass SSL-Zertifikate nötig wären, um den Secure Context herzustellen, der zum Testen von Web Sockets oder Ähnlichem benötigt wird.

## SSH-Wiederverbindung

`ssh` selbst ist in eine Funktion eingebettet, die das Terminal bereinigt, wenn eine Verbindung abbricht, während ein Remote-tmux, Herdr oder Editor es beansprucht hat, und sich dann automatisch wieder verbindet, wenn eine interaktive Sitzung abbricht (Ctrl-C stoppt die Retry-Schleife).
