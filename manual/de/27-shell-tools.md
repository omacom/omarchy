# Shell-Werkzeuge

Zusätzlich zu den standardmäßigen Linux-Werkzeugen liefert Omarchy auch einen Haufen verbesserter Werkzeuge für die Shell mit, die Kommandozeile, in die du im Terminal tippst. Hier sind die wichtigsten.

| Werkzeug | Was es tut |
| --- | --- |
| `ff` (fzf) | Dateien per Fuzzy-Suche finden |
| `cd` (Zoxide) | Zu Verzeichnissen springen, in denen du schon warst |
| `rg` (ripgrep) | Die Inhalte von Dateien durchsuchen |
| `ls` (eza) | Verzeichnisse auflisten |
| `fd` | Dateien nach Namen finden |
| `bat` | Eine Datei mit Syntaxhervorhebung anzeigen |
| `tldr` | Kurze Beispiele für jeden Befehl |
| `yt-dlp` | Video herunterladen |
| `try` | Programmierexperimente in Ordnung halten |

## fzf

[fzf](https://junegunn.github.io/fzf/) bietet dir Fuzzy-Suche nach Dateien über das Alias `ff`. Gehe in ein beliebiges Verzeichnis, tippe `ff`, und du kannst dich per Fuzzy-Suche zu jeder Datei in diesem Baum vorarbeiten, während du auf der rechten Seite eine Vorschau der Dateien siehst, auf die du die Auswahl eingrenzt.

Du kannst mit `Ctrl + R` fzf nutzen, um deine Befehlshistorie per Fuzzy-Suche zu durchsuchen.

Neovim hat dieselbe Art von Fuzzy-Dateisuche eingebaut, auf `Space Space`.

Das vollständige Handbuch findest du über `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) ist ein Ersatz für cd. Es merkt sich die Verzeichnisse, in denen du warst, damit du nächstes Mal leichter zu ihnen springen kannst. Angenommen, du machst einmal `cd ~/.config/omarchy`. Nächstes Mal kannst du einfach `cd omarchy` machen (oder sogar nur `cd oma`), und Zoxide bringt dich direkt dorthin.

Das vollständige Handbuch findest du über `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) durchsucht die Inhalte von Dateien mit `rg <pattern> <path>`, wie `rg Controller app/`, um alle Erwähnungen von `Controller` im Verzeichnis app zu finden.

Dieses Werkzeug wird auch von Neovim verwendet, wenn du `Space S G` tippst.

Das vollständige Handbuch findest du über `man rg`.

## eza

[eza](https://eza.rocks/) ist ein Ersatz für ls. Es gibt dir Verzeichnisauflistungen mit mehr Informationen, Farbe und Icons. Standardmäßig ist eza als ls aliasiert. Du kannst auch `lt` verwenden, um eine Auflistung mit zwei Ebenen Verschachtelungstiefe zu bekommen. `lsa` gibt dir eine Auflistung inklusive versteckter Dateien. Und `lta` eine verschachtelte Auflistung mit versteckten Dateien.

Das vollständige Handbuch findest du über `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) ist ein einfacher zu bedienender Ersatz für `find`. Verwende `fd person.rb`, um eine Datei namens `person.rb` im aktuellen Baum zu finden. `fd person.rb /` durchsucht das gesamte Dateisystem. `fd person.rb / -H` durchsucht das gesamte Dateisystem, inklusive versteckter Verzeichnisse.

Das vollständige Handbuch findest du über `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) ist `cat` mit Syntaxhervorhebung, Zeilennummern und Paging. Führe `bat somefile.rb` aus, und du wirst sehen, warum es schwer ist, zurückzugehen. Es erledigt auch anderswo still Arbeit für dich: Es ist das, was deine Man-Pages einfärbt (die Handbücher, die du mit `man` öffnest), und das, was die Vorschauen in `ff` rendert.

Das vollständige Handbuch findest du über `man bat`.

## tldr

[tldr](https://tldr.sh/) ist das Gegenmittel zu Man-Pages, die mit drei Bildschirmen Geschichte eröffnen, bevor sie dir ein einziges Beispiel zeigen. `tldr tar` gibt dir die Handvoll Aufrufe, die du tatsächlich wolltest.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) lädt Video von YouTube und Hunderten anderer Websites herunter. `yt-dlp <url>` schnappt sich die beste verfügbare Qualität ins aktuelle Verzeichnis.

Das vollständige Handbuch findest du über `man yt-dlp`.

## try

[try](https://github.com/tobi/try) macht es einfach, Programmierexperimente mit Verzeichnissen mit Datumsstempel zu verwalten. Alle Experimente leben in `~/Work/tries`, und du kannst über `try` darauf zugreifen.

## bin-Verzeichnisse in Projekten

Omarchy fügt das `bin/`-Verzeichnis eines Projekts nicht automatisch zu `PATH` hinzu. Führe vertrauenswürdige projektlokale Werkzeuge mit einem expliziten relativen Pfad aus, wie `bin/rails` oder `./bin/dev`.
