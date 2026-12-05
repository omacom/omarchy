# Shell-Tools

Zusätzlich zu den standardmäßigen Linux-Tools liefert Omarchy auch einen Haufen verbesserter Shell-Tools mit. Hier sind die wichtigsten.

## fzf

[fzf](https://junegunn.github.io/fzf/) bietet dir Fuzzy-Suche für Dateien über den Alias `ff`. Gehe in ein beliebiges Verzeichnis, tippe `ff`, und du kannst dich per Fuzzy-Suche zu jeder Datei in diesem Verzeichnisbaum vorarbeiten, während du auf der rechten Seite eine Vorschau der Dateien siehst, auf die du die Auswahl eingrenzt.

Mit `Ctrl + R` kannst du fzf verwenden, um deinen Befehlsverlauf per Fuzzy-Suche zu durchsuchen.

Neovim hat dieselbe Art von Fuzzy-Dateisuche eingebaut, auf `Space Space`.

Das vollständige Handbuch findest du über `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) ist ein Ersatz für cd. Es merkt sich die Verzeichnisse, in denen du warst, damit du beim nächsten Mal leichter wieder dorthin springen kannst. Angenommen, du machst einmal `cd ~/.config/omarchy`. Beim nächsten Mal kannst du einfach `cd omarchy` machen (oder sogar nur `cd oma`), und Zoxide bringt dich direkt dorthin.

Das vollständige Handbuch findest du über `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) durchsucht die Inhalte von Dateien mit `rg <pattern> <path>`, zum Beispiel mit `rg Controller app/`, um alle Erwähnungen von `Controller` im Verzeichnis app zu finden.

Dieses Tool wird auch von Neovim verwendet, wenn du `Space S G` tippst.

Das vollständige Handbuch findest du über `man rg`.

## eza

[eza](https://eza.rocks/) ist ein Ersatz für ls. Es gibt dir Verzeichnisauflistungen mit mehr Informationen, Farbe und Icons. Standardmäßig wurde eza als ls aliasiert. Du kannst auch `lt` verwenden, um eine Auflistung mit zwei Ebenen Verschachtelung zu erhalten. `lsa` gibt dir eine Auflistung einschließlich versteckter Dateien. Und `lta` eine verschachtelte Auflistung mit versteckten Dateien.

Das vollständige Handbuch findest du über `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) ist ein einfacher zu verwendender Ersatz für `find`. Verwende `fd person.rb`, um eine Datei namens `person.rb` im aktuellen Verzeichnisbaum zu finden. `fd person.rb /` durchsucht das gesamte Dateisystem. `fd person.rb / -H` durchsucht das gesamte Dateisystem, einschließlich versteckter Verzeichnisse.

Das vollständige Handbuch findest du über `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) ist `cat` mit Syntaxhervorhebung, Zeilennummern und Paging. Führe `bat somefile.rb` aus, und du wirst sehen, warum es schwer ist, wieder zurückzugehen. Es erledigt auch an anderer Stelle unauffällig Arbeit für dich: Es färbt deine Manpages ein und rendert die Vorschauen in `ff`.

Das vollständige Handbuch findest du über `man bat`.

## tldr

[tldr](https://tldr.sh/) ist das Gegenmittel gegen Manpages, die mit drei Bildschirmen Geschichte beginnen, bevor sie dir ein einziges Beispiel zeigen. `tldr tar` gibt dir die Handvoll Aufrufe, die du tatsächlich wolltest.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) lädt Videos von YouTube und Hunderten anderer Websites herunter. `yt-dlp <url>` schnappt sich die beste verfügbare Qualität ins aktuelle Verzeichnis.

Das vollständige Handbuch findest du über `man yt-dlp`.

## try

[try](https://github.com/tobi/try) macht es einfach, Programmierexperimente mit Verzeichnissen mit Datumsstempel zu verwalten. Alle Experimente liegen in `~/Work/tries`, und du kannst über `try` auf sie zugreifen.

Omarchy fügt das `bin/`-Verzeichnis eines Projekts nicht automatisch zu `PATH` hinzu. Führe vertrauenswürdige projektlokale Tools mit einem expliziten relativen Pfad aus, wie etwa `bin/rails` oder `./bin/dev`.
