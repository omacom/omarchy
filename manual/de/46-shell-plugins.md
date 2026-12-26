# Shell-Plugins

Fast alles, was du auf dem Omarchy-Desktop siehst, ist ein Plugin: die obere Leiste und jedes Widget darauf, die Panels, die von dort herunterklappen, die Overlays im Vollbild wie die Emoji-Auswahl und die Zwischenablageverwaltung, das Omarchy-Menü selbst, der Sperrbildschirm und die Hintergrunddienste, die deinen Akku überwachen und deinen Bildschirm nachts wärmer machen. Sie alle laufen in einem einzigen, langlebigen Programm namens `omarchy-shell`, das auf Quickshell aufgebaut ist.

Das ist für dich wichtig, weil du dadurch Teile des Desktops ausschalten, sie austauschen, von anderen erstellte hinzufügen oder deine eigenen schreiben kannst, ohne eine Zeile des Omarchy-Quellcodes anzufassen.

Es gibt zwei Arten:

- **Integrierte Plugins** werden mit Omarchy ausgeliefert und liegen in `$OMARCHY_PATH/shell/plugins/`. Ihre IDs beginnen alle mit `omarchy.`, wie `omarchy.clock`, `omarchy.network` und `omarchy.notifications`. Dieses Präfix ist reserviert, daher kann kein Plugin eines anderen Autors es beanspruchen.
- **Plugins von Drittanbietern** sind alles, was du selbst hinzufügst, deine eigenen Experimente oder etwas, das du online gefunden hast. Sie liegen in `~/.config/omarchy/plugins/` und erhalten eine stärker eingeschränkte Sicht auf die Shell als die integrierten Plugins.

## Sehen, was du hast

```
omarchy plugin list
```

Das gibt jedes Plugin mit seiner ID aus, ob es aktiviert ist, ob es integriert ist oder von einem Drittanbieter stammt, seine Arten und seinen Anzeigenamen. Füge `--json` hinzu, wenn du die Ausgabe an etwas anderes weiterleitest.

## Ein- und Ausschalten

Nutze _Setup > Plugins_ im Omarchy-Menü (`Super + Space`), das Enable, Disable, Add, Clone und Remove enthält, jeweils mit einer Auswahl, die nur die Plugins anbietet, die für diese Aktion sinnvoll sind. Oder über das Terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Die Leiste selbst ist ein Plugin ohne Aus-Zustand. Es gibt immer genau eine Leiste, daher ersetzt du sie, indem du eine andere aktivierst. Wo Widgets auf der Leiste sitzen, wird in [die obere Leiste](09-the-top-bar.md) behandelt.

## Ein Plugin hinzufügen, das jemand anderes erstellt hat

Beginne bei [plugins.omarchy.org](https://plugins.omarchy.org), dem Marktplatz für Omarchy-Shell-Plugins. Ein Plugin von einem Drittanbieter ist einfach ein Git-Repo mit einer `manifest.json` in seinem Wurzelverzeichnis, daher fügst du eines über seine URL hinzu, über _Setup > Plugins > Add_ oder über das Terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Bevor es irgendetwas tut, zeigt es dir die URL und bittet dich um Bestätigung. Nimm das ernst: Ein Plugin ist Code, der nicht in einer Sandbox läuft und innerhalb deines Desktops ausgeführt wird, mit allem, worauf dein Benutzerkonto zugreifen kann. Omarchy hält seine Authentifizierungsdienste außerhalb der Reichweite eines Drittanbieter-Plugins, aber das ist die einzige Mauer. Füge nur Repos hinzu, die du auszuführen bereit bist, und lies sie, bevor du sie aktivierst.

Ein Plugin hinzuzufügen kopiert nur Dateien. Es lädt das Repo herunter, prüft, ob es ein gültiges Plugin ist, verweigert die Aktion, wenn ein anderes Plugin bereits dieselbe ID beansprucht, und verschiebt es nach `~/.config/omarchy/plugins/<id>/`. Es führt niemals etwas aus dem Plugin aus, führt niemals einen Installations-Hook aus und fragt niemals nach sudo. Ohne `--enable` fragt es, ob du es jetzt einschalten willst, und du kannst Nein sagen und zuerst den Code lesen.

Um anzugeben, wohin ein Widget für die Leiste gehört, gib ihm eine Platzierung: `--section tray`, `--index 2` oder `--before`/`--after` für ein anderes Widget. Dadurch wird es direkt dort eingeschaltet, ohne zu fragen.

### Aktualisieren

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ohne ID aktualisiert es jedes Plugin, das du über Git hinzugefügt hast. Es zeigt dir den Diff, bevor es ihn anwendet, verweigert die Aktualisierung, wenn du lokale Änderungen hast, über die es nicht per Fast-Forward hinweggehen kann, und macht ein Rollback, wenn die neue Version die Validierung nicht besteht.

### Entfernen

```
omarchy plugin remove acme.weather
```

Beim Entfernen wird das Plugin zuerst deaktiviert und dann gelöscht, wenn es über Git kam (das Repo ist noch online), oder die Verknüpfung wird aufgehoben, wenn es ein Symlink ist. Ein von Hand erstellter Plugin-Ordner ohne Git-Repo wird stattdessen in ein Backup mit Zeitstempel innerhalb des Plugin-Verzeichnisses verschoben, statt direkt gelöscht zu werden.

## Ein integriertes Plugin klonen, um es zu ändern

Das ist mein Lieblingsteil. Wenn du ändern willst, wie sich ein integriertes Widget verhält, bearbeite nicht die Dateien unter `$OMARCHY_PATH`. Diese gehören zum Paket, und das nächste Update wird sie überschreiben. Klone es stattdessen:

```
omarchy plugin clone omarchy.clock
```

Dadurch wird das gesamte Plugin nach `~/.config/omarchy/plugins/dhh.clock` kopiert (dein Benutzername, nicht meiner), in "My Clock" umbenannt, aktiviert und die Shell vom integrierten Plugin auf deine Kopie umgestellt, wobei Position und Einstellungen eines vorhandenen Widgets für die Leiste erhalten bleiben. Füge `--edit` hinzu, um das neue Verzeichnis sofort in deinem `$EDITOR` zu öffnen; genau das tut der Menüeintrag _Setup > Plugins > Clone_ für dich.

Das Präfix mit dem Benutzernamen sorgt dafür, dass die ID deines Klons deine bleibt, sodass es beim Teilen nicht zu Kollisionen mit den Versionen anderer kommt. Alles, was auf `omarchy.clock` verwiesen hat, wird an deinen Klon weitergeleitet, daher muss sonst nichts aktualisiert werden. Und wenn du es vermasselst, stellt `omarchy plugin remove dhh.clock` das integrierte Plugin wieder her.

Wenn du eine Datei irgendwo unter `~/.config/omarchy/plugins/` speicherst, wird das Plugin automatisch neu geladen, sodass du den Editor offen lassen und zusehen kannst, wie deine Änderungen ankommen.

## Eigene Plugins schreiben

Ein Plugin ist ein Verzeichnis mit einer `manifest.json` und etwas QML, der Sprache, in der Quickshell-Oberflächen geschrieben werden. Das Manifest deklariert `schemaVersion: 1`, eine `id`, `name`, `version`, eine oder mehrere `kinds` und ein `entryPoints`-Objekt, das für jede Art auf die QML-Datei zeigt:

| Art | Was es ist |
|------|------------|
| `bar-widget` | Eine Komponente, die die aktive Leiste in einen Abschnitt einfügen kann |
| `panel` | Ein dauerhaftes oder aufgerufenes schwebendes Fenster |
| `overlay` | Ein Overlay im Vollbild |
| `menu` | Eine aufgerufene Menüfläche |
| `service` | Ein Headless-Singleton ohne UI |
| `bar` | Eine vollständige Leiste, die die integrierte ersetzt |

Ein Plugin kann mehrere Arten gleichzeitig deklarieren: Das Medien-Plugin ist sowohl ein `service` als auch ein `bar-widget`. Widgets für die Leiste erhalten einen zusätzlichen `barWidget`-Block mit einem Anzeigenamen, einer Kategorie, einem optionalen `defaultSection` und `allowMultiple`, das angibt, ob es sinnvoll ist, mehr als eines davon auf der Leiste zu haben. Die meisten Widgets setzen es auf `false`; Abstandshalter und Indikatoren setzen es auf `true`.

Bevor du irgendetwas veröffentlichst, prüfe es:

```
omarchy plugin validate ./my-plugin
```

Das führt dieselben Prüfungen aus wie die Shell zur Ladezeit: die Schema-Version, die erforderlichen Felder, eine ID, die nicht reserviert ist, Einstiegspunkte, die sichere relative Pfade sind und tatsächlich existieren, einen Einstiegspunkt für jede Art, die du beansprucht hast, und keine Symlinks irgendwo innerhalb des Ordners.

Zur Plugin-Entwicklung siehe die [Shell-Referenz](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) und den [Katalog der First-Party-Plugins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Was Plugins von Drittanbietern können und was nicht

- Ein Plugin von einem Drittanbieter erhält eine Schnittstelle, die auf seinen eigenen Dienst und Lebenszyklus beschränkt ist, ohne direkten Zugriff auf Authentifizierungsdienste. Visuelle Plugins teilen sich weiterhin die QML-Szene der Shell, und der gesamte Plugin-Code läuft mit allem, worauf dein Benutzerkonto zugreifen kann.
- Ein Klon eines integrierten Plugins behält nur die Konfigurations- und UI-Aufrufe, die sein Original benötigt hat.
- Eine Ersatz-Leiste kann installierte Widgets anzeigen, aber ein Widget von einem Drittanbieter, das von seinem eigenen Hintergrunddienst abhängt, hat dort möglicherweise eingeschränkte Funktionalität, weil die Leiste den Live-Dienst eines anderen Plugins nicht anfordern darf. Wechsle zurück zur integrierten `omarchy.bar`, wenn ein solches Widget seinen Begleitdienst benötigt.

### Wie der Aktivierungsstatus gespeichert wird

Der Aktivierungsstatus liegt in `~/.config/omarchy/shell.json`. Ein Plugin von einem Drittanbieter ist genau dann aktiviert, wenn seine ID irgendwo in dieser Datei auftaucht: als Eintrag im Layout der Leiste, als Eintrag in `plugins[]` oder als `bar.id`. Bei integrierten Plugins, die keine Widgets für die Leiste sind, ist es umgekehrt: Sie sind standardmäßig eingeschaltet und werden nur ausgeschaltet, indem sie in `disabledPlugins[]` aufgeführt werden.

## Deine Plugins mit der Welt teilen

Sobald du etwas erstellt hast, das dir gefällt, lege es in ein öffentliches Git-Repo. Das ist der gesamte Verteilungsmechanismus: Danach kann jeder `omarchy plugin add` mit deiner URL ausführen und es innerhalb von Sekunden laufen lassen.

Damit Leute es auch tatsächlich finden, trage es bei [plugins.omarchy.org](https://plugins.omarchy.org) ein. Das ist auch der erste Ort, an dem du nachsehen solltest, wenn du dich fragst, ob jemand das Widget, das du gerade schreiben willst, bereits erstellt hat. Stöbere dort, bevor du anfängst!
