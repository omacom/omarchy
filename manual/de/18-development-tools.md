# Entwicklungswerkzeuge

## Alternative Editoren

Omarchy liefert Plain als Standard-Editor bei neuen Installationen und hat [Neovim](https://neovim.io/) vorinstalliert, aber wenn du etwas etwas Mainstreamigeres und Vertrauteres möchtest, kannst du das Omarchy Menu (`Super + Space`) aufrufen und dir die Optionen unter _Install > Editor_ ansehen. Dort haben wir VSCode, Grok Build (ehemals Cursor), Zed, Sublime Text, Helix, Vim und Emacs aufgeführt. Wenn du dort nicht findest, wonach du suchst, schau bei _Install > Package_ vorbei und sieh nach, ob es nicht in einem Arch-Paket enthalten ist (und falls nicht, versuch es mit _Install > AUR_, um im AUR nachzusehen).

Der ursprüngliche `vi`-Editor ist ebenfalls sofort einsatzbereit verfügbar. Führe `vi filename` aus, um eine Datei im Terminal zu bearbeiten.

Abgestimmte Themes werden für `VSCode`, `Grok Build`, `VSCodium` und `Helix` angeboten.

Du kannst den systemweiten Standard-Editor unter `Setup > Defaults > Editor` festlegen.

## Umgebung

Omarchy unterstützt das Einrichten einer ganzen Reihe von Entwicklungsumgebungen über den Bereich _Install > Development_ im Omarchy Menu (`Super + Space`). Dort findest du natürlich _Ruby on Rails_, aber auch alle drei großen Laufzeitumgebungen für JavaScript (Node.js, Bun, Deno) sowie beliebte PHP-Frameworks wie Laravel und Symfony. Oh, und Go, Rust, Python, Java, Elixir (mit Phoenix), .NET, OCaml, Zig, Clojure und Scala gibt es auch. Das ist eine sehr breite Auswahl!

Die Mehrheit dieser Umgebungen wird von [Mise](https://mise.jdx.dev/) verwaltet. Es ist ein Tool, mit dem du mehrere Versionen einer Programmiersprache auf derselben Maschine installieren und ausführen kannst. Es ist wie rbenv oder rvm für Ruby oder virtualenv für Python, funktioniert aber für eine ganze Reihe verschiedener Umgebungen.

Um zum Beispiel Ruby zu installieren, würdest du `mise use -g ruby` ausführen, wodurch Ruby sowohl installiert als auch als globaler Standard festgelegt wird. Oder, wenn dein Projekt eine .ruby-version-Datei hat, kannst du einfach `mise i` im Stammverzeichnis dieses Projekts ausführen.

## Vorinstallierte CLI-Tools

`uv`, Node.js und `playwright-cli` (damit Agenten einen Browser steuern können, unter Verwendung des installierten Chrome) sind als Pakete installiert, und `omarchy update` hält sie zusammen mit dem restlichen System aktuell. [Hunk](https://github.com/modem-dev/hunk) und die GitHub-, Basecamp-, Cloudflare- und HEY-CLIs sind unter _Install > CLI_ nur eine Auswahl entfernt, und [Coding-Agents](17-ai.md) unter _Install > AI > CLI_.

mise verwaltet nur die Laufzeitumgebungen, die du über _Install > Development_ einrichtest; Omarchy installiert von sich aus nichts darüber. Führe `omarchy update` aus, um sie zusammen mit dem Rest von Omarchy zu aktualisieren; der `mup`-Alias aktualisiert nur die von mise verwalteten Tools. Um ein weiteres Tool zu deiner eigenen Konfiguration hinzuzufügen, verwende `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) braucht kaum eine Einführung. Es ermöglicht dir, isolierte Container auszuführen, und Omarchy installiert alles, was nötig ist, um es gut zu betreiben, einschließlich Docker selbst und [Docker Compose](https://docs.docker.com/compose/).

Standardmäßig ist dein Benutzer *nicht* in der `docker`-Gruppe. Diese Gruppe ist effektiv passwortloser root — alles in ihr kann `docker run -v /:/host` ausführen und die Maschine übernehmen — sodass ein einziges bösartiges Skript oder eine einzige Abhängigkeit, die als du läuft, sonst nur einen Befehl von root entfernt wäre. Auf der Kommandozeile führst du Docker also mit `sudo` aus (`sudo docker ps`, `sudo docker compose up`), und die grafischen Tools, die mit dem Daemon kommunizieren — die Windows VM — fragen bei Bedarf um Autorisierung. Wenn du den Komfort eines gruppenlosen Setups zurückhaben möchtest und den Kompromiss verstehst, aktiviere es unter **Setup > Security > Sudoless Docker** (oder führe `omarchy-setup-security-sudoless-docker` aus), wodurch du nach einer Warnung zur `docker`-Gruppe hinzugefügt wirst; dann funktionieren das einfache `docker` und der `d`-Alias wieder ohne `sudo`.

Du kannst die gängigen Datenbanken für die lokale Entwicklung in Docker über _Install > Development > Docker DB_ im Omarchy-Menü einrichten.

## GitHub CLI

Die [GitHub CLI](https://cli.github.com/) ist `gh`, um vom Terminal aus mit Repositories, Issues und Pull Requests zu arbeiten. _Setup > Git_ installiert sie, wenn du dich dort bei GitHub anmeldest: Es öffnet GitHubs Seite für neue Token mit dem Namen deines Computers und den richtigen Scopes bereits ausgefüllt, sodass du den Token nur erzeugen und wieder einfügen musst. Oder installiere sie separat über _Install > CLI > GitHub_. Dann klont `gh repo clone org/repo` ein Repository; führe `gh --help` aus, um ihre Befehle zu erkunden.

[Lazygit](https://github.com/jesseduffield/lazygit) ist für die Arbeit mit Git selbst vorinstalliert.
