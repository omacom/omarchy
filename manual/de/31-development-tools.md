# Entwicklungswerkzeuge

Omarchy ist zum Programmieren gemacht. Dieses Kapitel behandelt die Editoren, Sprachumgebungen, Docker- und Git-Werkzeuge, die entweder bereits installiert sind oder im Omarchy-Menü nur eine Auswahl entfernt sind.

## Alternative Editoren

Omarchy wird bei Neuinstallationen mit [Plain](20-guis.md#plain) als Standardeditor ausgeliefert und hat [Neovim](30-neovim.md) vorinstalliert, aber wenn du etwas Mainstreamigeres und Vertrauteres möchtest, öffne das Omarchy-Menü (`Super + Space`) und sieh dir die Optionen unter _Install > Editor_ an: VSCode, Grok Build (früher Cursor), Zed, Sublime Text, Helix, Vim und Emacs.

Wenn du nicht findest, wonach du suchst, schau unter _Install > Package_ nach, ob es dafür ein Arch-Paket gibt, und wenn nicht, versuche es unter _Install > AUR_, um im AUR nachzusehen, dem Arch User Repository mit von der Community erstellten Paketen. Siehe [andere Pakete](17-other-packages.md).

Der ursprüngliche `vi`-Editor ist ebenfalls sofort verfügbar. Führe `vi filename` aus, um eine Datei im Terminal zu bearbeiten.

Passende Themes werden für `VSCode`, `Grok Build`, `VSCodium` und `Helix` angeboten.

Den systemweiten Standardeditor kannst du unter _Setup > Defaults > Editor_ festlegen.

## Umgebung

Omarchy unterstützt über den Bereich _Install > Development_ des Omarchy-Menüs (`Super + Space`) die Einrichtung einer ganzen Reihe von Entwicklungsumgebungen. Du findest dort natürlich _Ruby on Rails_, aber auch alle drei großen Laufzeitumgebungen für JavaScript (Node.js, Bun, Deno) sowie beliebte PHP-Frameworks wie Laravel und Symfony. Oh, und Go, Rust, Python, Java, Elixir (mit Phoenix), .NET, OCaml, Zig, Clojure und Scala gibt es auch. Es ist eine sehr breite Auswahl!

Die meisten dieser Umgebungen werden von [Mise](https://mise.jdx.dev/) verwaltet. Es ist ein Werkzeug, mit dem du mehrere Versionen einer Programmiersprache auf demselben Rechner installieren und ausführen kannst. Es ist wie rbenv oder rvm für Ruby oder virtualenv für Python, funktioniert aber für eine ganze Reihe verschiedener Umgebungen.

Um zum Beispiel Ruby selbst zu installieren, würdest du `mise use -g ruby` ausführen, wodurch Ruby sowohl installiert als auch als globaler Standard festgelegt wird. Oder, wenn dein Projekt eine `.ruby-version`-Datei hat, kannst du einfach `mise i` im Stammverzeichnis dieses Projekts ausführen.

Mise verwaltet nur die Laufzeitumgebungen, die du über _Install > Development_ oder selbst mit `mise use` einrichtest; Omarchy installiert von sich aus nichts darüber. `omarchy update` aktualisiert sie zusammen mit dem Rest von Omarchy, und der Alias `mup` aktualisiert nur von Mise verwaltete Werkzeuge.

## Vorinstallierte CLI-Werkzeuge

`uv`, Node.js und `playwright-cli` (damit Agenten einen Browser steuern können, unter Verwendung des installierten Chrome) sind als Pakete installiert, und `omarchy update` hält sie zusammen mit dem Rest des Systems aktuell. [Hunk](https://github.com/modem-dev/hunk) sowie die GitHub-, Basecamp-, Cloudflare- und HEY-CLIs sind unter _Install > CLI_ nur eine Auswahl entfernt, und [Coding-Agenten](32-ai.md) unter _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) braucht kaum eine Einführung. Es ermöglicht dir, isolierte Container auszuführen, und Omarchy installiert alles, was nötig ist, um es gut zu betreiben, einschließlich Docker selbst und [Docker Compose](https://docs.docker.com/compose/).

Auf der Kommandozeile führst du Docker mit `sudo` aus: `sudo docker ps`, `sudo docker compose up`. Die grafischen Werkzeuge, die mit Docker kommunizieren, wie die [Windows VM](24-windows-vm.md), bitten bei Bedarf um Autorisierung.

Das liegt daran, dass dein Benutzer standardmäßig *nicht* in der Gruppe `docker` ist. Diese Gruppe ist praktisch passwortloser Root-Zugang: Alles in ihr kann `docker run -v /:/host` ausführen und den Rechner übernehmen, sodass ein einziges bösartiges Skript oder eine Abhängigkeit, die als du läuft, sonst nur einen Befehl von Root entfernt wäre.

Wenn du den Komfort möchtest, Docker ohne `sudo` auszuführen, und den Kompromiss verstehst, aktiviere es unter _Setup > Security > Sudoless Docker_ (oder führe `omarchy security sudoless docker` aus), wodurch du nach einer Warnung zur Gruppe `docker` hinzugefügt wirst. Dann funktionieren das einfache `docker` und der Alias `d` ohne `sudo`.

Die gängigen Datenbanken für die lokale Entwicklung in Docker kannst du über _Install > Development > Docker DB_ im Omarchy-Menü einrichten.

## GitHub CLI

Die [GitHub CLI](https://cli.github.com/) ist `gh`, um vom Terminal aus mit Repositories, Issues und Pull Requests zu arbeiten. _Setup > Git_ installiert sie, wenn du dich dort bei GitHub anmeldest: Es öffnet GitHubs Seite für neue Tokens mit dem Namen deines Computers und den richtigen Scopes bereits ausgefüllt, sodass du den Token nur erzeugen und wieder einfügen musst. Oder installiere sie eigenständig über _Install > CLI > GitHub_. Dann klont `gh repo clone org/repo` ein Repository; führe `gh --help` aus, um ihre Befehle zu erkunden.

[Lazygit](29-tuis.md#lazygit) ist für die Arbeit mit Git selbst vorinstalliert.
