# Shell-Plugins

Fast alles, was du auf dem Omarchy-Desktop siehst, ist ein Plugin: die obere Leiste und jedes Widget darauf, die Panels, die daraus herunterklappen, die Vollbild-Overlays wie der Emoji-Picker und der Clipboard-Manager, das Omarchy-Menü selbst, der Sperrbildschirm und die Hintergrunddienste, die deinen Akku überwachen und deinen Bildschirm nachts wärmer machen. Sie alle laufen in einem einzigen langlebigen Programm namens `omarchy-shell`, das auf Quickshell basiert.

Das ist für dich wichtig, weil du dadurch Teile des Desktops ausschalten, sie austauschen, von anderen erstellte hinzufügen oder eigene schreiben kannst, ohne eine Zeile des Omarchy-Quellcodes anzufassen.

Es gibt zwei Arten:

- **Integrierte Plugins** werden mit Omarchy ausgeliefert und liegen in `$OMARCHY_PATH/shell/plugins/`. Ihre IDs beginnen alle mit `omarchy.`, wie `omarchy.clock`, `omarchy.network` und `omarchy.notifications`. Dieses Präfix ist reserviert, sodass kein fremdes Plugin es beanspruchen kann.
- **Drittanbieter-Plugins** sind alles, was du selbst hinzufügst, deine eigenen Experimente oder etwas, das du online gefunden hast. Sie liegen in `~/.config/omarchy/plugins/` und erhalten eine stärker eingeschränkte Sicht auf die Shell als die integrierten.

## Sehen, was du hast

```
omarchy plugin list
```

Das gibt jedes Plugin mit seiner ID aus, ob es aktiviert ist, ob es integriert ist oder von einem Drittanbieter stammt, seine Arten und seinen Anzeigenamen. Füge `--json` hinzu, wenn du die Ausgabe an etwas anderes weiterleitest.

## Sie ein- und ausschalten

Verwende _Setup > Plugins_ im Omarchy-Menü (`Super + Space`), das Enable, Disable, Add, Clone und Remove bietet, jeweils mit einer Auswahl, die nur die Plugins anbietet, die für diese Aktion sinnvoll sind. Oder über das Terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Die Leiste selbst ist ein Plugin ohne Aus-Zustand. Es gibt immer genau eine Leiste, du ersetzt sie also, indem du eine andere aktivierst. Wo Widgets auf der Leiste sitzen, wird in [die obere Leiste](09-the-top-bar.md) behandelt.

Omarchys Desktop-Autorisierungsabfragen (Polkit) brauchen den Sperrbildschirm, um zu bestätigen, dass du entsperrt bist. Wenn du `omarchy.lock` deaktivierst, ohne dass ein funktionierender Ersatz vorhanden ist, lehnt der Desktop Anfragen ab, ohne eine Abfrage anzuzeigen, selbst während du den Desktop verwendest. Führe `omarchy plugin enable omarchy.lock` aus und versuche die Aktion erneut. Das ändert nichts daran, wie `sudo` in einem Terminal funktioniert.

## Ein Plugin hinzufügen, das jemand anderes gemacht hat

Beginne bei [plugins.omarchy.org](https://plugins.omarchy.org), dem Marktplatz für Omarchy-Shell-Plugins. Ein Drittanbieter-Plugin ist einfach ein Git-Repo mit einer `manifest.json` in seinem Wurzelverzeichnis, du fügst es also mit seiner URL hinzu, über _Setup > Plugins > Add_ oder das Terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Bevor es irgendetwas tut, zeigt es dir die URL und bittet dich um Bestätigung. Nimm das ernst: Ein Plugin ist unsandboxter Code, der in deinem Desktop läuft, mit allem, worauf dein Benutzerkonto zugreifen kann. Omarchy hält seine Authentifizierungsdienste außerhalb der Reichweite eines Drittanbieter-Plugins, aber das ist die einzige Mauer. Füge nur Repos hinzu, die du bereit bist auszuführen, und lies sie, bevor du sie aktivierst.

Das Hinzufügen eines Plugins kopiert nur Dateien. Es lädt das Repo herunter, prüft, ob es ein gültiges Plugin ist, verweigert die Installation, falls ein anderes Plugin bereits dieselbe ID beansprucht, und verschiebt es nach `~/.config/omarchy/plugins/<id>/`. Es führt niemals etwas aus dem Plugin aus, führt niemals einen Installations-Hook aus und fragt niemals nach sudo. Ohne `--enable` fragt es, ob du es jetzt aktivieren willst, und du kannst Nein sagen und zuerst den Code lesen.

Um anzugeben, wohin ein Leisten-Widget gehört, gib ihm eine Platzierung: `--section tray`, `--index 2` oder `--before`/`--after` ein anderes Widget. Dadurch wird es direkt dort aktiviert, ohne zu fragen.

### Aktualisieren

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ohne ID aktualisiert es jedes Plugin, das du über Git hinzugefügt hast. Es zeigt dir den Diff vor dem Anwenden und verweigert Updates, die lokale Änderungen oder ignorierte Dateien überschreiben würden. Es validiert das Update zusammen mit allen beibehaltenen lokalen Änderungen, bevor es die installierte Kopie ändert. Schlägt die Validierung fehl, bleiben die installierte Version und die lokalen Änderungen, wie sie waren.

### Entfernen

```
omarchy plugin remove acme.weather
```

Das Entfernen deaktiviert das Plugin zuerst und löscht es dann, wenn es über Git kam (das Repo ist weiterhin online), oder hebt seine Verknüpfung auf, wenn es ein Symlink ist. Ein von Hand erstellter Plugin-Ordner ohne Git-Repo wird stattdessen in ein Backup mit Zeitstempel innerhalb des Plugin-Verzeichnisses verschoben, statt direkt gelöscht zu werden.

## Ein integriertes Plugin klonen, um es zu ändern

Das ist mein Lieblingsteil. Wenn du ändern willst, wie sich ein integriertes Widget verhält, editiere nicht die Dateien unter `$OMARCHY_PATH`. Die gehören zum Paket, und das nächste Update wird sie überschreiben. Klone es stattdessen:

```
omarchy plugin clone omarchy.clock
```

Das kopiert das gesamte Plugin nach `~/.config/omarchy/plugins/dhh.clock` (dein Benutzername, nicht meiner), benennt es in "My Clock" um, aktiviert es und stellt die Shell vom integrierten Plugin auf deine Kopie um, wobei die Position und die Einstellungen eines bestehenden Leisten-Widgets erhalten bleiben. Füge `--edit` hinzu, um das neue Verzeichnis sofort in deinem `$EDITOR` zu öffnen, was das _Setup > Plugins > Clone_ des Menüs für dich tut.

Das Benutzernamen-Präfix hält die ID deines Klons als deine fest, sodass das Teilen nicht mit der von jemand anderem kollidiert. Alles, was auf `omarchy.clock` verwiesen hat, wird zu deinem Klon geleitet, sodass sonst nichts aktualisiert werden muss. Und wenn du es vermasselst, stellt `omarchy plugin remove dhh.clock` das integrierte Plugin wieder her.

Das Speichern einer Datei irgendwo unter `~/.config/omarchy/plugins/` lädt das Plugin automatisch neu, du kannst also den Editor offen lassen und zusehen, wie deine Änderungen landen.

## Dein eigenes schreiben

Ein Plugin ist ein Verzeichnis mit einer `manifest.json` und etwas QML, der Sprache, in der Quickshell-Oberflächen geschrieben werden. Das Manifest deklariert `schemaVersion: 1`, eine `id`, `name`, `version`, eine oder mehrere `kinds` und ein `entryPoints`-Objekt, das für jede Art auf die QML-Datei zeigt:

| Kind | What it is |
|------|------------|
| `bar-widget` | Eine Komponente, die die aktive Leiste in einen Abschnitt einfügen kann |
| `panel` | Ein dauerhaftes oder herbeigerufenes schwebendes Fenster |
| `overlay` | Ein Vollbild-Overlay |
| `menu` | Eine herbeigerufene Menüfläche |
| `service` | Ein kopfloses Singleton ohne UI |
| `bar` | Eine vollständige Leiste, die die integrierte ersetzt |

Ein Plugin kann mehrere Arten gleichzeitig deklarieren: Das Media-Plugin ist sowohl ein `service` als auch ein `bar-widget`. Leisten-Widgets erhalten einen zusätzlichen `barWidget`-Block mit einem Anzeigenamen, einer Kategorie, einem optionalen `defaultSection` und `allowMultiple`, das angibt, ob es sinnvoll ist, mehr als eines davon auf der Leiste zu haben. Die meisten Widgets setzen es auf `false`; Spacer und Indikatoren setzen es auf `true`.

Bevor du irgendetwas veröffentlichst, prüfe es:

```
omarchy plugin validate ./my-plugin
```

Das führt dieselben Prüfungen aus, die die Shell zur Ladezeit durchführt: die Schema-Version, die erforderlichen Felder, eine ID, die nicht reserviert ist, Einstiegspunkte, die sichere relative Pfade sind und tatsächlich existieren, einen Einstiegspunkt für jede Art, die du beansprucht hast, und keine Symlinks irgendwo innerhalb des Ordners.

Für die Plugin-Entwicklung siehe die [Shell-Referenz](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) und den [First-Party-Plugin-Katalog](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Was Drittanbieter-Plugins können und was nicht

- Ein Drittanbieter-Plugin erhält eine Schnittstelle, die auf seinen eigenen Dienst und Lebenszyklus beschränkt ist, ohne direkten Zugriff auf Authentifizierungsdienste. Visuelle Plugins teilen sich weiterhin die QML-Szene der Shell, und der gesamte Plugin-Code läuft mit allem, worauf dein Benutzerkonto zugreifen kann.
- Ein Klon eines integrierten Plugins behält nur die Konfigurations- und UI-Aufrufe, die sein Original brauchte.
- Eine Ersatzleiste kann installierte Widgets anzeigen, aber ein Drittanbieter-Widget, das von seinem eigenen Hintergrunddienst abhängt, hat dort möglicherweise eingeschränkte Funktionalität, weil die Leiste nicht den Live-Dienst eines anderen Plugins anfordern darf. Wechsle zurück zur integrierten `omarchy.bar`, wenn ein solches Widget seinen Begleitdienst braucht.

### Wie der Aktivierungszustand gespeichert wird

Der Aktivierungszustand liegt in `~/.config/omarchy/shell.json`. Ein Drittanbieter-Plugin ist genau dann aktiviert, wenn seine ID irgendwo in dieser Datei auftaucht: als Eintrag im Leisten-Layout, als Eintrag in `plugins[]` oder als `bar.id`. Bei integrierten Plugins, die keine Leisten-Widgets sind, ist es umgekehrt: Sie sind standardmäßig an und werden nur ausgeschaltet, indem sie in `disabledPlugins[]` aufgeführt werden.

## Deines mit der Welt teilen

Sobald du etwas gemacht hast, das dir gefällt, lege es in ein öffentliches Git-Repo. Das ist der gesamte Verteilmechanismus: Jeder kann dann `omarchy plugin add` mit deiner URL ausführen und es in Sekunden am Laufen haben.

Damit Leute es tatsächlich finden, trage es bei [plugins.omarchy.org](https://plugins.omarchy.org) ein. Es ist auch die erste Anlaufstelle, wenn du dich fragst, ob jemand bereits das Widget gebaut hat, das du gerade schreiben willst. Stöbere dort, bevor du anfängst!
