# Entwicklungstools

Omarchy ist zum Programmieren gemacht. Dieses Kapitel behandelt die Editoren, Sprachumgebungen, Docker und die Git-Tools, die entweder bereits installiert sind oder im Omarchy-Menü nur eine Auswahl entfernt sind.

## Alternative Editoren

Omarchy wird bei neuen Installationen mit [Plain](20-guis.md#plain) als Standardeditor und mit vorinstalliertem [Neovim](30-neovim.md) ausgeliefert, aber wenn du etwas Mainstreamigeres und Vertrauteres möchtest, öffne das Omarchy-Menü (`Super + Space`) und sieh dir die Optionen unter _Install > Editor_ an: VSCode, Grok Build (früher Cursor), Zed, Sublime Text, Helix, Vim und Emacs.

Wenn du dort nicht findest, was du suchst, sieh unter _Install > Package_ nach, ob es ein Arch-Paket dafür gibt, und falls nicht, versuch es unter _Install > AUR_, um in der AUR zu suchen, dem Arch User Repository mit von der Community erstellten Paketen. Siehe [andere Pakete](17-other-packages.md).

Der originale `vi`-Editor ist ebenfalls sofort verfügbar. Führe `vi filename` aus, um eine Datei im Terminal zu bearbeiten.

Ein Theme-Abgleich wird für `VSCode`, `Grok Build`, `VSCodium` und `Helix` angeboten.

Den systemweiten Standardeditor kannst du unter _Setup > Defaults > Editor_ festlegen.

## Umgebung

Omarchy unterstützt die Einrichtung einer ganzen Reihe von Entwicklungsumgebungen über den Bereich _Install > Development_ im Omarchy-Menü (`Super + Space`). Du findest dort natürlich _Ruby on Rails_, aber auch alle drei großen Laufzeitumgebungen für JavaScript (Node.js, Bun, Deno) sowie beliebte PHP-Frameworks wie Laravel und Symfony. Oh, und Go, Rust, Python, Java, Elixir (mit Phoenix), .NET, OCaml, Zig, Clojure und Scala gibt es auch. Es ist eine sehr breite Auswahl!

Die meisten dieser Umgebungen werden von [Mise](https://mise.jdx.dev/) verwaltet. Es ist ein Tool, mit dem du mehrere Versionen einer Programmiersprache auf derselben Maschine installieren und ausführen kannst. Es ist wie rbenv oder rvm für Ruby oder virtualenv für Python, aber es funktioniert für eine ganze Reihe verschiedener Umgebungen.

Um zum Beispiel Ruby selbst zu installieren, führst du `mise use -g ruby` aus, wodurch Ruby sowohl installiert als auch als globaler Standard festgelegt wird. Oder, wenn dein Projekt eine `.ruby-version`-Datei hat, kannst du einfach `mise i` im Stammverzeichnis dieses Projekts ausführen.

Mise verwaltet nur die Laufzeitumgebungen, die du über _Install > Development_ einrichtest oder selbst mit `mise use` einrichtest; Omarchy installiert von sich aus nichts darüber. `omarchy update` aktualisiert sie zusammen mit dem Rest von Omarchy, und der Alias `mup` aktualisiert nur die von Mise verwalteten Tools.

## Vorinstallierte CLI-Tools

`uv`, Node.js und `playwright-cli` (damit Agents einen Browser steuern können, unter Verwendung des installierten Chrome) werden als Pakete installiert mitgeliefert, und `omarchy update` hält sie zusammen mit dem Rest des Systems aktuell. [Hunk](https://github.com/modem-dev/hunk) sowie die CLIs für GitHub, Basecamp, Cloudflare und HEY sind unter _Install > CLI_ nur eine Auswahl entfernt, und [Coding-Agents](32-ai.md) unter _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) braucht kaum eine Einführung. Es ermöglicht dir, isolierte Container auszuführen, und Omarchy installiert alles, was nötig ist, um es gut auszuführen, einschließlich Docker selbst und [Docker Compose](https://docs.docker.com/compose/).

Auf der Kommandozeile führst du Docker mit `sudo` aus: `sudo docker ps`, `sudo docker compose up`. Die grafischen Tools, die mit Docker kommunizieren, wie die [Windows VM](24-windows-vm.md), fragen um Autorisierung, wenn sie sie benötigen.

Das liegt daran, dass dein Benutzer standardmäßig *nicht* in der Gruppe `docker` ist. Diese Gruppe ist effektiv passwortloser Root-Zugang: Alles in ihr kann `docker run -v /:/host` ausführen und die Maschine übernehmen, sodass ein einziges bösartiges Skript oder eine einzige Abhängigkeit, die als du ausgeführt wird, sonst nur einen Befehl von Root entfernt wäre.

Wenn du den Komfort möchtest, Docker ohne `sudo` auszuführen, und den Kompromiss verstehst, aktiviere es über _Setup > Security > Sudoless Docker_ (oder führe `omarchy setup security sudoless docker` aus), wodurch du nach einer Warnung zur Gruppe `docker` hinzugefügt wirst. Dann funktionieren einfaches `docker` und der Alias `d` ohne `sudo`.

Die gängigen Datenbanken für die lokale Entwicklung in Docker kannst du über _Install > Development > Docker DB_ im Omarchy-Menü einrichten.

## GitHub CLI

Die [GitHub CLI](https://cli.github.com/) ist `gh`, um vom Terminal aus mit Repositories, Issues und Pull Requests zu arbeiten. _Setup > Git_ installiert sie, wenn du dich dort bei GitHub anmeldest: Es öffnet GitHubs neue Token-Seite, auf der der Name deines Computers und die richtigen Scopes bereits ausgefüllt sind, sodass du den Token nur generieren und wieder einfügen musst. Oder installiere sie eigenständig über _Install > CLI > GitHub_. Dann klont `gh repo clone org/repo` ein Repository; führe `gh --help` aus, um ihre Befehle zu erkunden.

[Lazygit](29-tuis.md#lazygit) ist für die Arbeit mit Git selbst vorinstalliert.
