# Shell-Plugins

Fast alles, was du auf dem Omarchy-Desktop siehst, ist ein Plugin: die obere Leiste und jedes Widget darauf, die Panels, die von ihr herunterklappen, die Vollbild-Overlays wie die Emoji-Auswahl und die Zwischenablageverwaltung, das Omarchy-Menü selbst, der Sperrbildschirm und die Hintergrunddienste, die deinen Akku überwachen und deinen Bildschirm nachts wärmer machen. Sie alle laufen in einem einzigen langlebigen Programm namens `omarchy-shell`, das auf Quickshell aufbaut.

Das ist für dich wichtig, weil du dadurch Teile des Desktops abschalten, austauschen, von anderen erstellte hinzufügen oder eigene schreiben kannst, ohne eine Zeile des Omarchy-Quellcodes anzufassen.

Es gibt zwei Arten:

- **Integrierte Plugins** werden mit Omarchy ausgeliefert und liegen in `$OMARCHY_PATH/shell/plugins/`. Ihre IDs beginnen alle mit `omarchy.`, wie `omarchy.clock`, `omarchy.network` und `omarchy.notifications`. Dieses Präfix ist reserviert, sodass kein fremdes Plugin es beanspruchen kann.
- **Plugins von Drittanbietern** sind alles, was du selbst hinzufügst, deine eigenen Experimente oder etwas, das du online gefunden hast. Sie liegen in `~/.config/omarchy/plugins/` und bekommen eine eingeschränktere Sicht auf die Shell als die integrierten.

## Sehen, was du hast

```
omarchy plugin list
```

Das gibt jedes Plugin mit seiner ID aus, ob es aktiviert ist, ob es integriert ist oder von Drittanbietern stammt, seinen Arten und seinem Anzeigenamen. Füge `--json` hinzu, wenn du die Ausgabe an etwas anderes weiterleitest.

## Sie ein- und ausschalten

Verwende _Setup > Plugins_ im Omarchy-Menü (`Super + Space`), das Aktivieren, Deaktivieren, Hinzufügen, Klonen und Entfernen bietet, jeweils mit einer Auswahl, die nur die Plugins anbietet, die für diese Aktion sinnvoll sind. Oder über das Terminal:

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

Die Leiste selbst ist ein Plugin ohne Aus-Zustand. Es gibt immer genau eine Leiste, also ersetzt du sie, indem du eine andere aktivierst. Wo Widgets auf der Leiste sitzen, wird in [der oberen Leiste](09-the-top-bar.md) behandelt.

Omarchys Desktop-Autorisierungsabfragen (Polkit) brauchen den Sperrbildschirm, um zu bestätigen, dass du entsperrt bist. Wenn du `omarchy.lock` ohne einen funktionierenden Ersatz deaktivierst, lehnt der Desktop Anfragen ab, ohne eine Abfrage anzuzeigen, selbst während du den Desktop benutzt. Führe `omarchy plugin enable omarchy.lock` aus und versuche die Aktion erneut. Das ändert nichts daran, wie `sudo` in einem Terminal funktioniert.

## Ein Plugin hinzufügen, das jemand anderes gemacht hat

Fange bei [plugins.omarchy.org](https://plugins.omarchy.org) an, dem Marktplatz für Omarchy-Shell-Plugins. Ein Drittanbieter-Plugin ist einfach ein Git-Repo mit einer `manifest.json` in seinem Wurzelverzeichnis, also fügst du eines mit seiner URL hinzu, über _Setup > Plugins > Add_ oder das Terminal:

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Bevor es irgendetwas tut, zeigt es dir die URL und bittet dich um Bestätigung. Nimm das ernst: Ein Plugin ist Code ohne Sandbox, der in deinem Desktop läuft, mit allem, worauf dein Benutzerkonto zugreifen kann. Omarchy hält seine Authentifizierungsdienste außerhalb der Reichweite eines Drittanbieter-Plugins, aber das ist die einzige Mauer. Füge nur Repos hinzu, die du auszuführen bereit bist, und lies sie, bevor du sie aktivierst.

Das Hinzufügen eines Plugins kopiert nur Dateien. Es lädt das Repo herunter, prüft, ob es ein gültiges Plugin ist, verweigert die Aktion, wenn ein anderes Plugin bereits dieselbe ID beansprucht, und verschiebt es nach `~/.config/omarchy/plugins/<id>/`. Es führt niemals etwas aus dem Plugin aus, führt niemals einen Installations-Hook aus und fragt niemals nach sudo. Ohne `--enable` fragt es, ob du es jetzt einschalten willst, und du kannst Nein sagen und zuerst den Code lesen.

Um zu sagen, wo ein Leisten-Widget hingeht, gib ihm eine Platzierung: `--section tray`, `--index 2` oder `--before`/`--after` ein anderes Widget. Das schaltet es direkt dort ein, ohne zu fragen.

### Aktualisieren

```
omarchy plugin update acme.weather
omarchy plugin update
```

Ohne ID aktualisiert es jedes Plugin, das du aus Git hinzugefügt hast. Es zeigt dir das Diff, bevor es es anwendet, verweigert die Aktualisierung, wenn du lokale Änderungen hast, an denen es nicht per Fast-Forward vorbeikommt, und macht sie rückgängig, wenn die neue Version die Validierung nicht besteht.

### Entfernen

```
omarchy plugin remove acme.weather
```

Das Entfernen deaktiviert das Plugin zuerst und löscht es dann, wenn es aus Git kam (das Repo ist noch online), oder löst seine Verknüpfung, wenn es ein Symlink ist. Ein von Hand erstellter Plugin-Ordner ohne Git-Repo wird stattdessen in ein Backup mit Zeitstempel innerhalb des Plugin-Verzeichnisses verschoben, statt direkt gelöscht zu werden.

## Ein integriertes Plugin klonen, um es zu verändern

Das ist mein Lieblingsteil. Wenn du ändern willst, wie sich ein integriertes Widget verhält, bearbeite nicht die Dateien unter `$OMARCHY_PATH`. Die gehören zum Paket, und das nächste Update wird sie überschreiben. Klone es stattdessen:

```
omarchy plugin clone omarchy.clock
```

Das kopiert das gesamte Plugin nach `~/.config/omarchy/plugins/dhh.clock` (dein Benutzername, nicht meiner), benennt es in „Meine Uhr“ um, aktiviert es und schaltet die Shell vom integrierten Plugin auf deine Kopie um, wobei Position und Einstellungen eines vorhandenen Leisten-Widgets erhalten bleiben. Füge `--edit` hinzu, um das neue Verzeichnis sofort in deinem `$EDITOR` zu öffnen, was das _Setup > Plugins > Clone_ des Menüs für dich tut.

Das Benutzername-Präfix hält die ID deines Klons als deine eigene, sodass das Teilen nicht mit der von jemand anderem kollidiert. Alles, was auf `omarchy.clock` verwies, wird an deinen Klon weitergeleitet, sodass sonst nichts aktualisiert werden muss. Und wenn du es vermasselst, stellt `omarchy plugin remove dhh.clock` das integrierte Plugin wieder her.

Wenn du eine Datei irgendwo unter `~/.config/omarchy/plugins/` speicherst, wird das Plugin automatisch neu geladen, sodass du den Editor offen lassen und zusehen kannst, wie deine Änderungen ankommen.

## Dein eigenes schreiben

Ein Plugin ist ein Verzeichnis mit einer `manifest.json` und etwas QML, der Sprache, in der Quickshell-Schnittstellen geschrieben werden. Das Manifest deklariert `schemaVersion: 1`, eine `id`, `name`, `version`, eine oder mehrere `kinds` und ein `entryPoints`-Objekt, das für jede Art auf die QML-Datei zeigt:

| Kind | What it is |
|------|------------|
| `bar-widget` | Eine Komponente, die die aktive Leiste in einen Abschnitt einfügen kann |
| `panel` | Ein dauerhaftes oder herbeigerufenes schwebendes Fenster |
| `overlay` | Ein Vollbild-Overlay |
| `menu` | Eine herbeigerufene Menüoberfläche |
| `service` | Ein kopfloses Singleton ohne UI |
| `bar` | Eine vollständige Leiste, die die integrierte ersetzt |

Ein Plugin kann mehrere Arten gleichzeitig deklarieren: Das Medien-Plugin ist sowohl ein `service` als auch ein `bar-widget`. Leisten-Widgets erhalten einen zusätzlichen `barWidget`-Block mit einem Anzeigenamen, einer Kategorie, einem optionalen `defaultSection` und `allowMultiple`, das angibt, ob es sinnvoll ist, mehr als eines auf der Leiste zu haben. Die meisten Widgets setzen es auf `false`; Abstandshalter und Indikatoren setzen es auf `true`.

Bevor du irgendetwas veröffentlichst, prüfe es:

```
omarchy plugin validate ./my-plugin
```

Das führt dieselben Prüfungen aus, die die Shell beim Laden durchführt: die Schema-Version, die erforderlichen Felder, eine ID, die nicht reserviert ist, Einstiegspunkte, die sichere relative Pfade sind und tatsächlich existieren, einen Einstiegspunkt für jede Art, die du beansprucht hast, und keine Symlinks irgendwo innerhalb des Ordners.

Für die Plugin-Entwicklung siehe die [Shell-Referenz](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) und den [Katalog der First-Party-Plugins](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Was Drittanbieter-Plugins können und was nicht

- Ein Drittanbieter-Plugin erhält eine Schnittstelle, die auf seinen eigenen Dienst und Lebenszyklus beschränkt ist, ohne direkten Zugriff auf Authentifizierungsdienste. Visuelle Plugins teilen sich weiterhin die QML-Szene der Shell, und der gesamte Plugin-Code läuft mit allem, worauf dein Benutzerkonto zugreifen kann.
- Ein Klon eines integrierten Plugins behält nur die Konfigurations- und UI-Aufrufe, die sein Original benötigt hat.
- Eine Ersatzleiste kann installierte Widgets anzeigen, aber ein Drittanbieter-Widget, das von seinem eigenen Hintergrunddienst abhängt, hat dort möglicherweise eingeschränkte Funktionalität, weil die Leiste den Live-Dienst eines anderen Plugins nicht anfordern darf. Wechsle zurück zur integrierten `omarchy.bar`, wenn ein solches Widget seinen Begleitdienst braucht.

### Wie der Aktivierungszustand gespeichert wird

Der Aktivierungszustand liegt in `~/.config/omarchy/shell.json`. Ein Drittanbieter-Plugin ist genau dann aktiviert, wenn seine ID irgendwo in dieser Datei erscheint: als Eintrag im Leisten-Layout, als Eintrag in `plugins[]` oder als `bar.id`. Bei integrierten Plugins, die keine Leisten-Widgets sind, ist es umgekehrt: Sie sind standardmäßig eingeschaltet und werden nur ausgeschaltet, indem sie in `disabledPlugins[]` aufgeführt werden.

## Deins mit der Welt teilen

Sobald du etwas gemacht hast, das dir gefällt, lege es in ein öffentliches Git-Repo. Das ist der gesamte Verteilungsmechanismus: Jeder kann dann `omarchy plugin add` gegen deine URL ausführen und es innerhalb von Sekunden laufen haben.

Um Menschen zu helfen, es tatsächlich zu finden, trage es bei [plugins.omarchy.org](https://plugins.omarchy.org) ein. Das ist auch der erste Ort, an dem du nachsehen solltest, wenn du dich fragst, ob jemand das Widget, das du gerade schreiben willst, bereits gebaut hat. Stöbere dort, bevor du anfängst!
