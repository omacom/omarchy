# Neovim

[Neovim](https://neovim.io/) ist ein tastaturgesteuerter Texteditor, der im Terminal läuft. Er ist bei Neuinstallationen nicht der Standardeditor (das ist [Plain](20-guis.md#plain)), aber er ist mit einem kompletten Setup installiert, dem Paket `omarchy-nvim`, das liebevoll abgestimmt wurde, um das Beste zu zeigen, was direkt nach der Installation möglich ist. Ohne dass du eine einzige Zeile Konfiguration schreiben musst! Er basiert auf [LazyVim](https://www.lazyvim.org/), einer Distribution von Neovim-Plugins und -Konfigurationen. Er ist großartig.

Neovim ist eine moderne Implementierung von [dem vi-Editor](<https://en.wikipedia.org/wiki/Vi_(text_editor)>), der bereits 1976 von Bill Joy geschaffen wurde. Er ist ein modaler Editor, bei dem Einfügemodus und Befehlsmodus getrennt sind, und er ist eine Art Superkraft, sobald du auch nur einen Teil der unglaublich umfangreichen Tastaturbefehle gelernt hast. Aber die Lernkurve ist auch ziemlich steil!

## Neovim starten

Es ist normalerweise am einfachsten, Neovim vom Terminal aus zu steuern, indem du in das Verzeichnis navigierst, in dem du arbeiten möchtest, und `n` eingibst. `n` ist das Alias für `nvim`, das standardmäßig das aktuelle Verzeichnis öffnet. Du kannst eine einzelne Datei mit `n myfile.txt` öffnen.

`Super + Shift + N` startet deinen Standardeditor, was bei Neuinstallationen Plain ist. Wähle Neovim unter _Setup > Defaults > Editor_, damit stattdessen Neovim startet.

## vim lernen

Wenn du völlig neu bei der Bearbeitung im vim-Stil bist, empfehle ich dir [ThePrimeagens Vim As Your Editor-Reihe](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) auf YouTube. Die bringt dir die Grundlagen bei. Sei dir nur bewusst, dass es im Gegensatz zu vertrauteren Mainstream-Editoren länger dauern wird, bis du grundlegende Fertigkeiten mit vim erlangst. Aber sobald du sie hast, ist der Lohn auch größer.

Wenn du die grundlegende vim-Sprache lernen willst, habe ich über [die dreiteilige Syntax](https://world.hey.com/dhh/wonderful-vi-a1d034d3) geschrieben und darüber, wie man diese krassen Combo-Moves hinbekommt!

Neovim ist im Grunde unendlich konfigurierbar. Wenn du wirklich ausflippen willst, kannst du deine eigene Neovim-Konfiguration von Grund auf erstellen. Es gibt einen großartigen Kurs von [Typecraft zum Einrichten von Neovim von Grund auf](https://www.youtube.com/watch?v=zHTeCSVAFNY). Und [ThePrimeagen hat ebenfalls einen](https://www.youtube.com/watch?v=w7i4amO_zaE).

## LazyVim-Grundlagen

Ich werde dir vim in dieser kurzen Einführung nicht beibringen, aber ich kann dir einige Grundlagen von LazyVim zeigen und wie du dich zurechtfindest.

Zuerst hat Neovim die Idee der Leader-Taste. Das ist im Grunde das Tor zu allen Befehlen. LazyVim hat sie auf `Space` gesetzt. Drücke sie also einfach, warte eine Sekunde, und du wirst eine Menge Optionen sehen, die inline erklärt werden.

Hier sind einige grundlegende Befehle, die ich ständig verwende:

- `Space Space` - Per Fuzzy-Suche eine beliebige Datei im aktuellen Verzeichnis finden.
- `Space S G` - Mit grep alle Dateien mit einer Vorschau durchsuchen.
- `Space E` - Den Dateibaum ein-/ausschalten.
- `Ctrl + W W` - Zwischen dem Dateibaum und dem Editor hin- und herwechseln.
- `Shift + H` - Zwischen den geöffneten Tabs (vim nennt sie Buffer) nach links wechseln.
- `Shift + L` - Zwischen den geöffneten Tabs nach rechts wechseln.
- `Space B D` - Einen Tab schließen.
- `Space B O` - Alle anderen Tabs außer dem aktuellen schließen.
- `Space G G` - LazyGit in einem schwebenden Bereich aus dem aktuellen Verzeichnis starten.
- `Space U W` - Weichen Zeilenumbruch umschalten.

Während du im Dateibaum bist (`Space E`, um ihn einzublenden, `Ctrl + W W`, um dorthin zu wechseln), kannst du mit `a` eine neue Datei oder mit `A` ein neues Verzeichnis hinzufügen. Drücke `?`, während du im Baum bist, um alle Befehle zu sehen.

Du kannst alle möglichen Befehle auf [der LazyVim-Keymaps-Seite](https://www.lazyvim.org/keymaps) sehen, und die oben genannten stehen auch in der [Hotkeys](10-hotkeys.md#neovim-w-lazyvim)-Referenz.

## Neovim für sudo-Bearbeitungen verwenden

Wenn du Dateien bearbeiten musst, die du nur als Administrator (root) ändern kannst, führe `sudoedit /etc/sudoers.d/00-sudo-only-file` aus. Dadurch wird dein Standardeditor geöffnet, also stelle Neovim unter _Setup > Defaults > Editor_ ein, wenn du ihn dort mit all deinen Plugins haben möchtest.
