# Entwicklungswerkzeuge

## Alternative Editoren

Omarchy liefert Plain als Standardeditor auf neuen Installationen aus und hat [Neovim](https://neovim.io/) vorinstalliert, aber wenn du etwas Mainstreamigeres und Vertrauteres möchtest, kannst du das Omarchy-Menü (`Super + Space`) aufrufen und dir die Optionen unter _Install > Editor_ ansehen. Dort sind VSCode, Cursor, Zed, Sublime Text, Helix, Vim und Emacs aufgeführt. Wenn du nicht findest, wonach du suchst, schau unter _Install > Package_ nach und sieh, ob es nicht in einem Arch-Paket enthalten ist (und wenn nicht, versuche _Install > AUR_, um im AUR nachzusehen).

Der originale `vi`-Editor ist ebenfalls sofort verfügbar. Führe `vi filename` aus, um eine Datei im Terminal zu bearbeiten.

Ein Theme-Abgleich wird für `VSCode`, `Cursor`, `VSCodium` und `Helix` angeboten.

Du kannst den systemweiten Standardeditor unter `Setup > Defaults > Editor` festlegen.

## Umgebung

Omarchy unterstützt die Einrichtung einer ganzen Reihe von Entwicklungsumgebungen über den Bereich _Install > Development_ des Omarchy-Menüs (`Super + Space`). Du findest dort natürlich _Ruby on Rails_, aber auch alle drei großen Laufzeitumgebungen für JavaScript (Node.js, Bun, Deno) sowie beliebte PHP-Frameworks wie Laravel und Symfony. Oh, und Go, Rust, Python, Java, Elixir (mit Phoenix), .NET, OCaml, Zig, Clojure und Scala gibt es auch. Es ist eine sehr breite Auswahl!

Die meisten dieser Umgebungen werden von [Mise](https://mise.jdx.dev/) verwaltet. Es ist ein Werkzeug, mit dem du mehrere Versionen einer Programmiersprache auf derselben Maschine installieren und ausführen kannst. Es ist wie rbenv oder rvm für Ruby oder virtualenv für Python, aber es funktioniert für eine ganze Reihe verschiedener Umgebungen.

Um zum Beispiel Ruby zu installieren, würdest du `mise use -g ruby` ausführen, wodurch Ruby sowohl installiert als auch als globaler Standard festgelegt wird. Oder, wenn dein Projekt eine .ruby-version-Datei hat, kannst du einfach `mise i` im Stammverzeichnis dieses Projekts ausführen.

## Vorinstallierte CLI-Werkzeuge

`uv`, Node.js und `playwright-cli` (damit Agenten einen Browser steuern können, unter Verwendung des installierten Chrome) sind als Pakete installiert, und `omarchy update` hält sie zusammen mit dem Rest des Systems aktuell. [Hunk](https://github.com/modem-dev/hunk) und die CLIs für GitHub, Basecamp, Cloudflare und HEY sind unter _Install > CLI_ nur eine Auswahl entfernt, und [Coding-Agenten](17-ai.md) unter _Install > AI > CLI_.

mise verwaltet nur die Laufzeitumgebungen, die du über _Install > Development_ einrichtest; Omarchy installiert von sich aus nichts darüber. Führe `omarchy update` aus, um sie zusammen mit dem Rest von Omarchy zu aktualisieren; der Alias `mup` aktualisiert nur die von mise verwalteten Werkzeuge. Um ein weiteres Werkzeug zu deiner eigenen Konfiguration hinzuzufügen, verwende `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) braucht kaum eine Einführung. Es ermöglicht dir, isolierte Container auszuführen, und Omarchy installiert alles, was nötig ist, um es gut zu betreiben, einschließlich Docker selbst und [Docker Compose](https://docs.docker.com/compose/).

Standardmäßig ist dein Benutzer *nicht* in der Gruppe `docker`. Diese Gruppe ist effektiv passwortloses root — alles in ihr kann `docker run -v /:/host` ausführen und die Maschine übernehmen — also wäre ein einziges bösartiges Skript oder eine Abhängigkeit, die als du läuft, sonst nur einen Befehl von root entfernt. Auf der Kommandozeile führst du Docker daher mit `sudo` aus (`sudo docker ps`, `sudo docker compose up`), und die grafischen Werkzeuge, die mit dem Daemon kommunizieren — die Windows VM — fragen bei Bedarf um Autorisierung. Wenn du den Komfort einer Einrichtung ohne Gruppe zurückhaben möchtest und den Kompromiss verstehst, aktiviere ihn über **Setup > Security > Sudoless Docker** (oder führe `omarchy-setup-security-sudoless-docker` aus), wodurch du nach einer Warnung zur Gruppe `docker` hinzugefügt wirst; dann funktionieren einfaches `docker` und der Alias `d` wieder ohne `sudo`.

Du kannst die gängigen Datenbanken für die lokale Entwicklung in Docker über _Install > Development > Docker DB_ im Omarchy-Menü einrichten.

## GitHub CLI

Die [GitHub CLI](https://cli.github.com/) ist `gh`, um vom Terminal aus mit Repositories, Issues und Pull Requests zu arbeiten. _Setup > Git_ installiert sie, wenn du dich dort bei GitHub anmeldest: Es öffnet GitHubs Seite für neue Token mit dem Namen deines Computers und den richtigen Scopes bereits ausgefüllt, sodass du den Token nur noch erzeugen und wieder einfügen musst. Oder installiere sie eigenständig über _Install > CLI > GitHub_. Dann klont `gh repo clone org/repo` ein Repository; führe `gh --help` aus, um ihre Befehle zu entdecken.

[Lazygit](https://github.com/jesseduffield/lazygit) ist für die Arbeit mit Git selbst vorinstalliert.
